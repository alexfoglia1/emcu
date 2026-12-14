#define VRAM 0xF0040000
#define PAL 0xF0060000
#define RX_COUNT 0x10001
#define UART 0x10000
#define LEFT 0x01010101
#define RIGHT 0x02020202
#define BALL 0x03030303
#define GET_TICKS 3
#define STEP_US 20000
#define SERVE_US 650000

void tx(char c)
{
    *(volatile uint8_t*)UART = c;
}

void strip(int x, int y, int h, int ink)
{
    volatile uint32_t* p = (volatile uint32_t*)(VRAM + y * 320 + x);
    while (h)
    {
        *p = ink;
        p = p + 80;
        --h;
    }
}

int move(int x, int y, int step, int ink)
{
    if (step < 0 && y > 16)
    {
        strip(x, y + 40, 8, 0);
        y = y - 8;
        strip(x, y, 8, ink);
    }
    if (step > 0 && y < 192)
    {
        strip(x, y, 8, 0);
        y = y + 8;
        strip(x, y + 40, 8, ink);
    }
    return y;
}

void main()
{
    volatile uint16_t* pal = (volatile uint16_t*)PAL;
    *pal++ = 0x012;
    *pal++ = 0x0FD;
    *pal++ = 0xF72;
    *pal = 0xFFF;

    volatile uint32_t* p = (volatile uint32_t*)VRAM;
    int n = 19200;
    while (n)
    {
        *p++ = 0;
        --n;
    }

    int a = 104;
    int b = 104;
    int x = 160;
    int y = 124;
    int dx = 2;
    int dy = 1;
    int left = 0;
    int right = 0;
    strip(8, a, 48, LEFT);
    strip(308, b, 48, RIGHT);
    strip(x, y, 4, BALL);
    tx('>');
    uint32_t last = __int(GET_TICKS);
    uint32_t period = SERVE_US;
    while (1)
    {
        uint32_t now = __int(GET_TICKS);
        while (now - last < period)
        {
            if (*(volatile uint8_t*)RX_COUNT)
            {
                char c = *(volatile uint8_t*)UART;
                if (c == 27) return;
                if (c == 'w') a = move(8, a, -8, LEFT);
                if (c == 's') a = move(8, a, 8, LEFT);
                if (c == 'i') b = move(308, b, -8, RIGHT);
                if (c == 'k') b = move(308, b, 8, RIGHT);
            }
            now = __int(GET_TICKS);
        }
        last = last + period;
        period = STEP_US;
        if (now - last >= period) last = now;

        strip(x, y, 4, 0);
        if (y <= 16) dy = 2;
        if (y >= 236) dy = -2;
        y = y + dy;
        x = x + dx;

        int miss = 0;
        if (x == 12)
        {
            dx = 4;
            if (y + 4 <= a || y >= a + 48)
            {
                strip(304 - right * 8, 4, 7, RIGHT);
                ++right;
                miss = 1;
            }
            else if (y < a + 22) dy = -2;
            else dy = 2;
        }
        if (x == 304)
        {
            dx = -4;
            if (y + 4 <= b || y >= b + 48)
            {
                strip(12 + left * 8, 4, 7, LEFT);
                ++left;
                miss = 1;
            }
            else if (y < b + 22) dy = -2;
            else dy = 2;
        }
        if (miss)
        {
            tx('0' + left);
            tx('-');
            tx('0' + right);
            tx(13);
            tx(10);
            if (left == 5 || right == 5) return;
            x = 160;
            y = 124;
            dy = -dy;
            last = __int(GET_TICKS);
            period = SERVE_US;
        }
        strip(x, y, 4, BALL);
    }
}
