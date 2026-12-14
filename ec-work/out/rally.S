.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 25950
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
lim l4 20
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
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
lim l2 16
sum l2 g30 l2
sln l2 l0
ecL2:
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecL3 l0 g27
lim l2 16
sum l2 g30 l2
lln l0 l2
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
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 80
pop l1
sum g29 g29 g28
lim l4 2
shl l0 l0 l4
jal ecUAdd
lim l2 16
sum l2 g30 l2
sln l2 l0
lim l2 8
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL2
ecL3:
ecL1:
pop ra
sum g29 g29 g28
lim l4 20
sum g30 g30 l4
ret
ecFn2:
lim l4 16
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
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
lim l2 8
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
jeq ecL10 l4 g27
and l4 l1 g26
jne ecL7 l4 g27
jmp ecL8
ecL10:
jlt ecL7 l1 l0
ecL8:
mov l0 g27
jmp ecL9
ecL7:
mov l0 g28
ecL9:
jeq ecL11 l0 g27
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL16 l4 g27
and l4 l1 g26
jeq ecL13 l4 g27
jmp ecL14
ecL16:
jgt ecL13 l1 l0
ecL14:
mov l0 g27
jmp ecL15
ecL13:
mov l0 g28
ecL15:
jeq ecL11 l0 g27
mov l0 g28
jmp ecL12
ecL11:
mov l0 g27
ecL12:
jeq ecL5 l0 g27
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 40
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
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 4
sum l2 g30 l2
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
ecL5:
lim l2 8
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
jeq ecL22 l4 g27
and l4 l1 g26
jeq ecL19 l4 g27
jmp ecL20
ecL22:
jgt ecL19 l1 l0
ecL20:
mov l0 g27
jmp ecL21
ecL19:
mov l0 g28
ecL21:
jeq ecL23 l0 g27
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 192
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
jeq ecL23 l0 g27
mov l0 g28
jmp ecL24
ecL23:
mov l0 g27
ecL24:
jeq ecL17 l0 g27
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 4
sum l2 g30 l2
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 40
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
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
ecL17:
lim l2 4
sum l2 g30 l2
lln l0 l2
mov g31 l0
jmp ecL4
ecL4:
pop ra
sum g29 g29 g28
lim l4 16
sum g30 g30 l4
ret
ecFn3:
lim l4 52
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
lim l0 253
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
lim l0 3954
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
lim l0 4095
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
lim l0 4026793984
lim l2 4
sum l2 g30 l2
sln l2 l0
lim l0 19200
lim l2 8
sum l2 g30 l2
sln l2 l0
ecL30:
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecL31 l0 g27
lim l2 4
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
lim l0 0
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 8
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL30
ecL31:
lim l0 104
lim l2 12
sum l2 g30 l2
sln l2 l0
lim l0 104
lim l2 16
sum l2 g30 l2
sln l2 l0
lim l0 160
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l0 124
lim l2 24
sum l2 g30 l2
sln l2 l0
lim l0 4
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l0 2
lim l2 32
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 36
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 40
sum l2 g30 l2
sln l2 l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l0 308
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 16
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 50529027
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l0 62
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
ecL32:
lim l0 1
jeq ecL33 l0 g27
lim l0 65537
mov l2 l0
lby l0 l2
jeq ecL34 l0 g27
lim l0 65536
mov l2 l0
lby l0 l2
lim l2 44
sum l2 g30 l2
sby l2 l0
lim l2 44
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 27
pop l1
sum g29 g29 g28
jeq ecL38 l1 l0
ecL39:
mov l0 g27
jmp ecL40
ecL38:
mov l0 g28
ecL40:
jeq ecL36 l0 g27
jmp ecL29
ecL36:
lim l2 44
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 119
pop l1
sum g29 g29 g28
jeq ecL43 l1 l0
ecL44:
mov l0 g27
jmp ecL45
ecL43:
mov l0 g28
ecL45:
jeq ecL41 l0 g27
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
sub l0 g27 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
mov l0 g31
lim l2 12
sum l2 g30 l2
sln l2 l0
ecL41:
lim l2 44
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 120
pop l1
sum g29 g29 g28
jeq ecL48 l1 l0
ecL49:
mov l0 g27
jmp ecL50
ecL48:
mov l0 g28
ecL50:
jeq ecL46 l0 g27
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
mov l0 g31
lim l2 12
sum l2 g30 l2
sln l2 l0
ecL46:
lim l2 44
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 105
pop l1
sum g29 g29 g28
jeq ecL53 l1 l0
ecL54:
mov l0 g27
jmp ecL55
ecL53:
mov l0 g28
ecL55:
jeq ecL51 l0 g27
lim l0 308
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 16
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
sub l0 g27 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
mov l0 g31
lim l2 16
sum l2 g30 l2
sln l2 l0
ecL51:
lim l2 44
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 109
pop l1
sum g29 g29 g28
jeq ecL58 l1 l0
ecL59:
mov l0 g27
jmp ecL60
ecL58:
mov l0 g28
ecL60:
jeq ecL56 l0 g27
lim l0 308
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 16
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn2
mov l0 g31
lim l2 16
sum l2 g30 l2
sln l2 l0
ecL56:
ecL34:
lim l0 900
lim l2 8
sum l2 g30 l2
sln l2 l0
ecL61:
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecL62 l0 g27
lim l2 8
sum l2 g30 l2
lln l0 l2
sub l0 l0 g28
sln l2 l0
jmp ecL61
ecL62:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 24
sum l2 g30 l2
lln l0 l2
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
jal ecFn1
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL68 l4 g27
and l4 l1 g26
jne ecL65 l4 g27
jmp ecL66
ecL68:
jeq ecL65 l1 l0
jlt ecL65 l1 l0
ecL66:
mov l0 g27
jmp ecL67
ecL65:
mov l0 g28
ecL67:
jeq ecL63 l0 g27
lim l0 2
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL63:
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 236
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL74 l4 g27
and l4 l1 g26
jeq ecL71 l4 g27
jmp ecL72
ecL74:
jeq ecL71 l1 l0
jgt ecL71 l1 l0
ecL72:
mov l0 g27
jmp ecL73
ecL71:
mov l0 g28
ecL73:
jeq ecL69 l0 g27
lim l0 2
sub l0 g27 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL69:
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 32
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 24
sum l2 g30 l2
sln l2 l0
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 28
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 48
sum l2 g30 l2
sln l2 l0
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 12
pop l1
sum g29 g29 g28
jeq ecL77 l1 l0
ecL78:
mov l0 g27
jmp ecL79
ecL77:
mov l0 g28
ecL79:
jeq ecL75 l0 g27
lim l0 4
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l2 24
sum l2 g30 l2
lln l0 l2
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
lim l2 12
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL85 l4 g27
and l4 l1 g26
jne ecL82 l4 g27
jmp ecL83
ecL85:
jeq ecL82 l1 l0
jlt ecL82 l1 l0
ecL83:
mov l0 g27
jmp ecL84
ecL82:
mov l0 g28
ecL84:
jne ecL86 l0 g27
lim l2 24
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
lim l0 48
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL91 l4 g27
and l4 l1 g26
jeq ecL88 l4 g27
jmp ecL89
ecL91:
jeq ecL88 l1 l0
jgt ecL88 l1 l0
ecL89:
mov l0 g27
jmp ecL90
ecL88:
mov l0 g28
ecL90:
jne ecL86 l0 g27
mov l0 g27
jmp ecL87
ecL86:
mov l0 g28
ecL87:
jeq ecL80 l0 g27
lim l0 304
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 40
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sub l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 7
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 33686018
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l2 40
sum l2 g30 l2
lln l0 l2
sum l0 l0 g28
sln l2 l0
lim l0 1
lim l2 48
sum l2 g30 l2
sln l2 l0
jmp ecL81
ecL80:
lim l2 24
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
lim l0 22
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL97 l4 g27
and l4 l1 g26
jne ecL94 l4 g27
jmp ecL95
ecL97:
jlt ecL94 l1 l0
ecL95:
mov l0 g27
jmp ecL96
ecL94:
mov l0 g28
ecL96:
jeq ecL92 l0 g27
lim l0 2
sub l0 g27 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
jmp ecL93
ecL92:
lim l0 2
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL93:
ecL81:
ecL75:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 304
pop l1
sum g29 g29 g28
jeq ecL100 l1 l0
ecL101:
mov l0 g27
jmp ecL102
ecL100:
mov l0 g28
ecL102:
jeq ecL98 l0 g27
lim l0 4
sub l0 g27 l0
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l2 24
sum l2 g30 l2
lln l0 l2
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
lim l2 16
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL108 l4 g27
and l4 l1 g26
jne ecL105 l4 g27
jmp ecL106
ecL108:
jeq ecL105 l1 l0
jlt ecL105 l1 l0
ecL106:
mov l0 g27
jmp ecL107
ecL105:
mov l0 g28
ecL107:
jne ecL109 l0 g27
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 16
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 48
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL114 l4 g27
and l4 l1 g26
jeq ecL111 l4 g27
jmp ecL112
ecL114:
jeq ecL111 l1 l0
jgt ecL111 l1 l0
ecL112:
mov l0 g27
jmp ecL113
ecL111:
mov l0 g28
ecL113:
jne ecL109 l0 g27
mov l0 g27
jmp ecL110
ecL109:
mov l0 g28
ecL110:
jeq ecL103 l0 g27
lim l0 12
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
sum l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 7
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16843009
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l2 36
sum l2 g30 l2
lln l0 l2
sum l0 l0 g28
sln l2 l0
lim l0 1
lim l2 48
sum l2 g30 l2
sln l2 l0
jmp ecL104
ecL103:
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 16
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 22
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL120 l4 g27
and l4 l1 g26
jne ecL117 l4 g27
jmp ecL118
ecL120:
jlt ecL117 l1 l0
ecL118:
mov l0 g27
jmp ecL119
ecL117:
mov l0 g28
ecL119:
jeq ecL115 l0 g27
lim l0 2
sub l0 g27 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
jmp ecL116
ecL115:
lim l0 2
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL116:
ecL104:
ecL98:
lim l2 48
sum l2 g30 l2
lln l0 l2
jeq ecL121 l0 g27
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 36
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
lim l0 45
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
lim l2 40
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
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
pop l1
sum g29 g29 g28
jeq ecL125 l1 l0
ecL126:
mov l0 g27
jmp ecL127
ecL125:
mov l0 g28
ecL127:
jne ecL128 l0 g27
lim l2 40
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
pop l1
sum g29 g29 g28
jeq ecL130 l1 l0
ecL131:
mov l0 g27
jmp ecL132
ecL130:
mov l0 g28
ecL132:
jne ecL128 l0 g27
mov l0 g27
jmp ecL129
ecL128:
mov l0 g28
ecL129:
jeq ecL123 l0 g27
jmp ecL29
ecL123:
lim l0 160
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l0 124
lim l2 24
sum l2 g30 l2
sln l2 l0
lim l2 32
sum l2 g30 l2
lln l0 l2
sub l0 g27 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL121:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 50529027
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
jmp ecL32
ecL33:
ecL29:
pop ra
sum g29 g29 g28
lim l4 52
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
