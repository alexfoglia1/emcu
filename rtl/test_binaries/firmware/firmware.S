// EMCU - firmware residente. Avviare una volta prima della app eC.
// ABI eC: g27=0, g28=1, g29=slot liberi, g31=risultato.
// Le ISR usano solo registri locali temporanei. Nessun JAL interno tra ISR.
// INT scrive ra. Ogni ISR consuma i propri argomenti e torna con RET.

.data: base 3000h
.font [file:///font.bin]
.palette [file:///palette_font.bin]
.title string     "EMCU MODULAR COMPUTING UNIT"
.memory string    "MEMORY: 65600 KB"
.ready string     "SYSTEM READY."
.testMK string    "TEST M9K"
.testSDRAM string "TEST SDRAM" 
.testPSPAD string "TEST PAD"
.testPassed string "OK"
.testFailure string "FAIL"
.dot string ". "
.newline string "\r\n"

.text: base 1000h
lim fp 5000h
lim g30 5000h
lim g29 400h
lim g28 1
lim g27 0
lim g26 80000000h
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
lim l0 IVT(9)
lim l1 fwVPrint
sln l0 l1

// Inizializzo Palette con ISR
lim l0 palette
lim l1 256
lim l2 2
psh l0
psh l1
sub g29 g29 l2
int 04h

// Pulisco VRAM con la ISR
int 07h
lim l0 0
lim l1 320 
lim l2 240
lim l3 5
psh l0
psh l0
psh l0
psh l1
psh l2
sub g29 g29 l3
int 06h


// Power-On Self Test
//
// g0 = stringa da stampare
// g1 = coordinata X
// g2 = coordinata Y
// g3 = indirizzo di ritorno dalla stampa
// g4 = coordinata X del prossimo punto
// g5 = indirizzo del prossimo test
// g6 = errore memoria
// g8 = indirizzo memoria sotto test

lim g6 0

// TITLE
lim g0 title
lim g2 8
lim g5 fwPostMemory
jmp fwPostLine

// MEMORY
fwPostMemory:
lim g0 memory
lim g2 24
lim g5 fwPostM9K
jmp fwPostLine

// --------------------------------------------------
// TEST M9K
// --------------------------------------------------

fwPostM9K:
lim g0 testMK
lim g2 40
lim g5 fwPostSDRAM
lim g8 F000h
lim g3 fwPostLong
jmp fwPostLabel

// --------------------------------------------------
// TEST SDRAM
// --------------------------------------------------

fwPostSDRAM:
lim g0 testSDRAM
lim g2 56
lim g5 fwPostPad
lim g8 10000h
lim g3 fwPostBanks
jmp fwPostLabel

// Verifica indipendenza dei quattro bank.
// Ogni bank contiene 16 MiB.
// Scrivo come pattern indirizzo stesso.

fwPostBanks:
lim l0 10000h
lim l1 1000000h
lim l2 4010000h
lim l3 400FFFCh
lim l4 DEADBEEFh

fwPostWriteBanks:
sln l0 l0
sum l0 l0 l1
jne fwPostWriteBanks l0 l2

// Ultima longword SDRAM
sln l3 l4

// Rileggo tutti i bank dopo averli scritti
mov l0 g8

fwPostReadBanks:
lln l5 l0
jne fwPostMemFail l5 l0
sum l0 l0 l1
jne fwPostReadBanks l0 l2

// Verifica ultima longword SDRAM
lln l5 l3
jne fwPostMemFail l5 l4

// --------------------------------------------------
// TEST COMUNE M9K E SDRAM
// --------------------------------------------------

// Test 32 bit
fwPostLong:
lim g3 fwPostLongExec
jmp fwPostDot

fwPostLongExec:
lim l1 CAFEBABEh
sln g8 l1
lln l5 g8
jne fwPostMemFail l5 l1

lim g3 fwPostWord
jmp fwPostDot

// Test 16 bit
fwPostWord:
lim l1 A0A1h
lim l2 CAFEA0A1h
swd g8 l1
lln l5 g8
jne fwPostMemFail l5 l2

lim g3 fwPostByte
jmp fwPostDot

// Test 8 bit, byte pari
fwPostByte:
lim l1 CDh
lim l2 CAFEA0CDh
sby g8 l1
lln l5 g8
jne fwPostMemFail l5 l2

// Test 8 bit, byte dispari
sum l0 g8 g28
lim l1 42h
lim l2 CAFE42CDh
sby l0 l1
lln l5 g8
jne fwPostMemFail l5 l2

jmp fwPostOK

// --------------------------------------------------
// TEST PSPAD
// --------------------------------------------------

fwPostPad:
lim g0 testPSPAD
lim g2 72
lim g5 fwPostEnd
lim g3 fwPostPadStart
jmp fwPostLabel

fwPostPadStart:
lim g3 fwPostPadExec
jmp fwPostDot

fwPostPadExec:
lim l0 F8000001h
lby l1 l0
jne fwPostFail l1 g27

// --------------------------------------------------
// RISULTATO TEST
// --------------------------------------------------

fwPostOK:
lim g0 testPassed

lim g9 16836
lim g10 120000
lim g11 fwPostResult
jmp fwPostBeep

fwPostMemFail:
mov g6 g28

fwPostFail:
lim g0 testFailure

lim g9 5618
lim g10 300000
lim g11 fwPostResult
jmp fwPostBeep

fwPostResult:
lim g1 152
lim g3 fwPostNL
jmp fwPostPrint

// --------------------------------------------------
// FINE POST
// --------------------------------------------------

fwPostEnd:
jne fwPostBoot g6 g27

lim g0 ready
lim g2 88
lim g5 fwStartupSound
jmp fwPostLine

fwStartupSound:
lim g9 11237
lim g10 80000
lim g11 fwStartupSound2
jmp fwPostBeep

fwStartupSound2:
lim g9 14157
lim g10 80000
lim g11 fwStartupSound3
jmp fwPostBeep

fwStartupSound3:
lim g9 16836
lim g10 250000
lim g11 fwPostBoot
jmp fwPostBeep

// --------------------------------------------------
// STAMPA RIGA COMPLETA
// --------------------------------------------------

fwPostLine:
lim g1 8
lim g3 fwPostNL
jmp fwPostPrint

fwPostNL:
lim l0 newline
psh l0
sub g29 g29 g28
int 00h
jrg g5

// Ritorno al bootloader
fwPostBoot:
jmp 0

// --------------------------------------------------
// STAMPA NOME TEST
// --------------------------------------------------

fwPostLabel:
lim g1 8
lim g4 104
jmp fwPostPrint

// --------------------------------------------------
// STAMPA PUNTO DI AVANZAMENTO
// --------------------------------------------------

fwPostDot:
lim g0 dot
mov g1 g4
lim l0 16
sum g4 g4 l0

lim g9 7079
lim g10 35000
lim g11 fwPostDotPause
jmp fwPostBeep

fwPostDotPause:
lim g9 0
lim g10 65000
lim g11 fwPostPrint
jmp fwPostBeep

// --------------------------------------------------
// STAMPA COMUNE UART + VRAM
// --------------------------------------------------

fwPostPrint:
psh g0
sub g29 g29 g28
int 00h

lim l0 font
lim l1 4

psh g0
psh l0
psh g1
psh g2
sub g29 g29 l1
int 09h

jrg g3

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
lim l3 F0060000h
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
mov l15 g27
pop l4
pop l3
pop l2
pop l1
pop l0
lim l9 5
sum g29 g29 l9

fwRectExec:
mov g31 g27
lim l9 FFFFh
and l1 l1 l9
and l2 l2 l9
and l3 l3 l9
and l4 l4 l9

lim l7 320
lim l10 240
jgt fwCopyDone l1 l7
jgt fwCopyDone l2 l10
sub l5 l7 l1
jlt fwWidthReady l5 l3
mov l5 l3

fwWidthReady:
sub l10 l10 l2
jlt fwHeightReady l4 l10
mov l4 l10

fwHeightReady:
jeq fwCopyDone l5 g27
jeq fwCopyDone l4 g27
mul g31 l5 l4
mul l6 l2 l7
sum l6 l6 l1
lim l9 F0040000h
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
jmp fwCopyDone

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

fwCopyDone:
jne fwVPrintNext l15 g27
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
lim l2 FFFFh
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

// INT 9 - vprintf(char* s, uint8_t* font, uint16_t x, uint16_t y)
// Font 8x8, ASCII 32..126

fwVPrint:
pop l19                 // y
pop l18                 // x
pop l17                 // font
pop l16                 // string
lim l9 4
sum g29 g29 l9

mov l15 g28             // Abilita ritorno da fwCopyDone
mov l31 l18             // Salva X originale

lim l21 32              // ASCII space
lim l22 126             // ASCII tilde
lim l23 8               // Character width
lim l24 8               // Character height
lim l25 64              // Character size
lim l26 320             // Screen width
lim l27 240             // Screen height
lim l28 10              // LF
lim l29 13              // CR

// Controllo coordinate iniziali
jgt fwVPrintDone l18 l26
jeq fwVPrintDone l18 l26
jgt fwVPrintDone l19 l27
jeq fwVPrintDone l19 l27

fwVPrintLoop:
lby l20 l16
jeq fwVPrintDone l20 g27
sum l16 l16 g28

jeq fwVPrintNewLine l20 l28
jeq fwVPrintCR l20 l29

// Scarta caratteri non stampabili
jlt fwVPrintLoop l20 l21
jgt fwVPrintLoop l20 l22

// Calcolo indirizzo glifo
sub l30 l20 l21
mul l30 l30 l25
sum l0 l17 l30

// Preparo fwRectExec
mov l1 l18
mov l2 l19
mov l3 l23
mov l4 l24
mov l8 g27
jmp fwRectExec

fwVPrintNext:
sum l18 l18 l23
jlt fwVPrintLoop l18 l26

fwVPrintNewLine:
mov l18 l31
sum l19 l19 l24
jlt fwVPrintLoop l19 l27
jmp fwVPrintDone

fwVPrintCR:
mov l18 l31
jmp fwVPrintLoop

fwVPrintDone:
mov l15 g27
ret

// g9  = tone
// g10 = durata in us
// g11 = indirizzo di ritorno

fwPostBeep:
lim l0 FA000000h
swd l0 g9

psh g10
sub g29 g29 g28
int 08h

lim l0 FA000000h
swd l0 g27

jrg g11

fwEnd:
nop
