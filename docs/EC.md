# eC — Programming the EMCU

[← Back to documentation](../README.md#documentation)

eC is a small, statically typed language for EMCU. If you know C, start with **one source file, `void main()`, fixed-width integers and ordinary functions**. The compiler provides the integer types directly. Use arrays for collections, `__int` for firmware calls and typed pointers for hardware registers.

[First program](#first-program) · [C compatibility](#coming-from-c) · [Types](#types-and-literals) · [Pointers](#arrays-and-pointers) · [Graphics](#draw-a-moving-square) · [Diagnostics](#troubleshooting)

## First program

Save this as `hello.eC`. It writes A followed by a line break to the application UART. It needs no headers, assets or resident interrupt handlers.

```c
#define UART 0xF6000000

void main()
{
    volatile uint8_t* tx = (volatile uint8_t*)UART;
    *tx = 'A';
    *tx = '\r';
    *tx = '\n';
    while (1);
}
```

With the [tools on PATH](../README.md#toolchain), run these commands from the source directory.

```sh
ecc hello.eC -o hello.S
emcu-asm hello.S -o hello.eelf
emcu-run hello.eelf
```

The compiler emits [EMCU assembly](ASSEMBLY.md). The assembler produces the [EELF image](EELF.md). Inspect the application's serial output for the letter A. The empty loop keeps the program running. If main returns, the generated startup code jumps to address zero, the bootloader entry on hardware.

## Coming from C

| What you want to write | eC support | What to use |
|---|---|---|
| `#include <stdint.h>` | No include processing | Write `uint32_t` directly |
| `typedef struct`, `union`, `enum` | Unsupported | Named constants and parallel arrays |
| `bool`, `float`, `double`, 64-bit integers | Unsupported | Integer flags or scaled integers |
| `const`, `static`, `extern` | Unsupported | Global declarations, local variables and `#define` |
| `volatile` | Supported | Use a pointer to a volatile element for MMIO |
| `int a, b;` | Unsupported | Declare one variable per statement |
| `a += 2` or `a <<= 1` | Unsupported | Write `a = a + 2` or `a = a << 1` |
| `sizeof`, ternary `?:` | Unsupported | Named sizes and `if` / `else` |
| `if`, `else if`, `while`, `for`, `return` | Supported | Blocks introduce nested scopes |
| `switch`, `do … while`, `break`, `continue`, `goto` | Unsupported | Put the exit condition in the loop test |
| Function definitions and recursion | Supported | Give each function a body. Use empty parentheses for no parameters. |
| Prototypes, function pointers, variadic functions | Unsupported | Define ordinary functions in the same source file |
| Fixed arrays, arrays of pointers, multiple pointer levels | Supported | Use a literal array extent or a simple numeric macro |
| Variable-length arrays, `a[3][4]`, brace initializers | Unsupported | Flatten the array and initialize elements in a loop |
| `char s[] = "Hi";` | Supported | Pass s to functions or firmware |
| `char* s = "Hi";` or `print("Hi")` | Unsupported | String literals initialize char arrays only |
| `//` and `/* … */` comments | Rejected by this lexer | Keep comments outside the compiler input |
| Standard C library | No implicit library | Implement helpers in eC or use firmware services |

### Representing objects without structs

Give each object an index and use the same index in every field array. This example keeps the positions and colors of four objects together by convention.

```c
#define COUNT 4

uint16_t x[COUNT];
uint16_t y[COUNT];
uint8_t color[COUNT];

void main()
{
    for (int i = 0; i < COUNT; i++)
    {
        x[i] = 16 * i;
        y[i] = 100;
        color[i] = i + 1;
    }
    while (1);
}
```

## Types and literals

| Type | Bytes | Range or use |
|---|---:|---|
| `int8_t` | 1 | −128 to 127 |
| `uint8_t`, `char` | 1 | 0 to 255 |
| `int16_t` | 2 | −32,768 to 32,767 |
| `uint16_t` | 2 | 0 to 65,535 |
| `int`, `int32_t` | 4 | −2,147,483,648 to 2,147,483,647 |
| `uint32_t` | 4 | 0 to 4,294,967,295 |
| Typed pointer | 4 | Byte address |
| `void` | — | Function with no return value |

Use decimal or `0x` hexadecimal integers. Literals up to `0x7FFFFFFF` have signed 32-bit type. Larger 32-bit literals are unsigned. The minus sign is a unary operator. Character literals include `'A'`, `'\n'` and `'\0'`. Narrow signed loads extend the sign. Narrowing a value keeps its low bits.

The compiler promotes narrow integers to signed 32-bit values for ordinary arithmetic. A `uint32_t` operand selects unsigned arithmetic for mixed integer operations. Cast explicitly when signedness matters. For example, cast the left operand to `uint32_t` for a logical right shift of a negative bit pattern.

### Operators

Precedence runs from highest to lowest. Binary operators on the same row group left to right. Assignment groups right to left.

| Level | Operators |
|---|---|
| Postfix | Function call, indexing, `x++`, `x--` |
| Unary | Cast, `++x`, `--x`, `+`, `-`, `!`, `~`, address `&`, dereference `*` |
| Multiplicative | `*`, `/`, `%` |
| Additive | `+`, `-` |
| Shift | `<<`, `>>` |
| Relational | `<`, `<=`, `>`, `>=` |
| Equality | `==`, `!=` |
| Bitwise AND | `&` |
| Bitwise XOR | `^` |
| Bitwise OR | `\|` |
| Logical AND | `&&` |
| Logical OR | `\|\|` |
| Assignment | `=` |

Logical AND and OR short-circuit and produce 0 or 1. Signed right shifts preserve the sign. Shift counts must be between 0 and 31. Some unsigned operations call generated assembly helpers, so inspect the emitted code before estimating the cost of a loop.

## Arrays and pointers

```c
uint16_t samples[4];

void main()
{
    uint16_t* p = samples;
    uint16_t** pp = &p;
    **pp = 100;
    p++;
    *p = 200;
    int distance = p - samples;
    while (1);
}
```

Here `samples[0]` receives 100, `samples[1]` receives 200 and distance is 1. Pointer offsets count **elements**. Adding one to a byte pointer advances one byte, to a 16-bit pointer two bytes, and to a 32-bit pointer or pointer-to-pointer four bytes. Subtract compatible pointers within the same array to obtain an element count.

- A fixed array has one positive literal extent. Use `pixels[y * width + x]` for row-major indexing.
- The compiler rejects out-of-range literal indices on known arrays. Generated code checks dynamic indices when the extent is known. A raw pointer carries no bound.
- A parameter such as `uint8_t data[]` accepts a pointer. Pass the length separately. A fixed-size array parameter requires a matching array.
- Use 0 for a null pointer. Use an explicit cast when converting a numeric address to a pointer. Preserve volatile qualification when passing MMIO pointers.

## Functions and storage

Functions may call other functions defined later in the file. A non-void function must return a value on every reachable path. Initialize local variables before reading them. The DATA image starts zero-filled and contains global strings and embedded bytes. Startup code evaluates scalar global initializers before calling main.

```c
int factorial(int n)
{
    if (n <= 1)
        return 1;
    return n * factorial(n - 1);
}

void main()
{
    int result = factorial(5);
    while (1);
}
```

The compiler generates the calling sequence. It evaluates arguments from left to right, pushes a 32-bit slot for each and uses G31 for a return value. The callee consumes the arguments and saves RA. Each active call has its own frame, so recursion consumes both frame space and stack slots.

## Preprocessing and assets

`#define` replaces identifiers in a single pass. Use simple constants or parenthesized expressions. A replacement that contains another macro name is not expanded again. Quoted text and the name and path on an `#embed` line remain literal. Function-like macros, conditional preprocessing and includes are unavailable.

Place a nonempty binary file at `assets/player.bin` relative to the source file. For this example supply exactly 256 row-major palette indices, one byte per pixel.

```c
#embed player "assets/player.bin"

void main()
{
    __int(7);
    __int(5, player, 152, 112, 16, 16);
    while (1);
}
```

The compiler reads the file at compile time and creates a global `uint8_t` array in DATA. It performs no image decoding. The parser accepts up to 65,536 bytes per file, but the storage planner imposes a smaller overall budget. INT 5 reads the requested rectangle without knowing the source array length.

## Firmware calls

Load the [resident firmware](FIRMWARE.md) before running examples that call its services. The first argument of `__int` must resolve to an integer literal from 0 to 255. A numeric macro works. A variable or arithmetic expression does not.

```c
#define PRINT 0
#define TICKS 3

void main()
{
    char message[] = "Hello EMCU!\r\n";
    __int(PRINT, message);
    uint32_t start = __int(TICKS);
    while (1);
}
```

For external handlers the compiler accepts non-void arguments and treats the result as `uint32_t`. It cannot check the firmware signature. Use only results defined by the [service table](FIRMWARE.md#service-reference). INT 0 expects a NUL-terminated string. INT 3 returns microseconds.

### Installing an eC handler

Choose an unused vector. This example uses 42 and replaces its IVT entry at runtime.

```c
int twice(int x)
{
    return x + x;
}

void main()
{
    __register_isr(42, twice);
    int result = __int(42, 21);
    while (1);
}
```

Pass a bare function name. The compiler emits a store to the corresponding IVT slot and checks calls against known eC handlers. If different control-flow paths can select incompatible signatures, compilation fails. Keep the handler code resident for as long as its vector can be called.

## Draw a moving square

This program uses the firmware to install black and red palette entries, clear the screen and move a 16×16 square. Each iteration waits for a new vertical blanking edge, erases the previous square and draws the next one.

```c
#define PALETTE 4
#define FILL 6
#define VBLANK 7

uint16_t colors[2];

void main()
{
    colors[0] = 0x0000;
    colors[1] = 0x0F00;
    __int(PALETTE, colors, 2);
    __int(FILL, 0, 0, 0, 320, 240);

    uint16_t x = 0;
    while (1)
    {
        __int(VBLANK);
        __int(FILL, 0, x, 112, 16, 16);
        x++;
        if (x > 304)
            x = 0;
        __int(FILL, 1, x, 112, 16, 16);
    }
}
```

The framebuffer stores palette indices. The fill value 1 selects entry 1. The last valid left edge is 304 because the screen is 320 pixels wide. Waiting for VBLANK synchronizes the start of drawing but does not guarantee completion before active display resumes.

## Direct peripheral access

Choose the pointer width to match the [register layout](MEMORY_MAP.md#memory-mapped-io). This example sounds a tone while any button bit is set.

```c
#define PSPAD 0xF8000000
#define TONE  0xFA000000

void main()
{
    while (1)
    {
        uint16_t buttons = *(volatile uint16_t*)PSPAD;
        if (buttons != 0)
            *(volatile uint16_t*)TONE = 37796;
        else
            *(volatile uint16_t*)TONE = 0;
    }
}
```

The 16-bit store writes the buffered low byte first and commits the value on the high byte. At 50 MHz, 37,796 is the phase increment for approximately 440 Hz.

## Compiler options and memory layout

| Option | Default | Meaning |
|---|---|---|
| `-o`, `--output` | `output.S` | Generated assembly path |
| `-t`, `--text-base` | `10000h` | First instruction |
| `-d`, `--data-base` | `30000h` | Global data and string templates |
| `-f`, `--frame-base` | `40000h` | Initial FP and G30 |

Command-line addresses use decimal or a trailing **h** for hexadecimal. In eC source use the **0x** prefix. The defaults place the application in SDRAM. Check that the loader accepts the selected addresses. For a small image targeting on-chip RAM, an example configuration is

```sh
ecc hello.eC -t 6000h -d C000h -f E000h -o hello.S
```

Check for overlap with resident code and data. Align DATA and the frame base to four bytes. The emitter checks the generated TEXT and DATA ranges and requires space for a frame below the frame base.

- **Downward growth.** G30 starts at the frame base and decreases as functions allocate local storage. G25 marks the end of the program image.
- **Upward growth.** FP starts at the same base. Pushes use increasing addresses. G29 tracks free four-byte slots up to the exclusive RAM limit `0x04010000`.
- **Compiler limit.** The storage planner still uses `0x10000 - 0x1000` (60 KiB) for its object and frame checks. Moving the bases into SDRAM does not lift that limit. A full 76,800-byte framebuffer cannot be declared as a single eC array in this version. Use the mapped framebuffer or smaller assets.

## Troubleshooting

| Symptom | What to check |
|---|---|
| Unexpected character at the start of a line | Remove unsupported preprocessor directives such as `#include`. |
| Expected expression at a slash | Remove source comments. |
| Expected expression at a quoted string | Initialize a char array and pass its name. |
| Invalid interrupt vector | Use a numeric literal or a macro expanding directly to one. |
| Program returns to the loader | Check whether main returned and reached `ecDone`. |
| PC loops at `ecIndexFault` | Check a dynamic index against the declared extent. |
| PC loops at `ecStackFault` | Check call depth, frame sizes and free stack slots. |
| PC loops at `ecMathFault` | Check for division or remainder by zero, signed minimum divided by −1, or an invalid shift count. |

The three fault labels are self-loops emitted by the compiler. They can be inspected with a debugger even when the CPU itself has not entered the hardware FAULT state.
