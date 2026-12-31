# EMCU bootloader and resident firmware

[← Back to documentation](../README.md#documentation)

EMCU applications call assembly routines through the CPU's `INT` instruction. The resident firmware installs the handlers in RAM. The same application can also access the [memory-mapped peripherals](MEMORY_MAP.md#memory-mapped-io) directly.

## Boot and image placement

1. On reset, the CPU starts at `0x00000000`. The FPGA build initializes on-chip RAM from `test_binaries/bootloader.hex`.
2. The UART bootloader receives an EELF image, loads its sections and jumps to its TEXT base. To use the services below, load and run the firmware in `test_binaries/firmware.eelf` first.
3. The firmware installs vectors 0–11, initializes the palette, waits for vertical blanking and clears the framebuffer. Its power-on self-test (POST) checks selected memory locations and samples the controller register. It reports results over UART and on screen, then jumps back to address zero.
4. Load the application without resetting the SoC or overwriting the resident image. The bootloader transfers control to the application's TEXT base.

| Firmware resource | Address | Purpose |
|---|---|---|
| IVT | `0x00000BA0` | Shared table of handler addresses |
| TEXT | `0x00001000` | Firmware entry point and resident handlers |
| DATA | `0x00003000` | Font, initial palette and POST strings |
| Initial FP | `0x00005000` | Firmware stack base |

**Check section placement before loading an application.** The firmware itself uses `0x00001000`. Loading application code there can leave valid-looking vectors pointing into unrelated instructions. Check the actual TEXT and DATA sizes in the [EELF image](EELF.md) and allocate a separate stack.

Run POST before loading application data. The memory checks write test patterns at `0x0000F000`, at the base of each 16 MiB SDRAM bank and at `0x0400FFFC`. The controller check tests whether the high byte of PSPAD reads zero. A disconnected pad also passes that check.

## Interrupt dispatch

The CPU uses the low eight bits of the `INT` operand to select one of 256 entries. Each entry holds a little-endian 32-bit code address.

```text
vector_address = 0x00000BA0 + 4 * (n & 0xFF)
handler_address = load32(vector_address)
```

For example, `INT 3` reads the address stored at `0x00000BAC`. The CPU saves the address of the next instruction in RA and jumps to the handler. The handler returns with `RET`. Save a live RA before calling a service from a subroutine. Only call vectors with installed handlers.

## Calling convention

The service table lists arguments in **push order**, from left to right. Each argument occupies one 32-bit stack slot, including byte values and coordinates. Pointers are EMCU byte addresses. The handler pops its arguments in reverse order and restores the corresponding free-slot count. Do not pop the arguments again after the call.

| Register | Convention |
|---|---|
| G26 | Sign mask `0x80000000`, used by the palette handler |
| G27 | Constant zero |
| G28 | Constant one |
| G29 | Number of free stack slots. The caller subtracts the number of pushed arguments before `INT`. |
| G31 | Return value only where specified below |
| RA | Overwritten by `INT` |

Assembly callers must initialize the stack and ABI registers before using these routines. The firmware starts with 1,024 free slots (`0x400`). Set G29 to match the space reserved by your own program. Treat local registers as scratch across service calls.

## Service reference

A dash in the result column means the service provides no defined return value. The names identify firmware routines. The instruction takes a numeric vector ID.

| INT | Handler | Arguments in push order | Effect | G31 |
|---:|---|---|---|---|
| 0 | `fwPrint` | `s` | Send a NUL-terminated string over UART, excluding the terminator | — |
| 1 | `fwGet` | None | Poll UART_RXLEN until data is available, then read one byte | Received byte |
| 2 | `fwPut` | `c` | Send the low byte of c over UART | — |
| 3 | `fwTicks` | None | Read a 32-bit counter snapshot | Microseconds since counter reset, modulo 2³² |
| 4 | `fwPalette` | `palette, n` | Copy up to 256 RGB444 entries starting at palette index zero | — |
| 5 | `fwCopy` | `img, x, y, w, h` | Copy indexed pixels into the framebuffer | Pixels copied |
| 6 | `fwFill` | `color, x, y, w, h` | Fill a rectangle with the low byte of color | Pixels filled |
| 7 | `fwVBlank` | None | Wait for VBLANK to go low and then high | — |
| 8 | `fwSleep` | `us` | Busy-wait for an unsigned duration in microseconds | — |
| 9 | `fwVPrint` | `s, font, x, y` | Draw a NUL-terminated string using an indexed 8×8 font | — |
| 10 | `fwMemcpy` | `size, dst, src` | Copies `size` bytes of memory from `src` to `dst` | — |
| 11 | `fwMemset` | `size, dst, val` | Sets `size` bytes of memory starting from `src` to value `val` | — |

### Graphics and text

- **INT 4** reads two bytes per entry. A signed count of zero or less leaves the palette unchanged. Counts above 256 are clamped to 256.
- **INT 5 and 6** use the low 16 bits of x, y, w and h as unsigned values. The handlers clip at the right and bottom edges. Empty or fully off-screen rectangles return zero. For INT 5, each source row starts w bytes after the previous row even when clipping reduces the visible width.
- **INT 9** uses 95 consecutive glyphs for printable ASCII 32–126. Each glyph contains 64 row-major palette indices, one per pixel. A complete font occupies 6,080 bytes. The handler copies every pixel, including index zero. CR returns to the initial x coordinate. LF also advances y by eight pixels. Text wraps to the initial x at the right edge and stops at the bottom. Other unsupported characters are skipped.

For a printable character and local pixel coordinates u and v in the range 0–7, the font byte address is

```text
font + (ascii - 32) * 64 + v * 8 + u
```

### Example using the resident services

This fragment assumes an initialized stack, the ABI constants above and no live return address in RA. It waits for the next vertical blanking edge and fills a 16×8 rectangle at (10, 20) with palette index 3.

```asm
int 07h
lim l0 3
lim l1 10
lim l2 20
lim l3 16
lim l4 8
lim l5 5
psh l0
psh l1
psh l2
psh l3
psh l4
sub g29 g29 l5
int 06h
```

G31 now holds 128. Waiting for the edge synchronizes the start of the operation. It does not guarantee that the entire draw finishes during blanking.
