module emcu_hexdec_builtin_led(input logic[3:0] to_encode, output logic[7:0] decoded);
	always @(*) begin
		case (to_encode) 
			4'h0 : decoded = 8'b11000000;
			4'h1 : decoded = 8'b11111001;
			4'h2 : decoded = 8'b10100100;
			4'h3 : decoded = 8'b10110000;
			4'h4 : decoded = 8'b10011001;
			4'h5 : decoded = 8'b10010010;
			4'h6 : decoded = 8'b10000010;
			4'h7 : decoded = 8'b11111000;
			4'h8 : decoded = 8'b10000000;
			4'h9 : decoded = 8'b10010000;
			4'ha : decoded = 8'b10001000;
			4'hb : decoded = 8'b10000011;
			4'hc : decoded = 8'b11000110;
			4'hd : decoded = 8'b10100001;
			4'he : decoded = 8'b10000110;
			4'hf : decoded = 8'b10001110;
			default : decoded = 8'b11111111;
		endcase
	end
endmodule

module emcu_counter(input wire clk,
					input wire rst,
					output logic[25:0] counter);

	always_ff @(posedge clk or posedge rst)
	begin
		if (rst) begin
			counter <= 26'h0;
		end else begin
			if (counter == 26'd49999999) begin
				counter <= 26'h0;
			end
			else begin
				counter <= counter + 26'h1;
			end
		end
	end
endmodule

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
			output reg[31:0] to_display);

    logic [31:0] pc;
    wire [31:0] address = 32'h0000DEAD;

	logic [25:0] cnt;
	logic [7:0] dig1;
	logic [7:0] dig2;
	logic [7:0] dig3;
	logic [7:0] dig4;

	wire tick;
	emcu_counter clock_div(.clk(clk), .rst(rst), .counter(cnt));
	assign tick = (cnt == 26'd49999999);

	emcu_pc program_counter(.clk(clk), .rst(rst), .increment(increment & tick), .load(load), .address(address), .pc(pc));
	emcu_hexdec_builtin_led dec1(.to_encode(pc[3:0]), .decoded(dig1));
	emcu_hexdec_builtin_led dec2(.to_encode(pc[7:4]), .decoded(dig2));
	emcu_hexdec_builtin_led dec3(.to_encode(pc[11:8]), .decoded(dig3));
	emcu_hexdec_builtin_led dec4(.to_encode(pc[15:12]), .decoded(dig4));

	always @(*)
	begin
		to_display[7:0] = dig1;
		to_display[15:8] = dig2;
		to_display[23:16] = dig3;
		to_display[31:24] = dig4;
	end
endmodule
	