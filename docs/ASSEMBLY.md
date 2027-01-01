# EMCU assembly language and calling conventions

[← Back to documentation](../README.md#documentation)

The eC compiler emits EMCU assembly. The assembler resolves symbols, lays out sections and emits an [EELF image](EELF.md). The CPU executes the resulting 13-byte instructions. Section directives, labels and embedded assets do not require CPU opcodes.

## First program

Save the following as `example.S`. It writes the ASCII letter A to the application UART and then loops at a known address.

```asm
.text: base 6000h
    lim l0 F6000000h
    lim l1 65
    sby l0 l1
stop:
    jmp stop
```

With the [assembler and runtime tools](../README.md#toolchain) on PATH, run the following from the source directory.

```sh
emcu-asm example.S -o example.eelf
emcu-run example.eelf
```

For the hardware UART loader, send the image after the bootloader announces readiness. This example accesses the UART directly and needs no installed interrupt handlers. The label `stop` resolves to `0x6027` because three instructions precede it. A breakpoint there lets you inspect the result without resetting the CPU.

## Source layout

- Separate operands with whitespace. Use decimal integers or hexadecimal literals ending in `h`. The firmware uses `//` for line comments.
- Place a colon after a code label. Reference the label without the colon. Branches use absolute byte addresses.
- Declare data symbols with a leading dot. Omit the dot when loading the address. `lim l0 message` loads a pointer. `lby l1 l0` reads the first byte.
- Give TEXT and DATA absolute, non-overlapping bases. Reserve space for the stack separately. Leave a final newline in the source file.

```asm
.data: base 7000h
.message string "Hello EMCU!\\r\\n"
.count long 256
.buffer byte [256:0]
.font [file:///font.bin]
```

A byte occupies one byte and a long occupies four. The buffer initializer emits 256 zero bytes. The file directive embeds raw bytes at the symbol address. Make the asset available to the assembler when building. Check the resulting section size before choosing the stack base.

The assembler expression `IVT(3)` resolves to the address of vector slot 3, `0x00000BAC`. The instruction `int 03h` takes the **vector number** and reads that slot at execution time.

## Registers and stack

L0–L31 and G0–G31 are writable. The CPU does not preserve either bank across calls. Keep live values on the stack or agree on preserved registers with the callee. Use `lim fp address` to set the base of an empty stack. A push stores four bytes and advances the stack offset. A pop backs up by four bytes before reading. Changing FP alone does not clear the offset.

The following conventions apply when calling the resident firmware from assembly or eC.

| Register | Caller responsibility |
|---|---|
| G26 | Keep `0x80000000` available for sign checks |
| G27, G28 | Keep zero and one respectively |
| G29 | Track free 32-bit stack slots in software |
| G31 | Read the return value only when the service defines one |
| RA | Preserve the incoming return address across a nested JAL or INT |

Push arguments from left to right. Reserve one slot per argument by subtracting the count from G29. The firmware pops the arguments in reverse order and adds the count back. PSH and POP change the hardware stack offset independently of G29.

## Calling a firmware service

Run the [resident firmware](FIRMWARE.md) once before loading this image. This example reserves `0x8000`–`0x8FFF` for 1,024 stack slots and assumes an empty stack on entry. The chosen addresses are examples for small images. Check them against the actual resident sections.

```asm
.data: base 7000h
.message string "Hello EMCU!\\r\\n"
.text: base 6000h
    lim fp 8000h
    lim g26 80000000h
    lim g27 0
    lim g28 1
    lim g29 400h
    lim l0 message
    psh l0
    sub g29 g29 g28
    int 00h
stop:
    jmp stop
```

INT 0 sends the NUL-terminated string over UART. On return G29 is again `0x400`. The caller must not pop the pointer a second time. For on-screen text, INT 9 requires a string, a font address and two coordinates.

## Nested calls

This fragment assumes the stack and ABI registers are initialized. The caller uses JAL to enter a routine that calls INT 2. Saving RA before pushing the argument keeps the character on top of the stack when the handler runs.

```asm
    jal putA
stop:
    jmp stop
putA:
    psh ra
    sub g29 g29 g28
    lim l0 65
    psh l0
    sub g29 g29 g28
    int 02h
    pop ra
    sum g29 g29 g28
    ret
```

The handler releases the character slot. The routine releases the saved RA slot. RET then resumes at `stop`. Use JRG for an indirect jump that must leave RA unchanged.

## Copying and filling memory

Both block instructions take a byte count, a destination address and a third register. MCP treats the third value as a source address. MST repeats its low byte.

```asm
    lim l0 320
    lim l1 F0040000h
    lim l2 3
    mst l0 l1 l2
    sum l3 l1 l0
    mcp l0 l3 l1
```

The first operation fills row zero with palette index 3. The second copies that row into row one. Neither instruction clips rectangles. Use [INT 5 or INT 6](FIRMWARE.md#service-reference) for clipping and see the [memory map](MEMORY_MAP.md) for framebuffer bounds.
