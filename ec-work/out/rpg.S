.data: base 196608
.ecdata0 byte [5:0]
.ecdata5 byte [255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,255,112,112,112,112,112,112,255,0,0,0,0,0,0,0,255,112,112,112,112,112,112,112,112,255,0,0,0,0,0,0,255,112,112,112,112,112,112,112,112,255,0,0,0,0,0,255,255,255]
.ecdata69 byte [112,144,144,144,144,112,255,255,255,0,0,0,0,255,255,160,255,255,255,255,255,255,160,255,255,0,0,0,255,160,255,160,160,160,160,160,160,160,160,255,160,255,0,0,255,160,160,160,160,255,160,160,255,160,160,160,160,255,0,0,0,255,255,160]
.ecdata133 byte [160,255,160,160,255,160,160,255,255,0,0,0,0,255,255,255,160,160,112,112,160,160,255,255,255,0,0,0,255,160,160,255,255,255,255,255,255,255,255,160,160,255,0,0,255,160,160,255,1,1,1,1,1,1,1,160,160,255,0,0,0,255,255,1]
.ecdata197 byte [64,64,1,1,64,64,1,255,255,0,0,0,0,0,1,64,1,1,64,64,1,1,64,255,0,0,0,0,0,0,1,64,64,64,255,255,64,64,64,255,0,0,0,0,0,0,0,1,1,0,0,0,0,255,255,0,0,0,0,255,15,0,0,0]
.ecdata261 byte [27:0]
.ecdata288 byte [17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2]
.ecdata352 byte [51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4]
.ecdata416 byte [85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6]
.ecdata480 byte [119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8]
.ecdata544 byte [153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10]
.ecdata608 byte [187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12]
.ecdata672 byte [221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14]
.ecdata736 byte [255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,0,0,89,48,58,32,0,0,0,0]
.text: base 65536
lim fp 262144
lim g30 262144
lim g29 16728064
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 197384
jal ecFn2
ecDone:
jmp 0
ecFn0:
lim l4 16
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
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
lim l0 0
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 48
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
lim l0 1
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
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
lim l2 12
sum l2 g30 l2
sln l2 l0
ecL1:
lim l2 12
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
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 7
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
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
lim l2 8
sum l2 g30 l2
sby l2 l0
lim l2 8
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
jeq ecL12 l4 g27
and l4 l1 g26
jne ecL9 l4 g27
jmp ecL10
ecL12:
jlt ecL9 l1 l0
ecL10:
mov l0 g27
jmp ecL11
ecL9:
mov l0 g28
ecL11:
jeq ecL7 l0 g27
mov l2 g30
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
lim l0 48
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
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
jmp ecL8
ecL7:
mov l2 g30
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
lim l0 65
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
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
ecL8:
lim l2 12
sum l2 g30 l2
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL1
ecL2:
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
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
ecL0:
pop ra
sum g29 g29 g28
lim l4 16
sum g30 g30 l4
ret
ecFn1:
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
lim l0 12390
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 9
mov l0 g31
ecL13:
pop ra
sum g29 g29 g28
lim l4 12
sum g30 g30 l4
ret
ecFn2:
lim l4 116
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 4194304000
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
lim l0 76800
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 4026793984
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 11
mov l0 g31
lim l2 196864
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 256
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 4
mov l0 g31
lim l0 10
sub l0 g27 l0
mov l2 g30
sln l2 l0
lim l0 1
lim l2 4
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 8
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 12
sum l2 g30 l2
sln l2 l0
lim l0 240
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 16
sum l2 g30 l2
sln l2 l0
lim l2 16
sum l2 g30 l2
lln l0 l2
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l0 320
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 2
pop l1
sum g29 g29 g28
jeq ecMathFault l0 g27
jne ecL15 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL15:
div l0 l1 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 2
pop l1
sum g29 g29 g28
jeq ecMathFault l0 g27
jne ecL16 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL16:
div l0 l1 l0
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 24
sum l2 g30 l2
sln l2 l0
lim l2 24
sum l2 g30 l2
lln l0 l2
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 32
sum l2 g30 l2
sby l2 l0
lim l0 0
lim l2 36
sum l2 g30 l2
sln l2 l0
lim l2 85
sum l2 g30 l2
lim l1 197376
lim l3 5
ecL17:
lby l0 l1
sby l2 l0
sum l1 l1 g28
sum l2 l2 g28
sub l3 l3 g28
jne ecL17 l3 g27
lim l0 0
lim l2 92
sum l2 g30 l2
sln l2 l0
ecL18:
lim l2 92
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
jeq ecL23 l4 g27
and l4 l1 g26
jne ecL20 l4 g27
jmp ecL21
ecL23:
jlt ecL20 l1 l0
ecL21:
mov l0 g27
jmp ecL22
ecL20:
mov l0 g28
ecL22:
jeq ecL19 l0 g27
lim l2 92
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL24 l0 l4
jmp ecIndexFault
ecL24:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 92
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL25 l0 l4
jmp ecIndexFault
ecL25:
lim l4 4
mul l0 l0 l4
lim l2 56
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 92
sum l2 g30 l2
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL18
ecL19:
int 3
mov l0 g31
lim l2 96
sum l2 g30 l2
sln l2 l0
ecL26:
lim l0 1
jeq ecL27 l0 g27
int 3
mov l0 g31
lim l2 100
sum l2 g30 l2
sln l2 l0
lim l2 100
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 96
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUSub
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10000
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL33 l4 g27
and l4 l1 g26
jne ecL30 l4 g27
jmp ecL31
ecL33:
jeq ecL30 l1 l0
jgt ecL30 l1 l0
ecL31:
mov l0 g27
jmp ecL32
ecL30:
mov l0 g28
ecL32:
jeq ecL28 l0 g27
lim l2 100
sum l2 g30 l2
lln l0 l2
lim l2 96
sum l2 g30 l2
sln l2 l0
lim l0 4160749568
mov l2 l0
lwd l0 l2
lim l2 104
sum l2 g30 l2
swd l2 l0
lim l2 104
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL36 l1 l0
ecL37:
mov l0 g27
jmp ecL38
ecL36:
mov l0 g28
ecL38:
jeq ecL34 l0 g27
lim l0 4194304000
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
ecL34:
lim l2 104
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8192
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL39 l0 g27
lim l0 4194304000
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
jmp ecL14
ecL39:
lim l2 104
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL41 l0 g27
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
jeq ecL45 l1 l0
ecL46:
mov l0 g27
jmp ecL47
ecL45:
mov l0 g28
ecL47:
jne ecL48 l0 g27
lim l2 32
sum l2 g30 l2
lby l0 l2
jne ecL48 l0 g27
mov l0 g27
jmp ecL49
ecL48:
mov l0 g28
ecL49:
jeq ecL43 l0 g27
mov l2 g30
lln l0 l2
lim l2 8
sum l2 g30 l2
sln l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
lim l2 12
sum l2 g30 l2
sln l2 l0
lim l0 4194304000
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 7079
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
ecL43:
jmp ecL42
ecL41:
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
xor l4 l1 l0
and l4 l4 g26
jeq ecL53 l4 g27
and l4 l1 g26
jne ecL50 l4 g27
jmp ecL51
ecL53:
jlt ecL50 l1 l0
ecL51:
mov l0 g27
jmp ecL52
ecL50:
mov l0 g28
ecL52:
lim l4 255
and l0 l0 l4
lim l2 32
sum l2 g30 l2
sby l2 l0
ecL42:
lim l2 104
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL54 l0 g27
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
sub l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL61 l4 g27
and l4 l1 g26
jne ecL58 l4 g27
jmp ecL59
ecL61:
jlt ecL58 l1 l0
ecL59:
mov l0 g27
jmp ecL60
ecL58:
mov l0 g28
ecL60:
jeq ecL56 l0 g27
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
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
pop l1
sum g29 g29 g28
sum l0 l1 l0
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l0 4194304000
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 6306
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
ecL56:
ecL54:
lim l2 104
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 128
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL62 l0 g27
lim l2 24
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
jeq ecL69 l4 g27
and l4 l1 g26
jeq ecL66 l4 g27
jmp ecL67
ecL69:
jgt ecL66 l1 l0
ecL67:
mov l0 g27
jmp ecL68
ecL66:
mov l0 g28
ecL68:
jeq ecL64 l0 g27
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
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
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l0 4194304000
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 8418
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
ecL64:
ecL62:
lim l2 104
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16384
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL70 l0 g27
lim l2 36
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
jeq ecL77 l4 g27
and l4 l1 g26
jeq ecL74 l4 g27
jmp ecL75
ecL77:
jlt ecL74 l1 l0
ecL75:
mov l0 g27
jmp ecL76
ecL74:
mov l0 g28
ecL76:
jeq ecL72 l0 g27
lim l2 36
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL78 l0 l4
jmp ecIndexFault
ecL78:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 11
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 36
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL79 l0 l4
jmp ecIndexFault
ecL79:
lim l4 4
mul l0 l0 l4
lim l2 56
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 3
pop l1
sum g29 g29 g28
sum l0 l1 l0
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 36
sum l2 g30 l2
sln l2 l0
lim l0 4194304000
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 10606
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
ecL72:
ecL70:
ecL28:
lim l2 72
sum l2 g30 l2
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
int 7
mov l0 g31
lim l2 85
sum l2 g30 l2
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 20
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 60
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l2 72
sum l2 g30 l2
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 52
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 60
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn1
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 24
sum l2 g30 l2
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
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 6
mov l0 g31
lim l2 8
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
sum l0 l1 l0
lim l2 8
sum l2 g30 l2
sln l2 l0
lim l2 20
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
sum l0 l1 l0
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l2 28
sum l2 g30 l2
lln l0 l2
lim l2 24
sum l2 g30 l2
sln l2 l0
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
xor l4 l1 l0
and l4 l4 g26
jeq ecL85 l4 g27
and l4 l1 g26
jeq ecL82 l4 g27
jmp ecL83
ecL85:
jeq ecL82 l1 l0
jgt ecL82 l1 l0
ecL83:
mov l0 g27
jmp ecL84
ecL82:
mov l0 g28
ecL84:
jeq ecL80 l0 g27
lim l2 16
sum l2 g30 l2
lln l0 l2
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 8
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 12
sum l2 g30 l2
sln l2 l0
ecL80:
lim l2 20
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
jeq ecL91 l4 g27
and l4 l1 g26
jne ecL88 l4 g27
jmp ecL89
ecL91:
jlt ecL88 l1 l0
ecL89:
mov l0 g27
jmp ecL90
ecL88:
mov l0 g28
ecL90:
jeq ecL86 l0 g27
lim l0 0
lim l2 20
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 8
sum l2 g30 l2
sln l2 l0
lim l0 1
lim l2 12
sum l2 g30 l2
sln l2 l0
ecL86:
lim l2 196608
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 24
sum l2 g30 l2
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
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 5
mov l0 g31
lim l0 1
lim l2 112
sum l2 g30 l2
sby l2 l0
lim l0 0
lim l2 108
sum l2 g30 l2
sln l2 l0
ecL92:
lim l2 108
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
jeq ecL97 l4 g27
and l4 l1 g26
jeq ecL94 l4 g27
jmp ecL95
ecL97:
jlt ecL94 l1 l0
ecL95:
mov l0 g27
jmp ecL96
ecL94:
mov l0 g28
ecL96:
jeq ecL93 l0 g27
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL100 l0 l4
jmp ecIndexFault
ecL100:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL104 l4 g27
and l4 l1 g26
jne ecL101 l4 g27
jmp ecL102
ecL104:
jgt ecL101 l1 l0
ecL102:
mov l0 g27
jmp ecL103
ecL101:
mov l0 g28
ecL103:
jeq ecL98 l0 g27
lim l0 0
lim l4 255
and l0 l0 l4
lim l2 112
sum l2 g30 l2
sby l2 l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL105 l0 l4
jmp ecIndexFault
ecL105:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL106 l0 l4
jmp ecIndexFault
ecL106:
lim l4 4
mul l0 l0 l4
lim l2 56
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 3
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 6
mov l0 g31
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL107 l0 l4
jmp ecIndexFault
ecL107:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL108 l0 l4
jmp ecIndexFault
ecL108:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
pop l1
sum g29 g29 g28
jal ecUAdd
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL111 l0 l4
jmp ecIndexFault
ecL111:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL115 l4 g27
and l4 l1 g26
jne ecL112 l4 g27
jmp ecL113
ecL115:
jgt ecL112 l1 l0
ecL113:
mov l0 g27
jmp ecL114
ecL112:
mov l0 g28
ecL114:
jeq ecL109 l0 g27
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL116 l0 l4
jmp ecIndexFault
ecL116:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
pop l2
sum g29 g29 g28
sln l2 l0
jmp ecL110
ecL109:
lim l0 255
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL117 l0 l4
jmp ecIndexFault
ecL117:
lim l4 4
mul l0 l0 l4
lim l2 40
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL118 l0 l4
jmp ecIndexFault
ecL118:
lim l4 4
mul l0 l0 l4
lim l2 56
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 10
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 3
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 6
mov l0 g31
ecL110:
ecL98:
lim l2 108
sum l2 g30 l2
lln l0 l2
mov l3 l0
mov l1 l0
mov l0 g28
jal ecUAdd
sln l2 l0
mov l0 l3
jmp ecL92
ecL93:
lim l2 112
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
jeq ecL121 l1 l0
ecL122:
mov l0 g27
jmp ecL123
ecL121:
mov l0 g28
ecL123:
jeq ecL119 l0 g27
lim l0 0
lim l2 36
sum l2 g30 l2
sln l2 l0
ecL119:
jmp ecL26
ecL27:
ecL14:
pop ra
sum g29 g29 g28
lim l4 116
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
