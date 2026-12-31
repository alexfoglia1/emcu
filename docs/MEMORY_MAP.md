# EMCU memory map and video

[← Back to documentation](../README.md#documentation)

The DE10-Lite SoC exposes a 32-bit byte address space. The CPU transfers one byte at a time over its 8-bit data bus. Multi-byte values are **little-endian**. For example, storing `0x12345678` at address A writes `78 56 34 12` in order of increasing address.

All ranges below include both endpoints. Keep every byte of an access inside the intended region. A multi-byte access to I/O can trigger several independent operations.

## Address map

| Region | First address | Last address | Mapped size |
|---|---|---|---:|
| On-chip RAM (M9K) | `0x00000000` | `0x0000FFFF` | 64 KiB |
| External SDRAM | `0x00010000` | `0x0400FFFF` | 64 MiB |
| Indexed framebuffer (M9K) | `0xF0040000` | `0xF0052BFF` | 75 KiB |
| RGB444 palette (M9K) | `0xF0060000` | `0xF00601FF` | 512 B |

The two RAM regions form a contiguous address range. The bootloader occupies part of on-chip RAM. Peripheral registers are sparse and listed below. Treat all other addresses as unmapped.

### Reference Model vs RTL
The reference model DLL provides software API to R/W the MMIO memory regions.

```c++
typedef enum
{
	// Standard pad
	PAD_SELECT = 1 << 0,
	PAD_L3 = 1 << 1,
	PAD_R3 = 1 << 2,
	PAD_START = 1 << 3,
	PAD_UP = 1 << 4,
	PAD_RIGHT = 1 << 5,
	PAD_DOWN = 1 << 6,
	PAD_LEFT = 1 << 7,
	PAD_L2 = 1 << 8,
	PAD_R2 = 1 << 9,
	PAD_L1 = 1 << 10,
	PAD_R1 = 1 << 11,
	PAD_TRIANGLE = 1 << 12,
	PAD_CIRCLE = 1 << 13,
	PAD_CROSS = 1 << 14,
	PAD_SQUARE = 1 << 15,
} psx_pad_buttons;

typedef enum : uint8_t
{
	EMEM_READ = 0x00,
	EMEM_WRITE = 0x01
} emem_access_type_t;

typedef uint16_t psx_pad_buttons_t;

void				EMCU_ReceiveSerialByte(uint8_t byte_rx); // Used to transmit a byte from emulator to EMCU
uint8_t				EMCU_TransmitSerialByte(bool* readDone); // Used to receive a byte from EMCU
uint8_t				EMCU_UartRxAvailable(); // Check if EMCU has pending bytes from the emulator
uint8_t				EMCU_UartTxAvailable(); // Check if EMCU has pending bytes to the emulator
void				EMCU_SetPadButtonsState(psx_pad_buttons_t buttons_state); // Sets the value of PSPAD buttons state that EMCU will read
psx_pad_buttons_t	EMCU_GetPadButtonsState(); // Get current PSPAD buttons state
bool				EMCU_IsVBlank(); // Check if EMCU reads a VBLANK high
void				EMCU_SetVBlank(bool vblank); // Set the value of VBLANK that EMCU will read
uint16_t			EMCU_CurrentTone(); // Get current tone written by EMCU
void				EMCU_Play(uint16_t tone); // Play a tone using miniaudio
int					EMCU_Program(const char* eelf_path); // Program memory with the eelf at eelf_path
void*               mem(uint32_t address, emem_access_type_t access_type); // Translate a pointer from EMCU space to user space on the host. Used to R/W
```

It is responsibility of the emulator to interact correclty with those regions. As example, the `runtime` emulator and RTL implementation are hereby compared.

| Peripheral | Hardware Implementation | Runtime Emulation |
|---|---|---|
| PSPAD | Sony PlayStation controller interface | DualShock controller input through [GLFW](https://www.glfw.org/) |
| TICKS | 32-bit hardware microsecond counter | Host monotonic clock using `std::chrono::steady_clock` |
| TONE | DDS-based square wave generator | Software audio synthesis using [miniaudio](https://github.com/mackron/miniaudio) by [David Reid (mackron)](https://github.com/mackron) |
| VGA | VGA controller with RGB444 output | OpenGL rendering through a GLFW window |
| VBLANK | VGA controller | EMCU_SetVBlank(1) always, EMCU_SetVBlank(0) while drawing |

### Low memory and stack

| Purpose | First address | Last address | Use |
|---|---|---|---|
| Bootloader | `0x00000000` | `0x00000B52` | Reset entry at zero. The RTL rejects writes to this range. |
| Interrupt vector table (IVT) | `0x00000BA0` | `0x00000F9F` | 256 writable 32-bit handler addresses |
| Bootloader receive buffer | `0x00000FA0` | `0x00000FAF` | 16 bytes of loader scratch space |

Reserve the first 4 KiB for the boot environment. The [resident firmware](FIRMWARE.md) starts at `0x00001000`. An application using its handlers must leave the firmware image intact. TEXT and DATA placement comes from the EELF image. Neither section has a dedicated hardware memory bank.

The stack grows toward higher addresses in four-byte slots. The CPU combines FP with a byte offset to form the stack address. Reserve space for the maximum stack depth, including saved registers and service arguments. Keep the stack clear of code, data and the IVT.

## Video memory

### Framebuffer

Each pixel holds one unsigned palette index. Rows run left to right with a stride of 320 bytes and no padding. The top-left pixel is (0, 0). The bottom-right pixel is (319, 239).

```text
pixel_address(x, y) = 0xF0040000 + 320 * y + x
```

The VGA controller reads the framebuffer through a second memory port. It uses each index to fetch an RGB444 color from the palette. Changing one palette entry therefore affects every pixel using that index. Writes during active display can become visible within the current frame.

### Palette

Each of the 256 entries occupies **two bytes**. The low 12 bits encode `0x0RGB`, with four bits per channel.

| Address for index i | Bits 7–4 | Bits 3–0 |
|---|---|---|
| `0xF0060000 + 2*i` | Green | Blue |
| `0xF0060001 + 2*i` | Zero on read, ignored on write | Red |

For example, write `0x0F80` to entry 1 by storing `0x80` at `0xF0060002` and `0x0F` at `0xF0060003`. A framebuffer byte of `0x01` then selects that color.

## Memory-mapped I/O

Each table row describes one byte. A dash marks an unsupported operation.

| Address | Register | Read | Write |
|---|---|---|---|
| `0xF6000000` | UART_IO | Receive one byte | Transmit one byte |
| `0xF6000001` | UART_RXLEN | RX FIFO occupancy | — |
| `0xF6000002` | UART_TXLEN | TX FIFO occupancy | — |
| `0xF7000000` | TICKS | Capture counter and read bits 7–0 | — |
| `0xF7000001` | TICKS | Snapshot bits 15–8 | — |
| `0xF7000002` | TICKS | Snapshot bits 23–16 | — |
| `0xF7000003` | TICKS | Snapshot bits 31–24 | — |
| `0xF8000000` | PSPAD | Button mask bits 7–0 | — |
| `0xF8000001` | PSPAD | Button mask bits 15–8 | — |
| `0xF9000000` | VBLANK | Vertical blanking status in bit 0 | — |
| `0xFA000000` | TONE | — | Buffer phase increment bits 7–0 |
| `0xFA000001` | TONE | — | Write bits 15–8 and apply both bytes |

### Access order and timing

- **UART** — Check UART_RXLEN before reading UART_IO. Use byte accesses so that adjacent FIFO counters remain separate.
- **TICKS** — Read the low byte first to latch a 32-bit microsecond count. A single `LLN` at the base address reads the complete snapshot. The counter wraps every 4,294.967296 seconds (about 71 min 35 s). Compute elapsed time with unsigned subtraction modulo 2³².
- **PSPAD** — A disconnected controller reads as zero. A zero mask alone cannot establish that a controller is connected.
- **VBLANK** — Read bit 0 for the current level. To wait for the next rising edge, wait for zero and then one, or call `INT 7`. This register is separate from the VGA VSYNC output.
- **TONE** — Use `SWD` at the base address or write the low byte before the high byte. The 16-bit value is the increment of a 32-bit phase accumulator. At a 50 MHz clock, the output frequency is `50,000,000 × increment / 2^32` Hz. An increment of 37,796 produces approximately 440 Hz. Zero stops phase advancement.
