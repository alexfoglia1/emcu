# EMCU instruction set architecture

[← Back to documentation](../README.md#documentation)

EMCU is a 32-bit, byte-addressed, little-endian architecture. Each instruction occupies **13 bytes**. Sequential execution advances the program counter by 13, regardless of the number of operands or clock cycles.

## Architectural state

| Register | Operand encoding | Role |
|---|---|---|
| L0–L31 | `0x00`–`0x1F` | Local general-purpose registers |
| G0–G31 | `0x20`–`0x3F` | Global general-purpose registers |
| RA | `0x40` | Return address for JAL and INT. Accessible through PSH and POP. |
| FP | `0x80` | Stack base, writable with LIM |
| SP | `0x100` | Internal stack selector. Stack operations update the byte offset in steps of four. |
| PC | Implicit | Address of the current instruction |
| REGERR | Debug state | Nine sticky error flags in the RTL |

Both general-purpose banks contain writable 32-bit registers, including L0 and G0. Calls do not switch register banks or save registers automatically. The internal stack address is FP plus the stack offset. The debugger can expose the offset separately.

## Encoding

| Byte offset | Bits in the instruction register | Field | Size |
|---:|---|---|---:|
| 0 | 7–0 | Opcode | 1 byte |
| 1 | 39–8 | OP1 | 4 bytes |
| 5 | 71–40 | OP2 | 4 bytes |
| 9 | 103–72 | OP3 | 4 bytes |

Encode each operand independently, least significant byte first. For general-purpose registers, bits 4–0 select the index and bit 5 selects the bank. Use the exact special selectors above only where permitted. Zero unused fields. Immediate values and absolute targets occupy the full operand field, except for the vector number of INT.

## Instruction reference

Operands appear in OP1, OP2, OP3 order. Lowercase letters denote registers except for `i` (immediate), `t` (absolute byte address) and `v` (vector number). M8, M16 and M32 denote memory accesses in bits. The table includes legacy names so a disassembly can be read even when the RTL rejects the opcode.

| Hex | Syntax or name | Effect |
|---|---|---|
| 00 | `ERR` | Zero opcode. Enters FAULT. |
| 01 | `nop` | Advance to the next instruction |
| 02 | `sum d a b` | d = a + b |
| 03 | `sub d a b` | d = a − b |
| 04 | `mul d a b` | d = a × b |
| 05 | `div d a b` | Signed integer quotient a / b, truncated toward zero |
| 06 | `mov d a` | d = a |
| 07 | `jmp t` | PC = t |
| 08 | `jlt t a b` | Jump if unsigned a < b |
| 09 | `jeq t a b` | Jump if a = b |
| 0A | `jne t a b` | Jump if a ≠ b |
| 0B | `jgt t a b` | Jump if unsigned a > b |
| 0C | `jal t` | Save PC + 13 in RA and jump to t |
| 0D | `nor d a b` | d = NOT (a OR b) |
| 0E | `orr d a b` | d = a OR b |
| 0F | `and d a b` | d = a AND b |
| 10 | `not d a` | d = bitwise NOT a |
| 11 | `xor d a b` | d = a XOR b |
| 12 | `nnd d a b` | d = NOT (a AND b) |
| 13 | `lim d i` | d = i. FP is also a valid destination. |
| 14 | `sby p s` | M8[p] = low byte of s |
| 15 | `lby d p` | d = zero-extended M8[p] |
| 16 | `swd p s` | M16[p] = low 16 bits of s |
| 17 | `lwd d p` | d = zero-extended M16[p] |
| 18 | `sln p s` | M32[p] = s |
| 19 | `lln d p` | d = M32[p] |
| 1A | `SYS` | Legacy service opcode. Unsupported in RTL. |
| 1B | `int v` | Read vector v, save PC + 13 in RA and jump to the handler |
| 1C | `ret` | PC = RA |
| 1D | `TST` | Reserved in RTL. No implemented REGERR clear operation. |
| 1E | `RST` | Unsupported in RTL. Use the reset input or debugger. |
| 1F | `psh s` | Store s at FP + SP, then increase SP by 4. RA is allowed. |
| 20 | `pop d` | Decrease SP by 4, then load d from FP + SP. RA is allowed. |
| 21 | `jrg a` | PC = value in general-purpose register a. RA is unchanged. |
| 22 | `shl d a b` | Shift a left by b bits, filling with zeros |
| 23 | `shr d a b` | Shift a right by b bits, filling with zeros |
| 24 | `mcp n p s` | Copy n bytes from address s to address p |
| 25 | `mst n p s` | Fill n bytes at address p with the low byte of s |

### Arithmetic and branches

SUM, SUB, MUL and DIV operate on signed two’s-complement values. The RTL writes the low 32 bits of the result and flags out-of-range results. Division by zero leaves the destination unchanged and advances PC. Use shift counts from 0 to 31 for portable code.

JLT and JGT compare **unsigned** values. For example, `0xFFFFFFFF` compares greater than 1. Conditional branches compare their source registers directly, without consulting REGERR.

### Software interrupts

The RTL accepts vector numbers 0–255. A larger OP1 faults even though only its low eight bits participate in address generation. The CPU reads a 32-bit handler address from `0x00000BA0 + 4 × v`. On a successful read it writes RA and transfers control. RET returns to the caller. No register frame is pushed automatically.

The [resident firmware](FIRMWARE.md) assigns services to vectors 0–9. Other vectors require explicitly installed handlers. The CPU does not validate whether a handler has been installed.

### Block transfers

All three operands are general-purpose registers. The byte count comes first. MCP processes addresses in ascending order, so use disjoint buffers when copying. MST repeats one byte even when the source register contains a larger value. A zero count performs no transfer. Do not assume rollback if an access fails partway through a block.

## RTL error handling

REGERR accumulates flags by bitwise OR until reset. Its numeric assignments belong to the RTL error definitions. Use the matching debug decoder when comparing builds.

| Flags | Controller response |
|---|---|
| `ERR_ZERO_INSTR`, `ERR_ILLG_INSTR` | Zero opcode, unsupported opcode or invalid vector number enters FAULT |
| `ERR_RF_OOB` | Invalid register selector enters FAULT |
| `ERR_PC_OOB`, `ERR_UNVALID_PTR` | Failed fetch or data transaction enters FAULT |
| `ERR_ALU_ZERO_DIV` | Skip destination write and continue |
| `ERR_ALU_OVERFLOW`, `ERR_ALU_UNDERFLOW` | Record the range error and continue |
| `ERR_ALU_INV_OP` | Record an invalid operation reported by the ALU |

The RTL requires reset to leave FAULT. Debugger HALT is resumable. There is no HALT instruction.

## Encoding examples

Each row shows the 13 bytes in increasing address order.

```text
nop                 01 00 00 00 00 00 00 00 00 00 00 00 00
lim l0 12345678h    13 00 00 00 00 78 56 34 12 00 00 00 00
sum g2 l0 g1        02 22 00 00 00 00 00 00 00 21 00 00 00
lim fp 8000h        13 80 00 00 00 00 80 00 00 00 00 00 00
psh ra              1F 40 00 00 00 00 00 00 00 00 00 00 00
int 03h             1B 03 00 00 00 00 00 00 00 00 00 00 00
mst l0 l1 l2        25 00 00 00 00 01 00 00 00 02 00 00 00
```
