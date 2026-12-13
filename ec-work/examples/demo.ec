#define PRINTF 0
#define GETCHAR 1
#define PRINT_TWO 2
#define PUTCHAR 3

void main()
{
    char greeting[] = "EMCU firmware in eC: ";
    char prompt[] = "\r\nSend one byte > ";
    __int(PRINTF, greeting);
    __int(PRINT_TWO, 42);
    __int(PRINTF, prompt);
    char c = __int(GETCHAR);
    __int(PUTCHAR, c);
    __int(PUTCHAR, 13);
    __int(PUTCHAR, 10);
}
