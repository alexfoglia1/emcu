.data: base 196608
.ecData_sprite_front_0 byte [5:0]
.ecData_sprite_front_5 byte [255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,255,112,112,112,112,112,112,255,0,0,0,0,0,0,0,255,112,112,112,112,112,112,112,112,255,0,0,0,0,0,0,255,112,112,112,112,112,112,112,112,255,0,0,0,0,0,255,255,255]
.ecData_sprite_front_69 byte [112,144,144,144,144,112,255,255,255,0,0,0,0,255,255,160,255,255,255,255,255,255,160,255,255,0,0,0,255,160,255,160,160,160,160,160,160,160,160,255,160,255,0,0,255,160,160,160,160,255,160,160,255,160,160,160,160,255,0,0,0,255,255,160]
.ecData_sprite_front_133 byte [160,255,160,160,255,160,160,255,255,0,0,0,0,255,255,255,160,160,112,112,160,160,255,255,255,0,0,0,255,160,160,255,255,255,255,255,255,255,255,160,160,255,0,0,255,160,160,255,1,1,1,1,1,1,1,160,160,255,0,0,0,255,255,1]
.ecData_sprite_front_197 byte [64,64,1,1,64,64,1,255,255,0,0,0,0,0,1,64,1,1,64,64,1,1,64,255,0,0,0,0,0,0,1,64,64,64,255,255,64,64,64,255,0,0,0,0,0,0,0,1,1,0,0,0,0,255,255,0,0,0,0]
.ecData_palette_256 byte [255,15,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1,17,1]
.ecData_palette_320 byte [34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,34,2,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3,51,3]
.ecData_palette_384 byte [68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,68,4,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5,85,5]
.ecData_palette_448 byte [102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,102,6,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7,119,7]
.ecData_palette_512 byte [136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,136,8,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9,153,9]
.ecData_palette_576 byte [170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,170,10,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11,187,11]
.ecData_palette_640 byte [204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,204,12,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13,221,13]
.ecData_palette_704 byte [238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,238,14,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,255,15,0,0]
.ecData_prompt_768 byte [89,48,58,32,0]
.ecData_padding_773 byte [3:0]
.text: base 65536
lim fp 262144
lim g30 262144
lim g29 16728064
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 197384
jal ecFn_main
ecDone:
jmp 0
ecFn_u32_tohex:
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
ecL_u32_tohex_1:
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
jeq ecL_u32_tohex_6 l4 g27
and l4 l1 g26
jne ecL_u32_tohex_3 l4 g27
jmp ecL_u32_tohex_4
ecL_u32_tohex_6:
jlt ecL_u32_tohex_3 l1 l0
ecL_u32_tohex_4:
mov l0 g27
jmp ecL_u32_tohex_5
ecL_u32_tohex_3:
mov l0 g28
ecL_u32_tohex_5:
jeq ecL_u32_tohex_2 l0 g27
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
jeq ecL_u32_tohex_12 l4 g27
and l4 l1 g26
jne ecL_u32_tohex_9 l4 g27
jmp ecL_u32_tohex_10
ecL_u32_tohex_12:
jlt ecL_u32_tohex_9 l1 l0
ecL_u32_tohex_10:
mov l0 g27
jmp ecL_u32_tohex_11
ecL_u32_tohex_9:
mov l0 g28
ecL_u32_tohex_11:
jeq ecL_u32_tohex_7 l0 g27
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
jmp ecL_u32_tohex_8
ecL_u32_tohex_7:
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
ecL_u32_tohex_8:
lim l2 12
sum l2 g30 l2
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL_u32_tohex_1
ecL_u32_tohex_2:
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
ecL_u32_tohex_0:
pop ra
sum g29 g29 g28
lim l4 16
sum g30 g30 l4
ret
ecFn_vprintf:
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
ecL_vprintf_13:
pop ra
sum g29 g29 g28
lim l4 12
sum g30 g30 l4
ret
ecFn_main:
lim l4 116
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 4294967295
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
jne ecL_main_15 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL_main_15:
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
jne ecL_main_16 l1 g26
lim l4 4294967295
jeq ecMathFault l0 l4
ecL_main_16:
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
ecL_main_17:
lby l0 l1
sby l2 l0
sum l1 l1 g28
sum l2 l2 g28
sub l3 l3 g28
jne ecL_main_17 l3 g27
lim l0 0
lim l2 92
sum l2 g30 l2
sln l2 l0
ecL_main_18:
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
jeq ecL_main_23 l4 g27
and l4 l1 g26
jne ecL_main_20 l4 g27
jmp ecL_main_21
ecL_main_23:
jlt ecL_main_20 l1 l0
ecL_main_21:
mov l0 g27
jmp ecL_main_22
ecL_main_20:
mov l0 g28
ecL_main_22:
jeq ecL_main_19 l0 g27
lim l2 92
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL_main_24 l0 l4
jmp ecIndexFault
ecL_main_24:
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
jlt ecL_main_25 l0 l4
jmp ecIndexFault
ecL_main_25:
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
jmp ecL_main_18
ecL_main_19:
int 3
mov l0 g31
lim l2 96
sum l2 g30 l2
sln l2 l0
ecL_main_26:
lim l0 1
jeq ecL_main_27 l0 g27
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
jeq ecL_main_33 l4 g27
and l4 l1 g26
jne ecL_main_30 l4 g27
jmp ecL_main_31
ecL_main_33:
jeq ecL_main_30 l1 l0
jgt ecL_main_30 l1 l0
ecL_main_31:
mov l0 g27
jmp ecL_main_32
ecL_main_30:
mov l0 g28
ecL_main_32:
jeq ecL_main_28 l0 g27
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
jeq ecL_main_36 l1 l0
ecL_main_37:
mov l0 g27
jmp ecL_main_38
ecL_main_36:
mov l0 g28
ecL_main_38:
jeq ecL_main_34 l0 g27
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
ecL_main_34:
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
jeq ecL_main_39 l0 g27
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
jmp ecL_main_14
ecL_main_39:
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
jeq ecL_main_41 l0 g27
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
jeq ecL_main_45 l1 l0
ecL_main_46:
mov l0 g27
jmp ecL_main_47
ecL_main_45:
mov l0 g28
ecL_main_47:
jne ecL_main_48 l0 g27
lim l2 32
sum l2 g30 l2
lby l0 l2
jne ecL_main_48 l0 g27
mov l0 g27
jmp ecL_main_49
ecL_main_48:
mov l0 g28
ecL_main_49:
jeq ecL_main_43 l0 g27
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
ecL_main_43:
jmp ecL_main_42
ecL_main_41:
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
jeq ecL_main_53 l4 g27
and l4 l1 g26
jne ecL_main_50 l4 g27
jmp ecL_main_51
ecL_main_53:
jlt ecL_main_50 l1 l0
ecL_main_51:
mov l0 g27
jmp ecL_main_52
ecL_main_50:
mov l0 g28
ecL_main_52:
lim l4 255
and l0 l0 l4
lim l2 32
sum l2 g30 l2
sby l2 l0
ecL_main_42:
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
jeq ecL_main_54 l0 g27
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
jeq ecL_main_61 l4 g27
and l4 l1 g26
jne ecL_main_58 l4 g27
jmp ecL_main_59
ecL_main_61:
jlt ecL_main_58 l1 l0
ecL_main_59:
mov l0 g27
jmp ecL_main_60
ecL_main_58:
mov l0 g28
ecL_main_60:
jeq ecL_main_56 l0 g27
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
ecL_main_56:
ecL_main_54:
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
jeq ecL_main_62 l0 g27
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
jeq ecL_main_69 l4 g27
and l4 l1 g26
jeq ecL_main_66 l4 g27
jmp ecL_main_67
ecL_main_69:
jgt ecL_main_66 l1 l0
ecL_main_67:
mov l0 g27
jmp ecL_main_68
ecL_main_66:
mov l0 g28
ecL_main_68:
jeq ecL_main_64 l0 g27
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
ecL_main_64:
ecL_main_62:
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
jeq ecL_main_70 l0 g27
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
jeq ecL_main_77 l4 g27
and l4 l1 g26
jeq ecL_main_74 l4 g27
jmp ecL_main_75
ecL_main_77:
jlt ecL_main_74 l1 l0
ecL_main_75:
mov l0 g27
jmp ecL_main_76
ecL_main_74:
mov l0 g28
ecL_main_76:
jeq ecL_main_72 l0 g27
lim l2 36
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL_main_78 l0 l4
jmp ecIndexFault
ecL_main_78:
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
jlt ecL_main_79 l0 l4
jmp ecIndexFault
ecL_main_79:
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
ecL_main_72:
ecL_main_70:
ecL_main_28:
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
jal ecFn_u32_tohex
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
jal ecFn_vprintf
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
jal ecFn_vprintf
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
jeq ecL_main_85 l4 g27
and l4 l1 g26
jeq ecL_main_82 l4 g27
jmp ecL_main_83
ecL_main_85:
jeq ecL_main_82 l1 l0
jgt ecL_main_82 l1 l0
ecL_main_83:
mov l0 g27
jmp ecL_main_84
ecL_main_82:
mov l0 g28
ecL_main_84:
jeq ecL_main_80 l0 g27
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
ecL_main_80:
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
jeq ecL_main_91 l4 g27
and l4 l1 g26
jne ecL_main_88 l4 g27
jmp ecL_main_89
ecL_main_91:
jlt ecL_main_88 l1 l0
ecL_main_89:
mov l0 g27
jmp ecL_main_90
ecL_main_88:
mov l0 g28
ecL_main_90:
jeq ecL_main_86 l0 g27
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
ecL_main_86:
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
ecL_main_92:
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
jeq ecL_main_97 l4 g27
and l4 l1 g26
jeq ecL_main_94 l4 g27
jmp ecL_main_95
ecL_main_97:
jlt ecL_main_94 l1 l0
ecL_main_95:
mov l0 g27
jmp ecL_main_96
ecL_main_94:
mov l0 g28
ecL_main_96:
jeq ecL_main_93 l0 g27
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL_main_100 l0 l4
jmp ecIndexFault
ecL_main_100:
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
jeq ecL_main_104 l4 g27
and l4 l1 g26
jne ecL_main_101 l4 g27
jmp ecL_main_102
ecL_main_104:
jgt ecL_main_101 l1 l0
ecL_main_102:
mov l0 g27
jmp ecL_main_103
ecL_main_101:
mov l0 g28
ecL_main_103:
jeq ecL_main_98 l0 g27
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
jlt ecL_main_105 l0 l4
jmp ecIndexFault
ecL_main_105:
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
jlt ecL_main_106 l0 l4
jmp ecIndexFault
ecL_main_106:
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
jlt ecL_main_107 l0 l4
jmp ecIndexFault
ecL_main_107:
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
jlt ecL_main_108 l0 l4
jmp ecIndexFault
ecL_main_108:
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
jlt ecL_main_111 l0 l4
jmp ecIndexFault
ecL_main_111:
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
jeq ecL_main_115 l4 g27
and l4 l1 g26
jne ecL_main_112 l4 g27
jmp ecL_main_113
ecL_main_115:
jgt ecL_main_112 l1 l0
ecL_main_113:
mov l0 g27
jmp ecL_main_114
ecL_main_112:
mov l0 g28
ecL_main_114:
jeq ecL_main_109 l0 g27
lim l2 108
sum l2 g30 l2
lln l0 l2
lim l4 4
and l5 l0 g26
jne ecIndexFault l5 g27
jlt ecL_main_116 l0 l4
jmp ecIndexFault
ecL_main_116:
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
jmp ecL_main_110
ecL_main_109:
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
jlt ecL_main_117 l0 l4
jmp ecIndexFault
ecL_main_117:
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
jlt ecL_main_118 l0 l4
jmp ecIndexFault
ecL_main_118:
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
ecL_main_110:
ecL_main_98:
lim l2 108
sum l2 g30 l2
lln l0 l2
mov l3 l0
mov l1 l0
mov l0 g28
jal ecUAdd
sln l2 l0
mov l0 l3
jmp ecL_main_92
ecL_main_93:
lim l2 112
sum l2 g30 l2
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
jeq ecL_main_121 l1 l0
ecL_main_122:
mov l0 g27
jmp ecL_main_123
ecL_main_121:
mov l0 g28
ecL_main_123:
jeq ecL_main_119 l0 g27
lim l0 0
lim l2 36
sum l2 g30 l2
sln l2 l0
ecL_main_119:
jmp ecL_main_26
ecL_main_27:
ecL_main_14:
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
