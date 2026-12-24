.text: base 4096
// EMCU - firmware residente. Avviare una volta prima della app eC.
// ABI eC: g27=0, g28=1, g29=slot liberi, g31=risultato.
// Le ISR usano solo registri locali temporanei. Nessun JAL interno.
// INT scrive ra. Ogni ISR consuma i propri argomenti e torna con RET.
lim fp 61440
lim g30 61440
lim g29 1024
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 fwEnd

lim l0 IVT(0)
lim l1 fwPrint
sln l0 l1
lim l0 IVT(1)
lim l1 fwGet
sln l0 l1
lim l0 IVT(2)
lim l1 fwPut
sln l0 l1
lim l0 IVT(3)
lim l1 fwTicks
sln l0 l1
lim l0 IVT(4)
lim l1 fwPalette
sln l0 l1
lim l0 IVT(5)
lim l1 fwCopy
sln l0 l1
lim l0 IVT(6)
lim l1 fwFill
sln l0 l1
lim l0 IVT(7)
lim l1 fwVBlank
sln l0 l1
lim l0 IVT(8)
lim l1 fwSleep
sln l0 l1

// Palette RGB444, colore i = i * 16. Due colori per SLN.
lim l0 4026925056
lim l1 1048576
lim l2 2097184
lim l3 4
lim l4 4026925568
fwInitPal:
sln l0 l1
sum l1 l1 l2
sum l0 l0 l3
jne fwInitPal l0 l4
jmp 0

// INT 0 - printf(char *s)
fwPrint:
pop l0
sum g29 g29 g28
lim l1 F6000000h
fwPrintNext:
lby l2 l0
jeq fwReturn l2 g27
sby l1 l2
sum l0 l0 g28
jmp fwPrintNext

// INT 1 - getchar()
fwGet:
lim l0 F6000001h
lim l1 F6000000h
fwGetWait:
lby l2 l0
jeq fwGetWait l2 g27
lby g31 l1
ret

// INT 2 - putchar(char c)
fwPut:
pop l0
sum g29 g29 g28
lim l1 F6000000h
sby l1 l0
ret

// INT 3 - getticks()
fwTicks:
lim l0 F7000000h
lln g31 l0
ret

// INT 4 - load_palette(uint16_t *palette, int n)
// JGT e JLT confrontano unsigned. Escludi i negativi prima del clamp.
fwPalette:
pop l1
pop l0
lim l2 2
sum g29 g29 l2
and l3 l1 g26
jne fwReturn l3 g27
jeq fwReturn l1 g27
lim l3 256
jlt fwPalReady l1 l3
mov l1 l3
fwPalReady:
lim l3 4026925056
lim l4 4
lim l5 3
and l5 l0 l5
jne fwPalWord l5 g27
fwPalPair:
jlt fwPalWord l1 l2
lln l6 l0
sln l3 l6
sum l0 l0 l4
sum l3 l3 l4
sub l1 l1 l2
jne fwPalPair l1 g27
ret
fwPalWord:
lwd l6 l0
swd l3 l6
sum l0 l0 l2
sum l3 l3 l2
sub l1 l1 g28
jne fwPalWord l1 g27
ret

// INT 5 - load_vram(img,x,y,w,h)
// INT 6 - reset_vram(color,x,y,w,h)
// l0 sorgente o colore, l1 x, l2 y, l3 passo sorgente, l4 righe
// l5 larghezza visibile, l6 destinazione, l7 passo video, l8 modo
fwCopy:
mov l8 g27
jmp fwRect
fwFill:
mov l8 g28
fwRect:
pop l4
pop l3
pop l2
pop l1
pop l0
lim l9 5
sum g29 g29 l9
mov g31 g27
lim l9 65535
and l1 l1 l9
and l2 l2 l9
and l3 l3 l9
and l4 l4 l9
lim l7 320
lim l10 240
jgt fwReturn l1 l7
jgt fwReturn l2 l10
sub l5 l7 l1
jlt fwWidthReady l5 l3
mov l5 l3
fwWidthReady:
sub l10 l10 l2
jlt fwHeightReady l4 l10
mov l4 l10
fwHeightReady:
jeq fwReturn l5 g27
jeq fwReturn l4 g27
mul g31 l5 l4
mul l6 l2 l7
sum l6 l6 l1
lim l9 4026793984
sum l6 l6 l9

