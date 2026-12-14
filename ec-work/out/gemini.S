.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 36597
jal ecFn6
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
lim l4 32
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
lim l2 16
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 12
sum l2 g30 l2
sln l2 l0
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
lim l0 4026793984
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
jal ecUAdd
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 20
sum l2 g30 l2
sln l2 l0
ecL23:
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecL24 l0 g27
lim l2 20
sum l2 g30 l2
lln l0 l2
lim l2 24
sum l2 g30 l2
sln l2 l0
lim l2 8
sum l2 g30 l2
lln l0 l2
lim l2 28
sum l2 g30 l2
sln l2 l0
ecL25:
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecL26 l0 g27
lim l2 24
sum l2 g30 l2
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
lim l2 16
sum l2 g30 l2
lln l0 l2
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 28
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL25
ecL26:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 80
pop l1
sum g29 g29 g28
lim l4 2
shl l0 l0 l4
jal ecUAdd
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l2 12
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL23
ecL24:
ecL22:
pop ra
sum g29 g29 g28
lim l4 32
sum g30 g30 l4
ret
ecFn4:
lim l4 12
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
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
mul l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 7
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 12
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
ecL27:
pop ra
sum g29 g29 g28
lim l4 12
sum g30 g30 l4
ret
ecFn5:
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
lim l0 128
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL31 l0 g27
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
jeq ecL36 l4 g27
and l4 l1 g26
jeq ecL33 l4 g27
jmp ecL34
ecL36:
jgt ecL33 l1 l0
ecL34:
mov l0 g27
jmp ecL35
ecL33:
mov l0 g28
ecL35:
jeq ecL31 l0 g27
mov l0 g28
jmp ecL32
ecL31:
mov l0 g27
ecL32:
jeq ecL29 l0 g27
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 48
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 224
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
sub l0 l1 l0
mov l2 g30
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 224
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
jmp ecL30
ecL29:
lim l2 4
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL39 l0 g27
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 256
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL44 l4 g27
and l4 l1 g26
jne ecL41 l4 g27
jmp ecL42
ecL44:
jlt ecL41 l1 l0
ecL42:
mov l0 g27
jmp ecL43
ecL41:
mov l0 g28
ecL43:
jeq ecL39 l0 g27
mov l0 g28
jmp ecL40
ecL39:
mov l0 g27
ecL40:
jeq ecL37 l0 g27
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 224
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
sum l0 l1 l0
mov l2 g30
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 48
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 224
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
ecL37:
ecL30:
mov l2 g30
lln l0 l2
mov g31 l0
jmp ecL28
ecL28:
pop ra
sum g29 g29 g28
lim l4 8
sum g30 g30 l4
ret
ecFn6:
lim l4 96
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 4026925056
mov l2 g30
sln l2 l0
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 2
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 18
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 2
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 4095
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 2
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 510
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 2
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 3912
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 2
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 3987
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 2
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 4069
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
mov l2 g30
lln l0 l2
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 2431
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 80
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 240
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
lim l0 20
lim l2 24
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 28
sum l2 g30 l2
sln l2 l0
ecL46:
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL51 l4 g27
and l4 l1 g26
jne ecL48 l4 g27
jmp ecL49
ecL51:
jlt ecL48 l1 l0
ecL49:
mov l0 g27
jmp ecL50
ecL48:
mov l0 g28
ecL50:
jeq ecL47 l0 g27
lim l0 0
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL52:
lim l2 32
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL57 l4 g27
and l4 l1 g26
jne ecL54 l4 g27
jmp ecL55
ecL57:
jlt ecL54 l1 l0
ecL55:
mov l0 g27
jmp ecL56
ecL54:
mov l0 g28
ecL56:
jeq ecL53 l0 g27
lim l2 32
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 3
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
pop l1
sum g29 g29 g28
mul l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn4
lim l2 32
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL63 l4 g27
and l4 l1 g26
jne ecL60 l4 g27
jmp ecL61
ecL63:
jlt ecL60 l1 l0
ecL61:
mov l0 g27
jmp ecL62
ecL60:
mov l0 g28
ecL62:
jeq ecL58 l0 g27
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
pop l1
sum g29 g29 g28
mul l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 32
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l4 20
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL64 l0 l4
jmp ecIndexFault
ecL64:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 1
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
ecL58:
lim l2 32
sum l2 g30 l2
lln l0 l2
sum l0 l0 g28
sln l2 l0
jmp ecL52
ecL53:
lim l2 28
sum l2 g30 l2
lln l0 l2
sum l0 l0 g28
sln l2 l0
jmp ecL46
ecL47:
lim l0 3
lim l2 36
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 40
sum l2 g30 l2
sln l2 l0
ecL65:
lim l2 40
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 36
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL70 l4 g27
and l4 l1 g26
jne ecL67 l4 g27
jmp ecL68
ecL70:
jlt ecL67 l1 l0
ecL68:
mov l0 g27
jmp ecL69
ecL67:
mov l0 g28
ecL69:
jeq ecL66 l0 g27
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 40
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 3
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
lim l2 40
sum l2 g30 l2
lln l0 l2
sum l0 l0 g28
sln l2 l0
jmp ecL65
ecL66:
lim l0 128
lim l2 44
sum l2 g30 l2
sln l2 l0
lim l2 44
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 224
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
lim l0 160
lim l2 48
sum l2 g30 l2
sln l2 l0
lim l0 216
lim l2 52
sum l2 g30 l2
sln l2 l0
lim l0 4
lim l2 56
sum l2 g30 l2
sln l2 l0
lim l0 4
sub l0 g27 l0
lim l2 60
sum l2 g30 l2
sln l2 l0
lim l2 48
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 52
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
lim l0 65536
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 62
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
int 3
mov l0 g31
lim l2 64
sum l2 g30 l2
sln l2 l0
lim l0 800000
lim l2 68
sum l2 g30 l2
sln l2 l0
ecL71:
lim l0 1
jeq ecL72 l0 g27
int 3
mov l0 g31
lim l2 72
sum l2 g30 l2
sln l2 l0
ecL73:
lim l2 72
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 64
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUSub
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 68
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL78 l4 g27
and l4 l1 g26
jeq ecL75 l4 g27
jmp ecL76
ecL78:
jlt ecL75 l1 l0
ecL76:
mov l0 g27
jmp ecL77
ecL75:
mov l0 g28
ecL77:
jeq ecL74 l0 g27
lim l2 44
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn5
mov l0 g31
lim l2 44
sum l2 g30 l2
sln l2 l0
lim l2 44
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
jeq ecL84 l4 g27
and l4 l1 g26
jne ecL81 l4 g27
jmp ecL82
ecL84:
jlt ecL81 l1 l0
ecL82:
mov l0 g27
jmp ecL83
ecL81:
mov l0 g28
ecL83:
jeq ecL79 l0 g27
jmp ecL45
ecL79:
int 3
mov l0 g31
lim l2 72
sum l2 g30 l2
sln l2 l0
jmp ecL73
ecL74:
lim l2 64
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 68
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 64
sum l2 g30 l2
sln l2 l0
lim l0 30000
lim l2 68
sum l2 g30 l2
sln l2 l0
lim l2 72
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 64
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUSub
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 68
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL90 l4 g27
and l4 l1 g26
jne ecL87 l4 g27
jmp ecL88
ecL90:
jeq ecL87 l1 l0
jgt ecL87 l1 l0
ecL88:
mov l0 g27
jmp ecL89
ecL87:
mov l0 g28
ecL89:
jeq ecL85 l0 g27
lim l2 72
sum l2 g30 l2
lln l0 l2
lim l2 64
sum l2 g30 l2
sln l2 l0
ecL85:
lim l2 48
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 52
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
lim l2 48
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL93 l1 l0
ecL94:
mov l0 g27
jmp ecL95
ecL93:
mov l0 g28
ecL95:
jeq ecL91 l0 g27
lim l0 4
lim l2 56
sum l2 g30 l2
sln l2 l0
ecL91:
lim l2 48
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 316
pop l1
sum g29 g29 g28
jeq ecL98 l1 l0
ecL99:
mov l0 g27
jmp ecL100
ecL98:
mov l0 g28
ecL100:
jeq ecL96 l0 g27
lim l0 4
sub l0 g27 l0
lim l2 56
sum l2 g30 l2
sln l2 l0
ecL96:
lim l2 52
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
jeq ecL103 l1 l0
ecL104:
mov l0 g27
jmp ecL105
ecL103:
mov l0 g28
ecL105:
jeq ecL101 l0 g27
lim l0 4
lim l2 60
sum l2 g30 l2
sln l2 l0
ecL101:
lim l2 48
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 56
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 76
sum l2 g30 l2
sln l2 l0
lim l2 52
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 60
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 80
sum l2 g30 l2
sln l2 l0
lim l2 80
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL111 l4 g27
and l4 l1 g26
jeq ecL108 l4 g27
jmp ecL109
ecL111:
jeq ecL108 l1 l0
jgt ecL108 l1 l0
ecL109:
mov l0 g27
jmp ecL110
ecL108:
mov l0 g28
ecL110:
jeq ecL112 l0 g27
lim l2 80
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 96
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL117 l4 g27
and l4 l1 g26
jne ecL114 l4 g27
jmp ecL115
ecL117:
jlt ecL114 l1 l0
ecL115:
mov l0 g27
jmp ecL116
ecL114:
mov l0 g28
ecL116:
jeq ecL112 l0 g27
mov l0 g28
jmp ecL113
ecL112:
mov l0 g27
ecL113:
jeq ecL106 l0 g27
lim l2 80
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
sub l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
jeq ecMathFault l0 g27
jne ecL118 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL118:
div l0 l1 l0
lim l2 84
sum l2 g30 l2
sln l2 l0
lim l2 76
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
jeq ecMathFault l0 g27
jne ecL119 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL119:
div l0 l1 l0
lim l2 88
sum l2 g30 l2
sln l2 l0
lim l2 88
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL125 l4 g27
and l4 l1 g26
jeq ecL122 l4 g27
jmp ecL123
ecL125:
jgt ecL122 l1 l0
ecL123:
mov l0 g27
jmp ecL124
ecL122:
mov l0 g28
ecL124:
jeq ecL120 l0 g27
lim l0 9
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 88
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 88
sum l2 g30 l2
sln l2 l0
ecL120:
lim l2 84
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
pop l1
sum g29 g29 g28
mul l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 88
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 92
sum l2 g30 l2
sln l2 l0
lim l2 92
sum l2 g30 l2
lln l0 l2
lim l4 20
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL128 l0 l4
jmp ecIndexFault
ecL128:
lim l2 4
sum l2 g30 l2
sum l2 l2 l0
lby l0 l2
jeq ecL126 l0 g27
lim l2 92
sum l2 g30 l2
lln l0 l2
lim l4 20
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL129 l0 l4
jmp ecIndexFault
ecL129:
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
lim l2 88
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 84
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn4
lim l0 9
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 88
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 84
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn4
lim l2 24
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL132 l1 l0
ecL133:
mov l0 g27
jmp ecL134
ecL132:
mov l0 g28
ecL134:
jeq ecL130 l0 g27
lim l0 65536
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 87
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
jmp ecL45
ecL130:
lim l2 52
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 84
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL140 l4 g27
and l4 l1 g26
jeq ecL137 l4 g27
jmp ecL138
ecL140:
jeq ecL137 l1 l0
jgt ecL137 l1 l0
ecL138:
mov l0 g27
jmp ecL139
ecL137:
mov l0 g28
ecL139:
jeq ecL141 l0 g27
lim l2 52
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 84
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL146 l4 g27
and l4 l1 g26
jne ecL143 l4 g27
jmp ecL144
ecL146:
jlt ecL143 l1 l0
ecL144:
mov l0 g27
jmp ecL145
ecL143:
mov l0 g28
ecL145:
jeq ecL141 l0 g27
mov l0 g28
jmp ecL142
ecL141:
mov l0 g27
ecL142:
jeq ecL135 l0 g27
lim l2 56
sum l2 g30 l2
lln l0 l2
sub l0 g27 l0
lim l2 56
sum l2 g30 l2
sln l2 l0
jmp ecL136
ecL135:
lim l2 60
sum l2 g30 l2
lln l0 l2
sub l0 g27 l0
lim l2 60
sum l2 g30 l2
sln l2 l0
ecL136:
lim l2 48
sum l2 g30 l2
lln l0 l2
lim l2 76
sum l2 g30 l2
sln l2 l0
lim l2 52
sum l2 g30 l2
lln l0 l2
lim l2 80
sum l2 g30 l2
sln l2 l0
ecL126:
ecL106:
lim l2 80
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 224
pop l1
sum g29 g29 g28
jeq ecL149 l1 l0
ecL150:
mov l0 g27
jmp ecL151
ecL149:
mov l0 g28
ecL151:
jeq ecL152 l0 g27
lim l2 76
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 44
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL157 l4 g27
and l4 l1 g26
jeq ecL154 l4 g27
jmp ecL155
ecL157:
jeq ecL154 l1 l0
jgt ecL154 l1 l0
ecL155:
mov l0 g27
jmp ecL156
ecL154:
mov l0 g28
ecL156:
jeq ecL152 l0 g27
mov l0 g28
jmp ecL153
ecL152:
mov l0 g27
ecL153:
jeq ecL158 l0 g27
lim l2 76
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 44
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 64
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL163 l4 g27
and l4 l1 g26
jne ecL160 l4 g27
jmp ecL161
ecL163:
jlt ecL160 l1 l0
ecL161:
mov l0 g27
jmp ecL162
ecL160:
mov l0 g28
ecL162:
jeq ecL158 l0 g27
mov l0 g28
jmp ecL159
ecL158:
mov l0 g27
ecL159:
jeq ecL147 l0 g27
lim l0 4
sub l0 g27 l0
lim l2 60
sum l2 g30 l2
sln l2 l0
lim l2 76
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 44
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL169 l4 g27
and l4 l1 g26
jne ecL166 l4 g27
jmp ecL167
ecL169:
jlt ecL166 l1 l0
ecL167:
mov l0 g27
jmp ecL168
ecL166:
mov l0 g28
ecL168:
jeq ecL164 l0 g27
lim l0 4
sub l0 g27 l0
lim l2 56
sum l2 g30 l2
sln l2 l0
jmp ecL165
ecL164:
lim l0 4
lim l2 56
sum l2 g30 l2
sln l2 l0
ecL165:
lim l0 220
lim l2 80
sum l2 g30 l2
sln l2 l0
ecL147:
lim l2 80
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 240
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL175 l4 g27
and l4 l1 g26
jeq ecL172 l4 g27
jmp ecL173
ecL175:
jeq ecL172 l1 l0
jgt ecL172 l1 l0
ecL173:
mov l0 g27
jmp ecL174
ecL172:
mov l0 g28
ecL174:
jeq ecL170 l0 g27
lim l2 36
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 3
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL178 l1 l0
ecL179:
mov l0 g27
jmp ecL180
ecL178:
mov l0 g28
ecL180:
jeq ecL176 l0 g27
lim l0 65536
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 76
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
jmp ecL45
ecL176:
lim l2 44
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 76
sum l2 g30 l2
sln l2 l0
lim l0 216
lim l2 80
sum l2 g30 l2
sln l2 l0
lim l0 4
sub l0 g27 l0
lim l2 60
sum l2 g30 l2
sln l2 l0
int 3
mov l0 g31
lim l2 64
sum l2 g30 l2
sln l2 l0
lim l0 800000
lim l2 68
sum l2 g30 l2
sln l2 l0
ecL170:
lim l2 76
sum l2 g30 l2
lln l0 l2
lim l2 48
sum l2 g30 l2
sln l2 l0
lim l2 80
sum l2 g30 l2
lln l0 l2
lim l2 52
sum l2 g30 l2
sln l2 l0
lim l2 48
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 52
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn3
jmp ecL71
ecL72:
ecL45:
pop ra
sum g29 g29 g28
lim l4 96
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
ecUSub:
lim l4 65535
lim l5 16
and l6 l1 l4
and l7 l0 l4
shr l8 l1 l5
shr l9 l0 l5
sub l6 l6 l7
sub l8 l8 l9
lim l7 31
shr l7 l6 l7
sub l8 l8 l7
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
