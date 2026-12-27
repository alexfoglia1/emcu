package emcu_isa_pkg;

typedef enum logic [7:0] {
    _ERR        = 8'h00, // Error opcode
    _NOP        = 8'h01, // No Operation
    _SUM        = 8'h02, // Sum
    _SUB        = 8'h03, // Subtract
    _MUL        = 8'h04, // Multiply
    _DIV        = 8'h05, // Divide
    _MOV        = 8'h06, // Move register
    _JMP        = 8'h07, // Jump unconditioned
    _JLT        = 8'h08, // Jump on less than
    _JEQ        = 8'h09, // Jump on equal
    _JNE        = 8'h0A, // Jump on not equal
    _JGT        = 8'h0B, // Jump on greater than
    _JAL        = 8'h0C, // Jump and link
    _NOR        = 8'h0D, // Logic NOR
    _ORR        = 8'h0E, // Logic OR
    _AND        = 8'h0F, // Logic AND
    _NOT        = 8'h10, // Logic NOT
    _XOR        = 8'h11, // Logic XOR
    _NND        = 8'h12, // Logic NAND
    _LIM        = 8'h13, // Load Immediate to register
    _SBY        = 8'h14, // Store 1 byte to memory
    _LBY        = 8'h15, // Load 1 byte from memory
    _SWD        = 8'h16, // Store 1 word (2 bytes) to memory
    _LWD        = 8'h17, // Load 1 word (2 bytes) from memory
    _SLN        = 8'h18, // Store 1 long (4 bytes) to memory
    _LLN        = 8'h19, // Load 1 long (4 bytes) from memory
    _SYS        = 8'h1A, // Syscall
    _INT        = 8'h1B, // SW Interrupt
    _RET        = 8'h1C, // Return to caller
    _TST        = 8'h1D, // Test error
    _RST        = 8'h1E, // HW Reset
    _PSH        = 8'h1F, // Push to stack
    _POP        = 8'h20, // Pop from stack
	_JRG        = 8'h21, // Jump to register value
	_SHL        = 8'h22, // Shift left register
	_SHR        = 8'h23, // Shift right register
    _MCP        = 8'h24, // Memcpy
    _MST        = 8'h25, // Memset

    OPCODE_SIZE = 8'h26
} emcu_opcode_t;

typedef enum logic[8:0]
{
    ERR_NOERROR       = 9'h000,
    ERR_ZERO_INSTR    = 9'h001,
    ERR_ILLG_INSTR    = 9'h002,
    ERR_UNVALID_PTR   = 9'h004,
    ERR_PC_OOB        = 9'h008,
    ERR_RF_OOB        = 9'h010,
    ERR_ALU_INV_OP    = 9'h020,
    ERR_ALU_ZERO_DIV  = 9'h040,
    ERR_ALU_OVERFLOW  = 9'h080,
    ERR_ALU_UNDERFLOW = 9'h100
} emcu_errcode_t;

typedef enum logic[8:0]
{
    REGISTER_SP = 9'h100,
    REGISTER_FP = 9'h80,
    REGISTER_RA = 9'h40
} emcu_specreg_t;
endpackage