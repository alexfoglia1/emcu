.data: base 32768
.ecdata0 byte [69,77,67,85,32,101,99,104,111,32,40,69,83,67,32,116,111,32,101,120,105,116,41,13,10,0,0,0]
.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 32796
jal ecFn3
ecDone:
jmp 0
ecFn0:
lim l4 4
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
lim l0 65536
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
mov l2 g30
lby l0 l2
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
ecL0:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecFn1:
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
ecL2:
lim l0 65537
mov l2 l0
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL4 l1 l0
ecL5:
mov l0 g27
jmp ecL6
ecL4:
mov l0 g28
ecL6:
jeq ecL3 l0 g27
jmp ecL2
ecL3:
lim l0 65536
mov l2 l0
lby l0 l2
lim l4 255
and l0 l0 l4
mov g31 l0
jmp ecL1
ecL1:
pop ra
sum g29 g29 g28
ret
ecFn2:
lim l4 4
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
ecL8:
mov l2 g30
lln l0 l2
mov l2 l0
lby l0 l2
jeq ecL9 l0 g27
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 1
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
lby l0 l2
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
jmp ecL8
ecL9:
ecL7:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecFn3:
lim l4 28
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
mov l2 g30
lim l1 32768
lim l3 26
ecL11:
lby l0 l1
sby l2 l0
sum l1 l1 g28
sum l2 l2 g28
sub l3 l3 g28
jne ecL11 l3 g27
mov l2 g30
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
jal ecFn1
mov l0 g31
lim l2 26
sum l2 g30 l2
sby l2 l0
ecL12:
lim l2 26
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 27
pop l1
sum g29 g29 g28
jne ecL14 l1 l0
ecL15:
mov l0 g27
jmp ecL16
ecL14:
mov l0 g28
ecL16:
jeq ecL13 l0 g27
lim l2 26
sum l2 g30 l2
lby l0 l2
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
jal ecFn1
mov l0 g31
lim l4 255
and l0 l0 l4
lim l2 26
sum l2 g30 l2
sby l2 l0
jmp ecL12
ecL13:
ecL10:
pop ra
sum g29 g29 g28
lim l4 28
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
