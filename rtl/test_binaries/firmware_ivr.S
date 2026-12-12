.text: base 4096
lim l0 IVT(0)
lim l1 printf
sln l0 l1
lim l0 IVT(1)
lim l1 getchar
sln l0 l1
lim l0 IVT(2)
lim l1 print_two
sln l0 l1
lim l0 IVT(3)
lim l1 putchar
sln l0 l1
jmp 0

printf:
pop g0
lim g1 0
lim g2 1
lim g3 65536
print_character:
lby g4 g0
jeq printed g4 g1
sby g3 g4
sum g0 g0 g2
jmp print_character
printed:
ret

getchar:
lim g1 65537
lim g2 65536
lim g3 0
wait_character:
lby g4 g1
jeq wait_character g4 g3
lby g31 g2
ret

print_two:
pop g0
lim g1 10
lim g2 48
lim g3 65536
div g4 g0 g1
mul g5 g4 g1
sub g5 g0 g5
sum g4 g4 g2
sum g5 g5 g2
sby g3 g4
sby g3 g5
ret

putchar:
pop g0
lim g1 65536
sby g1 g0
ret
