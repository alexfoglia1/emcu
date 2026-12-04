module emcu_pc(input wire clk,
			   input wire rst,
			   input wire increment,
			   input wire load,
			   input reg[31:0] address,
			   output reg[31:0] pc);

always_ff @ (posedge clk or posedge rst)
begin
	if (rst) begin
		pc <= 32'h0;
	end
	else begin
		if (load) begin
			pc <= address;
		end
		else begin
			if (increment) begin
				pc <= pc + 32'hd;
			end
		end
	end
end
endmodule

module emcu(input wire clk,
            input wire rst,
			input wire increment,
			input wire load,
			input reg[31:0] address,
			output reg[31:0] pc);

	emcu_pc program_counter(.clk(clk), .rst(rst), .increment(increment), .load(load), .address(address), .pc(pc));
endmodule
	