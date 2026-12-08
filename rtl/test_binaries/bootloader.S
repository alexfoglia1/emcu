.text: base 0

lim UART_TX_REG UART_TXD
lim UART_RX_REG UART_RXD
lim UART_RX_CNT UART_RXLEN
lim ZERO 0
lim ONE 1
lim TEN 10
lim INT_SIZE 4
lim INSTR_SIZE 13
lim ELF_HDR_LEN 16
lim ELF_MEM_DEST_REG ELF_MEM_DEST_ADDR
lim RX_COUNTER 0
lim ASCII_ZERO '0'
lim PRINT_BUFFER PRINT_BUFFER_ADDR
lim PRINT_FIELD 0
lim APP_BASE APP_BASE_ADDR
lim RAM_END RAM_END_ADDR
lim MAX_PAYLOAD APP_CAPACITY

lim _A 'A'
lim _B 'B'
lim _C 'C'
lim _D 'D'
lim _E 'E'
lim _F 'F'
lim _G 'G'
lim _H 'H'
lim _I 'I'
lim _J 'J'
lim _K 'K'
lim _L 'L'
lim _M 'M'
lim _N 'N'
lim _O 'O'
lim _P 'P'
lim _Q 'Q'
lim _R 'R'
lim _S 'S'
lim _T 'T'
lim _U 'U'
lim _V 'V'
lim _W 'W'
lim _X 'X'
lim _Y 'Y'
lim _Z 'Z'
lim _NL 10
lim _CR 13
lim _SP 32

    sby UART_TX_REG _E
    sby UART_TX_REG _A
    sby UART_TX_REG _S
    sby UART_TX_REG _Y
    sby UART_TX_REG _M
    sby UART_TX_REG _C
    sby UART_TX_REG _U
    sby UART_TX_REG _SP
    sby UART_TX_REG _B
    sby UART_TX_REG _O
    sby UART_TX_REG _O
    sby UART_TX_REG _T
    sby UART_TX_REG _L
    sby UART_TX_REG _O
    sby UART_TX_REG _A
    sby UART_TX_REG _D
    sby UART_TX_REG _E
    sby UART_TX_REG _R
    sby UART_TX_REG _CR
    sby UART_TX_REG _NL
receive_header:
    lby UART_AVAILABLE UART_RX_CNT
    jeq receive_header UART_AVAILABLE ZERO
    lby CUR_UART_BYTE UART_RX_REG
    sby ELF_MEM_DEST_REG CUR_UART_BYTE
    sum ELF_MEM_DEST_REG ELF_MEM_DEST_REG ONE
    sum RX_COUNTER RX_COUNTER ONE
    jne receive_header RX_COUNTER ELF_HDR_LEN

parse_hdr:
    lim ELF_MEM_DEST_REG ELF_MEM_DEST_ADDR
    lln ELF_LEN_FIELD ELF_MEM_DEST_REG
    sum ELF_MEM_DEST_REG ELF_MEM_DEST_REG INT_SIZE
    lln DATA_LEN_FIELD ELF_MEM_DEST_REG
    sum ELF_MEM_DEST_REG ELF_MEM_DEST_REG INT_SIZE
    lln TEXT_BASE_FIELD ELF_MEM_DEST_REG
    sum ELF_MEM_DEST_REG ELF_MEM_DEST_REG INT_SIZE
    lln DATA_BASE_FIELD ELF_MEM_DEST_REG

validate_header:
    jgt invalid_eelf ELF_LEN_FIELD MAX_PAYLOAD
    jgt invalid_eelf DATA_LEN_FIELD ELF_LEN_FIELD
    sub TEXT_LEN_FIELD ELF_LEN_FIELD DATA_LEN_FIELD
    jlt invalid_eelf TEXT_LEN_FIELD INSTR_SIZE
    div PRINT_TMP TEXT_LEN_FIELD INSTR_SIZE
    mul PRINT_TMP PRINT_TMP INSTR_SIZE
    jne invalid_eelf PRINT_TMP TEXT_LEN_FIELD

validate_text:
    jlt invalid_eelf TEXT_BASE_FIELD APP_BASE
    jgt invalid_eelf TEXT_BASE_FIELD RAM_END
    sum TEXT_END TEXT_BASE_FIELD TEXT_LEN_FIELD
    jgt invalid_eelf TEXT_END RAM_END
    jeq receive_text_init DATA_LEN_FIELD ZERO

validate_data:
    jlt invalid_eelf DATA_BASE_FIELD APP_BASE
    jgt invalid_eelf DATA_BASE_FIELD RAM_END
    sum DATA_END DATA_BASE_FIELD DATA_LEN_FIELD
    jgt invalid_eelf DATA_END RAM_END

validate_overlap:
    jgt check_reverse_overlap TEXT_END DATA_BASE_FIELD
    jmp receive_text_init

check_reverse_overlap:
    jgt invalid_eelf DATA_END TEXT_BASE_FIELD

receive_text_init:
    sum ELF_MEM_DEST_REG TEXT_BASE_FIELD ZERO
    sum RX_REMAINING TEXT_LEN_FIELD ZERO

receive_text:
    lby UART_AVAILABLE UART_RX_CNT
    jeq receive_text UART_AVAILABLE ZERO
    lby CUR_UART_BYTE UART_RX_REG
    sby ELF_MEM_DEST_REG CUR_UART_BYTE
    sum ELF_MEM_DEST_REG ELF_MEM_DEST_REG ONE
    sub RX_REMAINING RX_REMAINING ONE
    jne receive_text RX_REMAINING ZERO

