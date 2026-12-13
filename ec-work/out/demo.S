.text: base 8192
lim fp 49152
lim g30 49152
lim g29 4096
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 8569
jal ecFn0
ecDone:
jmp 0
ecFn0:
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 4026925056
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l0 3840
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
ecL0:
pop ra
sum g29 g29 g28
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
