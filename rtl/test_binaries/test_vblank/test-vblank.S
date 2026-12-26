.text: base 1000h

lim l0 F9000000h // VBLANK
lim l1 F6000000h // UART IO
lim l2 F0040000h // VRAM BASE

lim l3 4
lim l14 B0h
lim l15 BAh
lim l16 FEh
lim l17 77h

lim l6 0

lim g0 0         // Byte trasferiti
lim g1 ABh       // Byte da trasferire
lim g2 8         // Shift size

// Aspetto VBLANK basso
wait_low:
lby l5 l0
jne wait_low l5 l6

// Aspetto primo fronte di salita
wait_high:
lby l5 l0
jeq wait_high l5 l6

// Trasferisco durante VBLANK alto
transfer_high:
sln l2 g1
sum g0 g0 l3
sum l2 l2 l3
lby l5 l0
jne transfer_high l5 l6

// Trasferisco durante VBLANK basso
transfer_low:
sln l2 g1
sum g0 g0 l3
sum l2 l2 l3
lby l5 l0
jeq transfer_low l5 l6

// Secondo fronte di salita raggiunto
done:
sby l1 l14
sby l1 l15
sby l1 l16
sby l1 l17

sby l1 g0
shr g0 g0 g2
sby l1 g0
shr g0 g0 g2
sby l1 g0
shr g0 g0 g2
sby l1 g0

jmp 0