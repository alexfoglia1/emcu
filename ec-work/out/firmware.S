.text: base 4096
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 8074
jal ecFn4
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
lim l4 8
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
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
jeq ecMathFault l0 g27
jne ecL11 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL11:
div l0 l1 l0
lim l2 4
sum l2 g30 l2
sln l2 l0
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
ecL10:
pop ra
sum g29 g29 g28
lim l4 8
sum g30 g30 l4
ret
ecFn4:
lim l4 4
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 IVT(0)
lim l1 fwISR0
sln l0 l1
lim l0 IVT(1)
lim l1 fwISR1
sln l0 l1
lim l0 IVT(2)
lim l1 fwISR2
sln l0 l1
lim l0 IVT(3)
lim l1 fwISR3
sln l0 l1
lim l0 256
mov l2 g30
sln l2 l0
ecL13:
mov l2 g30
lln l0 l2
jeq ecL14 l0 g27
mov l2 g30
lln l0 l2
sub l0 l0 g28
sln l2 l0
lim l0 4026925056
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lln l0 l2
pop l1
sum g29 g29 g28
lim l4 1
shl l0 l0 l4
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
mul l0 l1 l0
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
jmp ecL13
ecL14:
ecL12:
pop ra
sum g29 g29 g28
lim l4 4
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
fwISR0:
pop l0
psh ra
jal fwEnter
psh l0
jal ecFn2
jmp fwLeave
fwISR1:
psh ra
jal fwEnter
jal ecFn1
jmp fwLeave
fwISR2:
pop l0
psh ra
jal fwEnter
psh l0
jal ecFn3
jmp fwLeave
fwISR3:
pop l0
psh ra
jal fwEnter
psh l0
jal ecFn0
jmp fwLeave
fwEnter:
psh g25
psh g26
psh g27
psh g28
psh g29
psh g30
lim g25 8074
lim g26 2147483648
lim g27 0
lim g28 1
lim g29 8
lim g30 8192
ret
fwLeave:
pop g30
pop g29
pop g28
pop g27
pop g26
pop g25
pop ra
ret
