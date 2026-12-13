#define UART_DATA 0x00010000
#define UART_RX_COUNT 0x00010001

void putchar(char c)
{
    *(volatile uint8_t*)UART_DATA = c;
}

char getchar()
{
    while (*(volatile uint8_t*)UART_RX_COUNT == 0);

    return *(volatile uint8_t*)UART_DATA;
}

void puts(char* s)
{
    while (*s)
        putchar(*s++);
}

void main()
{
    char prompt[] = "EMCU echo (ESC to exit)\r\n";

    puts(prompt);

    char c = getchar();

    while (c != 27)
    {
        putchar(c);
        c = getchar();
    }
}