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

if __name__ == "__main__":
    parser = argparse.ArgumentParser(allow_abbrev=False)
    parser.add_argument("source", type=Path)
    args, compiler_args = parser.parse_known_args()

    try:
        build(args.source, compiler_args)
    except (OSError, RuntimeError, ValueError,
            subprocess.CalledProcessError, struct.error) as exc:
        sys.exit(f"eC: {exc}")