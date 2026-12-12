.text: base 1000h
lim l0 IVT(0)
lim l1 printf
sln l0 l1

jmp 0

printf:
pop g0
lim l0 0
lim l1 1
lim l2 65536
print_character:
lby l3 g0
jeq done l3 l0
sby l2 l3
sum g0 g0 l1
jmp print_character
done:
ret




