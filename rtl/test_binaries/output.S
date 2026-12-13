.data: base 32768
.ecdata0 byte [67,105,97,111,44,32,0,0,69,77,67,85,33,13,10,0]
.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 32784
jal ecFn0
ecDone:
jmp ecDone
ecFn0:
lim l4 16
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
mov l2 g30
lim l1 32776
lim l3 8
ecL1:
lby l0 l1
sby l2 l0
sum l1 l1 g28
sum l2 l2 g28
sub l3 l3 g28
jne ecL1 l3 g27
lim l3 8
ecL2:
sby l2 g27
sum l2 l2 g28
sub l3 l3 g28
jne ecL2 l3 g27
lim l2 32768
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 0
sum g29 g29 g28
mov l2 g30
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 0
sum g29 g29 g28
ecL0:
pop ra
sum g29 g29 g28
lim l4 16
sum g30 g30 l4
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
