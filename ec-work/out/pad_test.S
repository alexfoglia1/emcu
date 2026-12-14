.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 14627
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
jeq ecL7 l4 g27
and l4 l1 g26
jne ecL4 l4 g27
jmp ecL5
ecL7:
jlt ecL4 l1 l0
ecL5:
mov l0 g27
jmp ecL6
ecL4:
mov l0 g28
ecL6:
jeq ecL2 l0 g27
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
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
jmp ecL3
ecL2:
lim l0 65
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
lim l0 10
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
ecL3:
ecL1:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecFn2:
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
lim l0 80
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 65
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 68
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 32
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 48
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 120
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 12
pop l1
sum g29 g29 g28
lim l4 31
and l5 l0 l4
jne ecMathFault l5 l0
lim l4 31
shr l4 l1 l4
sub l4 g27 l4
xor l1 l1 l4
shr l0 l1 l0
xor l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 15
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
pop l1
sum g29 g29 g28
lim l4 31
and l5 l0 l4
jne ecMathFault l5 l0
lim l4 31
shr l4 l1 l4
sub l4 g27 l4
xor l1 l1 l4
shr l0 l1 l0
xor l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 15
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
pop l1
sum g29 g29 g28
lim l4 31
and l5 l0 l4
jne ecMathFault l5 l0
lim l4 31
shr l4 l1 l4
sub l4 g27 l4
xor l1 l1 l4
shr l0 l1 l0
xor l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 15
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 15
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l0 32
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 15
lim l2 4
sum l2 g30 l2
sln l2 l0
ecL9:
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL14 l4 g27
and l4 l1 g26
jeq ecL11 l4 g27
jmp ecL12
ecL14:
jeq ecL11 l1 l0
jgt ecL11 l1 l0
ecL12:
mov l0 g27
jmp ecL13
ecL11:
mov l0 g28
ecL13:
jeq ecL10 l0 g27
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
lim l4 31
and l5 l0 l4
jne ecMathFault l5 l0
lim l4 31
shr l4 l1 l4
sub l4 g27 l4
xor l1 l1 l4
shr l0 l1 l0
xor l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL15 l0 g27
lim l0 49
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
jmp ecL16
ecL15:
lim l0 48
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
ecL16:
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
pop l1
sum g29 g29 g28
jeq ecL19 l1 l0
ecL20:
mov l0 g27
jmp ecL21
ecL19:
mov l0 g28
ecL21:
jeq ecL17 l0 g27
lim l0 32
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
ecL17:
lim l2 4
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL9
ecL10:
lim l0 13
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
lim l0 10
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
ecL8:
pop ra
sum g29 g29 g28
lim l4 8
sum g30 g30 l4
ret
ecFn3:
lim l4 8
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 196608
mov l2 l0
lwd l0 l2
mov l2 g30
swd l2 l0
mov l2 g30
lwd l0 l2
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
ecL23:
lim l0 1
jeq ecL24 l0 g27
lim l0 65537
mov l2 l0
lby l0 l2
jeq ecL25 l0 g27
lim l0 65536
mov l2 l0
lby l0 l2
lim l2 2
sum l2 g30 l2
sby l2 l0
lim l2 2
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 27
pop l1
sum g29 g29 g28
jeq ecL29 l1 l0
ecL30:
mov l0 g27
jmp ecL31
ecL29:
mov l0 g28
ecL31:
jeq ecL27 l0 g27
jmp ecL22
ecL27:
lim l2 2
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 63
pop l1
sum g29 g29 g28
jeq ecL34 l1 l0
ecL35:
mov l0 g27
jmp ecL36
ecL34:
mov l0 g28
ecL36:
jeq ecL32 l0 g27
mov l2 g30
lwd l0 l2
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
ecL32:
ecL25:
lim l0 196608
mov l2 l0
lwd l0 l2
lim l2 4
sum l2 g30 l2
swd l2 l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lwd l0 l2
pop l1
sum g29 g29 g28
jne ecL39 l1 l0
ecL40:
mov l0 g27
jmp ecL41
ecL39:
mov l0 g28
ecL41:
jeq ecL37 l0 g27
lim l2 4
sum l2 g30 l2
lwd l0 l2
lim l4 65535
and l0 l0 l4
mov l2 g30
swd l2 l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
ecL37:
jmp ecL23
ecL24:
ecL22:
pop ra
sum g29 g29 g28
lim l4 8
sum g30 g30 l4
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
