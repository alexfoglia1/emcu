# Physical implementation — development goals

The reference C++ implementation defines functional behavior. The RTL implementation is a separate implementation of the same architecture, not a mechanical translation of C++ statements into Verilog.

## Target

Terasic DE10-Lite, Altera MAX 10, Quartus Prime Lite. The board has external SDRAM and VGA output. The selected physical mapping of RAM, ROM and framebuffer, bus protocol and clock frequency remain design decisions.

## Suggested development sequence (non-normative)

1. Simulate small RTL modules and self-checking testbenches.
2. Implement register file, ALU, PC and instruction fetch/decode/control.
3. Run a small binary assembled by emcu_asm using simulated memory.
4. Compare architectural state against the C++ reference at instruction retirement.
5. Integrate board memory and programming interface.
6. Add display, system services and input peripherals.
7. Validate existing binaries on the physical machine.

The 13-byte instruction format is independent of memory bus width; fetching an instruction may require multiple transfers. Likewise, arithmetic and memory operations need not complete in one clock cycle. Division implementation, alignment, memory latency, clock domains and arbitration are open microarchitectural choices.

The VGA output can reduce RGB888 to RGB444 at the display boundary without changing guest framebuffer storage. No change to the ISA is implied by the physical video interface.

## Compatibility objective

For defined operations and equivalent external inputs, the same EELF image should produce equivalent architectural state and observable effects on both implementations. Compare registers, PC, errors, memory writes and system-call results. Hardware cycle counts need not match host execution time. Invalid operations and currently unspecified peripheral behavior require a separate contract before conformance testing.

A high-level language compiler is a possible independent future project targeting the existing assembly language.
