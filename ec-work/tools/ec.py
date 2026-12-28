"""Build a normal eC application"""
import argparse
import os
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def tool(name, variable, project):
    if os.environ.get(variable):
        return str(Path(os.environ[variable]).resolve(strict=True))

    exe = name + (".exe" if os.name == "nt" else "")

    for root in (ROOT, *ROOT.parents):
        build_dir = root / project / "build"
        if not build_dir.is_dir():
            continue

        candidates = [p for p in build_dir.rglob(exe) if p.is_file()]
        if candidates:
            candidates.sort(key=lambda p: ("release" not in str(p.relative_to(build_dir)).lower(), -p.stat().st_mtime))
            return str(candidates[0])

    found = shutil.which(exe)
    if found:
        return found

    raise RuntimeError(f"Cannot find {exe}. Set {variable} to its absolute path.")


def build(path, compiler_args):
    path = path.resolve(strict=True)
    if path.suffix.lower() != ".ec":
        raise ValueError("Select an .ec file")
    ecc = tool("ecc", "EMCU_ECC", "compiler")
    asm = tool("emcu-asm", "EMCU_ASM", "asm")
    out = ROOT / "out"
    out.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        tmp = Path(folder)
        subprocess.run([ecc, str(path), *compiler_args, "-o", "output.S"], cwd=tmp, check=True)
        s = tmp / "output.S"
        image = tmp / "image.eelf"
        subprocess.run([asm, s.name, "-o", image.name], cwd=tmp, check=True)
        raw = image.read_bytes()
        total, data, _, _ = struct.unpack_from("<IIII", raw)
        if total + 16 != len(raw) or total <= data or (total - data) % 13:
            raise ValueError("Invalid EELF size")
        for file, suffix in ((s, ".S"), (image, ".eelf"), (image.with_suffix(".map"), ".map")):
            dest = out / (path.stem + suffix)
            file.replace(dest)
            print(dest)

def run_eelf(program, firmware):
    import subprocess
    from pathlib import Path

    def image_path(value):
        path = Path(value).expanduser()
        if path.suffix.lower() != ".eelf":
            raise ValueError(f"Expected an .eelf file: {path}")
        if not path.is_file():
            raise FileNotFoundError(f"EELF not found: {path}")
        return path.resolve()

    program = Path(program)
    if program.suffix.lower() == ".ec":
        program = ROOT / "out" / (program.stem + ".eelf")
    image = image_path(program)
    fw = image_path(firmware)
    runtime = tool("emcu-run", "EMCU_RUNTIME", "runtime")
    return subprocess.run([runtime, image.name, "-f", str(fw)], cwd=image.parent).returncode


if __name__ == "__main__":
    import sys
    if sys.argv[-1:] == ["--run"]:
        if len(sys.argv) != 4:
            sys.exit("Usage: py -3 tools/ec.py program.eelf firmware.eelf --run")
        try:
            sys.exit(run_eelf(sys.argv[1], sys.argv[2]))
        except (OSError, RuntimeError, ValueError) as exc:
            sys.exit(f"eC: {exc}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(allow_abbrev=False)
    parser.add_argument("source", type=Path)
    args, compiler_args = parser.parse_known_args()

    try:
        build(args.source, compiler_args)
    except (OSError, RuntimeError, ValueError,
            subprocess.CalledProcessError, struct.error) as exc:
        sys.exit(f"eC: {exc}")