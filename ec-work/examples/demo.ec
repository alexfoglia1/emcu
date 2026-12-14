uint32_t get_divisor(uint8_t digits)
{
    int i;
    uint32_t divisor = 1;
    for (i = 0; i < digits - 1; i++)
    {
        divisor = divisor * 10;
    }

    return divisor;
}

void get_digits(int32_t number, char* buffer, uint8_t n_digits)
{
    int i = 0;
    while (number > 0)
    {
        int32_t divisor = get_divisor(n_digits);
        int32_t digit = number / divisor;
        buffer[i] = (char) (digit) + '0';
        number = number - (digit * divisor);
        n_digits = n_digits - 1;
        i = i + 1;
    }
    buffer[i] = '\r';
    buffer[i + 1] = '\n';
    buffer[i + 2] = '\0';
}

void sleep(uint32_t millis)
{
    uint32_t ticks = __int(3);
    uint32_t ticks_end = ticks + millis * 1000;
    while (ticks < ticks_end)
    {
        ticks = __int(3);
    }
}

void main()
{
    for (int i = 0; i < 10; i++)
    {
        uint32_t ticks = __int(3);
        char buffer[13];
        get_digits(ticks, buffer, 10);
        __int(0, buffer);
        sleep(1000);
    }
}