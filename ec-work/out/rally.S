.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 27484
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
lim l4 64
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
lim l0 2
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l0 1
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
int 3
mov l0 g31
lim l2 44
sum l2 g30 l2
sln l2 l0
lim l0 650000
lim l2 48
sum l2 g30 l2
sln l2 l0
ecL32:
lim l0 1
jeq ecL33 l0 g27
int 3
mov l0 g31
lim l2 52
sum l2 g30 l2
sln l2 l0
ecL34:
lim l2 52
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
jal ecUSub
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 48
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL39 l4 g27
and l4 l1 g26
jeq ecL36 l4 g27
jmp ecL37
ecL39:
jlt ecL36 l1 l0
ecL37:
mov l0 g27
jmp ecL38
ecL36:
mov l0 g28
ecL38:
jeq ecL35 l0 g27
lim l0 65537
mov l2 l0
lby l0 l2
jeq ecL40 l0 g27
lim l0 65536
mov l2 l0
lby l0 l2
lim l2 56
sum l2 g30 l2
sby l2 l0
lim l2 56
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 27
pop l1
sum g29 g29 g28
jeq ecL44 l1 l0
ecL45:
mov l0 g27
jmp ecL46
ecL44:
mov l0 g28
ecL46:
jeq ecL42 l0 g27
jmp ecL29
ecL42:
lim l2 56
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 119
pop l1
sum g29 g29 g28
jeq ecL49 l1 l0
ecL50:
mov l0 g27
jmp ecL51
ecL49:
mov l0 g28
ecL51:
jeq ecL47 l0 g27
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
ecL47:
lim l2 56
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 115
pop l1
sum g29 g29 g28
jeq ecL54 l1 l0
ecL55:
mov l0 g27
jmp ecL56
ecL54:
mov l0 g28
ecL56:
jeq ecL52 l0 g27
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
ecL52:
lim l2 56
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 105
pop l1
sum g29 g29 g28
jeq ecL59 l1 l0
ecL60:
mov l0 g27
jmp ecL61
ecL59:
mov l0 g28
ecL61:
jeq ecL57 l0 g27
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
ecL57:
lim l2 56
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 107
pop l1
sum g29 g29 g28
jeq ecL64 l1 l0
ecL65:
mov l0 g27
jmp ecL66
ecL64:
mov l0 g28
ecL66:
jeq ecL62 l0 g27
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
ecL62:
ecL40:
int 3
mov l0 g31
lim l2 52
sum l2 g30 l2
sln l2 l0
jmp ecL34
ecL35:
lim l2 44
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 48
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 44
sum l2 g30 l2
sln l2 l0
lim l0 20000
lim l2 48
sum l2 g30 l2
sln l2 l0
lim l2 52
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
jal ecUSub
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 48
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL72 l4 g27
and l4 l1 g26
jne ecL69 l4 g27
jmp ecL70
ecL72:
jeq ecL69 l1 l0
jgt ecL69 l1 l0
ecL70:
mov l0 g27
jmp ecL71
ecL69:
mov l0 g28
ecL71:
jeq ecL67 l0 g27
lim l2 52
sum l2 g30 l2
lln l0 l2
lim l2 44
sum l2 g30 l2
sln l2 l0
ecL67:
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
jeq ecL78 l4 g27
and l4 l1 g26
jne ecL75 l4 g27
jmp ecL76
ecL78:
jeq ecL75 l1 l0
jlt ecL75 l1 l0
ecL76:
mov l0 g27
jmp ecL77
ecL75:
mov l0 g28
ecL77:
jeq ecL73 l0 g27
lim l0 2
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL73:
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
jeq ecL84 l4 g27
and l4 l1 g26
jeq ecL81 l4 g27
jmp ecL82
ecL84:
jeq ecL81 l1 l0
jgt ecL81 l1 l0
ecL82:
mov l0 g27
jmp ecL83
ecL81:
mov l0 g28
ecL83:
jeq ecL79 l0 g27
lim l0 2
sub l0 g27 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL79:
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
lim l2 60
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
jeq ecL87 l1 l0
ecL88:
mov l0 g27
jmp ecL89
ecL87:
mov l0 g28
ecL89:
jeq ecL85 l0 g27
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
jeq ecL95 l4 g27
and l4 l1 g26
jne ecL92 l4 g27
jmp ecL93
ecL95:
jeq ecL92 l1 l0
jlt ecL92 l1 l0
ecL93:
mov l0 g27
jmp ecL94
ecL92:
mov l0 g28
ecL94:
jne ecL96 l0 g27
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
jeq ecL101 l4 g27
and l4 l1 g26
jeq ecL98 l4 g27
jmp ecL99
ecL101:
jeq ecL98 l1 l0
jgt ecL98 l1 l0
ecL99:
mov l0 g27
jmp ecL100
ecL98:
mov l0 g28
ecL100:
jne ecL96 l0 g27
mov l0 g27
jmp ecL97
ecL96:
mov l0 g28
ecL97:
jeq ecL90 l0 g27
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
lim l2 60
sum l2 g30 l2
sln l2 l0
jmp ecL91
ecL90:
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
jeq ecL107 l4 g27
and l4 l1 g26
jne ecL104 l4 g27
jmp ecL105
ecL107:
jlt ecL104 l1 l0
ecL105:
mov l0 g27
jmp ecL106
ecL104:
mov l0 g28
ecL106:
jeq ecL102 l0 g27
lim l0 2
sub l0 g27 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
jmp ecL103
ecL102:
lim l0 2
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL103:
ecL91:
ecL85:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 304
pop l1
sum g29 g29 g28
jeq ecL110 l1 l0
ecL111:
mov l0 g27
jmp ecL112
ecL110:
mov l0 g28
ecL112:
jeq ecL108 l0 g27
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
jeq ecL118 l4 g27
and l4 l1 g26
jne ecL115 l4 g27
jmp ecL116
ecL118:
jeq ecL115 l1 l0
jlt ecL115 l1 l0
ecL116:
mov l0 g27
jmp ecL117
ecL115:
mov l0 g28
ecL117:
jne ecL119 l0 g27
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
jeq ecL124 l4 g27
and l4 l1 g26
jeq ecL121 l4 g27
jmp ecL122
ecL124:
jeq ecL121 l1 l0
jgt ecL121 l1 l0
ecL122:
mov l0 g27
jmp ecL123
ecL121:
mov l0 g28
ecL123:
jne ecL119 l0 g27
mov l0 g27
jmp ecL120
ecL119:
mov l0 g28
ecL120:
jeq ecL113 l0 g27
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
lim l2 60
sum l2 g30 l2
sln l2 l0
jmp ecL114
ecL113:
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
jeq ecL130 l4 g27
and l4 l1 g26
jne ecL127 l4 g27
jmp ecL128
ecL130:
jlt ecL127 l1 l0
ecL128:
mov l0 g27
jmp ecL129
ecL127:
mov l0 g28
ecL129:
jeq ecL125 l0 g27
lim l0 2
sub l0 g27 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
jmp ecL126
ecL125:
lim l0 2
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL126:
ecL114:
ecL108:
lim l2 60
sum l2 g30 l2
lln l0 l2
jeq ecL131 l0 g27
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
jeq ecL135 l1 l0
ecL136:
mov l0 g27
jmp ecL137
ecL135:
mov l0 g28
ecL137:
jne ecL138 l0 g27
lim l2 40
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 5
pop l1
sum g29 g29 g28
jeq ecL140 l1 l0
ecL141:
mov l0 g27
jmp ecL142
ecL140:
mov l0 g28
ecL142:
jne ecL138 l0 g27
mov l0 g27
jmp ecL139
ecL138:
mov l0 g28
ecL139:
jeq ecL133 l0 g27
jmp ecL29
ecL133:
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
int 3
mov l0 g31
lim l2 44
sum l2 g30 l2
sln l2 l0
lim l0 650000
lim l2 48
sum l2 g30 l2
sln l2 l0
ecL131:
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
lim l4 64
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
