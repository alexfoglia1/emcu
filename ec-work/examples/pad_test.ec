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

void main()
{
    uint16_t last = *(volatile uint16_t*)PSPAD;
    show_pad(last);
    while (1)
    {
        if (*(volatile uint8_t*)UART_RXLEN)
        {
            char c = *(volatile uint8_t*)UART_IO;
            if (c == 27) return;
            if (c == '?') show_pad(last);
        }

        uint16_t buttons = *(volatile uint16_t*)PSPAD;
        if (buttons != last)
        {
            last = buttons;
            show_pad(buttons);
        }
    }
}
