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

module emcu_rf(input wire clk,
			   input wire rst,
			   input wire wr_en,
			   input logic[5:0] wr_addr,
			   input logic[31:0] wr_data,
			   input logic[5:0] rd_addr_1,
			   input logic[5:0] rd_addr_2,
			   output logic[31:0] rd_data_1,
			   output logic[31:0] rd_data_2);

	logic [31:0] registers [63:0];
	
	assign rd_data_1 = registers[rd_addr_1];
	assign rd_data_2 = registers[rd_addr_2];

	always_ff @(posedge clk or posedge rst)
	begin
		if (rst) begin
			for (int i = 0; i < 64; i = i + 1) begin
				registers[i] <= 32'h0;
			end
		end
		else begin
			if (wr_en) begin
				registers[wr_addr] <= wr_data;
			end
		end
	end
endmodule

module emcu_alu(input wire clk,
				input wire rst,
				input wire en,
				input logic[7:0] operation,
				input logic signed[31:0] operand_1,
				input logic signed[31:0] operand_2,
				output logic signed[31:0] result,
				output logic err_invalid_op,
				output logic err_zero_div,
				output logic err_overflow,
				output logic err_underflow);

	logic signed[63:0] temp_res;
	logic temp_invalid_op;
	logic temp_zero_div;
	logic temp_overflow;
	logic temp_underflow;
	always_comb begin
		temp_res = result;
    	temp_invalid_op = 1'b0;
    	temp_zero_div = 1'b0;
		case (operation)
		8'h2  : begin temp_res = operand_1 + operand_2; temp_invalid_op = 1'h0; end
		8'h3  : begin temp_res = operand_1 - operand_2; temp_invalid_op = 1'h0; end
		8'h4  : begin temp_res = operand_1 * operand_2; temp_invalid_op = 1'h0; end
		8'h5  : begin
		if (operand_2 == 0) begin
			temp_res = result;
			temp_zero_div = 1'h1;
			end
			else begin
				temp_res = operand_1 / operand_2; temp_invalid_op = 1'h0; end
			end
		8'hf  : begin temp_res = operand_1 & operand_2; temp_invalid_op = 1'h0; end
		8'he  : begin temp_res = operand_1 | operand_2; temp_invalid_op = 1'h0; end
		8'h11 : begin temp_res = operand_1 ^ operand_2; temp_invalid_op = 1'h0; end
		8'hd  : begin temp_res = ~(operand_1 | operand_2); temp_invalid_op = 1'h0; end
		8'h12 : begin temp_res = ~(operand_1 & operand_2); temp_invalid_op = 1'h0; end
		8'h10 : begin temp_res = ~(operand_1); temp_invalid_op = 1'h0; end
		default: temp_invalid_op = 1'h1;
		endcase
		temp_overflow  = (temp_res > 64'sd2147483647);
		temp_underflow = (temp_res < -64'sd2147483648);
	end

	always_ff @(posedge clk or posedge rst)
	begin
		if (rst) begin
			result <= 32'b0;
			err_invalid_op <= 0;
			err_overflow <= 0;
			err_underflow <= 0;
			err_zero_div <= 0;
		end
		else begin
			if (en) begin
				err_invalid_op <= temp_invalid_op;
				err_overflow <= temp_overflow;
				err_underflow <= temp_underflow;
				err_zero_div <= temp_zero_div;
				result <= temp_res[31:0];
			end
		end
	end
endmodule

module emcu_instr_dec(
	input logic[103:0]  instruction,
	output logic[7:0]  opcode,
	output logic[31:0] op1_All,
	output logic[31:0] op2_All,
	output logic[31:0] op3_All);

	assign opcode = instruction[7:0];
	assign op1_All = instruction[39:8];
	assign op2_All = instruction[71:40];
	assign op3_All = instruction[103:72];
endmodule

module emcu_memory(
	/** From CPU internal **/
	input wire clk,
	input wire rst,
	input wire en,
	input wire d_or_i, //0 is instruction, 1 is data
	input wire read_or_write, //0 is write, 1 is read
	input logic[3:0] 	transfer_width, 
	input logic[31:0]   program_counter,
	input logic[31:0]   data_address,
	input logic[31:0]	data_to_mem,
	/** To CPU internal **/
	output logic[103:0] data_from_mem,
	output logic busy,
	output logic done,
	output logic err,

	/** From CPU external **/
	input logic [7:0] mem_rdata,
	input logic mem_ready,
	input logic mem_error,
	/** To CPU external **/
	output logic mem_req,
	output logic mem_write,
	output logic [31:0] mem_addr,
	output logic [7:0] mem_wdata
);
	typedef enum logic [1:0] {
    IDLE, 		//2'b00
    WRITE,		//2'b01
	READ,		//2'b10
    COMPLETE 	//2'b11
	} state_t;

	logic [3:0] byte_transfer_index; // posso trasferire contemporaneamente max 13 byte, quindi 4 bit son sufficienti (log2(13) = 3.7)
	logic [3:0] n_bytes_to_transfer; // come sopra posso trasferire max 13 byte mi bastano 4 bit
	logic [31:0] current_address; // indirizzo verso cui scrivo o da cui sto leggendo
	logic [31:0] write_buffer; // Buffer per ricordarmi cosa dovevo scrivere in memoria

	state_t state; // Stato FSM
	logic [31:0] cpu_mem_addr; // Vero indirizzo di destinazione
	assign cpu_mem_addr = (d_or_i) ? data_address : program_counter;

	logic invalid_data_transfer_width;
	assign invalid_data_transfer_width = transfer_width != 4'h1 && transfer_width != 4'h2 && transfer_width != 4'h4;

	always_ff @(posedge clk)
	begin
		if (rst) begin
			// Resetting outputs to CPU
			data_from_mem <= 104'h0;
			busy <= 1'b0;
			done <= 1'b0;
			err  <= 1'b0;

			// Resetting outputs to mem controller
			mem_req <= 1'b0;
			mem_write <= 1'b0;
			mem_addr <= 32'h0;
			mem_wdata <= 8'h0;

			// Resetting my own state
			state <= IDLE;
		end
		else begin 
			case (state)
				IDLE: begin
					done <= 1'b0;
					if (en) begin
						/** Set output to CPU **/
						busy <= 1'b1;
						data_from_mem <= 32'h0;

						err <= 1'b0;
						/** Set local state **/
						byte_transfer_index <= 1'b0;
						current_address <= cpu_mem_addr;
						write_buffer <= data_to_mem;
							
						if (d_or_i && invalid_data_transfer_width) begin
							err <= 1'b1;
							mem_req <= 1'b0;
							state <= COMPLETE;
						end
						else begin
							if (d_or_i) begin
								n_bytes_to_transfer <= transfer_width;
								state <= read_or_write ? READ : WRITE;
							end else begin
								n_bytes_to_transfer <= 4'hd; // Ignoro transfer_width, può essere qualsiasi cosa questa transfer ha ampiezza 13 byte
								state <= READ; // Come sopra, ignoro read_or_write, può essere qualsiasi cosa questa trasnfer è una READ 
							end
							/** Set output to memory controller **/
							mem_req <= 1'b1;
							mem_write <= (d_or_i && !read_or_write);
							mem_addr <= cpu_mem_addr; // Che è esattamente il current_address, non posso però riusarlo ora perchè sono ff sullo stesso fronte di salite del clock quindi leggerei il vecchio valore
							mem_wdata <= data_to_mem[7:0]; // Come sopra è esattamente il write buffer ma non posso riusarlo ora perchè non è già assegnato solo perchè l'istruzione di assegnazione compare prima di questa
						end
					end
				end
				READ: begin
					
					if (mem_error) begin
						/* Output the failure to CPU and go to complete */
						err <= 1'b1;
						mem_req <= 1'b0;
						state <= COMPLETE;
					end
					else begin
						if (mem_ready) begin
							/** Tell CPU we have one byte **/
							data_from_mem[byte_transfer_index * 8 +:8] <= mem_rdata;
							byte_transfer_index <= byte_transfer_index + 4'b1;
							mem_addr <= current_address + 32'd1;
							current_address <= current_address + 32'd1;
							if (byte_transfer_index == n_bytes_to_transfer - 4'h1) begin
								mem_req <= 1'b0;
								state <= COMPLETE;
							end
						end
					end
				end
				WRITE: begin
					if (mem_error) begin
						/* Output the failure to CPU and go to complete */
						err <= 1'b1;
						mem_req <= 1'b0;
						state <= COMPLETE;
					end
					else begin
						if (mem_ready) begin
							/** Store the byte we want to memory **/
							byte_transfer_index <= byte_transfer_index + 4'b1;
							mem_addr <= current_address + 32'd1;
							current_address <= current_address + 32'd1;
							if (byte_transfer_index == n_bytes_to_transfer -4'h1) begin
								mem_req <= 1'b0;
								state <= COMPLETE;
							end
							else begin
								mem_wdata <= write_buffer[(byte_transfer_index + 4'b1) * 8 +:8];
							end
						end
					end
				end
				COMPLETE: begin
					done <= 1'b1;
					busy <= 1'b0;
					state <= IDLE;
					/** In caso eventuali errori siano segnalati, è CPU che se ne deve occupare **/
				end
			endcase
		end
	end
endmodule

module emcu_cpu(input wire clk,
			input wire rst,
			input logic[7:0] operation,
			input logic[31:0] operand_1,
			input logic[31:0] operand_2,
			output reg[31:0] to_display,
			output wire[31:0] result,
			output reg[3:0] errors);

	logic [7:0] dig1;
	logic [7:0] dig2;
	logic [7:0] dig3;
	logic [7:0] dig4;


	emcu_pc program_counter(.clk(clk), .rst(0), .increment(0), .load(0), .address(32'h0), .pc());
	emcu_rf register_file(.clk(clk), .rst(0), .wr_en(0), .wr_addr(0), .wr_data(0), .rd_addr_1(0), .rd_addr_2(0), .rd_data_1(), .rd_data_2());
	emcu_alu alu(.clk(clk), .rst(rst), .en(1), .operation(operation), .operand_1(operand_1), .operand_2(operand_2), .result(result), .err_invalid_op(errors[0]), .err_overflow(errors[1]), .err_underflow(errors[2]), .err_zero_div(errors[3]));

	// Aggiungi qua
	emcu_hexdec_builtin_led dec1(.to_encode(result[3:0]), .decoded(dig1));
	emcu_hexdec_builtin_led dec2(.to_encode(result[7:4]), .decoded(dig2));
	emcu_hexdec_builtin_led dec3(.to_encode(result[11:8]), .decoded(dig3));
	emcu_hexdec_builtin_led dec4(.to_encode(result[15:12]), .decoded(dig4));

	always @(posedge clk)
	begin
		to_display[7:0] = dig1;
		to_display[15:8] = dig2;
		to_display[23:16] = dig3;
		to_display[31:24] = dig4;
	end
endmodule

module emcu(
	/** From CPU internal **/
	input wire clk,
	input wire rst,
	input wire en,
	input wire d_or_i, //0 is instruction, 1 is data
	input wire read_or_write, //0 is write, 1 is read
	input logic[3:0] 	transfer_width, 
	input logic[31:0]   program_counter,
	input logic[31:0]   data_address,
	input logic[31:0]	data_to_mem,
	/** To CPU internal **/
	output logic[103:0] data_from_mem,
	output logic busy,
	output logic done,
	output logic err,

	/** From CPU external **/
	input logic [7:0] mem_rdata,
	input logic mem_ready,
	input logic mem_error,
	/** To CPU external **/
	output logic mem_req,
	output logic mem_write,
	output logic [31:0] mem_addr,
	output logic [7:0] mem_wdata
	);

	emcu_memory mem(.clk(clk), .rst(rst), .en(en),
					.d_or_i(d_or_i), .read_or_write(read_or_write),
					.transfer_width(transfer_width), .program_counter(program_counter),
					.data_address(data_address), .data_to_mem(data_to_mem),
					.mem_rdata(mem_rdata), .mem_ready(mem_ready),
					.mem_error(mem_error), .data_from_mem(data_from_mem),
					.busy(busy), .done(done), .err(err), .mem_req(mem_req),
					.mem_write(mem_write), .mem_addr(mem_addr), .mem_wdata(mem_wdata));
endmodule
	