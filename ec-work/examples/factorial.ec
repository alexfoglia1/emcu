#define INT_VPRINTF      9
#define INT_MEMSET       11
#define VRAM_ADDR 0xF0040000

void u32_tohex(char* buffer, uint32_t value)
{
    uint8_t digit;
    int i;

    buffer[0] = '0';
    buffer[1] = 'x';

    for (i = 0; i < 8; i++)
    {
        digit = (value >> ((7 - i) * 4)) & 0xF;

        if (digit < 10)
            buffer[i + 2] = '0' + digit;
        else
            buffer[i + 2] = 'A' + digit - 10;
    }
    buffer[10] = 0;
}

void vprintf(char* buffer, uint16_t x, uint16_t y)
{
    __int(INT_VPRINTF, buffer, 0x3066, x, y);
}

uint32_t factorial(uint32_t n)
{
    if (n == 0)
        return 1;
    else
        return n * factorial(n-1);
}

char buffer_res[13];
void main()
{
    __int(INT_MEMSET, 76800, VRAM_ADDR, 0);
    uint32_t n = 5;
    uint32_t res = factorial(n);

    u32_tohex(buffer_res, res);

    vprintf(buffer_res, 30, 30);
}