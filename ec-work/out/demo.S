.data: base 32768
.ecdata0 byte [69,77,67,85,32,102,105,114,109,119,97,114,101,32,105,110,32,101,67,58,32,0,13,10,83,101,110,100,32,111,110,101,32,98,121,116,101,32,62,32,0,0,0,0]
.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 32812
jal ecFn0
ecDone:
jmp 0
ecFn0:
lim l4 44
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
mov l2 g30
lim l1 32768
lim l3 22
ecL1:
lby l0 l1
sby l2 l0
sum l1 l1 g28
sum l2 l2 g28
sub l3 l3 g28
jne ecL1 l3 g27
lim l2 22
sum l2 g30 l2
lim l1 32790
lim l3 19
ecL2:
lby l0 l1
sby l2 l0
sum l1 l1 g28
sum l2 l2 g28
sub l3 l3 g28
jne ecL2 l3 g27
mov l2 g30
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 0
sum g29 g29 g28
lim l0 42
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 2
sum g29 g29 g28
lim l2 22
sum l2 g30 l2
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 0
sum g29 g29 g28
int 1
mov l0 g31
lim l4 255
and l0 l0 l4
lim l2 41
sum l2 g30 l2
sby l2 l0
lim l2 41
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 3
sum g29 g29 g28
lim l0 13
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 3
sum g29 g29 g28
lim l0 10
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 3
sum g29 g29 g28
ecL0:
pop ra
sum g29 g29 g28
lim l4 44
sum g30 g30 l4
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
