#define UART_DATA_ADDR          0x10000
#define UART_RX_COUNT_ADDR      0x10001
#define TICKS_ADDR              0x20000
#define VBLANK_ADDR             0x40000
#define MEM_ADDR_VRAM_BASE      0xF0040000
#define MEM_ADDR_VRAM_END       0xF0052BFF
#define MEM_ADDR_PALETTE_BASE   0xF0060000
#define MEM_ADDR_PALETTE_END    0xF00601FF
#define VRAM_WIDTH              320
#define VRAM_HEIGHT             240

#define INT_PRINTF       0
#define INT_GETCHAR      1
#define INT_PUTCHAR      2
#define INT_TICKS        3
#define INT_LOAD_PALETTE 4
#define INT_LOAD_VRAM    5
#define INT_RESET_VRAM   6
#define INT_VBLANK       7
#define INT_SLEEP_MICROS 8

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

void sleep(uint32_t microseconds)
{
    uint32_t current_ticks = *(volatile uint32_t*)TICKS_ADDR;
    uint32_t ticks_end = current_ticks + microseconds;

    while (*(volatile uint32_t*)TICKS_ADDR < ticks_end);
}

uint32_t load_vram(uint8_t* img, uint16_t x, uint16_t y,
                   uint16_t w, uint16_t h)
{
    uint32_t i;
    uint32_t j;

    if (x >= VRAM_WIDTH || y >= VRAM_HEIGHT)
        return 0;

    uint32_t width = w;
    uint32_t height = h;

    if (width > VRAM_WIDTH - x)
        width = VRAM_WIDTH - x;

    if (height > VRAM_HEIGHT - y)
        height = VRAM_HEIGHT - y;

    volatile uint8_t* dst =
        (volatile uint8_t*)MEM_ADDR_VRAM_BASE + y * VRAM_WIDTH + x;

    uint8_t* src = img;

    for (j = 0; j < height; j++)
    {
        for (i = 0; i < width; i++)
        {
            dst[i] = src[i];
        }

        dst = dst + VRAM_WIDTH;
        src = src + w;
    }

    return width*height;
}

uint32_t reset_vram(uint8_t color, uint16_t x, uint16_t y,
                   uint16_t w, uint16_t h)
{
    uint32_t i;
    uint32_t j;

    if (x >= VRAM_WIDTH || y >= VRAM_HEIGHT)
        return 0;

    uint32_t width = w;
    uint32_t height = h;

    if (width > VRAM_WIDTH - x)
        width = VRAM_WIDTH - x;

    if (height > VRAM_HEIGHT - y)
        height = VRAM_HEIGHT - y;

    volatile uint8_t* dst =
        (volatile uint8_t*)MEM_ADDR_VRAM_BASE + y * VRAM_WIDTH + x;

    for (j = 0; j < height; j++)
    {
        for (i = 0; i < width; i++)
        {
            dst[i] = color;
        }

        dst = dst + VRAM_WIDTH;
    }

    return width * height;
}

void wait_vblank()
{
    while (*(volatile uint8_t*)VBLANK_ADDR);
    while (!(*(volatile uint8_t*)VBLANK_ADDR));
}

void main()
{
    __register_isr(INT_PRINTF,       printf);
    __register_isr(INT_GETCHAR,      getchar);
    __register_isr(INT_PUTCHAR,      putchar);
    __register_isr(INT_TICKS,        getticks);
    __register_isr(INT_LOAD_PALETTE, load_palette);
    __register_isr(INT_LOAD_VRAM,    load_vram);
    __register_isr(INT_RESET_VRAM,   reset_vram);
    __register_isr(INT_VBLANK,       wait_vblank);
    __register_isr(INT_SLEEP_MICROS, sleep);

    int i = 256;
    while (i)
    {
        --i;
        *((volatile uint16_t*)MEM_ADDR_PALETTE_BASE + i) = i * 16;
    }
}
