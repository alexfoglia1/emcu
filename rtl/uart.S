.text: base 0
nop
lim l7 1
lim l0 10
lim g1 20
sum l2 l0 g1
sum g3 l2 l0
lim g4 40
sub g5 g4 l0
lim l10 4096
uart:
lim l11 97
sby l10 l11
sum l11 l11 l7
sby l10 l11
sum l11 l11 l7
sby l10 l11
sub l11 l11 l7
sby l10 l11
jmp uart