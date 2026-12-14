#define VRAM_ADDRESS 0xF0040000
#define ESCAPE 0x1B

char prompt[] = "ESC to exit\n";

void main()
{
    volatile uint32_t* p = (volatile uint32_t*)VRAM_ADDRESS;

    int rows = 240;

    while (rows)
    {
        int color = 0;

        while (color < 8)
        {
            uint32_t word = color * 0x01010101;
            int n = 10;

            while (n)
            {
                *p++ = word;
                --n;
            }

            ++color;
        }

        --rows;
    }

    __int(0, prompt);

    while (1)
    {
        char c = __int(1);

        if (c == ESCAPE)
            return;

        __int(3, c);
    }
}