#define SDRAM_BASE 0x00010000
#define SDRAM_END  0x0400FFFC
#define INT_PRINTF 0

void printf(uint32_t value)
{
    char buffer[13];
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

    buffer[10] = '\r';
    buffer[11] = '\n';
    buffer[12] = 0;

    __int(INT_PRINTF, buffer);
}

void main()
{
    uint32_t read_i32;
    
    *(volatile uint32_t*)SDRAM_BASE = 0xDEADBEEF;
    read_i32 = *(volatile uint32_t*) SDRAM_BASE;
    printf(read_i32);

    *(volatile uint8_t*)(SDRAM_BASE + 1) = 0x42;
    read_i32 = *(volatile uint32_t*) SDRAM_BASE;
    printf(read_i32);

    *(volatile uint32_t*)SDRAM_END = 0xCAFEBABE;
    read_i32 = *(volatile uint32_t*) SDRAM_END;
    printf(read_i32);
}