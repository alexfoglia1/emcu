.text: base 131072
lim fp 524288
lim g30 524288
lim g29 16662528
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 135999
jal ecFn1
ecDone:
jmp 0
ecFn0:
lim l4 24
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
lim l0 0
lim l4 13
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL1 l0 l4
jmp ecIndexFault
ecL1:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 48
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l0 1
lim l4 13
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL2 l0 l4
jmp ecIndexFault
ecL2:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 120
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l0 0
lim l2 20
sum l2 g30 l2
sln l2 l0
ecL3:
lim l2 20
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
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 7
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 20
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
lim l4 31
and l5 l0 l4
jne ecMathFault l5 l0
shr l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 15
pop l1
sum g29 g29 g28
and l0 l1 l0
lim l4 255
and l0 l0 l4
lim l2 17
sum l2 g30 l2
sby l2 l0
lim l2 17
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL14 l4 g27
and l4 l1 g26
jne ecL11 l4 g27
jmp ecL12
ecL14:
jlt ecL11 l1 l0
ecL12:
mov l0 g27
jmp ecL13
ecL11:
mov l0 g28
ecL13:
jeq ecL9 l0 g27
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l4 13
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL15 l0 l4
jmp ecIndexFault
ecL15:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 17
sum l2 g30 l2
lby l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
jmp ecL10
ecL9:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l4 13
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL16 l0 l4
jmp ecIndexFault
ecL16:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 65
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 17
sum l2 g30 l2
lby l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
ecL10:
lim l2 20
sum l2 g30 l2
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL3
ecL4:
lim l0 10
lim l4 13
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL17 l0 l4
jmp ecIndexFault
ecL17:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 13
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l0 11
lim l4 13
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL18 l0 l4
jmp ecIndexFault
ecL18:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 10
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l0 12
lim l4 13
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL19 l0 l4
jmp ecIndexFault
ecL19:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l2 4
sum l2 g30 l2
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 0
mov l0 g31
ecL0:
pop ra
sum g29 g29 g28
lim l4 24
sum g30 g30 l4
ret
ecFn1:
lim l4 4
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 65536
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 3735928559
pop l2
sum g29 g29 g28
sln l2 l0
lim l0 65536
mov l2 l0
lln l0 l2
mov l2 g30
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 65536
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
sum l0 l1 l0
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 66
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l0 65536
mov l2 l0
lln l0 l2
mov l2 g30
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 67174396
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 3405691582
pop l2
sum g29 g29 g28
sln l2 l0
lim l0 67174396
mov l2 l0
lln l0 l2
mov l2 g30
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
ecL20:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
