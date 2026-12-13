void main()
{
    *(volatile uint16_t*)0xF0060000 = 0xF00;
}