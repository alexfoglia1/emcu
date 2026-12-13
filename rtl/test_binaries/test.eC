#define PRINTF 0

char saluto[] = "Ciao, ";

void main()
{
    char nome[16] = "EMCU!\r\n";

    __int(PRINTF, saluto);
    __int(PRINTF, nome);
}