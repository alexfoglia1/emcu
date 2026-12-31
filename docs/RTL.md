# EMCU RTL implementation

[← Back to documentation](../README.md#documentation)

The EMCU SoC runs on the Terasic DE10-Lite (Altera MAX 10). The design uses SystemVerilog, a 50 MHz system clock and Quartus Prime Lite. The C++ model provides the instruction-level reference. Both targets consume code assembled for the same ISA.

## Hardware overview

```mermaid
flowchart TD
    CPU["EMCU CPU"] <-->|8-bit data| MEM["External memory controller"]
    MEM <--> RAM["M9K RAM · 64 KiB"]
    MEM <--> SDR["SDRAM controller · 64 MiB"]
    MEM <--> FB["Indexed framebuffer"]
    MEM <--> PAL["RGB444 palette"]
    MEM <--> IO["Memory-mapped I/O"]
    FB -->|Pixel index| PAL
    PAL -->|RGB444| VGA["VGA controller"]
    VGA -->|VBLANK| IO
```

The top-level module `emcu_soc` connects the processor to `emcu_mem_ctrl_ext`, the video pipeline and the peripheral controllers. The [memory map](MEMORY_MAP.md) lists the exact byte ranges and register side effects.

### Schematics

- [Sheet 1 — SoC](../rtl/schematics/sheet_1_soc.pdf)
- [Sheet 2 — External memory controller](../rtl/schematics/sheet_2_ext_mem_ctrl.pdf)
- [Sheet 3 — CPU](../rtl/schematics/sheet_3_cpu.pdf)

## CPU execution

The core executes one instruction at a time. The controller waits for each functional unit to complete before advancing. Instruction latency depends on the operation, target memory and peripheral readiness.

| Module | Responsibility |
|---|---|
| `emcu_pc` | Reset to zero, advance by 13 bytes or load a target |
| `emcu_rf` | Two read ports, one write port, 64 general-purpose registers and dedicated RA, FP and stack state |
| `emcu_instr_dec` | Split the 104-bit instruction into an opcode and three 32-bit operands |
| `emcu_alu` | Signed arithmetic, iterative division, bitwise operations, shifts and branch comparisons |
| `emcu_cpu_control` | Sequence fetch, decode, execution, write-back, debug stops and faults |
| `emcu_memory` | Serialize fetches and scalar transfers over the byte interface |
| `emcu_memcpy_unit` | Execute MCP and MST while owning the memory interface |

1. **Fetch.** The memory unit reads 13 consecutive bytes starting at PC. The controller latches the completed instruction before decode.
2. **Decode.** The controller checks for a debug stop and validates the register selectors or interrupt number required by the opcode.
3. **Execute.** Arithmetic and comparisons wait for the ALU. Block operations obtain three operands over multiple register reads, then take ownership of the bus.
4. **Complete.** Normal write-back selects the next PC and updates registers. Loads, stores, stack operations and INT wait for memory completion. A completed block transfer advances PC directly from execution.

INT reads a four-byte target from the IVT. After a successful read the controller writes PC + 13 to RA and loads PC from the vector. The [firmware](FIRMWARE.md) defines each service and installs the handlers.

## Memory interface

| Signal | Direction relative to CPU | Meaning |
|---|---|---|
| `mem_req` | Out | Request one byte transaction |
| `mem_write` | Out | High for write, low for read |
| `mem_addr[31:0]` | Out | Byte address |
| `mem_wdata[7:0]` | Out | Write data |
| `mem_rdata[7:0]` | In | Returned byte |
| `mem_ready` | In | Transaction completion |
| `mem_error` | In | Failed access |

Instruction fetches and scalar data transfers share this interface. The memory unit assembles bytes in little-endian order. MCP reads and writes one byte at a time. MST issues writes using the low byte of its third operand. The CPU waits for block completion, so software cannot execute another instruction during the transfer.

### RAM and SDRAM

The on-chip RAM contains the bootloader, IVT and low memory. The RAM initialization path in the RTL is `test_binaries/bootloader.hex`, relative to the build or simulation working directory. The controller rejects writes to the bootloader range.

The external SDRAM uses a 16-bit data bus. Subtracting `0x00010000` from the CPU byte address gives the SDRAM offset. Bit 0 selects the byte lane. Bits 25–1 form the word address.

| SDRAM word address | Selection |
|---|---|
| 24–23 | Bank |
| 22–10 | Row |
| 9–0 | Column |

The custom `emcu_sdram_ctrl` handles power-up, precharge, initialization refreshes, mode register setup, periodic refresh and reads and writes. The 50 MHz configuration uses burst length 1 and CAS latency 2. Refresh and row activation contribute to variable access latency.

### Video and peripherals

The CPU and VGA controller use separate ports on the framebuffer and palette. The display path reads an 8-bit index for each logical pixel, then looks up a 12-bit RGB444 color. The VGA controller supplies the framebuffer address and exposes vertical blanking through MMIO. Concurrent access does not guarantee a tear-free frame.

The application UART carries bootloader traffic and program I/O. Other MMIO registers expose the microsecond counter, PlayStation controller state and audio phase increment. The debugger uses a separate UART.

## Bring-up and debugging

After reset, check for `EMCU BOOTLOADER` on the application UART. Load the resident firmware before an application that uses its vectors. The firmware runs POST and returns to the loader. Load the application without resetting the machine between images.

| Debug request | Action |
|---|---|
| `h` | Request a halt |
| `s` | Single-step from HALT |
| `c` | Continue from HALT |
| `p` | Read a CPU state dump |
| `b` followed by eight hexadecimal digits | Set the breakpoint address |
| `r` | Request reset |

The [debugger](https://github.com/alexfoglia1/emcu_debugger) clients interacts with the hardware debugger on its UART interface, and decodes a 45-byte **big-endian** dump using the following structure:

```c++
#pragma pack(push, 1)
typedef struct
{
	uint32_t program_counter;
	uint8_t  opcode;
	uint32_t op1;
	uint32_t op2;
	uint32_t op3;
	uint32_t regerr;
	uint32_t rf_read_data_1;
	uint32_t rf_read_data_2;
	uint16_t rf_read_addr_1;
	uint16_t rf_read_addr_2;
	uint32_t ra;
	uint32_t sp;
	uint32_t fp;
} emcu_debug_packet_t;
```

 It contains PC, opcode, three operands, REGERR, two register read values, two read selectors, RA, SP and FP. Match the client to the FPGA build. The debug transport byte order is independent of little-endian instruction and data memory.

A debug halt allows stepping and continuation. A controller FAULT requires reset. Inspect REGERR and PC before resetting. The [ISA error table](ISA.md#rtl-error-handling) distinguishes controller faults from recoverable arithmetic errors.

## Portability and validation

The ZCU106 port has demonstrated bootloader execution, UART communication and remote debugging through the Zynq processing system. The memory and peripheral descriptions above refer to the DE10-Lite configuration.

For a reproducible compatibility check, load the same EELF image with matching firmware and initial data on both targets. Compare PC, register writes, REGERR and memory changes at equivalent instruction boundaries. Exercise calls, IVT dispatch, byte lanes, block transfers and framebuffer output. Supply equivalent input events and account for timer and display timing when comparing I/O. Successful sample programs establish compatibility for the paths they exercise.