receive_data_init:
    jeq parse_eelf DATA_LEN_FIELD ZERO
    sum ELF_MEM_DEST_REG DATA_BASE_FIELD ZERO
    sum RX_REMAINING DATA_LEN_FIELD ZERO

receive_data:
    lby UART_AVAILABLE UART_RX_CNT
    jeq receive_data UART_AVAILABLE ZERO
    lby CUR_UART_BYTE UART_RX_REG
    sby ELF_MEM_DEST_REG CUR_UART_BYTE
    sum ELF_MEM_DEST_REG ELF_MEM_DEST_REG ONE
    sub RX_REMAINING RX_REMAINING ONE
    jne receive_data RX_REMAINING ZERO

parse_eelf:
print_elf_size:

    sby UART_TX_REG _E
    sby UART_TX_REG _L
    sby UART_TX_REG _F
    sby UART_TX_REG _SP
    sby UART_TX_REG _S
    sby UART_TX_REG _I
    sby UART_TX_REG _Z
    sby UART_TX_REG _E
    sby UART_TX_REG _SP
    sum PRINT_VALUE ELF_LEN_FIELD ZERO
    jmp print_uint

print_data_size:
    sby UART_TX_REG _D
    sby UART_TX_REG _A
    sby UART_TX_REG _T
    sby UART_TX_REG _A
    sby UART_TX_REG _SP
    sby UART_TX_REG _S
    sby UART_TX_REG _I
    sby UART_TX_REG _Z
    sby UART_TX_REG _E
    sby UART_TX_REG _SP
    sum PRINT_VALUE DATA_LEN_FIELD ZERO
    jmp print_uint

print_text_base:
    sby UART_TX_REG _T
    sby UART_TX_REG _E
    sby UART_TX_REG _X
    sby UART_TX_REG _T
    sby UART_TX_REG _SP
    sby UART_TX_REG _B
    sby UART_TX_REG _A
    sby UART_TX_REG _S
    sby UART_TX_REG _E
    sby UART_TX_REG _SP
    sum PRINT_VALUE TEXT_BASE_FIELD ZERO
    jmp print_uint

print_data_base:
    sby UART_TX_REG _D
    sby UART_TX_REG _A
    sby UART_TX_REG _T
    sby UART_TX_REG _A
    sby UART_TX_REG _SP
    sby UART_TX_REG _B
    sby UART_TX_REG _A
    sby UART_TX_REG _S
    sby UART_TX_REG _E
    sby UART_TX_REG _SP
    sum PRINT_VALUE DATA_BASE_FIELD ZERO
    jmp print_uint

print_uint:
    sum PRINT_PTR PRINT_BUFFER ZERO

print_uint_convert:
    div PRINT_QUOTIENT PRINT_VALUE TEN
    mul PRINT_TMP PRINT_QUOTIENT TEN
    sub PRINT_DIGIT PRINT_VALUE PRINT_TMP
    sum PRINT_DIGIT PRINT_DIGIT ASCII_ZERO
    sby PRINT_PTR PRINT_DIGIT
    sum PRINT_PTR PRINT_PTR ONE
    sum PRINT_VALUE PRINT_QUOTIENT ZERO
    jne print_uint_convert PRINT_VALUE ZERO

print_uint_transmit:
    sub PRINT_PTR PRINT_PTR ONE
    lby PRINT_DIGIT PRINT_PTR
    sby UART_TX_REG PRINT_DIGIT
    jne print_uint_transmit PRINT_PTR PRINT_BUFFER
    sby UART_TX_REG _CR
    sby UART_TX_REG _NL

print_uint_return:
    sum PRINT_FIELD PRINT_FIELD ONE
    jeq print_data_size PRINT_FIELD ONE
    lim PRINT_TMP 2
    jeq print_text_base PRINT_FIELD PRINT_TMP
    lim PRINT_TMP 3
    jne boot_run PRINT_FIELD PRINT_TMP
    jeq no_data DATA_LEN_FIELD ZERO
    jmp print_data_base

no_data:

    sby UART_TX_REG _N
    sby UART_TX_REG _O
    sby UART_TX_REG _SP
    sby UART_TX_REG _D
    sby UART_TX_REG _A
    sby UART_TX_REG _T
    sby UART_TX_REG _A
    sby UART_TX_REG _CR
    sby UART_TX_REG _NL
    jmp boot_run

boot_run:

    sby UART_TX_REG _R
    sby UART_TX_REG _U
    sby UART_TX_REG _N
    sby UART_TX_REG _CR
    sby UART_TX_REG _NL
    lim UART_AVAILABLE UART_TXLEN

wait_tx_empty:
    lby CUR_UART_BYTE UART_AVAILABLE
    jne wait_tx_empty CUR_UART_BYTE ZERO
    jrg TEXT_BASE_FIELD

invalid_eelf:

    sby UART_TX_REG _I
    sby UART_TX_REG _N
    sby UART_TX_REG _V
    sby UART_TX_REG _A
    sby UART_TX_REG _L
    sby UART_TX_REG _I
    sby UART_TX_REG _D
    sby UART_TX_REG _SP
    sby UART_TX_REG _E
    sby UART_TX_REG _E
    sby UART_TX_REG _L
    sby UART_TX_REG _F
    sby UART_TX_REG _CR
    sby UART_TX_REG _NL
error_stop:
    jmp error_stop
