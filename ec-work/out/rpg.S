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
.ecdata736 byte [255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,0,0]
.text: base 65536
lim fp 262144
lim g30 262144
lim g29 16728064
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 197376
jal ecFn0
ecDone:
jmp 0
ecFn0:
lim l4 188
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
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 200
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 200
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
int 6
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
lim l0 17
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
jne ecL1 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL1:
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
jne ecL2 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL2:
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
sln l2 l0
lim l0 0
lim l2 164
sum l2 g30 l2
sln l2 l0
ecL3:
lim l2 164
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
lim l2 164
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL9 l0 l4
jmp ecIndexFault
ecL9:
lim l4 4
mul l0 l0 l4
lim l2 36
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 164
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL10 l0 l4
jmp ecIndexFault
ecL10:
lim l4 4
mul l0 l0 l4
lim l2 100
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
pop l2
sum g29 g29 g28
sln l2 l0
lim l2 164
sum l2 g30 l2
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL3
ecL4:
int 3
mov l0 g31
lim l2 168
sum l2 g30 l2
sln l2 l0
ecL11:
lim l0 1
jeq ecL12 l0 g27
int 3
mov l0 g31
lim l2 172
sum l2 g30 l2
sln l2 l0
lim l2 172
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 168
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
jeq ecL18 l4 g27
and l4 l1 g26
jne ecL15 l4 g27
jmp ecL16
ecL18:
jeq ecL15 l1 l0
jgt ecL15 l1 l0
ecL16:
mov l0 g27
jmp ecL17
ecL15:
mov l0 g28
ecL17:
jeq ecL13 l0 g27
lim l2 172
sum l2 g30 l2
lln l0 l2
lim l2 168
sum l2 g30 l2
sln l2 l0
lim l0 4160749568
mov l2 l0
lwd l0 l2
lim l2 176
sum l2 g30 l2
swd l2 l0
lim l2 176
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL21 l1 l0
ecL22:
mov l0 g27
jmp ecL23
ecL21:
mov l0 g28
ecL23:
jeq ecL19 l0 g27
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
jmp ecL20
ecL19:
lim l2 176
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 8192
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL24 l0 g27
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
jmp ecL0
jmp ecL25
ecL24:
lim l2 176
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL26 l0 g27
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
jeq ecL30 l1 l0
ecL31:
mov l0 g27
jmp ecL32
ecL30:
mov l0 g28
ecL32:
jeq ecL28 l0 g27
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
ecL28:
jmp ecL27
ecL26:
lim l2 176
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 32
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL33 l0 g27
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
jeq ecL40 l4 g27
and l4 l1 g26
jne ecL37 l4 g27
jmp ecL38
ecL40:
jlt ecL37 l1 l0
ecL38:
mov l0 g27
jmp ecL39
ecL37:
mov l0 g28
ecL39:
jeq ecL35 l0 g27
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
ecL35:
jmp ecL34
ecL33:
lim l2 176
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 128
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL41 l0 g27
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
jeq ecL48 l4 g27
and l4 l1 g26
jeq ecL45 l4 g27
jmp ecL46
ecL48:
jgt ecL45 l1 l0
ecL46:
mov l0 g27
jmp ecL47
ecL45:
mov l0 g28
ecL47:
jeq ecL43 l0 g27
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
ecL43:
jmp ecL42
ecL41:
lim l2 176
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16384
pop l1
sum g29 g29 g28
and l0 l1 l0
jeq ecL49 l0 g27
lim l2 32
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
jeq ecL56 l4 g27
and l4 l1 g26
jeq ecL53 l4 g27
jmp ecL54
ecL56:
jlt ecL53 l1 l0
ecL54:
mov l0 g27
jmp ecL55
ecL53:
mov l0 g28
ecL55:
jeq ecL51 l0 g27
lim l2 32
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL57 l0 l4
jmp ecIndexFault
ecL57:
lim l4 4
mul l0 l0 l4
lim l2 36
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
lim l2 32
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL58 l0 l4
jmp ecIndexFault
ecL58:
lim l4 4
mul l0 l0 l4
lim l2 100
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
lim l2 32
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 32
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
ecL51:
ecL49:
ecL42:
ecL34:
ecL27:
ecL25:
ecL20:
ecL13:
int 7
mov l0 g31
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
jeq ecL64 l4 g27
and l4 l1 g26
jeq ecL61 l4 g27
jmp ecL62
ecL64:
jeq ecL61 l1 l0
jgt ecL61 l1 l0
ecL62:
mov l0 g27
jmp ecL63
ecL61:
mov l0 g28
ecL63:
jeq ecL59 l0 g27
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
ecL59:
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
jeq ecL65 l0 g27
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
ecL65:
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
lim l2 184
sum l2 g30 l2
sby l2 l0
lim l0 0
lim l2 180
sum l2 g30 l2
sln l2 l0
ecL71:
lim l2 180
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
xor l4 l1 l0
and l4 l4 g26
jeq ecL76 l4 g27
and l4 l1 g26
jeq ecL73 l4 g27
jmp ecL74
ecL76:
jlt ecL73 l1 l0
ecL74:
mov l0 g27
jmp ecL75
ecL73:
mov l0 g28
ecL75:
jeq ecL72 l0 g27
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL79 l0 l4
jmp ecIndexFault
ecL79:
lim l4 4
mul l0 l0 l4
lim l2 36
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
jeq ecL83 l4 g27
and l4 l1 g26
jne ecL80 l4 g27
jmp ecL81
ecL83:
jgt ecL80 l1 l0
ecL81:
mov l0 g27
jmp ecL82
ecL80:
mov l0 g28
ecL82:
jeq ecL77 l0 g27
lim l0 0
lim l4 255
and l0 l0 l4
lim l2 184
sum l2 g30 l2
sby l2 l0
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL84 l0 l4
jmp ecIndexFault
ecL84:
lim l4 4
mul l0 l0 l4
lim l2 36
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL85 l0 l4
jmp ecIndexFault
ecL85:
lim l4 4
mul l0 l0 l4
lim l2 100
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
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL86 l0 l4
jmp ecIndexFault
ecL86:
lim l4 4
mul l0 l0 l4
lim l2 36
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL87 l0 l4
jmp ecIndexFault
ecL87:
lim l4 4
mul l0 l0 l4
lim l2 36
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
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL90 l0 l4
jmp ecIndexFault
ecL90:
lim l4 4
mul l0 l0 l4
lim l2 36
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
jeq ecL94 l4 g27
and l4 l1 g26
jne ecL91 l4 g27
jmp ecL92
ecL94:
jgt ecL91 l1 l0
ecL92:
mov l0 g27
jmp ecL93
ecL91:
mov l0 g28
ecL93:
jeq ecL88 l0 g27
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL95 l0 l4
jmp ecIndexFault
ecL95:
lim l4 4
mul l0 l0 l4
lim l2 36
sum l2 g30 l2
sum l2 l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 0
pop l2
sum g29 g29 g28
sln l2 l0
jmp ecL89
ecL88:
lim l0 255
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL96 l0 l4
jmp ecIndexFault
ecL96:
lim l4 4
mul l0 l0 l4
lim l2 36
sum l2 g30 l2
sum l2 l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 180
sum l2 g30 l2
lln l0 l2
lim l4 16
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL97 l0 l4
jmp ecIndexFault
ecL97:
lim l4 4
mul l0 l0 l4
lim l2 100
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
ecL89:
ecL77:
lim l2 180
sum l2 g30 l2
lln l0 l2
mov l3 l0
mov l1 l0
mov l0 g28
jal ecUAdd
sln l2 l0
mov l0 l3
jmp ecL71
ecL72:
lim l2 184
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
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
lim l0 0
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL98:
jmp ecL11
ecL12:
ecL0:
pop ra
sum g29 g29 g28
lim l4 188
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
