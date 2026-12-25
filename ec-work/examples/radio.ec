#define TONE_ADDR 0xFA000000
#define PSPAD 0xF8000000
#define PAD_UP 0x0010
#define PAD_DOWN 0x0040
#define PAD_CIRCLE 0x2000
#define PAD_CROSS 0x4000
#define INT_TICKS 3
#define INT_PALETTE 4
#define INT_FILL 6

#embed screen "assets/mosca.bin"
#embed off "assets/black.bin"
#embed first "assets/p00.bin"
#embed first_on "assets/p01.bin"
#embed second "assets/p10.bin"
#embed second_on "assets/p11.bin"
#embed international "assets/internazionale.bin"
#embed anthem "assets/urss.bin"

void menu(int row, int playing)
{
    if (row == 0)
    {
        if (playing) __int(INT_PALETTE, first_on, 16);
        else __int(INT_PALETTE, first, 16);
    }
    else
    {
        if (playing) __int(INT_PALETTE, second_on, 16);
        else __int(INT_PALETTE, second, 16);
    }
}

void draw()
{
    __int(INT_PALETTE, off, 16);
    __int(INT_FILL, 0, 0, 0, 320, 240);
    uint8_t* p = screen;
    while (p[2])
    {
        int c = p[4];
        int x = p[0];
        if (c & 128) x = x + 256;
        __int(INT_FILL, c & 127, x, p[1], p[2], p[3]);
        p = p + 5;
    }
}

void main()
{
    *(volatile uint16_t*)TONE_ADDR = 0;
    draw();
    int row = 0;
    int playing = 0;
    menu(row, playing);
    uint16_t prev = 0;
    uint16_t* song = (uint16_t*)international;
    uint32_t start = 0;
    uint32_t length = 0;
    int sounding = 0;

    while (1)
    {
        uint16_t pad = *(volatile uint16_t*)PSPAD;
        int press = pad & (pad ^ prev);
        prev = pad;
        if (pad & PAD_CIRCLE)
        {
            *(volatile uint16_t*)TONE_ADDR = 0;
            return;
        }

        if (press & (PAD_UP | PAD_DOWN))
        {
            row = 1 - row;
            *(volatile uint16_t*)TONE_ADDR = 0;
            playing = 0;
            menu(row, playing);
        }

        if (press & PAD_CROSS)
        {
            *(volatile uint16_t*)TONE_ADDR = 0;
            playing = 1 - playing;
            if (row == 0) song = (uint16_t*)international;
            else song = (uint16_t*)anthem;
            length = 0;
            menu(row, playing);
            start = __int(INT_TICKS);
        }

        if (playing)
        {
            uint32_t now = __int(INT_TICKS);
            uint32_t elapsed = now - start;
            if (elapsed >= length)
            {
                start = start + length;
                int ms = song[1];
                if (ms == 0)
                {
                    *(volatile uint16_t*)TONE_ADDR = 0;
                    playing = 0;
                    menu(row, playing);
                }
                else
                {
                    length = ms * 1000;
                    *(volatile uint16_t*)TONE_ADDR = song[0];
                    song = song + 2;
                    sounding = 1;
                }
            }
            else if (sounding && elapsed >= length - 15000)
            {
                *(volatile uint16_t*)TONE_ADDR = 0;
                sounding = 0;
            }
        }
    }
}
