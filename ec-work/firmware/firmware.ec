#define UART_DATA_ADDR          0x10000
#define UART_RX_COUNT_ADDR      0x10001
#define TICKS_ADDR              0x20000
#define MEM_ADDR_VRAM_BASE      0xF0040000
#define MEM_ADDR_VRAM_END       0xF0052BFF
#define MEM_ADDR_PALETTE_BASE   0xF0060000
#define MEM_ADDR_PALETTE_END    0xF00601FF

#define INT_PRINTF       0
#define INT_GETCHAR      1
#define INT_PUTCHAR      2
#define INT_TICKS        3
#define INT_LOAD_PALETTE 4

void putchar(char c)
{
    *(volatile uint8_t*)UART_DATA_ADDR = c;
}

char getchar()
{
    while (*(volatile uint8_t*)UART_RX_COUNT_ADDR == 0);
    return *(volatile uint8_t*)UART_DATA_ADDR;
}

void printf(char* s)
{
    while (*s)
        putchar(*s++);
}

uint32_t getticks()
{
    return *(volatile uint32_t*)TICKS_ADDR;
}

void load_palette(uint16_t* palette, int n_colors)
{
    int i;
    int max;
    if (n_colors > 256)
    {
        max = 256;
    }
    else
    {
        max = n_colors;
    }

    for (i = 0; i < max; i++)
        *((volatile uint16_t*)MEM_ADDR_PALETTE_BASE + i) = palette[i];
}

void main()
{
    __register_isr(INT_PRINTF,       printf);
    __register_isr(INT_GETCHAR,      getchar);
    __register_isr(INT_PUTCHAR,      putchar);
    __register_isr(INT_TICKS,        getticks);
    __register_isr(INT_LOAD_PALETTE, load_palette);
    int i = 256;

    while (i)
    {
        --i;
        *((volatile uint16_t*)MEM_ADDR_PALETTE_BASE + i) = i * 16;
    }
}
