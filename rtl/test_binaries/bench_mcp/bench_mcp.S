.text: base 1000h
// EMCU benchmark MCP SIZE DST SRC. Standalone dopo reset.
// Occupa il posto del firmware. Nessuna INT, nessun accesso allo stack.
// Distruttivo su C000..CFFF, F000..22BFF, 30000..30FFF e VRAM.
// UART ASCII: ID, 5 tempi grezzi in us (7 cifre), OK oppure FAIL.
// Un warm-up per prova. Verifica finale fuori tempo. Stop su mismatch.
// A misura due LLN consecutive. B misura la copia vuota con sentinella.
// K usa 4096 byte, multiplo di 4. L fa una copia contigua di 320*240.
// g0 timer, g1 UART, g2 zero, g3 uno, g4 quattro, g5 spazio
lim g0 F7000000h
lim g1 F6000000h
lim g2 0
lim g3 1
lim g4 4
lim g5 32

// Prepara sorgenti distinte con un pattern variabile.
lim l0 F000h
lim l1 22C00h
lim l2 13579BDFh
lim l3 01030507h
fillSrc:
sln l0 l2
sum l2 l2 l3
sum l0 l0 g4
jne fillSrc l0 l1

// g6 identificativo, g7 N, g8 dst, g9 src, g10 continuazione
testA:
// Timer only
lim g6 'A'
lim g7 0
lim g8 F0040000h
lim g9 10000h
lim g10 testB
jmp runCase

testB:
// MCP N=0
lim g6 'B'
lim g7 0
lim g8 F0040000h
lim g9 10000h
lim g10 testC
jmp runCase

testC:
// SDRAM -> VRAM, blocco contiguo
lim g6 'C'
lim g7 256
lim g8 F0040000h
lim g9 10000h
lim g10 testD
jmp runCase

testD:
// M9K -> VRAM
lim g6 'D'
lim g7 4096
lim g8 F0040000h
lim g9 F000h
lim g10 testE
jmp runCase

testE:
// SDRAM -> VRAM
lim g6 'E'
lim g7 4096
lim g8 F0040000h
lim g9 10000h
lim g10 testF
jmp runCase

testF:
// M9K -> M9K
lim g6 'F'
lim g7 4096
lim g8 C000h
lim g9 F000h
lim g10 testG
jmp runCase

testG:
// M9K -> SDRAM
lim g6 'G'
lim g7 4096
lim g8 30000h
lim g9 F000h
lim g10 testH
jmp runCase

testH:
// SDRAM -> M9K
lim g6 'H'
lim g7 4096
lim g8 C000h
lim g9 10000h
lim g10 testI
jmp runCase

testI:
// SDRAM -> SDRAM
lim g6 'I'
lim g7 4096
lim g8 30000h
lim g9 10000h
lim g10 testJ
jmp runCase

testJ:
// Sorgente a cavallo M9K/SDRAM, indirizzi dispari
lim g6 'J'
lim g7 257
lim g8 F0040001h
lim g9 FF81h
lim g10 testK
jmp runCase

testK:
// Software LLN/SLN, SDRAM -> VRAM
lim g6 'K'
lim g7 4096
lim g8 F0040000h
lim g9 10000h
lim g10 testL
jmp runCase

testL:
// SDRAM -> VRAM intera
lim g6 'L'
lim g7 76800
lim g8 F0040000h
lim g9 10000h
lim g10 finish
jmp runCase

runCase:
sby g1 g6
lim g11 6
lim g12 'A'
lim g13 'K'
lim g14 6
repeatCase:
// Ultima prova con destinazione avvelenata per rilevare copie omesse.
jne startSample g11 g3
mov l0 g9
mov l1 g8
mov l2 g7
lim l3 FFFFFFFFh
jeq sentinel l2 g2
poison:
jlt poisonTail l2 g4
lln l4 l0
xor l4 l4 l3
sln l1 l4
sum l0 l0 g4
sum l1 l1 g4
sub l2 l2 g4
jne poison l2 g2
jmp startSample
poisonTail:
lby l4 l0
xor l4 l4 l3
sby l1 l4
sum l0 l0 g3
sum l1 l1 g3
sub l2 l2 g3
jne poisonTail l2 g2
jmp startSample
sentinel:
lim l4 5AA5C33Ch
sln g8 l4

startSample:
jeq timerOnly g6 g12
jeq software g6 g13
lln l6 g0
mcp g7 g8 g9
lln l7 g0
jmp sampled
timerOnly:
lln l6 g0
lln l7 g0
jmp sampled
software:
mov l0 g9
mov l1 g8
sum l2 l0 g7
lln l6 g0
copyLoop:
lln l3 l0
sln l1 l3
sum l0 l0 g4
sum l1 l1 g4
jne copyLoop l0 l2
lln l7 g0

sampled:
jeq nextSample g11 g14
sub l8 l7 l6
sby g1 g5
// Stampa in decimale senza DIV. Limite 9999999 us.
lim l9 10000000
jlt printTime l8 l9
jmp fail
printTime:
lim l9 1000000
jal digit
lim l9 100000
jal digit
lim l9 10000
jal digit
lim l9 1000
jal digit
lim l9 100
jal digit
lim l9 10
jal digit
lim l9 1
jal digit
nextSample:
sub g11 g11 g3
jne repeatCase g11 g2

// Verifica integrale dopo la quinta misura.
mov l0 g9
mov l1 g8
mov l2 g7
jeq checkZero l2 g2
checkWords:
jlt checkTail l2 g4
lln l3 l0
lln l4 l1
jne fail l3 l4
sum l0 l0 g4
sum l1 l1 g4
sub l2 l2 g4
jne checkWords l2 g2
jmp pass
checkTail:
lby l3 l0
lby l4 l1
jne fail l3 l4
sum l0 l0 g3
sum l1 l1 g3
sub l2 l2 g3
jne checkTail l2 g2
jmp pass
checkZero:
lim l3 5AA5C33Ch
lln l4 g8
jne fail l3 l4

pass:
sby g1 g5
lim l0 'O'
sby g1 l0
lim l0 'K'
sby g1 l0
jal newline
jrg g10

digit:
lim l10 48
digitLoop:
jlt sendDigit l8 l9
sub l8 l8 l9
sum l10 l10 g3
jmp digitLoop
sendDigit:
sby g1 l10
ret

newline:
lim l0 13
sby g1 l0
lim l0 10
sby g1 l0
ret

fail:
sby g1 g5
lim l0 'F'
sby g1 l0
lim l0 'A'
sby g1 l0
lim l0 'I'
sby g1 l0
lim l0 'L'
sby g1 l0
jal newline
finish:
jmp finish

