# Assembly language and ABI — v2

This is a usage reference, not a complete formal grammar. The current assembler source is authoritative for lexical and parser edge cases.

## Sections and data

```asm
.data: base 34000h
.message string "Hello EasyMCU!\n"
.key long 20h
.buffer byte [256:0]
.text: base 0
    lim fp 80000h
    lim g0 message
    sys 0
    sys 1
end:
    jmp end
```

Sections declare absolute load addresses with `base`. Use decimal integers or hexadecimal literals ending in `h`. Operands are separated by whitespace. Labels are alphabetic identifiers followed by a colon; data names are introduced by a dot and referenced without it. Use a final newline. Examples omit comments; do not assume conventional assembly comment syntax is accepted.

Data declarations include `byte` (8 bits), `long` (32 bits), strings and array initializers. `[256:0]` repeats a value 256 times. A raw file can be included as `.font [file:///font.bin]` (path relative to assembler working directory in the described workflow). The string passed to PRINT must be NUL-terminated.

Labels resolve to absolute byte addresses. Consecutive instructions occupy 13 bytes each. The assembler emits EELF, not standard ELF; it need not know physical memory implementation details.

## Calling conventions

Local registers are conventionally routine-owned; global registers provide shared state across calls. No automatic preservation is performed by the CPU. Function arguments are passed on the stack, in an order agreed by caller and callee (LIFO). G31 conventionally holds the return value. G0 is the syscall argument pointer. Save any live registers that would otherwise be overwritten. JAL overwrites RA, so nested calls must preserve it explicitly.

```asm
.text: base 0
    lim fp 80000h
    lim l0 10
    psh l0
    jal twice
end:
    jmp end
twice:
    pop l0
    sum g31 l0 l0
    ret
```

Here G31 becomes 20. A nested call can use `psh ra` before JAL and `pop ra` before RET; keep the stack balanced and handle arguments in the correct LIFO order. No complete compiler ABI, stack-frame layout or caller/callee-saved register set has yet been standardized.
