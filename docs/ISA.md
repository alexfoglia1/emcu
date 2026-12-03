# Instruction set architecture — v2

## Architectural state

The CPU has a byte-addressed 32-bit address space, 32 local registers L0–L31, 32 global registers G0–G31, and five 32-bit special registers.

| Register | Meaning |
|---|---|
| PC | Address of current instruction |
| RA | Return address |
| FP | Stack base address |
| SP | Byte offset from FP |
| ERROR | Error code |

Both general-purpose banks are writable, including register zero. The banks do not imply automatic register preservation or register-window switching. `cpu_init()` initializes all registers to zero. Instruction `RST` only resets PC in the current model.

## Encoding

Every instruction is exactly 13 bytes (104 bits), with no padding. Multi-byte fields use little-endian order in the reference binary format.

| Offset | Size | Field |
|---:|---:|---|
| 0 | 1 | Opcode |
| 1 | 4 | OP1 |
| 5 | 4 | OP2 |
| 9 | 4 | OP3 |

Register operands encode the register index in bits 4:0, bank in bit 5 (0 local, 1 global), RA selector in bit 6 and FP selector in bit 7. Bits 31:8 are reserved and should be zero. Canonical encodings: L0 = `0x00`, L31 = `0x1F`, G0 = `0x20`, G31 = `0x3F`, RA = `0x40`, FP = `0x80`. RA is supported by PSH/POP; FP by LIM. Other special-register combinations are not defined for portable programs. Unused operands should be zero.

## Instruction reference

`d`, `a`, `b`, `p`, `s` denote general-purpose registers; `i` is a 32-bit immediate; `t` is an absolute byte address; `M8/16/32` denotes memory access of the corresponding width. All ordinary instructions advance PC by 13 unless otherwise specified.

| Hex | Syntax | Operation |
|---|---|---|
| 00 | `err` | Report zero instruction on decode; no PC advance |
| 01 | `nop` | No operation |
| 02 | `sum d a b` | d = a + b |
| 03 | `sub d a b` | d = a − b |
| 04 | `mul d a b` | d = a × b |
| 05 | `div d a b` | Signed integer quotient |
| 06 | `mov d a` | Copy register |
| 07 | `jmp t` | PC = t |
| 08 | `jlt t a b` | Jump if unsigned a < b |
| 09 | `jeq t a b` | Jump if a == b |
| 0A | `jne t a b` | Jump if a != b |
| 0B | `jgt t a b` | Jump if unsigned a > b |
| 0C | `jal t` | RA = PC + 13; PC = t |
| 0D | `nor d a b` | d = NOT(a OR b) |
| 0E | `orr d a b` | d = a OR b |
| 0F | `and d a b` | d = a AND b |
| 10 | `not d a` | d = NOT(a) |
| 11 | `xor d a b` | d = a XOR b |
| 12 | `nnd d a b` | d = NOT(a AND b) |
| 13 | `lim d i` | Load immediate; FP also supported as destination |
| 14 | `sby p s` | M8[p] = low 8 bits of s |
| 15 | `lby d p` | d = zero-extended M8[p] |
| 16 | `swd p s` | M16[p] = low 16 bits of s |
| 17 | `lwd d p` | d = zero-extended M16[p] |
| 18 | `sln p s` | M32[p] = s |
| 19 | `lln d p` | d = M32[p] |
| 1A | `sys i` | Invoke system service; return in G31 |
| 1B | `int i` | Placeholder: advance PC |
| 1C | `ret` | PC = RA |
| 1D | `tst` | Placeholder: advance PC |
| 1E | `rst` | PC = 0 |
| 1F | `psh s` | M32[FP+SP] = s; SP += 4 (RA also supported) |
| 20 | `pop d` | SP -= 4; d = M32[FP+SP] (RA also supported) |

Conditional branches use OP1 for target and OP2/OP3 for register operands. Unary register operations and memory operations use OP1/OP2. Immediate loads use OP1 for destination and OP2 for value. SYS, INT, JMP and JAL use OP1. PSH and POP use OP1. No-operand instructions ignore all operand fields.

Arithmetic interprets operands as signed two's-complement 32-bit integers. Overflow and underflow are reported against INT32_MAX and INT32_MIN; the low 32 bits of the mathematical result are stored. Division truncates toward zero. Division by zero sets ERROR, leaves the destination unchanged and advances PC. Branch ordering is unsigned, unlike arithmetic.

## Errors

| Value | Identifier |
|---|---|
| 0x000 | NO_ERROR |
| 0x001 | ERR_ZERO_INSTR |
| 0x002 | ERR_ILLG_INSTR |
| 0x004 | ERR_MLFM_INSTR |
| 0x008 | ERR_UNVALID_PTR |
| 0x010 | ERR_PC_OOB |
| 0x020 | ERR_RF_OOB |
| 0x040 | ERR_ZERO_DIV |
| 0x080 | ERR_OVERFLOW |
| 0x100 | ERR_UNDERFLOW |

ERROR is assigned, not accumulated, and ordinary successful instructions do not automatically clear it. The snapshot decoder checks reserved register bits and POP underflow; arithmetic checks are performed during execution. Not every declared error has a corresponding implemented check. Trap handling, invalid memory accesses, invalid syscall IDs and hardware interrupt behavior are not defined as portable execution semantics. The host controls fetch/decode/execute scheduling and error policy.

## Encoding examples

```text
nop                    01 00 00 00 00 00 00 00 00 00 00 00 00
lim l0 12345678h       13 00 00 00 00 78 56 34 12 00 00 00 00
sum g2 l0 g1           02 22 00 00 00 00 00 00 00 21 00 00 00
lim fp 80000h          13 80 00 00 00 00 00 08 00 00 00 00 00
psh ra                 1F 40 00 00 00 00 00 00 00 00 00 00 00
```

There is no specified cycle count, pipeline, cache, floating-point unit or HALT instruction. The functional model defines instruction-level behavior, not hardware timing.
