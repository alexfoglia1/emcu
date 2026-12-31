.text: base 65536
lim fp 262144
lim g30 262144
lim g29 16728064
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 66966
jal ecFn_main
ecDone:
jmp 0
ecFn_main:
lim l4 4
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 0
mov l2 g30
swd l2 l0
ecL_main_1:
lim l0 1
jeq ecL_main_2 l0 g27
int 7
mov l0 g31
lim l0 0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 112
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
mov l2 g30
lwd l0 l2
mov l3 l0
sum l0 l0 g28
lim l4 65535
and l0 l0 l4
swd l2 l0
mov l0 l3
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 304
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL_main_8 l4 g27
and l4 l1 g26
jeq ecL_main_5 l4 g27
jmp ecL_main_6
ecL_main_8:
jgt ecL_main_5 l1 l0
ecL_main_6:
mov l0 g27
jmp ecL_main_7
ecL_main_5:
mov l0 g28
ecL_main_7:
jeq ecL_main_3 l0 g27
lim l0 0
lim l4 65535
and l0 l0 l4
mov l2 g30
swd l2 l0
ecL_main_3:
lim l0 1
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 112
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
jmp ecL_main_1
ecL_main_2:
ecL_main_0:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
