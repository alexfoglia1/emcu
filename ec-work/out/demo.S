.data: base 32768
.ecdata0 byte [69,83,67,32,116,111,32,101,120,105,116,10,0,0,0,0]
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
jmp 0
ecFn0:
lim l4 24
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 4026793984
mov l2 g30
sln l2 l0
lim l0 240
lim l2 4
sum l2 g30 l2
sln l2 l0
ecL1:
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecL2 l0 g27
lim l0 0
lim l2 8
sum l2 g30 l2
sln l2 l0
ecL3:
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL8 l4 g27
and l4 l1 g26
jne ecL5 l4 g27
jmp ecL6
ecL8:
jlt ecL5 l1 l0
ecL6:
mov l0 g27
jmp ecL7
ecL5:
mov l0 g28
ecL7:
jeq ecL4 l0 g27
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
pop l1
sum g29 g29 g28
mul l0 l1 l0
lim l2 12
sum l2 g30 l2
sln l2 l0
lim l0 10
lim l2 16
sum l2 g30 l2
sln l2 l0
ecL9:
lim l2 16
sum l2 g30 l2
lln l0 l2
jeq ecL10 l0 g27
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 4
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l2 12
sum l2 g30 l2
lln l0 l2
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 16
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL9
ecL10:
lim l2 8
sum l2 g30 l2
lln l0 l2
sum l0 l0 g28
sln l2 l0
jmp ecL3
ecL4:
lim l2 4
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL1
ecL2:
lim l2 32768
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 0
sum g29 g29 g28
ecL11:
lim l0 1
jeq ecL12 l0 g27
int 1
mov l0 g31
lim l4 255
and l0 l0 l4
lim l2 20
sum l2 g30 l2
sby l2 l0
lim l2 20
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 27
pop l1
sum g29 g29 g28
jeq ecL15 l1 l0
ecL16:
mov l0 g27
jmp ecL17
ecL15:
mov l0 g28
ecL17:
jeq ecL13 l0 g27
jmp ecL0
ecL13:
lim l2 20
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 3
sum g29 g29 g28
jmp ecL11
ecL12:
ecL0:
pop ra
sum g29 g29 g28
lim l4 24
sum g30 g30 l4
ret
ecUAdd:
lim l4 65535
lim l5 16
and l6 l1 l4
and l7 l0 l4
shr l8 l1 l5
shr l9 l0 l5
sum l6 l6 l7
sum l8 l8 l9
shr l7 l6 l5
sum l8 l8 l7
and l6 l6 l4
shl l8 l8 l5
orr l0 l8 l6
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
