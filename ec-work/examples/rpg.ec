#define SPRITE_WIDTH  16
#define SPRITE_HEIGHT 16
#define SPRITE_SIZE SPRITE_WIDTH * SPRITE_HEIGHT

#define PSPAD     0xF8000000
#define TONE_ADDR 0xFA000000 
#define VRAM_ADDR 0xF0040000

#define DO   5618
#define RE   6306
#define MI   7079
#define FA   7500
#define SOL  8418
#define LA   9449
#define SI   10606

#define DO5  11237
#define RE5  12613
#define MI5  14157
#define FA5  14999
#define SOL5 16836

#define Q 180000

#define INT_PRINTF       0
#define INT_TICKS        3
#define INT_LOAD_PALETTE 4
#define INT_LOAD_VRAM    5
#define INT_RESET_VRAM   6
#define INT_VBLANK       7
#define INT_SLEEP        8
#define INT_VPRINTF      9
#define INT_MEMCPY       10
#define INT_MEMSET       11

#define VRAM_WIDTH   320
#define VRAM_HEIGHT  240

#define PAD_SELECT   0x0001
#define PAD_L3       0x0002
#define PAD_R3       0x0004
#define PAD_START    0x0008
#define PAD_UP       0x0010
#define PAD_RIGHT    0x0020
#define PAD_DOWN     0x0040
#define PAD_LEFT     0x0080
#define PAD_L2       0x0100
#define PAD_R2       0x0200
#define PAD_L1       0x0400
#define PAD_R1       0x0800
#define PAD_TRIANGLE 0x1000
#define PAD_CIRCLE   0x2000
#define PAD_CROSS    0x4000
#define PAD_SQUARE   0x8000

#define UPDATE_BTNS_US 10000

#embed sprite_front     "assets/sprite_front.bin"
#embed palette          "assets/palette_gray.bin"

#define MAX_SHOTS 4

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

#define UNVALID_ADDR 0xffffffff

void main()
{
    *(volatile uint16_t*)TONE_ADDR = 0;

    __int(INT_MEMSET, 76800, VRAM_ADDR, 0);
    __int(INT_LOAD_PALETTE, palette, 256);

    int32_t vy0 = -10;
    int32_t a0 = 1;

    int32_t vy = 0;
    int32_t a = 0;

    int32_t ground = VRAM_HEIGHT - SPRITE_HEIGHT;
    int32_t y0 = ground;
    int32_t x0 = VRAM_WIDTH / 2 - SPRITE_WIDTH / 2;
    int32_t new_x = x0;

    uint8_t jump_again = 0;
    uint32_t shoots = 0;

    uint32_t shoots_positions_x[MAX_SHOTS];
    uint32_t shoots_positions_y[MAX_SHOTS];

    char buffer[13];
    char prompt[] = "Y0: ";

    for (int i = 0; i < MAX_SHOTS; i++)
    {
        shoots_positions_x[i] = 0;
        shoots_positions_y[i] = 0;
    }
    uint32_t ticks0 = __int(INT_TICKS);
    while (1)
    {
        uint32_t ticks = __int(INT_TICKS);

        if (ticks - ticks0 >= UPDATE_BTNS_US)
        {
            ticks0 = ticks;

            uint16_t pad = *(volatile uint16_t*)PSPAD;

            if (pad == 0)
            {
                *(volatile uint16_t*)TONE_ADDR = 0;
            }
            if (pad & PAD_CIRCLE)
            {
                *(volatile uint16_t*)TONE_ADDR = 0;                
                return;
            }
            if (pad & PAD_UP)
            {
                if (y0 == ground || jump_again)
                {
                    vy = vy0;
                    a = a0;
                    *(volatile uint16_t*)TONE_ADDR = MI;
                }
            }
            else
            {
                jump_again = (y0 < ground);
            }

            if (pad & PAD_RIGHT)
            {
                if (x0 < VRAM_WIDTH - SPRITE_WIDTH)
                {
                    new_x = x0 + (SPRITE_WIDTH >> 1);
                    *(volatile uint16_t*)TONE_ADDR = RE;
                }
            }
            if (pad & PAD_LEFT)
            {
                if (x0 > 0)
                {
                    new_x = x0 - (SPRITE_WIDTH >> 1);
                    *(volatile uint16_t*)TONE_ADDR = SOL;
                }
            }
            if (pad & PAD_CROSS)
            {
                if (shoots < MAX_SHOTS)
                {   
                    shoots_positions_x[shoots] = new_x + 11;
                    shoots_positions_y[shoots] = y0 + 3;
                    shoots = shoots + 1;
                    *(volatile uint16_t*)TONE_ADDR = SI;
                }
            }
        }
        
        u32_tohex(buffer, y0);
        __int(INT_VBLANK);
        
        vprintf(prompt, 20, 60);
        vprintf(buffer, 52, 60);
        __int(INT_RESET_VRAM, 0, x0, y0, 16, 16);

        vy = vy + a;
        y0 = y0 + vy;
        x0 = new_x;


        if (y0 >= ground)
        {
            y0 = ground;
            vy = 0;
            a = 0;
        }

        if (y0 < 0)
        {
            y0 = 0;
            vy = 0;
            a = 1;
        }

        __int(INT_LOAD_VRAM, sprite_front, x0, y0, 16, 16);

        uint32_t i_shoots;
        uint8_t all_zero = 1;
        for (i_shoots = 0; i_shoots < shoots; i_shoots++)
        {
            if (shoots_positions_x[i_shoots] > 0)
            {
                all_zero = 0;
                __int(INT_RESET_VRAM, 0, shoots_positions_x[i_shoots], shoots_positions_y[i_shoots], 10, 3);
                shoots_positions_x[i_shoots] = shoots_positions_x[i_shoots] + 10;
                
                if (shoots_positions_x[i_shoots] > VRAM_WIDTH)
                {
                    shoots_positions_x[i_shoots] = 0;
                }
                else
                {
                    __int(INT_RESET_VRAM, 255, shoots_positions_x[i_shoots], shoots_positions_y[i_shoots], 10, 3);
                }
            }
        }

        if (all_zero == 1) shoots = 0;
    }
}