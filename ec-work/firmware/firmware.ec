#define UART_DATA 0x10000
#define UART_RX_COUNT 0x10001
#define PRINTF 0
#define GETCHAR 1
#define PRINT_TWO 2
#define PUTCHAR 3
#define MEM_ADDR_VRAM_BASE 0xF0040000
#define MEM_ADDR_VRAM_END  0xF0052BFF
#define MEM_ADDR_PALETTE_BASE 0xF0060000
#define MEM_ADDR_PALETTE_END 0xF00601FF

void putchar(char c)
{
    *(volatile uint8_t*)UART_DATA = c;
}

char getchar()
{
    while (*(volatile uint8_t*)UART_RX_COUNT == 0);
    return *(volatile uint8_t*)UART_DATA;
}

void printf(char* s)
{
    while (*s)
        putchar(*s++);
}

void print_two(int value)
{
    int tens = value / 10;
    putchar('0' + tens);
    putchar('0' + value - tens * 10);
}

void main()
{
    __register_isr(PRINTF, printf);
    __register_isr(GETCHAR, getchar);
    __register_isr(PRINT_TWO, print_two);
    __register_isr(PUTCHAR, putchar);

    int i = 256;

    while (i)
    {
        --i;
        *((volatile uint16_t*)MEM_ADDR_PALETTE_BASE + i) = i * 16;
    }
}
