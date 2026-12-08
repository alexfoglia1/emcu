.text: base 0

lim l0 65536
lim l1 65536
lim l2 65537
lim l6 0
lim l7 1
lim l18 10
lim l14 4
lim l31 13
lim l4 16
lim l12 4000
lim l3 0
lim l19 '0'
lim l20 4080
lim l22 0
lim l24 4096
lim l25 65536
lim l30 61440

lim g0 'A'
lim g1 'B'
lim g2 'C'
lim g3 'D'
lim g4 'E'
lim g5 'F'
lim g6 'G'
lim g7 'H'
lim g8 'I'
lim g9 'J'
lim g10 'K'
lim g11 'L'
lim g12 'M'
lim g13 'N'
lim g14 'O'
lim g15 'P'
lim g16 'Q'
lim g17 'R'
lim g18 'S'
lim g19 'T'
lim g20 'U'
lim g21 'V'
lim g22 'W'
lim g23 'X'
lim g24 'Y'
lim g25 'Z'
lim g26 10
lim g27 13
lim g28 32

    sby l0 g4
    sby l0 g0
    sby l0 g18
    sby l0 g24
    sby l0 g12
    sby l0 g2
    sby l0 g20
    sby l0 g28
    sby l0 g1
    sby l0 g14
    sby l0 g14
    sby l0 g19
    sby l0 g11
    sby l0 g14
    sby l0 g0
    sby l0 g3
    sby l0 g4
    sby l0 g17
    sby l0 g27
    sby l0 g26
receive_header:
    lby l5 l2
    jeq receive_header l5 l6
    lby l13 l1
    sby l12 l13
    sum l12 l12 l7
    sum l3 l3 l7
    jne receive_header l3 l4

parse_hdr:
    lim l12 4000
    lln l8 l12
    sum l12 l12 l14
    lln l9 l12
    sum l12 l12 l14
    lln l10 l12
    sum l12 l12 l14
    lln l11 l12

validate_header:
    jgt invalid_eelf l8 l30
    jgt invalid_eelf l9 l8
    sub l26 l8 l9
    jlt invalid_eelf l26 l31
    div l23 l26 l31
    mul l23 l23 l31
    jne invalid_eelf l23 l26

validate_text:
    jlt invalid_eelf l10 l24
    jgt invalid_eelf l10 l25
    sum l27 l10 l26
    jgt invalid_eelf l27 l25
    jeq receive_text_init l9 l6

validate_data:
    jlt invalid_eelf l11 l24
    jgt invalid_eelf l11 l25
    sum l28 l11 l9
    jgt invalid_eelf l28 l25

validate_overlap:
    jgt check_reverse_overlap l27 l11
    jmp receive_text_init

check_reverse_overlap:
    jgt invalid_eelf l28 l10

receive_text_init:
    sum l12 l10 l6
    sum l29 l26 l6

receive_text:
    lby l5 l2
    jeq receive_text l5 l6
    lby l13 l1
    sby l12 l13
    sum l12 l12 l7
    sub l29 l29 l7
    jne receive_text l29 l6

receive_data_init:
    jeq parse_eelf l9 l6
    sum l12 l11 l6
    sum l29 l9 l6

receive_data:
    lby l5 l2
    jeq receive_data l5 l6
    lby l13 l1
    sby l12 l13
    sum l12 l12 l7
    sub l29 l29 l7
    jne receive_data l29 l6

parse_eelf:
print_elf_size:

    sby l0 g4
    sby l0 g11
    sby l0 g5
    sby l0 g28
    sby l0 g18
    sby l0 g8
    sby l0 g25
    sby l0 g4
    sby l0 g28
    sum l15 l8 l6
    jmp print_uint

print_data_size:
    sby l0 g3
    sby l0 g0
    sby l0 g19
    sby l0 g0
    sby l0 g28
    sby l0 g18
    sby l0 g8
    sby l0 g25
    sby l0 g4
    sby l0 g28
    sum l15 l9 l6
    jmp print_uint

print_text_base:
    sby l0 g19
    sby l0 g4
    sby l0 g23
    sby l0 g19
    sby l0 g28
    sby l0 g1
    sby l0 g0
    sby l0 g18
    sby l0 g4
    sby l0 g28
    sum l15 l10 l6
    jmp print_uint

print_data_base:
    sby l0 g3
    sby l0 g0
    sby l0 g19
    sby l0 g0
    sby l0 g28
    sby l0 g1
    sby l0 g0
    sby l0 g18
    sby l0 g4
    sby l0 g28
    sum l15 l11 l6
    jmp print_uint

print_uint:
    sum l21 l20 l6

print_uint_convert:
    div l16 l15 l18
    mul l23 l16 l18
    sub l17 l15 l23
    sum l17 l17 l19
    sby l21 l17
    sum l21 l21 l7
    sum l15 l16 l6
    jne print_uint_convert l15 l6

print_uint_transmit:
    sub l21 l21 l7
    lby l17 l21
    sby l0 l17
    jne print_uint_transmit l21 l20
    sby l0 g27
    sby l0 g26

print_uint_return:
    sum l22 l22 l7
    jeq print_data_size l22 l7
    lim l23 2
    jeq print_text_base l22 l23
    lim l23 3
    jne boot_run l22 l23
    jeq no_data l9 l6
    jmp print_data_base

no_data:

    sby l0 g13
    sby l0 g14
    sby l0 g28
    sby l0 g3
    sby l0 g0
    sby l0 g19
    sby l0 g0
    sby l0 g27
    sby l0 g26
    jmp boot_run

boot_run:

    sby l0 g17
    sby l0 g20
    sby l0 g13
    sby l0 g27
    sby l0 g26
    lim l5 65538

wait_tx_empty:
    lby l13 l5
    jne wait_tx_empty l13 l6
    jrg l10

invalid_eelf:

    sby l0 g8
    sby l0 g13
    sby l0 g21
    sby l0 g0
    sby l0 g11
    sby l0 g8
    sby l0 g3
    sby l0 g28
    sby l0 g4
    sby l0 g4
    sby l0 g11
    sby l0 g5
    sby l0 g27
    sby l0 g26
error_stop:
    jmp error_stop
