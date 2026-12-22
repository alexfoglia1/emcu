#define SPRITE_WIDTH  16
#define SPRITE_HEIGHT 16
#define SPRITE_SIZE SPRITE_WIDTH * SPRITE_HEIGHT

#define PSPAD 0x30000

#define INT_TICKS        3
#define INT_LOAD_PALETTE 4
#define INT_LOAD_VRAM    5
#define INT_RESET_VRAM   6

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

#embed sprite_front "assets/sprite_front.bin"
#embed sprite_back  "assets/sprite_back.bin"
#embed sprite_left  "assets/sprite_left.bin"
#embed sprite_right "assets/sprite_right.bin"
#embed palette      "assets/palette_rpg.bin"


void main()
{
    uint32_t x0 = VRAM_WIDTH / 2 - SPRITE_WIDTH / 2;
    uint32_t y0 = VRAM_HEIGHT / 2 - SPRITE_HEIGHT / 2;

    uint16_t direction = 0;
    uint16_t previous = 0;

    __int(INT_LOAD_PALETTE, palette, 256);
    __int(INT_LOAD_VRAM, sprite_front, x0, y0,
          SPRITE_WIDTH, SPRITE_HEIGHT);

    uint32_t ticks0 = __int(INT_TICKS);
    uint8_t* last_sprite = sprite_front;
    while (1)
    {
        uint32_t ticks = __int(INT_TICKS);

        if (ticks - ticks0 >= UPDATE_BTNS_US)
        {
            ticks0 = ticks;

            uint16_t pad = *(volatile uint16_t*)PSPAD;

            if (pad & PAD_CIRCLE)
                return;

            if (pad & PAD_LEFT)
            {
                direction = PAD_LEFT;
            }
            else if (pad & PAD_RIGHT)
            {
                direction = PAD_RIGHT;
            }
            else if (pad & PAD_UP)
            {
                direction = PAD_UP;
            }
            else if (pad & PAD_DOWN)
            {
                direction = PAD_DOWN;
            }
            else
            {
                direction = 0;
            }
        }
        

        if (1)
        {
            previous = direction;

            __int(INT_RESET_VRAM, 0, x0, y0, 16, 16);

            if (direction == 0)
            {
                __int(INT_LOAD_VRAM, last_sprite, x0, y0, 16, 16);
            }
            else if (direction == PAD_LEFT)
            {
                last_sprite = sprite_left;
                if (x0 > SPRITE_WIDTH)
                    x0 = x0 - SPRITE_WIDTH;
                __int(INT_LOAD_VRAM, sprite_left, x0, y0, 16, 16);
            }
            else if (direction == PAD_RIGHT)
            {
                last_sprite = sprite_right;

                if (x0 < VRAM_WIDTH - SPRITE_WIDTH)
                    x0 = x0 + SPRITE_WIDTH;
                __int(INT_LOAD_VRAM, sprite_right, x0, y0, 16, 16);
            }
            else if (direction == PAD_UP)
            {
                last_sprite = sprite_back;

                if (y0 > SPRITE_HEIGHT)
                    y0 = y0 - SPRITE_HEIGHT;
                __int(INT_LOAD_VRAM, sprite_back, x0, y0, 16, 16);
            }
            else if (direction == PAD_DOWN)
            {
                last_sprite = sprite_front;

                if (y0 < VRAM_HEIGHT - SPRITE_HEIGHT)
                    y0 = y0 + SPRITE_HEIGHT;                
                __int(INT_LOAD_VRAM, sprite_front, x0, y0, 16, 16);
            }
        }
    }
}