// l9=4, l10=16. Passi dopo i primi 12 byte del percorso da 16.
lim l9 4
lim l10 16
lim l11 3
jne fwFillSetup l8 g27
orr l12 l0 l6
orr l12 l12 l3
and l12 l12 l11
jne fwCopyBytes l12 g27
jne fwCopyGeneral l5 l10
lim l11 308
lim l12 12
sub l12 l3 l12
fwCopy16:
lln l13 l0
sln l6 l13
sum l0 l0 l9
sum l6 l6 l9
lln l13 l0
sln l6 l13
sum l0 l0 l9
sum l6 l6 l9
lln l13 l0
sln l6 l13
sum l0 l0 l9
sum l6 l6 l9
lln l13 l0
sln l6 l13
sum l0 l0 l12
sum l6 l6 l11
sub l4 l4 g28
jne fwCopy16 l4 g27
ret

// Copia generale. Ogni riga riparte da img + j*w anche con clipping.
fwCopyGeneral:
and l11 l5 l11
sub l12 l5 l11
jmp fwCopySteps
fwCopyBytes:
mov l12 g27
mov l11 l5
fwCopySteps:
sub l7 l7 l5
sub l3 l3 l5
fwCopyRow:
sum l14 l6 l12
jeq fwCopyTail l12 g27
fwCopyLong:
lln l13 l0
sln l6 l13
sum l0 l0 l9
sum l6 l6 l9
jne fwCopyLong l6 l14
jeq fwCopyNext l11 g27
fwCopyTail:
sum l14 l6 l11
fwCopyByte:
lby l13 l0
sby l6 l13
sum l0 l0 g28
sum l6 l6 g28
jne fwCopyByte l6 l14
fwCopyNext:
sum l0 l0 l3
sum l6 l6 l7
sub l4 l4 g28
jne fwCopyRow l4 g27
ret

// Replica indice nei quattro byte senza overflow signed.
fwFillSetup:
lim l12 255
and l0 l0 l12
lim l12 8
shl l13 l0 l12
orr l0 l0 l13
shl l13 l0 l10
orr l0 l0 l13
and l12 l6 l11
jne fwFillBytes l12 g27
jne fwFillGeneral l5 l10
lim l11 308
fwFill16:
sln l6 l0
sum l6 l6 l9
sln l6 l0
sum l6 l6 l9
sln l6 l0
sum l6 l6 l9
sln l6 l0
sum l6 l6 l11
sub l4 l4 g28
jne fwFill16 l4 g27
ret

fwFillGeneral:
and l11 l5 l11
sub l12 l5 l11
jmp fwFillSteps
fwFillBytes:
mov l12 g27
mov l11 l5
fwFillSteps:
sub l7 l7 l5
fwFillRow:
sum l14 l6 l12
jeq fwFillTail l12 g27
fwFillLong:
sln l6 l0
sum l6 l6 l9
jne fwFillLong l6 l14
jeq fwFillNext l11 g27
fwFillTail:
sum l14 l6 l11
fwFillByte:
sby l6 l0
sum l6 l6 g28
jne fwFillByte l6 l14
fwFillNext:
sum l6 l6 l7
sub l4 l4 g28
jne fwFillRow l4 g27
fwReturn:
ret

// INT 7 - aspetta un nuovo fronte 0 -> 1 di VBLANK.
fwVBlank:
lim l0 F9000000h
fwWaitLow:
lby l1 l0
jne fwWaitLow l1 g27
fwWaitHigh:
lby l1 l0
jeq fwWaitHigh l1 g27
ret

// INT 8 - sleep(us). Differenza modulo 2^32 in due meta da 16 bit.
// Sottrazione con prestito per evitare overflow signed della ALU.
fwSleep:
pop l0
sum g29 g29 g28
jeq fwReturn l0 g27
lim l1 F7000000h
lim l2 65535
lim l3 16
lln l4 l1
shr l5 l4 l3
and l4 l4 l2
fwSleepPoll:
lln l6 l1
shr l7 l6 l3
and l6 l6 l2
sub l7 l7 l5
sub l6 l6 l4
jgt fwBorrow l6 l2
fwElapsed:
shl l7 l7 l3
orr l7 l7 l6
jlt fwSleepPoll l7 l0
ret
fwBorrow:
sub l7 l7 g28
and l6 l6 l2
jmp fwElapsed
fwEnd:
nop
