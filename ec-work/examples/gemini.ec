#define VRAM 0xF0040000
#define PAL 0xF0060000
#define RX_COUNT 0x10001
#define UART 0x10000
#define TICKS 3
#define WHITE 0x01010101
#define CYAN 0x02020202
#define STEP_US 30000
#define SERVE_US 800000
#define PSPAD 0x30000

#define UART_IO 0x10000
#define UART_RXLEN 0x10001
#define PSPAD 0x30000

void tx(char c)
{
    *(volatile uint8_t*)UART_IO = c;
}

void hex_digit(int n)
{
    if (n < 10) tx('0' + n);
    else tx('A' + n - 10);
}

void show_pad(uint16_t buttons)
{
    tx('P');
    tx('A');
    tx('D');
    tx(' ');
    tx('0');
    tx('x');
    hex_digit((buttons >> 12) & 15);
    hex_digit((buttons >> 8) & 15);
    hex_digit((buttons >> 4) & 15);
    hex_digit(buttons & 15);
    tx(' ');
    int bit = 15;
    while (bit >= 0)
    {
        if ((buttons >> bit) & 1) tx('1');
        else tx('0');
        if (bit == 8) tx(' ');
        --bit;
    }
    tx(13);
    tx(10);
}


void rect(int x, int y, int words, int height, int ink)
{
    volatile uint32_t* row = (volatile uint32_t*)(VRAM + y * 320 + x);
    while (height)
    {
        volatile uint32_t* p = row;
        int n = words;
        while (n)
        {
            *p++ = ink;
            --n;
        }
        row = row + 80;
        --height;
    }
}

void brick(int col, int row, int ink)
{
    rect(col * 32 + 4, 32 + row * 16, 7, 12, ink);
}

int controls(int bat)
{
    uint16_t pad_status = *(volatile uint16_t*)PSPAD;

    if ((pad_status & 0x0080) && bat > 0)
    {
        rect(bat + 48, 224, 4, 5, 0);
        bat = bat - 1;
        rect(bat, 224, 4, 5, CYAN);
    }
    else if ((pad_status & 0x0020) && bat < 256)
    {
        rect(bat, 224, 4, 5, 0);
        bat = bat + 1;
        rect(bat + 48, 224, 4, 5, CYAN);
    }

    return bat;
}

void main()
{
    volatile uint16_t* pal = (volatile uint16_t*)PAL;
    *pal++ = 0x012;
    *pal++ = 0xFFF;
    *pal++ = 0x1FE;
    *pal++ = 0xF48;
    *pal++ = 0xF93;
    *pal++ = 0xFE5;
    *pal = 0x97F;
    rect(0, 0, 80, 240, 0);

    uint8_t alive[20];
    int pairs = 20;
    int row = 0;
    while (row < 4)
    {
        int col = 0;
        while (col < 10)
        {
            brick(col, row, (row + 3) * 0x01010101);
            if (col < 5) alive[row * 5 + col] = 1;
            ++col;
        }
        ++row;
    }

    int lives = 3;
    for (int i = 0; i < lives; ++i) rect(8 + i * 16, 8, 3, 5, CYAN);
    int bat = 128;
    rect(bat, 224, 16, 5, CYAN);
    int x = 160;
    int y = 216;
    int dx = 4;
    int dy = -4;
    rect(x, y, 1, 4, WHITE);
    *(volatile uint8_t*)UART = '>';
    uint32_t last = __int(TICKS);
    uint32_t period = SERVE_US;

    while (1)
    {
        uint32_t now = __int(TICKS);
        while (now - last < period)
        {
            bat = controls(bat);
            if (bat < 0) return;
            now = __int(TICKS);
        }
        last = last + period;
        period = STEP_US;
        if (now - last >= period) last = now;

        rect(x, y, 1, 4, 0);
        if (x == 0) dx = 4;
        if (x == 316) dx = -4;
        if (y == 16) dy = 4;
        int nx = x + dx;
        int ny = y + dy;

        if (ny >= 32 && ny < 96)
        {
            int r = (ny - 32) / 16;
            int c = nx / 32;
            if (c > 4) c = 9 - c;
            int id = r * 5 + c;
            if (alive[id])
            {
                alive[id] = 0;
                brick(c, r, 0);
                brick(9 - c, r, 0);
                --pairs;
                if (pairs == 0)
                {
                    *(volatile uint8_t*)UART = 'W';
                    return;
                }
                if (y >= 32 + r * 16 && y < 48 + r * 16) dx = -dx;
                else dy = -dy;
                nx = x;
                ny = y;
            }
        }

        if (ny == 224 && nx >= bat && nx < bat + 64)
        {
            dy = -4;
            if (nx < bat + 32) dx = -4;
            else dx = 4;
            ny = 220;
        }

        if (ny >= 240)
        {
            --lives;
            rect(8 + lives * 16, 8, 3, 5, 0);
            if (lives == 0)
            {
                *(volatile uint8_t*)UART = 'L';
                return;
            }
            nx = bat + 32;
            ny = 216;
            dy = -4;
            last = __int(TICKS);
            period = SERVE_US;
        }
        x = nx;
        y = ny;
        rect(x, y, 1, 4, WHITE);
    }
}
