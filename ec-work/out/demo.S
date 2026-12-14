.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 14952
jal ecFn3
ecDone:
jmp 0
ecFn0:
lim l4 12
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 1
lim l2 8
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 4
sum l2 g30 l2
sln l2 l0
ecL1:
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
sub l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL6 l4 g27
and l4 l1 g26
jne ecL3 l4 g27
jmp ecL4
ecL6:
jlt ecL3 l1 l0
ecL4:
mov l0 g27
jmp ecL5
ecL3:
mov l0 g28
ecL5:
jeq ecL2 l0 g27
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
jal ecUMul
lim l2 8
sum l2 g30 l2
sln l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL1
ecL2:
lim l2 8
sum l2 g30 l2
lln l0 l2
mov g31 l0
jmp ecL0
ecL0:
pop ra
sum g29 g29 g28
lim l4 12
sum g30 g30 l4
ret
ecFn1:
lim l4 24
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
lim l2 8
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 4
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 0
lim l2 12
sum l2 g30 l2
sln l2 l0
ecL8:
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL13 l4 g27
and l4 l1 g26
jeq ecL10 l4 g27
jmp ecL11
ecL13:
jgt ecL10 l1 l0
ecL11:
mov l0 g27
jmp ecL12
ecL10:
mov l0 g28
ecL12:
jeq ecL9 l0 g27
lim l2 8
sum l2 g30 l2
lby l0 l2
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
mov l0 g31
lim l2 16
sum l2 g30 l2
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 16
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jeq ecMathFault l0 g27
jne ecL14 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL14:
div l0 l1 l0
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l2 20
sum l2 g30 l2
lln l0 l2
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 48
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 16
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sub l0 l1 l0
mov l2 g30
sln l2 l0
lim l2 8
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l4 255
and l0 l0 l4
lim l2 8
sum l2 g30 l2
sby l2 l0
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 12
sum l2 g30 l2
sln l2 l0
jmp ecL8
ecL9:
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 13
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 10
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 2
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
ecL7:
pop ra
sum g29 g29 g28
lim l4 24
sum g30 g30 l4
ret
ecFn2:
lim l4 12
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
int 3
mov l0 g31
lim l2 4
sum l2 g30 l2
sln l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1000
pop l1
sum g29 g29 g28
jal ecUMul
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 8
sum l2 g30 l2
sln l2 l0
ecL16:
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL21 l4 g27
and l4 l1 g26
jeq ecL18 l4 g27
jmp ecL19
ecL21:
jlt ecL18 l1 l0
ecL19:
mov l0 g27
jmp ecL20
ecL18:
mov l0 g28
ecL20:
jeq ecL17 l0 g27
int 3
mov l0 g31
lim l2 4
sum l2 g30 l2
sln l2 l0
jmp ecL16
ecL17:
ecL15:
pop ra
sum g29 g29 g28
lim l4 12
sum g30 g30 l4
ret
ecFn3:
lim l4 24
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 0
mov l2 g30
sln l2 l0
ecL23:
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL28 l4 g27
and l4 l1 g26
jne ecL25 l4 g27
jmp ecL26
ecL28:
jlt ecL25 l1 l0
ecL26:
mov l0 g27
jmp ecL27
ecL25:
mov l0 g28
ecL27:
jeq ecL24 l0 g27
int 3
mov l0 g31
lim l2 4
sum l2 g30 l2
sln l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l2 8
sum l2 g30 l2
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 0
sum g29 g29 g28
lim l0 1000
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
mov l2 g30
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL23
ecL24:
ecL22:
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
ecUMul:
mov l10 l1
mov l11 l0
mov l0 g27
ecMulLoop:
jeq ecMulDone l11 g27
and l12 l11 g28
jeq ecMulSkip l12 g27
mov l1 l10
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
ecMulSkip:
shl l10 l10 g28
shr l11 l11 g28
jmp ecMulLoop
ecMulDone:
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
