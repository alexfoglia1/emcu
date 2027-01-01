# EMCU Modular Computing Unit (EMCU)

EMCU is an educational 32-bit processor architecture, developed from a functional C++ reference model towards a physical FPGA implementation. The objective is to execute the same machine-code binaries on both implementations.
EMCU provides the C++ reference model, along with an SDK and an emulator to start building software targeting the EMCU architecture.

## Repository structure

| Directory | Component | Component Level | Repository | Dependencies |
|---|---|---|---|---|
| `core/` | CPU and memory reference model (C++ DLL) | Reference Model | [emcu_core](https://github.com/alexfoglia1/emcu_core) | No |
| `runtime/` | Standalone OpenGL/GLfw runtime | Emulator | [emcu_run](https://github.com/alexfoglia1/emcu_run) | OpenGL |
| `debugger/` | Optional Qt graphical emulator and debugger | Emulator | [emcu_debugger](https://github.com/alexfoglia1/emcu_debugger) | Qt 5 |
| `asm/` | Assembly-to-EELF translator | SDK | [emcu_asm](https://github.com/alexfoglia1/emcu_asm) | No |
| `compiler/` | Custom C-like high level programming language (eC - EMCU C) to Assembly translator | SDK | [emcu_compiler](https://github.com/alexfoglia1/emcu_compiler) | No |
| `rtl/` | SystemVerilog implementation of the reference model, targeting the Terasic DE-10 Lite SoC (Altera MAX10 FPGA) | HW | [emcu](https://github.com/alexfoglia1/emcu) | No external IP used |

## Documentation

- [Instruction set architecture](docs/ISA.md)
- [Memory map and video](docs/MEMORY_MAP.md)
- [Executable format](docs/EELF.md)
- [Assembly language and calling conventions](docs/ASSEMBLY.md)
- [eC language](docs/EC.md)
- [System services and firmware](docs/FIRMWARE.md)
- [RTL implementation goals](docs/RTL.md)
- [RTL Datapath](docs/RTL_DATAPATH.md)

## EMCU in brief

EMCU is a little-endian 32-bit processor architecture featuring a 32-bit address bus and an 8-bit memory data bus.

The System-on-Chip (SoC) built around the EMCU CPU provides:

- 64 KiB of on-chip RAM implemented using M9K memory blocks
  (`0x00000000` – `0x0000FFFF`)
- 64 MiB of external SDRAM
  (`0x00010000` – `0x0400FFFF`)
- A 320×240, 8-bit indexed framebuffer
  (`0xF0040000` – `0xF0052BFF`)
- A 256-entry RGB444 color palette with 16-bit addressable entries
  (`0xF0060000` – `0xF00601FF`)
- Memory-mapped I/O peripherals starting at `0xF6000000`
- A VGA display controller
- A DDS-based audio tone generator

All address ranges are inclusive.
Multi-byte values are stored in little-endian byte order.
Refer to the [Memory map and video](docs/MEMORY_MAP.md) and [System services and firmware](docs/FIRMWARE.md) docs for more detailed informations about reserved memory regions and predefined system services.

```mermaid
flowchart TD
    CPU["EMCU CPU Core
    32-bit Architecture"]

    MEM["External Memory
    Address Decoder & Dispatcher"]

    CPU <-->|Memory Bus| MEM

    subgraph RAM["System Memory"]
        M9K["On-Chip RAM · M9K
        0x00000000 – 0x0000FFFF"]
        SDRAM["External SDRAM
        0x00010000"]
    end

    subgraph VIDEO["Video Subsystem"]
        VRAM["Framebuffer · M9K
        320×240 × 8 bit
        0xF0040000"]
        PAL["Color Palette · M9K
        256 × RGB444
        0xF0060000"]
        VGA["VGA Controller"]
        VRAM -->|Color Index| PAL
        PAL -->|RGB444| VGA
    end

    subgraph IO["Memory-Mapped I/O"]
        UART["UART
        0xF6000000"]
        TICKS["Tick Counter
        0xF7000000"]
        PAD["PSPAD
        0xF8000000"]
        VBL["VBLANK
        0xF9000000"]
        TONE["Tone Generator
        0xFA000000"]
    end

    MEM <--> M9K
    MEM <--> SDRAM
    MEM <--> VRAM
    MEM <--> PAL
    MEM <--> IO

    VGA -.-> VBL

    classDef cpu fill:#1e3a5f,stroke:#60a5fa,color:#fff
    classDef memory fill:#14532d,stroke:#4ade80,color:#fff
    classDef video fill:#581c87,stroke:#c084fc,color:#fff
    classDef peripheral fill:#78350f,stroke:#fbbf24,color:#fff

    class CPU,MEM cpu
    class M9K,SDRAM memory
    class VRAM,PAL,VGA video
    class UART,TICKS,PAD,VBL,TONE peripheral
```

## Getting started

```sh
git clone --recurse-submodules https://github.com/alexfoglia1/emcu.git
cd emcu
```

For an existing checkout, run `git submodule update --init --recursive` to restore the pinned component revisions. Follow each component's build configuration.
The reference model original environment is Windows, C++17, MSVC, CMake and Qt 5 (for debugger); the runtime uses OpenGL/GLfw.

The C++ Reference Model, Emulator and EMCU SDK have been proved compliant with the following build environments:

| OS | Version | Compiler | Version | IDE | Version | Qt |
|---|---|---|---|---|---|---|
| Windows | 11 | MSVC | 19.41.34123.0 | Visual Studio | 2022 | 5.12.9 |
| Windows | 11 | MinGW | 8.1 | QtCreator | 21.1.0.1 | 5.15.19 |
| Ubuntu | 22.04 LTS | g++ | 11.2.0-1ubuntu1| QtCreator | 6.0.2 | 5.15.3 |

There is no evidence for other combinations of compilers and Qt Versions, and no certain known limitations.

### Build the reference model

After repository clone and submodules initialization, enter the core directory:

```sh
git clone --recurse-submodules https://github.com/alexfoglia1/emcu.git
git submodule update --init --recursive
cd emcu/core
mkdir build
cd build
cmake ..
```

If using QtCreator, both under Ubuntu or Windows
```sh
qtcreator ..\CMakeLists.txt &
```
Then follow the GUI instructions to configure and build the project.

If using Visual Studio, open the file `EMCU.sln` under the `build` directory and follow the GUI instructions to configure and build the project.

Once built, the reference model DLL `EMCU.dll/.so` is available for `runtime` and `debugger` submodules to use. No dependencies are needed to compile the reference model DLL.

### Build the runtime emulator

Install OpenGL and navigate inside the `runtime` directory:
```sh
cd emcu/runtime
mkdir build
cd build
cmake ..
```
The GLfw dependency will be automatically installed the first time, if missing.

Build the project using your own IDE following the same operations for the reference model.

Once built, the runtime executable `emcu-run<.exe>` is available in the build tree. Building the runtime rebuilds and links the reference model DLL if necessary. 

### Build the debugger

You can build the optional Qt Debugger by installing Qt5 libraries for your build system and then:
```sh
cd emcu/debugger
mkdir build
cd build
cmake ..
```

### Build the toolchain

Toolchain is composed of the `emcu-asm` assembler and the `ec` compiler. To build the assembler:
```sh
cd emcu/asm
mkdir build
cd build
cmake ..
```

To build the compiler:
```sh
cd emcu/compiler
mkdir build
cd build
cmake ..
```

### Build & Run
For example:

```asm
.text: base 1000h
    lim sp ff00h // Avoid overlap stack pointer with bootloader
    lim l0 10
    lim l1 20
    sum l2 l0 l1
end:
    jmp end
```

```sh
emcu-asm.exe example.S -o example.eelf
emcu-run.exe example.eelf
```
The text section will be copied to address 0x1000, to avoid overlap with the [bootloader](./docs/FIRMWARE.md) reserved region. After executing the addition, L2 contains 30. The final loop deliberately keeps the CPU running; there is no HALT instruction. 

The same example can be written in eC:

```C
void main() {
    uint32_t a = 10;
    uint32_t b = 20;
    uint32_t c = a + b;

    while (1);
}
```


```sh
ecc.exe example.eC -o example.S --text-base=1000h
emcu-asm.exe example.S -o example.eelf
emcu-run.exe example.eelf
```

## Using the SDK

Instead of manually invoke the compiler and the assembler, the toolchain can be integrated in a Visual Studio Code environment. An example of SDK env setup is available at `rtl\ec-work`.
Make sure you have python3 installed.

Create a new folder, e.g. `ec-work`.

```sh
mkdir ec-work
cd ec-work
mkdir tools
```


Create a `ec.py` file (or copy it from `rtl\ec-work\tools`) inside the `tools` directory.

`ec.py`
```python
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
```

This script will be invoked to both compile and run inside the EMCU emulated runtime environment your sources.

Inside `ec-work` create a `.vscode` directory:
```sh
mkdir .vscode
cd .vscode
```

Create a `tasks.json` file and a `launch.json` file inside the `.vscode` directory.

`tasks.json:`
```json
{
    "version": "2.0.0",
    "tasks": [
        {
            "label": "eC - Build",
            "type": "process",
            "command": "python3",
            "args": [
                "${workspaceFolder}/tools/ec.py",
                "${file}"
            ],
            "group": {
                "kind": "build",
                "isDefault": true
            },
            "problemMatcher": []
        },
        {
            "label": "eC - Build custom",
            "type": "process",
            "command": "python3",
            "args": [
                "${workspaceFolder}/tools/ec.py",
                "${file}",
                "--text-base=${input:textBase}",
                "--data-base=${input:dataBase}",
                "--frame-base=${input:frameBase}"
            ],
            "group": "build",
            "problemMatcher": []
        }
    ],
    "inputs": [
        {
            "id": "textBase",
            "type": "promptString",
            "description": "Text base address",
            "default": "10000h"
        },
        {
            "id": "dataBase",
            "type": "promptString",
            "description": "Data base address",
            "default": "30000h"
        },
        {
            "id": "frameBase",
            "type": "promptString",
            "description": "Frame base address",
            "default": "40000h"
        }
    ]
}
```

`launch.json`
```json
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "eC - Run",
            "type": "node-terminal",
            "request": "launch",
            "cwd": "${workspaceFolder}",
            "command": "python3 tools/ec.py \"${file}\" \"${input:firmware}\" --run"
        }
    ],
    "inputs": [
        {
            "id": "firmware",
            "type": "promptString",
            "description": "Firmware EELF (absolute or relative path)",
            "default": "./rtl/test_binaries/firmware.eelf"
        }
    ]
}
```

The `Build` task uses the default values for base addresses of `.text`, `.data` and stack pointer. The `Build custom` task asks for their values to user.

| Section | Default |
|---|---|
| `.text` | `0x10000` |
| `.data` | `0x30000` |
| `stack` | `0x40000` |

Output products are generated in directory `ec-work/out`.

| Output Product | filename |
|---|---|
| `EMCU Executable file` | `<ec-source-name>.eelf` |
| `Assembly source` | `<ec-source-name>.S` |
| `Symbol file` | `<ec-source-name>.map` |

The `Run task` asks for the path of firmware, then starts `emcu-run out/<ec-source-name>.eelf -f /path/to/firmware`.

Open the `ec-work` folder inside VSCode and create a new file e.g. `factorial.eC`

![factorial.eC](./docs/images/factorial-example.png)

Press `Ctrl`+`Shift`+`P` and then input `Run Build Task`

![Run Build Task](./docs/images/run-compile-task.png)

Press `Enter` and wait for compilation to be executed.

![Build Done](./docs/images/compile-success.png)

Navigate the left-side menu or press `F5`

![Launch](./docs/images/launch.png)

Confirm the firmware path and then press `Enter`.

![Execution](./docs/images/C2413CC0-EBBD-4BCE-9471-5FD9494677BE.gif)

### Toolchain
If located outside the EMCU repository tree, `ec.py` expects the following global variables to be set
| Variable | Value |
|---|---|
| `EMCU_ASM` | `path/to/emcu/asm/binary` |
| `EMCU_ECC` | `path/to/emcu/ecc/binary` |
| `EMCU_RUNTIME` | `path/to/emcu/runtime/binary` |

### Note about firmware and bootloader development

There is no explicit prohibition to build a custom firmware, interrupt service routine and bootloader in eC. You can register an interrupt service routine both in asm and eC.

```asm
myIsr:
lim g31 0
ret
...
lln l0 IVT(21h)
sln l0 myIsr
```

```c
int myIsr()
{
    return 0;
}

void main()
{
    __register_isr(0x21, myIsr);
}
```

Consider the compiler not optimized, hence it is preferable to write system services directly in asm.

As concerns bootloader, By default, the `emcu-asm` rejects to compile programs starting under the address `0x1000`. You can write your own bootloader by passing the argument `--force-reserved` to `emcu-asm`.

```sh
emcu-asm.exe my-boot.S -o boot.eelf --force-reserved
```

The reference model permits to write text at address 0. `runtime` and `debugger` allows writing this region but they initializes with the default `bootloader.eelf` available in `rtl/test_binaries/bootloader.eelf` so it is your own responsibility to update the referenced bootloader.

The RTL implementation synthezies a .hex representation of the bootloader, which is generable by passing the argument `--text-only` to `emcu-asm.exe`
```sh
emcu-asm.exe my-boot.S -o boot --force-reserved --text-only
```

The generated .hex file must be located in `./rtl/test_binaries/bootloader.hex`, otherwise you need to update the `.rtl/emcu_mem_ctrl_ext.sv:emcu_ram` module with:

```verilog
initial begin
    $readmemh("path/to/your/custom/boot.hex", memory); 
end
```

## Project status

The v2 functional reference model, assembler, eC compiler,runtime and debugger are operational.
The SystemVerilog implementation has been successfully deployedand tested on the Terasic DE10-Lite FPGA development board.
Binary compatibility between the C++ reference model and the physical implementation has been demonstrated through the execution of common EELF binaries.
Hardware validation and architectural conformance testing are ongoing.
