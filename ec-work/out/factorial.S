.data: base 196608
.ecData_buffer_res_0 byte [13:0]
.ecData_padding_13 byte [3:0]
.text: base 65536
lim fp 262144
lim g30 262144
lim g29 16728064
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 196624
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
ecFn_factorial:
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
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL_factorial_17 l1 l0
ecL_factorial_18:
mov l0 g27
jmp ecL_factorial_19
ecL_factorial_17:
mov l0 g28
ecL_factorial_19:
jeq ecL_factorial_15 l0 g27
lim l0 1
mov g31 l0
jmp ecL_factorial_14
jmp ecL_factorial_16
ecL_factorial_15:
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 1
pop l1
sum g29 g29 g28
jal ecUSub
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn_factorial
mov l0 g31
pop l1
sum g29 g29 g28
jal ecUMul
mov g31 l0
jmp ecL_factorial_14
ecL_factorial_16:
ecL_factorial_14:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecFn_main:
lim l4 8
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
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
int 7
mov l0 g31
lim l0 5
mov l2 g30
sln l2 l0
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn_factorial
mov l0 g31
lim l2 4
sum l2 g30 l2
sln l2 l0
lim l2 196608
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn_u32_tohex
lim l2 196608
mov l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 30
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 30
lim l4 65535
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn_vprintf
ecL_main_21:
lim l0 1
jeq ecL_main_22 l0 g27
jmp ecL_main_21
ecL_main_22:
ecL_main_20:
pop ra
sum g29 g29 g28
lim l4 8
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
ecUMul:
mov l10 l1
mov l11 l0
mov l0 g27
ecMulLoop:
jeq ecMulDone l11 g27
and l12 l11 g28
jeq ecMulSkip l12 g27
mov l1 l10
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
ecMulSkip:
shl l10 l10 g28
shr l11 l11 g28
jmp ecMulLoop
ecMulDone:
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
