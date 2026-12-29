.text: base 10000h
lim fp 40000h
lim l0 1
sum l0 l0 l0
sum l0 l0 l0
sum l0 l0 l0
mul l0 l0 l0
lim l1 10
sub l1 l0 l1
sub l1 l0 l1
sub l1 l0 l1
sub l1 l0 l1

jal funct

lim g17 f6000000h
lim g16 'x'
sby g17 g16
jmp 0

funct:
pop l24
pop l25
pop l26
pop l27
sum l28 l24 l25
sum l29 l24 l25
sub l31 l29 l28
mov g31 l31
ret
