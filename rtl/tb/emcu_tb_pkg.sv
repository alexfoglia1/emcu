package emcu_tb_pkg;

    localparam int MEM_SIZE = 1024;
	localparam real CLK_PERIOD_NS = 20.0;
		
    task automatic load_instruction_to_memory(
        ref logic [7:0] memory [0:MEM_SIZE-1],
        ref logic [31:0] address,
        input logic [7:0] op,
        input logic [31:0] a, b, c
    );
        logic [103:0] instruction;

        instruction = {c, b, a, op};

        for (int i = 0; i < 13; i++)
            memory[address+i] = instruction[i*8 +: 8];

        address = address + 13;
    endtask

endpackage