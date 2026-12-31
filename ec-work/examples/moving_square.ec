#define INT_FILL    6
#define INT_VBLANK  7

void main()
{
    uint16_t x = 0;

    while (1)
    {
        __int(INT_VBLANK);

        __int(INT_FILL, 0, x, 112, 16, 16);

        x++;

        if (x > 304)
        {
            x = 0;
        }

        __int(INT_FILL, 1, x, 112, 16, 16);
    }
}