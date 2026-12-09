# EMCU Modular Computing Unit (EMCU)

EMCU is an educational 32-bit processor architecture, developed from a functional C++ reference model towards a physical FPGA implementation. The objective is to execute the same machine-code binaries on both implementations.

## Repository structure

| Directory | Component | Repository |
|---|---|---|
| `core/` | CPU and memory reference model (C++ DLL) | [emcu_core](https://github.com/alexfoglia1/emcu_core) |
| `asm/` | Assembly-to-EELF translator | [emcu_asm](https://github.com/alexfoglia1/emcu_asm) |
| `runtime/` | Standalone OpenGL runtime | [emcu_run](https://github.com/alexfoglia1/emcu_run) |
| `debugger/` | Qt graphical emulator and debugger | [emcu_debugger](https://github.com/alexfoglia1/emcu_debugger) |

## Getting started

```sh
git clone --recurse-submodules https://github.com/alexfoglia1/emcu.git
cd emcu
```

For an existing checkout, run `git submodule update --init --recursive` to restore the pinned component revisions. Follow each component's build configuration. The reference environment is Windows, C++17, MSVC and Qt 5 (debugger and assembler); the runtime uses OpenGL. No unified build procedure is specified here.

```sh
emcu-asm.exe example.S -o example.eelf
emcu-run.exe example.eelf
```

## Example

```asm
.text: base 0
    lim l0 10
    lim l1 20
    sum l2 l0 l1
end:
    jmp end
```

After executing the addition, L2 contains 30. The final loop deliberately keeps the CPU running; there is no HALT instruction.

## Documentation

- [Instruction set architecture](docs/ISA.md)
- [Memory map and video](docs/MEMORY_MAP.md)
- [Executable format](docs/EELF.md)
- [Assembly language and calling conventions](docs/ASSEMBLY.md)
- [System services and firmware](docs/FIRMWARE.md)
- [RTL implementation goals](docs/RTL.md)
- [RTL Datapath](docs/RTL_DATAPATH.md)

## Project status

The v2 functional model, assembler, runtime and debugger are operational. Example applications include prime-number generation, Pong, Breakout, Snake and Tetris. The physical implementation is a separate development phase, targeting the Terasic DE10-Lite (MAX 10 FPGA). Hardware timing, memory controllers and peripheral interfaces are not yet specified or validated.

These documents describe the v2 reference architecture from the available source snapshot and author-defined conventions. They are not a claim of hardware conformance or a verification of the current remote Git revisions.
