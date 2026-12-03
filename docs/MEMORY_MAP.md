# Memory map — v2

All addresses are byte addresses. The address space is 32 bits, but only the following regions are mapped.

| Region | First address | Last address (inclusive) | Size |
|---|---|---|---:|
| RAM | 0x00000000 | 0x000FFFFF | 1 MiB |
| ROM | 0x00100000 | 0x0010FFFF | 64 KiB |
| VMEM | 0xF0000000 | 0xF002FFFF | 192 KiB |
| VMEM flags | 0xF0030000 | 0xF0030000 | 1 byte |

Total mapped storage: 1,310,721 bytes (1.25 MiB plus one byte). Unmapped addresses have no backing memory in the C++ model (`mem()` returns null). Programs must keep every access within a mapped region, including its entire width. Fault behavior is not fully specified. The model uses separate host allocations; initial contents are not guaranteed by the available `mem_init()` snapshot.

TEXT and DATA are loader concepts, not hardware regions. Stack and heap are software-managed; there is no hardware heap allocator. ROM is designated for firmware, although the reference memory implementation does not enforce write protection. No hardware programming mechanism is specified yet.

## Stack

FP is the base; SP is a byte offset. The stack grows toward higher addresses in four-byte units. Initialize FP before using the stack, e.g. `lim fp 80000h`. The program must reserve non-overlapping space for its stack, code and data.

## Video memory

256 × 256 pixels, three bytes per pixel, tightly packed, row-major. The stride is 768 bytes (`0x300`).

```text
pixel_address(x,y) = 0xF0000000 + y * 768 + x * 3
```

Coordinates range from 0 to 255. The framebuffer is 24-bit RGB color storage. Byte/channel ordering should be kept consistent with the chosen renderer; the latest print example labels its stores B, G, R, but a definitive runtime-wide channel ordering has not been verified from the current renderer source.

| Flag bit | Mask | Name |
|---:|---:|---|
| 0 | 0x01 | DIRTY |
| 1 | 0x02 | VSYNC |
| 2 | 0x04 | ENABLE |

SYS 1 sets VSYNC in the current core. Exact flag clearing, display refresh and ENABLE/DIRTY behavior are renderer-specific or pending a formal hardware contract. No physical video timing is implied by the framebuffer layout.
