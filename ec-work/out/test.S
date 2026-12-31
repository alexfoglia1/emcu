.text: base 65536
lim fp 262144
lim g30 262144
lim g29 16728064
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 65783
jal ecFn_main
ecDone:
jmp 0
ecFn_main:
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
jmp ecL_main_0
ecL_main_0:
pop ra
sum g29 g29 g28
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
