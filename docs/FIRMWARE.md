# System services and firmware — v2

## Current syscall ABI

`sys n` selects a system service by immediate ID. The core translates the guest address in G0 into a host pointer and calls a host implementation. Each service writes its 32-bit result to G31.

| ID | Name | G0 argument | G31 result |
|---:|---|---|---|
| 0 | PRINT | Pointer to NUL-terminated string | 0 |
| 1 | VSYNC | Unused | 0 |
| 2 | KEYPR | Pointer to 32-bit key code | 1 pressed, 0 otherwise |
| 3 | TICKS | Unused | Tick count in milliseconds |
| 4 | SLEEP | Pointer to 32-bit millisecond duration | Host sleep return value |

Current Windows key codes include Space 0x20, Left 0x25, Up 0x26, Right 0x27, Down 0x28, A 0x41, W 0x57 and S 0x53. KEYPR tests one key, not a controller bitmask. Tick origin, wraparound policy and sleep precision are not standardized for hardware.

## Firmware image

The initial firmware consists of a 5 × 5 bitmap font loaded into ROM at 0x00100000. It contains 95 glyphs for printable ASCII 32–126, one byte per pixel, row-major (2,375 bytes). A glyph pixel is addressed by:

```text
0x00100000 + (ascii - 32) * 25 + y * 5 + x
```

Bit zero indicates whether a pixel is drawn. PRINT currently remains host C++ code; font storage is in guest memory. A future assembly implementation is planned, not implemented in the reference snapshot.

The latest author-shown debugger constructor reads an embedded Qt resource and passes a populated host EELF descriptor to `EasyMCU_init()`. The intended core boundary is independent of files and Qt. The final committed API and ownership/lifetime rules were not inspected, so this is not an authoritative host API specification.

A future RTL implementation may realize system services with ROM code or peripherals, but must preserve the observable ABI for binaries that depend on it. The syscall vector mechanism and input device protocol are not yet finalized.
