"""Build a normal eC application or the four-service EMCU resident firmware."""
import argparse
import os
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
FIRMWARE = ROOT / "firmware" / "firmware.ec"
BASE, APP = 0x1000, 0x2000
ARGC = (1, 0, 1, 1)


def tool(name, variable, project):
    if os.environ.get(variable):
        return str(Path(os.environ[variable]).resolve(strict=True))
    exe = name + (".exe" if os.name == "nt" else "")
    for root in (ROOT, *ROOT.parents):
        if not (root / project).is_dir():
            continue
        for directory in (root / project / "build" / "Release", root / project / "build"):
            path = directory / exe
            if path.is_file():
                return str(path)
    found = shutil.which(exe)
    if found:
        return found
    raise RuntimeError(f"Cannot find {exe}. Set {variable} to its absolute path.")


def resident(source):
    # The stock compiler emits relocatable labels, a fixed base and a numeric
    # lower frame bound. Reject changes to this format rather than guessing.
    lines = source.splitlines()
    if not lines or lines[0] != ".text: base 8192" or any(
            line.startswith(".") for line in lines[1:]):
        raise ValueError("Firmware must be text-only. No globals or string templates.")
    lines[0] = f".text: base {BASE}"
    handlers = {}
    for i, line in enumerate(lines):
        match = re.fullmatch(r"lim l0 IVT\(([0-9]+)\)", line)
        if not match:
            continue
        n = int(match[1])
        fn = re.fullmatch(r"lim l1 (ecFn[0-9]+)", lines[i+1])
        if n in handlers or n >= len(ARGC) or not fn or lines[i+2] != "sln l0 l1":
            raise ValueError("Unexpected IVT registration in firmware")
        handlers[n] = fn[1]
        lines[i+1] = f"lim l1 fwISR{n}"
    if set(handlers) != set(range(len(ARGC))):
        raise ValueError("Expected one registration per vector 0..3")
    # External INT consumes its arguments but must leave G29 unchanged.
    # Preserve the caller's context even if it is handwritten assembly.
    for n, argc in enumerate(ARGC):
        start = lines.index(handlers[n] + ":") + 1
        prologue = lines[start:lines.index("psh ra", start)]
        if prologue.count("pop l0") != argc:
            raise ValueError(f"Firmware ABI mismatch for vector {n}: expected {argc} arguments")
        lines.append(f"fwISR{n}:")
        if argc:
            lines.append("pop l0")
        lines.extend(["psh ra", "jal fwEnter"])
        if argc:
            lines.append("psh l0")
        lines.extend(["jal " + handlers[n], "jmp fwLeave"])
    regs = [f"g{i}" for i in range(25, 31)]
    lines.append("fwEnter:")
    lines.extend("psh " + reg for reg in regs)
    lines.extend(["lim g25 @end", "lim g26 2147483648", "lim g27 0",
                  "lim g28 1", "lim g29 8", f"lim g30 {APP}", "ret", "fwLeave:"])
    lines.extend("pop " + reg for reg in reversed(regs))
    lines.extend(["pop ra", "ret"])
    size = 13 * sum(bool(s) and not s.startswith(".") and not s.endswith(":") for s in lines)
    end = BASE + size
    if end > APP - 64:
        raise ValueError("Firmware would leave less than 64 bytes for private frames")
    if len([s for s in lines if re.fullmatch("lim g25 [0-9]+", s)]) != 1:
        raise ValueError("Unexpected startup sequence in ecc output")
    return "".join((f"lim g25 {end}" if s.startswith("lim g25 ") else s) + "\n" for s in lines)


def build(path):
    path = path.resolve(strict=True)
    if path.suffix.lower() != ".ec":
        raise ValueError("Select an .ec file")
    firmware = path == FIRMWARE
    ecc = tool("ecc", "EMCU_ECC", "compiler")
    asm = tool("emcu-asm", "EMCU_ASM", "asm")
    out = ROOT / "out"
    out.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        tmp = Path(folder)
        subprocess.run([ecc, str(path)], cwd=tmp, check=True)
        s = tmp / "output.S"
        if firmware:
            s.write_text(resident(s.read_text()), encoding="ascii")
        image = tmp / "image.eelf"
        subprocess.run([asm, s.name, "-o", image.name], cwd=tmp, check=True)
        raw = image.read_bytes()
        total, data, textbase, database = struct.unpack_from("<IIII", raw)
        if total + 16 != len(raw) or total <= data or (total - data) % 13:
            raise ValueError("Invalid EELF size")
        if firmware:
            if textbase != BASE or data or textbase + total > APP - 64:
                raise ValueError("Firmware layout mismatch")
        elif textbase < APP or (data and database < APP):
            raise ValueError("Application overlaps resident firmware")
        for file, suffix in ((s, ".S"), (image, ".eelf")):
            dest = out / (path.stem + suffix)
            file.replace(dest)
            print(dest)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=Path, nargs="?")
    args = parser.parse_args()
    try:
        if args.source:
            build(args.source)
        else:
            build(FIRMWARE)
            build(ROOT / "examples" / "demo.ec")
    except (OSError, RuntimeError, ValueError, subprocess.CalledProcessError, struct.error) as exc:
        sys.exit(f"eC: {exc}")
