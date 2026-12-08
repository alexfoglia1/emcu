.text: base 8192

lim l0 65536
lim l1 65537
lim l2 0

loop:
    lby l3 l1
    jeq loop l3 l2

    lby l4 l0
    sby l0 l4

    jmp loop