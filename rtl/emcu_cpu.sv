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
			   input logic increment_sp,
			   input logic decrement_sp,
			   input logic[8:0] wr_addr,
			   input logic[31:0] wr_data,
			   input logic[8:0] rd_addr_1,
			   input logic[8:0] rd_addr_2,
			   output logic[31:0] rd_data_1,
			   output logic[31:0] rd_data_2,
			   output logic[31:0] debug_sp,
			   output logic[31:0] debug_fp,
			   output logic[31:0] debug_ra);

	import emcu_isa_pkg::*;

	/** Questi sono i registri accedibili esplicitamente dalle istruzioni: l0-31, g0-31, fp, sp, ra **/
	logic [31:0] registers [63:0];
	logic [29:0] sp_internal;
	logic [31:0] stack_pointer;
	logic [31:0] frame_pointer;
	logic [31:0] return_address;

	assign stack_pointer = {sp_internal, 2'b00};
	assign debug_sp = stack_pointer;
	assign debug_fp = frame_pointer;
	assign debug_ra = return_address;
	
	always_comb begin
		if (rd_addr_1 < REGISTER_RA) begin
			rd_data_1 = registers[rd_addr_1];
		end
		else begin
			if (rd_addr_1 == REGISTER_SP)
				rd_data_1 = frame_pointer + stack_pointer;
			else if (rd_addr_1 == REGISTER_FP)
				rd_data_1 = frame_pointer;
			else if (rd_addr_1 == REGISTER_RA)
				rd_data_1 = return_address;				
			else
				rd_data_1 = registers[0]; // Leggo sempre il l0 se codifica errata, intercettata prima comunque e CPU in fault
		end
		if (rd_addr_2 < 64) begin
			rd_data_2 = registers[rd_addr_2];
		end
		else begin
			if (rd_addr_2 == REGISTER_SP)
				rd_data_2 = frame_pointer + stack_pointer;
			else if (rd_addr_2 == REGISTER_FP)
				rd_data_2 = frame_pointer;
			else if (rd_addr_2 == REGISTER_RA)
				rd_data_2 = return_address;
			else
				rd_data_2 = registers[0]; // Leggo sempre il l0 se codifica errata, intercettata prima comunque e CPU in fault
		end		
	end

	always_ff @(posedge clk or posedge rst)
	begin
		if (rst) begin
			for (int i = 0; i < REGISTER_RA; i = i + 1) begin
				registers[i] <= 32'h0;
			end
			sp_internal <= 30'h0;
			frame_pointer <= 32'h0;
			return_address <= 32'h0;
		end
		else begin
			if (wr_en) begin
				if (wr_addr != REGISTER_SP) begin // Stack Pointer modificabile solo mediante segnali di controllo increment/decrement 
					if (wr_addr < REGISTER_RA) // general purpose
						registers[wr_addr] <= wr_data;
					else if (wr_addr == REGISTER_RA)
						return_address <= wr_data;
					else if (wr_addr == REGISTER_FP)
						frame_pointer <= wr_data;
				end
			end

			if (increment_sp && !decrement_sp)
				 sp_internal <= sp_internal + 30'h1;
			else if (decrement_sp && !increment_sp)
				 sp_internal <= sp_internal - 30'h1;
		end
	end
endmodule

module emcu_alu(input wire clk,
				input wire rst,
				input wire en,
				input logic[7:0] operation_instr,
				input logic signed[31:0] operand_1_rf,
				input logic signed[31:0] operand_2_rf,

				output logic busy,
				output logic done,
				output logic signed[31:0] result,
				output logic err_invalid_op,
				output logic err_zero_div,
				output logic err_overflow,
				output logic err_underflow);
import emcu_isa_pkg::*;

	typedef enum logic[1:0] {
    OPER_ACQUIRE, //2'b00 /** Aggiunto per slack in datapath tra register file e uscita alu **/
	COMPUTING,	  //2'b01
    DIVIDING,	  //2'b10
	CHECK		  //2'b11
	} alu_state_t;

	alu_state_t state;
	logic signed[63:0] temp_res;

	logic [31:0] divided;
	logic [31:0] divisor;
	logic signed [31:0] quotient;
	logic neg_div;

	/** Mi salvo gli operandi in 64 flip flop in OPER_ACQUIRE almeno l'usicta del register file smette di essere propagata attraverso la ALU **/
	logic signed[31:0] operand_1; 
	logic signed[31:0] operand_2;
	/** Mi salvo anche in 8 flip flop l'opcode in OPER_ACQUIRE **/
	logic [7:0] operation;

	always_ff @ (posedge clk or posedge rst) begin
		if (rst) begin
			busy <= 1'b0;
			result <= 32'h0;
			done <= 1'b0;			
			err_invalid_op <= 1'b0;
			err_zero_div <= 1'b0;
			err_overflow <= 1'b0;
			err_underflow <= 1'b0;

			divided <= 32'h0;
			divisor <= 32'h0;
			quotient <= 32'h0;
			neg_div <= 1'b0;
			state <= OPER_ACQUIRE;
		end
		else begin
			busy <= 1'b0;
			done <= 1'b0;
			err_invalid_op <= 1'b0;
			err_zero_div <= 1'b0;
			err_overflow <= 1'b0;
			err_underflow <= 1'b0;

			state <= OPER_ACQUIRE;
			
			case (state)
			OPER_ACQUIRE : begin
				if (en) begin /** OPER_ACQUIRE è condizionata da enable, dopodichè la ALU va avanti per la sua strada **/
					operand_1 <= operand_1_rf;
					operand_2 <= operand_2_rf;
					operation <= operation_instr;

					busy <= 1'b1;
					state <= COMPUTING;
				end
			end
			COMPUTING : begin		
				case (operation)
				_SUM : begin
					busy <= 1'b1;
					temp_res <= operand_1 + operand_2;
					state <= CHECK;
				end
				_SUB : begin
					busy <= 1'b1;
					temp_res <= operand_1 - operand_2;
					state <= CHECK;
				end
				_MUL : begin
					busy <= 1'b1;
					temp_res <= operand_1 * operand_2;
					state <= CHECK;
				end
				_DIV : begin
					if (operand_1 == operand_2 && operand_2 != 32'sh0) begin
						busy <= 1'b1;
						temp_res <= 64'sh1;
						state <= CHECK;	
					end
					else begin
						quotient <= 32'h0;
						divided <= (operand_1 < 0) ? -operand_1 : operand_1;
						divisor <= (operand_2 < 0) ? -operand_2 : operand_2;

						neg_div <= operand_1[31] ^ operand_2[31];
						busy <= 1'b1;
						state <= DIVIDING;
						end
				end
				_AND : begin
					busy <= 1'b1;
					temp_res <= operand_1 & operand_2;
					state <= CHECK;
				end
				_ORR : begin
					busy <= 1'b1;
					temp_res <= operand_1 | operand_2;
					state <= CHECK;
				end
				_XOR : begin
					busy <= 1'b1;
					temp_res <= operand_1 ^ operand_2;
					state <= CHECK;
				end
				_NOR : begin
					busy <= 1'b1;
					temp_res <= ~(operand_1 | operand_2);
					state <= CHECK;
				end
				_NND : begin
					busy <= 1'b1;
					temp_res <= ~(operand_1 & operand_2);
					state <= CHECK;
				end
				_NOT : begin
					busy <= 1'b1;
					temp_res <= ~(operand_1);
					state <= CHECK;
				end
				_JEQ : begin
					busy <= 1'b1;
					temp_res <= (operand_1 == operand_2);
					state <= CHECK;
				end
				_JGT : begin
					busy <= 1'b1;
					temp_res <= ($unsigned(operand_1) > $unsigned(operand_2));
					state <= CHECK;
				end
				_JLT : begin
					busy <= 1'b1;
					temp_res <= ($unsigned(operand_1) < $unsigned(operand_2));
					state <= CHECK;
				end
				_JNE : begin
					busy <= 1'b1;
					temp_res <= (operand_1 != operand_2);
					state <= CHECK;
				end
				_SHL: begin
					busy <= 1'b1;
					temp_res <= $signed({operand_1 << operand_2});
					state <= CHECK;
				end
				_SHR: begin
					busy <= 1'b1;
					temp_res <= $signed({operand_1 >> operand_2});
					state <= CHECK;
				end
				default : begin
					state <= OPER_ACQUIRE;
					err_invalid_op <= 1'b1;
					done <= 1'b1;
				end
				endcase				
			end
			DIVIDING: begin
				if (divisor == 32'b0) begin
					state <= OPER_ACQUIRE;
					err_zero_div <= 1'b1;
					done <= 1'b1;
				end
				else if (divisor == 32'b1) begin
					busy <= 1'b1;
					if (neg_div) begin
						temp_res <= -divided;
					end
					else begin
						temp_res <= divided;
					end
					state <= CHECK;
				end
				else begin
					busy <= 1'b1;
					if (divided >= divisor) begin /** Divisor deve essere > 0, se divided == 0 allora va subito nell'else e quotient vale correttamente 0 **/
						state <= DIVIDING;
						divided <= divided - divisor;
						quotient <= quotient + 32'h1;
					end
					else begin
						state <= CHECK;
						if (neg_div) begin
							temp_res <= -quotient;
						end
						else begin
							temp_res <= quotient;
						end
					end
				end
			end
			CHECK: begin
				err_overflow <= (temp_res > 64'sd2147483647);
				err_underflow <= (temp_res < -64'sd2147483648);
				result <= temp_res[31:0];
				done <= 1'b1;
				state <= OPER_ACQUIRE;
			end
			endcase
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

module emcu_memcpy_unit(
	input wire clk,
	input wire rst,

	input logic en_cpy,
	input logic en_set,

	input logic extmem_ready,
	input logic extmem_err,
	input logic [7:0] extmem_rdata,

	output logic extmem_req,
	output logic extmem_write,
	output logic [31:0] extmem_addr,
	output logic [7:0] extmem_wdata,

	input logic[31:0] memcpy_size,
	input logic[31:0] memcpy_src,
	input logic[31:0] memcpy_dst,
	

	output logic done,
	output logic err
);
	typedef enum logic[2:0] { 
		IDLE,
		READ_SOURCE,
		WAIT_SOURCE,
		WAIT_DEST,
		WAIT_SET
	} memcpy_state_t;

	logic [31:0] size;
	logic [31:0] src;
	logic [31:0] dst;

	memcpy_state_t state;
	always_ff @( posedge clk or posedge rst ) begin
		if (rst) begin
			done <= 1'b0;
			err <= 1'b0;

			extmem_req <= 1'b0;
			extmem_write <= 1'b0;
			extmem_addr <= 32'h0;
			extmem_wdata <= 8'h0;
			
			size <= 32'h0;
			src <= 32'h0;
			dst <= 32'h0;

			state <= IDLE;
		end
		else begin
			done <= 1'b0;
			err <= 1'b0;

			case (state) 
			IDLE: begin
				if (en_cpy) begin
					if (memcpy_size == 32'h0) begin
						done <= 1'b1;
					end
					else begin
						size <= memcpy_size;
						src <= memcpy_src;
						dst <= memcpy_dst;

						state <= READ_SOURCE;
					end
				end
				else if (en_set) begin
					if (memcpy_size == 32'h0) begin
						done <= 1'b1;
					end
					else begin
						size <= memcpy_size;

						extmem_req <= 1'b1;
						extmem_addr <= memcpy_dst;
						extmem_write <= 1'b1;
						extmem_wdata <= memcpy_src[7:0];

						state <= WAIT_SET;
					end
				end
			end
			READ_SOURCE: begin
				extmem_req <= 1'b1;
				extmem_addr <= src;
				extmem_write <= 1'b0;
				extmem_wdata <= 8'h0;

				state <= WAIT_SOURCE;
			end
			WAIT_SOURCE: begin
				if (extmem_err) begin
					state <= IDLE;
					done <= 1'b1;
					err <= 1'b1;
					extmem_req <= 1'b0;
				end				
				else begin
					if (extmem_ready) begin
						extmem_req <= 1'b1;
						extmem_addr <= dst;
						extmem_write <= 1'b1;
						extmem_wdata <= extmem_rdata;

						state <= WAIT_DEST;
					end
				end
			end
			WAIT_SET: begin
				if (extmem_err) begin
					state <= IDLE;
					done <= 1'b1;
					err <= 1'b1;
					extmem_req <= 1'b0;
					extmem_write <= 1'b0;
				end
				else if (extmem_ready) begin
					if (size == 32'h1) begin
						extmem_req <= 1'b0;
						extmem_write <= 1'b0;
						done <= 1'b1;
						state <= IDLE;
					end
					else begin
						extmem_addr <= extmem_addr + 32'h1;
						size <= size - 32'h1;
					end
				end
			end
			WAIT_DEST: begin
				if (extmem_err) begin
					state <= IDLE;
					done <= 1'b1;
					err <= 1'b1;
					extmem_req <= 1'b0;
				end
				else begin
					if (extmem_ready) begin

						dst <= dst + 32'h1;
						src <= src + 32'h1;

						size <= size - 32'h1;

						if (size == 32'h1) begin
							extmem_req <= 1'b0;
							done <= 1'b1;
							state <= IDLE;
						end
						else begin
							extmem_req <= 1'b1;
							extmem_addr <= src + 32'h1;
							extmem_write <= 1'b0;

							state <= WAIT_SOURCE;
						end
					end
				end
			end
			endcase
		end
	end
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
	} mem_state_t;

	logic [3:0] byte_transfer_index; // posso trasferire contemporaneamente max 13 byte, quindi 4 bit son sufficienti (log2(13) = 3.7)
	logic [3:0] n_bytes_to_transfer; // come sopra posso trasferire max 13 byte mi bastano 4 bit
	logic [31:0] current_address; // indirizzo verso cui scrivo o da cui sto leggendo
	logic [31:0] write_buffer; // Buffer per ricordarmi cosa dovevo scrivere in memoria

	mem_state_t state; // Stato FSM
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
						data_from_mem <= 104'h0;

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
					/** Qua ci arrivo anche se è asserito mem_error oltre a mem_ready, e done 1 + busy 0 bastano a cpu_controller per uscire da FETCH_WAIT (scartando istruzione, poco male per ora)
						ma soprattutto da WR_BACK_WAIT, che scriverà nel RF però robaccia. Risolto con FAULT **/
					done <= 1'b1;
					busy <= 1'b0;
					state <= IDLE;
				end
			endcase
		end
	end
endmodule

module emcu_cpu_control(input logic clk,										// Clock da esterno
						input logic rst,										// La CPU mi ha detto se devo stare in reset (potrebbe anche esserci un unico reset globale esterno, da decidere)

						input logic mem_busy,									// La CPU mi ha detto se la memoria è occupata
						input logic mem_done,									// La CPU mi ha detto se la memoria ha terminato un trasferimento
						input logic mem_err,									// La CPU mi ha detto se la memoria ha riscontrato un errore

						input logic[7:0] opcode,								// La CPU mi ha detto quale opcode sta attualmente eseguendo
						input logic[31:0] op1_All,								// La CPU mi ha detto qual è il valore dell'operando 1 fetchato
						input logic[31:0] op2_All,								// La CPU mi ha detto qual è il valore dell'operando 2 fetchato
						input logic[31:0] op3_All,								// La CPU mi ha detto qual è il valore dell'operando 3 fetchato
						input logic[31:0] program_counter,						// La CPU mi ha detto il suo attuale valore di program counter

						input logic [31:0] rf_read_data_1,						// La CPU mi ha detto cosa ha letto da rf_read_addr_1
						input logic [31:0] rf_read_data_2,						// La CPU mi ha detto cosa ha letto da rf_read_addr_2
					
						input logic alu_busy,									// La CPU mi ha detto se la ALU deve completare la sua operazione
						input logic alu_done,									// La CPU mi ha detto se la ALU ha completato la sua operazione
						input logic alu_zero_div,								// La CPU mi ha detto se la ALU ha asserito err division by zero
						input logic alu_invalid_opcode,							// La CPU mi ha detto se la ALU ha asserito invalid operation
						input logic alu_overflow,								// La CPU mi ha detto se la ALU ha asserito overflow
						input logic alu_underflow,								// La CPU mi ha detto se la ALU ha asserito underflow
						input logic[31:0] last_alu_result,						// La CPU mi ha detto cosa ha restituito la ALU
						input logic[31:0] recv_from_mem,						// La CPU mi ha detto cosa ha letto dalla memoria
						
						output logic enable_mem,								// Dirà alla CPU se accedere alla memoria
						output logic mem_read_or_write,							// Dirà alla CPU se l'accesso in memoria è una lettura o una scrittura
						output logic mem_operation_about_data_or_instruction, 	// Dirà alla CPU se l'operazione da fare in memoria riguarda dati o è il caricamento di una istruzione
						output logic[3:0] mem_transfer_width,					// Dirà alla CPU quanti byte è larga la transazione di memoria
						output logic[8:0] mem_transfer_addr_rf_register,		// Dirà alla CPU da quale registro prelevare l'indirizzo di destinazione della transazione in memoria 
						output logic[8:0] mem_transfer_val_rf_register,			// Dirà alla CPU da quale registro prelevare il valore da trasferire in memoria 
						output logic load_address_from_ivt,						// Dirà alla CPU se deve caricare un indirizzo puntato dall'Interrupt Vector Table
						output logic cpu_increment_pc,							// Dirà alla CPU se deve incrementare il program counter
						output logic cpu_set_pc_address,						// Dirà alla CPU se deve caricare un indirizzo nel program counter
						output logic cpu_set_pc_address_rf,						// Dirà alla CPU se deve caricare un indirizzo nel program counter prelevandolo dal RF
						output logic[31:0] cpu_pc_address_value,				// Dirà alla CPU quale indirizzo caricare nel program counter
						output logic cpu_load_instruction,						// Dirà alla CPU se i 13 byte che riceve dalla memoria li deve caricare nell'istruzione corrente

						output logic enable_alu,								// Dirà alla CPU se è il caso di abilitare la ALU, se sì, la ALU accetta direttamente opcode che già mi ha detto CPU
						output logic[1:0] rf_source_1_sel,						// Dirà alla CPU quale è la sorgente1 del RF (0 registro in operando 1, 1 registro in operando 2, 2 registro in operando 3, 3 return address)
						output logic[1:0] rf_source_2_sel,						// Dirà alla CPU quale è la sorgente2 del RF (0 registro in operando 1, 1 registro in operando 2, 2 registro in operando 3, 3 return address)
						output logic rf_increment_sp,							// Dirà alla CPU se incrementare lo stack pointer di 4 byte
						output logic rf_decrement_sp,							// Dirà alla CPU se decrementare lo stack pointer di 4 byte
						output logic store_rf,									// Dirà alla CPU di aggiornare il Register File
						output logic[8:0] store_rf_register,					// Dirà alla CPU quale registro aggiornare
						output logic[31:0] store_rf_value,						// Dirà alla CPU quale valore o lettura da registro salvare nel registro da aggiornare
						output logic store_rf_source,							// Dirà alla CPU se store_rf_value è da considerarsi fornito da logica di controllo (memoria o ALU) oppure è un valore da leggere in RF

						output logic[1:0] memcpy_enable,						// Dirà alla CPU se abilitare memcpy o memset
						input logic memcpy_done,								// La CPU mi ha detto se memcpy è completato
						input logic memcpy_fault,								// La CPU mi ha detto se memcpy ha fallito
						output logic [31:0]	memcpy_size,						// Dirà alla CPU la dimensione della memcpy
						output logic [31:0] memcpy_dst,			 				// Dirà alla CPU la destinazione della memcpy
						output logic [31:0] memcpy_src,							// Dirà alla CPU la sorgente della memcpy
						output logic memcpy_bus_owner,							// Comunica alla CPU chi è che deve detenere il bus con la memoria tra emcu_memcpy e emcu_mem
						
						output logic fault,										// Comunica alla CPU di trovarsi in FAULT
						output logic [8:0] err_reg,								// Comunica alla CPU il valore del registro REGERR
						input logic halt_request,								// La CPU mi ha detto se il debugger ha comandato "halt"
						input logic step_request,								// La CPU mi ha detto se il debugger ha comandato "step"
						input logic continue_request,							// La CPU mi ha detto se il debugger ha comandato "continue"
						input logic [31:0] breakpoint_addr,						// La CPU mi ha detto il valore di program counter a cui associare un breakpoint
						output logic breakpoint_hit								// Comunica alla CPU di aver raggiunto un breakpoint, quindi al debugger
						);

	import emcu_isa_pkg::*;
	import emcu_mem_pkg::*;

	typedef enum logic [3:0] {
    FETCH, 		  
	FETCH_WAIT,	  
	LOAD_INSTRUCTION_WAIT,
    DECODE,		  
	EXECUTE,	  
	ALU_WAIT,	  
    WR_BACK, 	  
	WR_BACK_WAIT, 
	FAULT,

	HALT
	} cpu_ctrl_state_t;	

	typedef enum logic [1:0] {
		MEMCPY_IDLE,
		MEMCPY_READ_OP1_OP2,
		MEMCPY_READ_OP3,
		MEMCPY_TRANSFER
	} execute_memcpy_state_t;

	cpu_ctrl_state_t state;
	execute_memcpy_state_t memcpy_state;

	logic single_step;
	logic local_halt;

	function automatic cpu_ctrl_state_t check_fetch_or_halt(input logic ss);
		if (ss == 1'b1) begin
			return HALT;
		end
		else begin
			return FETCH;
		end
	endfunction

	always_ff @(posedge clk)
	begin
		if (rst) begin
			enable_mem <= 1'b0;
			mem_read_or_write <= 1'b0;
			mem_operation_about_data_or_instruction <= 1'b0;
			cpu_increment_pc <= 1'b0;
			cpu_set_pc_address <= 1'b0;
			cpu_set_pc_address_rf <= 1'b0;
			mem_transfer_width <= 4'h0;
			mem_transfer_addr_rf_register <= 9'h0;
			mem_transfer_val_rf_register <= 9'h0;
			cpu_pc_address_value <= 32'h0;
			cpu_load_instruction <= 1'b0;
			load_address_from_ivt <= 1'b0;
			enable_alu <= 1'b0;
			rf_source_1_sel <= 2'h0;
			rf_source_2_sel <= 2'h0;
			err_reg <= ERR_NOERROR;
			store_rf <= 1'b0;
			store_rf_register <= 9'h0;
			store_rf_value <= 32'b0;
			store_rf_source <= 1'b0;
			rf_increment_sp <= 1'b0;
			rf_decrement_sp <= 1'b0;
			memcpy_state <= MEMCPY_IDLE;
			memcpy_enable <= 2'h0;
			memcpy_size <= 32'h0;
			memcpy_src <= 32'h0;
			memcpy_dst <= 32'h0;
			breakpoint_hit <= 1'b0;

			fault <= 1'b0;
			single_step <= 1'b0;
			local_halt <= 1'b0;
			state <= FETCH;
		end
		else begin
				/* Resetto i segnali impulsivi per precauzione, sennò potrebbe succedere che entro in fetch con mem busy dopo aver asserito increment_pc e set_pc_address, quindi non li de asserisco mai! */
				enable_mem <= 1'b0;			
				cpu_increment_pc <= 1'b0;
				cpu_set_pc_address <= 1'b0;
				cpu_set_pc_address_rf <= 1'b0;
				cpu_load_instruction <= 1'b0;
				enable_alu <= 1'b0;
				store_rf_source <= 1'b0;
				load_address_from_ivt <= 1'b0;
				memcpy_enable <= 2'h0;

				store_rf <= 1'b0;
				rf_increment_sp <= 1'b0;
				rf_decrement_sp <= 1'b0;
				breakpoint_hit <= 1'b0;
			
				if (halt_request) begin
					local_halt <= 1'b1;
				end
				
				case (state)
				FAULT: begin
					fault <= 1'b1; // Solo RST per uscire da qua...
				end
				HALT: begin
					single_step <= 1'b0;				
					if (continue_request) begin
						state <= FETCH;
					end
					else if (step_request) begin
						state <= FETCH;
						single_step <= 1'b1;
					end
				end
				FETCH : begin
					if (local_halt || halt_request) begin
						local_halt <= 1'b0;
						state <= HALT;
					end
					else begin
						if (!mem_busy && !mem_done) begin
							enable_mem <= 1'b1;									// Sono in FETCH e memoria OK: dico a cpu di abilitare r/w da memoria per leggere l'istruzione corrente
							mem_read_or_write <= 1'b1;							// Devo fare una FETCH, quindi metto 1 per dire alla CPU che la prossima operazione è una lettura
							mem_operation_about_data_or_instruction <= 1'b0;	// Devo fare una FETCH, quindi metto 0 per dire alla CPU che la prossima operazione riguarda una istruzione (il prossimo segnale asserito renderà inutile questo e il precedente per la logica di controllo di memoria, che potrebbe cambiare e quindi mi tutelo)
							mem_transfer_width <= 4'hd;							// Devo fare una FETCH, quindi dico alla CPU che la prossima transazione ha ampiezza 13 byte, pari a quella di una istruzione
							state <= FETCH_WAIT;
						end
					end
				end
				FETCH_WAIT : begin
					if (mem_done) begin
						if (mem_err) begin
							err_reg <= (err_reg | ERR_PC_OOB);
							state <= FAULT;
						end
						else begin
							cpu_load_instruction <= 1'b1;
							state <= LOAD_INSTRUCTION_WAIT;
						end
					end
				end
				LOAD_INSTRUCTION_WAIT: begin
					state <= DECODE;
				end
				DECODE: begin
					if (program_counter == breakpoint_addr) begin
						state <= HALT;
						breakpoint_hit <= 1'b1;
					end
					else begin
						state <= EXECUTE;
						case (opcode)
						_INT : begin
							if (op1_All > 255) begin
								err_reg <= (err_reg | ERR_ILLG_INSTR);
								state <= FAULT;
							end
						end
						_LIM: begin
							if (op1_All >= REGISTER_RA && op1_All != REGISTER_FP) begin
								err_reg <= (err_reg | ERR_RF_OOB);
								state <= FAULT;
							end
						end
						_JRG: begin
							if (op1_All >= REGISTER_RA) begin
								err_reg <= (err_reg | ERR_RF_OOB);
								state <= FAULT;							
							end
						end
						_MOV, _SBY, _LBY, _SWD, _LWD, _SLN, _LLN: begin
							if (op1_All >= REGISTER_RA || op2_All >= REGISTER_RA) begin
								err_reg <= (err_reg | ERR_RF_OOB);
								state <= FAULT;
							end
						end
						_PSH, _POP: begin
							if (op1_All > REGISTER_RA) begin /** return address consentito **/
								err_reg <= (err_reg | ERR_RF_OOB);
								state <= FAULT;
							end
						end
						_SUM, _SUB, _MUL, _DIV, _SHL, _SHR, _AND, _ORR, _XOR, _NOR, _NND: begin
							if (op1_All >= REGISTER_RA || op2_All >= REGISTER_RA || op3_All >= REGISTER_RA) begin
								err_reg <= (err_reg | ERR_RF_OOB);
								state <= FAULT;
							end
						end
						_NOT: begin
							if (op1_All >= REGISTER_RA || op2_All >= REGISTER_RA) begin
								err_reg <= err_reg | ERR_RF_OOB;
								state <= FAULT;
							end
						end
						_JEQ, _JNE, _JGT, _JLT: begin
							if (op2_All >= REGISTER_RA || op3_All >= REGISTER_RA) begin
								err_reg <= (err_reg | ERR_RF_OOB);
								state <= FAULT;
							end
						end
						_MCP, _MST: begin
							if (op1_All >= REGISTER_RA || op2_All >= REGISTER_RA || op3_All >= REGISTER_RA) begin
								err_reg <= (err_reg | ERR_RF_OOB);
								state <= FAULT;
								memcpy_state <= MEMCPY_IDLE;
							end
						end
						default: begin end
						endcase
					end
				end
				EXECUTE: begin
					case (opcode)
					_NOP, _LIM, _JMP, _JRG, _JAL, _RET, _MOV, _INT: begin
						state <= WR_BACK;
					end
					_SBY, _LBY, _SWD, _LWD, _SLN, _LLN, _PSH, _POP: begin
						if (mem_busy) begin
							state <= EXECUTE;
						end
						else begin
							if (opcode == _POP) begin
								rf_decrement_sp <= 1'b1;
							end
							state <= WR_BACK;
						end
					end
					_MCP, _MST: begin
						state <= EXECUTE;
						if (memcpy_state == MEMCPY_IDLE) begin
							rf_source_1_sel <= 2'h0;
							rf_source_2_sel <= 2'h1;
							memcpy_state <= MEMCPY_READ_OP1_OP2;
						end
						else if (memcpy_state == MEMCPY_READ_OP1_OP2) begin
							memcpy_size <= rf_read_data_1;
							memcpy_dst <= rf_read_data_2;

							rf_source_1_sel <= 2'h2;
							memcpy_state <= MEMCPY_READ_OP3;
						end
						else if (memcpy_state == MEMCPY_READ_OP3) begin
							memcpy_src <= rf_read_data_1;
							memcpy_state <= MEMCPY_TRANSFER;
							memcpy_enable <= (opcode == _MCP) ? 2'h1 : 2'h2;
						end
						else begin
							/** Memcpy transfer **/
							if (memcpy_fault) begin
								err_reg <= (err_reg | ERR_UNVALID_PTR);
								state <= FAULT;
							end
							else begin
								if (memcpy_done) begin
									state <= check_fetch_or_halt(single_step);
									memcpy_state <= MEMCPY_IDLE;
									cpu_increment_pc <= 1'b1;
								end
							end
						end
					end
					_SUM, _SUB, _MUL, _DIV, _SHL, _SHR, _AND, _ORR, _XOR, _NOR, _NND, _NOT: begin
						if (alu_busy) begin
							state <= EXECUTE;
						end
						else begin
							enable_alu <= 1'b1;
							rf_source_1_sel <= 2'h1;
							rf_source_2_sel <= 2'h2;
							state <= ALU_WAIT;
						end
					end
					_JEQ, _JNE, _JGT, _JLT: begin
						if (alu_busy) begin
							state <= EXECUTE;
						end
						else begin
							enable_alu <= 1'b1;
							rf_source_1_sel <= 2'h1;
							rf_source_2_sel <= 2'h2;
							state <= ALU_WAIT;
						end
					end
					default : begin
						err_reg <= err_reg | ((opcode == 8'h0)
						? ERR_ZERO_INSTR
						: ERR_ILLG_INSTR);

						state <= FAULT;
						end
					endcase
				end
				ALU_WAIT: begin
					if (alu_done) begin
						state <= WR_BACK;

						/** Gli errori di ALU non mi mandano in FAULT, però li segnalo in REGERR e eventualmente il SW può accedere a REGERR per decidere cosa fare (TODO _TST Opcode) **/
						/** Gli errori di ALU sono anche mutuamente esclusivi **/
						if (alu_invalid_opcode)
							err_reg <= (err_reg | ERR_ALU_INV_OP);
						else if (alu_zero_div) begin
							err_reg <= (err_reg | ERR_ALU_ZERO_DIV);
							cpu_increment_pc <= 1'b1;
        					state <= check_fetch_or_halt(single_step);
						end
						else if (alu_overflow)
							err_reg <= (err_reg | ERR_ALU_OVERFLOW);
						else if (alu_underflow)
							err_reg <= (err_reg | ERR_ALU_UNDERFLOW);
						// err_reg reset a istruzione _TST (TODO)
					end
				end
				WR_BACK: begin
					state <= check_fetch_or_halt(single_step);

					case (opcode)
					_NOP : begin
						cpu_increment_pc <= 1'b1;
					end
					_JMP : begin
						cpu_set_pc_address <= 1'b1;
						cpu_pc_address_value <= op1_All;
					end
					_JRG : begin
						cpu_set_pc_address_rf <= 1'b1;
						rf_source_1_sel <= 2'h0;
					end
					_JAL: begin
						cpu_set_pc_address <= 1'b1;
						cpu_pc_address_value <= op1_All;
						store_rf <= 1'b1;
						store_rf_register <= REGISTER_RA;
						store_rf_value <= program_counter + 32'hd;
					end
					_INT : begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h4;
						mem_read_or_write <= 1'b1;
						load_address_from_ivt <= 1'b1;

						state <= WR_BACK_WAIT;					
					end
					_RET: begin
						cpu_set_pc_address_rf <= 1'b1;
						rf_source_1_sel <= 2'h3;
					end
					_MOV : begin
						cpu_increment_pc <= 1'b1;
						store_rf <= 1'b1;
						store_rf_register <= op1_All[5:0];
						store_rf_value <= op2_All[5:0]; // store_rf_source lo asserisco quindi logica cominbatoria assegna il valore del registro op2 e non la sua semplice rappresentazione 0-63
						store_rf_source <= 1'b1;
					end
					_JEQ, _JGT, _JLT, _JNE : begin
						if (last_alu_result) begin
							cpu_set_pc_address <= 1'b1;
							cpu_pc_address_value <= op1_All;
						end
						else begin
							cpu_increment_pc <= 1'b1;
						end
					end
					_LIM : begin
						cpu_increment_pc <= 1'b1;
						store_rf <= 1'b1;
						store_rf_register <= op1_All[8:0]; // lim può vedere tutti e 9 i bit dei registri perchè puoi fare lim fp <indirizzo>
						store_rf_value <= op2_All;
					end
					_SUM, _SUB, _MUL, _DIV, _SHL, _SHR, _AND, _ORR, _XOR, _NOR, _NND, _NOT: begin
						cpu_increment_pc <= 1'b1;
						store_rf <= 1'b1;
						store_rf_register <= op1_All[5:0];
						store_rf_value <= last_alu_result;
					end
					_SBY : begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h1;
						mem_read_or_write <= 1'b0;

						mem_transfer_addr_rf_register <= op1_All[5:0];
						mem_transfer_val_rf_register <= op2_All[5:0];
						state <= WR_BACK_WAIT;
					end
					_LBY : begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h1;
						mem_read_or_write <= 1'b1;
						mem_transfer_addr_rf_register <= op2_All[5:0];

						state <= WR_BACK_WAIT;
					end
					_SWD : begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h2;
						mem_read_or_write <= 1'b0;

						mem_transfer_addr_rf_register <= op1_All[5:0];
						mem_transfer_val_rf_register <= op2_All[5:0];
						state <= WR_BACK_WAIT;
					end
					_LWD : begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h2;
						mem_read_or_write <= 1'b1;
						mem_transfer_addr_rf_register <= op2_All[5:0];

						state <= WR_BACK_WAIT;
					end
					_SLN : begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h4;
						mem_read_or_write <= 1'b0;

						mem_transfer_addr_rf_register <= op1_All[5:0];
						mem_transfer_val_rf_register <= op2_All[5:0];
						state <= WR_BACK_WAIT;
					end
					_LLN : begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h4;
						mem_read_or_write <= 1'b1;
						mem_transfer_addr_rf_register <= op2_All[5:0];

						state <= WR_BACK_WAIT;
					end
					_PSH: begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h4;
						mem_read_or_write <= 1'b0;

						mem_transfer_addr_rf_register <= REGISTER_SP;
						mem_transfer_val_rf_register <= op1_All[8:0]; // Push può vedere tutti e 9 i bit dei registri perchè puoi fare psh ra (return address)
						state <= WR_BACK_WAIT;					
					end
					_POP: begin
						enable_mem <= 1'b1;
						mem_operation_about_data_or_instruction <= 1'b1;
						mem_transfer_width <= 4'h4;
						mem_read_or_write <= 1'b1;
						mem_transfer_addr_rf_register <= REGISTER_SP;
						state <= WR_BACK_WAIT;					
					end
					default: /** Caso opcode non gestito **/
					begin
						err_reg <= err_reg | ((opcode == 8'h0)
						? ERR_ZERO_INSTR
						: ERR_ILLG_INSTR);
						state <= FAULT;
					end							
					endcase
				end
				WR_BACK_WAIT: begin
					case (opcode)
					/** TODO : Gestione di if (mem_err), non incrementare PC e non scrivere nel RF, per ora implementata con FAULT **/
						_SBY, _SWD, _SLN : begin
							if (mem_err) begin
								err_reg <= (err_reg | ERR_UNVALID_PTR);
								state <= FAULT;
							end
							else if (mem_done) begin
								cpu_increment_pc <= 1'b1;
								state <= check_fetch_or_halt(single_step);
							end
						end
						_PSH : begin
							if (mem_err) begin
								err_reg <= (err_reg | ERR_UNVALID_PTR);
								state <= FAULT;
							end
							else if (mem_done) begin
								cpu_increment_pc <= 1'b1;
								rf_increment_sp <= 1'b1;

								state <= check_fetch_or_halt(single_step);
							end
						end
						_LBY, _LWD, _LLN : begin
							if (mem_err) begin
								err_reg <= (err_reg | ERR_UNVALID_PTR);
								state <= FAULT;
							end
							else if (mem_done) begin
								store_rf <= 1'b1;
								store_rf_register <= op1_All[5:0];
								store_rf_value <= recv_from_mem;
								
								cpu_increment_pc <= 1'b1;
								state <= check_fetch_or_halt(single_step);
							end
						end
						_INT : begin
							if (mem_err) begin
								err_reg <= (err_reg | ERR_UNVALID_PTR);
								state <= FAULT;
							end
							else if (mem_done) begin
								cpu_set_pc_address <= 1'b1;
								cpu_pc_address_value <= recv_from_mem;
								store_rf <= 1'b1;
								store_rf_register <= REGISTER_RA;
								store_rf_value <= program_counter + 32'hd;

								state <= check_fetch_or_halt(single_step);
							end
						end
						_POP: begin
							if (mem_err) begin
								err_reg <= (err_reg | ERR_UNVALID_PTR);
								state <= FAULT;
							end
							else if (mem_done) begin
								store_rf <= 1'b1;
								store_rf_register <= op1_All[8:0]; // Pop può vedere tutti e 9 i bit dei registri perchè puoi fare pop ra
								store_rf_value <= recv_from_mem;

								cpu_increment_pc <= 1'b1;
								state <= check_fetch_or_halt(single_step);
							end
						end
					endcase
				end
				endcase
		end
	end

	assign memcpy_bus_owner = (state == EXECUTE) && (memcpy_state == MEMCPY_TRANSFER);
endmodule

module emcu_cpu(
    input logic clk,
    input logic rst,

    output logic mem_req,
    output logic mem_write,
    output logic [31:0] mem_addr,
    output logic [7:0] mem_wdata,

    input logic [7:0] mem_rdata,
    input logic mem_ready,
    input logic mem_error,

	output logic cpu_rst_out,

	output logic [7:0] to_display[4],
	output logic debug_txd,
	input logic debug_rxd);

	import emcu_isa_pkg::*;
	
/** CPU internal registers **/
	logic [103:0] instruction_register;
	logic [31:0]  program_counter;
	logic [7:0]   opcode;
	logic [31:0]  op1_All;
	logic [31:0]  op2_All;
	logic [31:0]  op3_All;
	logic [8:0]   err_reg;

	logic [8:0] rf_write_addr;
	logic [31:0] rf_write_data_ctrl;
	logic [31:0] rf_write_data;
	logic [8:0] rf_read_addr_1;
	logic [8:0] rf_read_addr_2;
	logic [31:0] rf_read_data_1;
	logic [31:0] rf_read_data_2;
	logic [8:0] rf_read_addr_1_ff;
	logic [8:0] rf_read_addr_2_ff;

	logic signed [31:0] alu_result;
	logic alu_invalid_opcode;
	logic alu_zero_div;
	logic alu_overflow;
	logic alu_underflow;

	logic [3:0] mem_transfer_width;
	logic [31:0] mem_address_to_access;
	logic [31:0] mem_data_to_write;
	logic [103:0] mem_data_read;

	logic [1:0] rf_source_1_sel;
	logic [1:0] rf_source_2_sel;
	logic cpu_rst;

/** CPU Wires to program counter **/
	logic increment_pc;
	logic load_address_pc;
	logic [31:0] jump_destination;
/** CPU Wires to register_file **/
	logic rf_write_enable;
	logic rf_increment_sp;
	logic rf_decrement_sp;
/** CPU Wires to ALU **/
	logic alu_enable;
	logic alu_busy;
	logic alu_done;
/** CPU Wires to memory interface **/
	logic mem_enable;
	logic mem_busy;
	logic mem_done;
	logic mem_internal_error;
	logic mem_read_or_write;
	logic mem_operation_about_data_or_instruction;
	logic extmem_req_mem;
	logic extmem_write_mem;
	logic [31:0] extmem_addr_mem;
	logic [7:0]  extmem_wdata_mem;
/** CPU Wires to memcpy unit **/
	logic [1:0] memcpy_en;
	logic memcpy_done;
	logic memcpy_err;
	logic [31:0] memcpy_src;
	logic [31:0] memcpy_dst;
	logic [31:0] memcpy_size;
	logic extmem_req_memcpy;
	logic extmem_write_memcpy;
	logic [31:0] extmem_addr_memcpy;
	logic [7:0]  extmem_wdata_memcpy;
/** CPU Wires to control **/
	logic load_instruction_commanded_by_control;
	logic ctrl_load_address_immediate;
	logic [31:0] ctrl_load_address_immediate_value;
	logic ctrl_load_address_from_rf;
	logic cpu_fault;
	logic store_rf_source;
	logic load_address_from_ivt;
	logic memcpy_bus_owner;
	logic breakpoint_hit;
/** CPU Wires to debugger **/
	logic dbg_halt_request;
	logic dbg_step_request;
	logic dbg_continue_request;
	logic dbg_rst;
	logic [31:0] debug_sp;
	logic [31:0] debug_fp;
	logic [31:0] debug_ra;
	logic [31:0] hw_breakpoint;


	import emcu_mem_pkg::*;

	emcu_pc pc(.clk(clk), .rst(cpu_rst), .increment(increment_pc), .load(load_address_pc), .address(jump_destination), .pc(program_counter));

	emcu_instr_dec instr_dec(.instruction(instruction_register), .opcode(opcode), .op1_All(op1_All), .op2_All(op2_All), .op3_All(op3_All));
	emcu_rf register_file(.clk(clk), .rst(cpu_rst), .wr_en(rf_write_enable),
						  .wr_addr(rf_write_addr), .wr_data(rf_write_data),
						  .increment_sp(rf_increment_sp), .decrement_sp(rf_decrement_sp),
						  .rd_addr_1(rf_read_addr_1), .rd_addr_2(rf_read_addr_2),
						  .rd_data_1(rf_read_data_1), .rd_data_2(rf_read_data_2),
						  .debug_sp(debug_sp), .debug_fp(debug_fp), .debug_ra(debug_ra));

	emcu_alu alu(.clk(clk), .rst(cpu_rst), .en(alu_enable), .operation_instr(opcode),
				  .operand_1_rf(rf_read_data_1), .operand_2_rf(rf_read_data_2),
				  .result(alu_result), .err_invalid_op(alu_invalid_opcode),
				  .busy(alu_busy), .done(alu_done),
				  .err_zero_div(alu_zero_div), .err_overflow(alu_overflow), .err_underflow(alu_underflow));

	 
	
	emcu_memory mem_interface(.clk(clk), .rst(cpu_rst), .en(mem_enable), .d_or_i(mem_operation_about_data_or_instruction), .read_or_write(mem_read_or_write),
							   .transfer_width(mem_transfer_width), .program_counter(program_counter), .data_address(mem_address_to_access),
								.data_to_mem(mem_data_to_write), .data_from_mem(mem_data_read), .busy(mem_busy), .done(mem_done), .err(mem_internal_error),
							   /** Connecting mem_interface to external provider **/
							   .mem_rdata(mem_rdata), .mem_ready(mem_ready), .mem_error(mem_error),
							   .mem_req(extmem_req_mem), .mem_write(extmem_write_mem), .mem_addr(extmem_addr_mem), .mem_wdata(extmem_wdata_mem));

	
	emcu_memcpy_unit memcpy_unit(.clk(clk), .rst(cpu_rst), .en_cpy(memcpy_en[0]), .en_set(memcpy_en[1]),
								 .extmem_ready(mem_ready), .extmem_err(mem_error), .extmem_rdata(mem_rdata), .extmem_req(extmem_req_memcpy),
								 .extmem_write(extmem_write_memcpy), .extmem_addr(extmem_addr_memcpy), .extmem_wdata(extmem_wdata_memcpy),
								 .memcpy_size(memcpy_size), .memcpy_src(memcpy_src), .memcpy_dst(memcpy_dst),
								 .done(memcpy_done), .err(memcpy_err));

	emcu_cpu_control cpu_controller(.clk(clk), .rst(cpu_rst),
									/** Memory signals **/
									.mem_busy(mem_busy), .mem_done(mem_done), .enable_mem(mem_enable), .recv_from_mem(mem_data_read[31:0]),
									.mem_err(mem_internal_error), .opcode(opcode),
									.mem_read_or_write(mem_read_or_write), .mem_operation_about_data_or_instruction(mem_operation_about_data_or_instruction),
									.mem_transfer_width(mem_transfer_width), .mem_transfer_addr_rf_register(rf_read_addr_1_ff), .mem_transfer_val_rf_register(rf_read_addr_2_ff),
									.load_address_from_ivt(load_address_from_ivt),
									/** Alu signals **/
									.alu_busy(alu_busy), .alu_done(alu_done), .last_alu_result(alu_result), .enable_alu(alu_enable),
									.alu_zero_div(alu_zero_div), .alu_invalid_opcode(alu_invalid_opcode), .alu_overflow(alu_overflow), .alu_underflow(alu_underflow),
									.op1_All(op1_All), .op2_All(op2_All), .op3_All(op3_All),
									/** Program counter signals **/
									.cpu_increment_pc(increment_pc), .cpu_set_pc_address(ctrl_load_address_immediate), .cpu_pc_address_value(ctrl_load_address_immediate_value),
									.cpu_set_pc_address_rf(ctrl_load_address_from_rf), .cpu_load_instruction(load_instruction_commanded_by_control), .program_counter(program_counter),
									/** Register file signals **/
									.rf_source_1_sel(rf_source_1_sel), .rf_source_2_sel(rf_source_2_sel),
									.store_rf(rf_write_enable), .store_rf_register(rf_write_addr), .store_rf_value(rf_write_data_ctrl), .store_rf_source(store_rf_source),
									.rf_increment_sp(rf_increment_sp), .rf_decrement_sp(rf_decrement_sp),
									.rf_read_data_1(rf_read_data_1), .rf_read_data_2(rf_read_data_2),
									/** Memcpy signals **/
									.memcpy_done(memcpy_done), .memcpy_fault(memcpy_err), .memcpy_enable(memcpy_en),
									.memcpy_size(memcpy_size), .memcpy_dst(memcpy_dst), .memcpy_src(memcpy_src),
									.memcpy_bus_owner(memcpy_bus_owner),
									/** Fault signals **/
									.fault(cpu_fault), .err_reg(err_reg),
									/** Debugger signals **/
									.halt_request(dbg_halt_request), .step_request(dbg_step_request), .continue_request(dbg_continue_request),
									.breakpoint_addr(hw_breakpoint), .breakpoint_hit(breakpoint_hit));

	emcu_cpu_dbg debugger(.clk(clk), .rst(rst), .fault(cpu_fault), .program_counter(program_counter), .opcode(opcode), .op1(op1_All), .op2(op2_All), .op3(op3_All), .err_reg(err_reg),
							   .alu_busy(alu_busy), .mem_error(mem_internal_error), .mem_busy(mem_busy), .rxd(debug_rxd), .txd(debug_txd),
							   .halt_request(dbg_halt_request), .step_request(dbg_step_request), .continue_request(dbg_continue_request),
							    .breakpoint_value(hw_breakpoint), .breakpoint_hit(breakpoint_hit),
							   .stack_pointer(debug_sp), .frame_pointer(debug_fp), .return_address(debug_ra), .reset_request(dbg_rst),
							   .rf_read_data_1(rf_read_data_1), .rf_read_data_2(rf_read_data_2), .rf_read_addr_1(rf_read_addr_1), .rf_read_addr_2(rf_read_addr_2));

	logic [7:0] dig1;
	logic [7:0] dig2;
	logic [7:0] dig3;
	logic [7:0] dig4;

	emcu_hexdec_builtin_led dec1(.to_encode(program_counter[3:0]), .decoded(dig1));
	emcu_hexdec_builtin_led dec2(.to_encode(program_counter[7:4]), .decoded(dig2));
	emcu_hexdec_builtin_led dec3(.to_encode(program_counter[11:8]), .decoded(dig3)); 
	emcu_hexdec_builtin_led dec4(.to_encode(program_counter[15:12]), .decoded(dig4));

	assign to_display[0] = dig1;
	assign to_display[1] = dig2;
	assign to_display[2] = dig3;
	assign to_display[3] = dig4;
	
	always_ff @(posedge clk or posedge cpu_rst) begin
    if (cpu_rst)
        instruction_register <= 104'b0;
    else if (load_instruction_commanded_by_control)
        instruction_register <= mem_data_read;
	end

	always_comb begin
		if (cpu_fault && (opcode == _SBY || opcode == _SWD || opcode == _SLN)) begin
			/* Debuggino in caso di scritture del cazzo, così dumpo gli operandi reali nel debugger :) **/
			 rf_read_addr_1 = op1_All[5:0];
			 rf_read_addr_2 = op2_All[5:0];
			 mem_address_to_access = 32'h0;
			 mem_data_to_write = 32'h0;
		end
		else if (mem_enable == 1'b0) begin
			mem_address_to_access = 32'h0; // In questo caso non mi interessa sapere l'indirizzo a cui voglio accedere, non ci voglio accedere
			mem_data_to_write = 32'h0; // Come sopra
			
			if (store_rf_source == 1'b1) begin
				rf_read_addr_1 = rf_write_data_ctrl[5:0]; // Corretto che sia 5:0, la source rf che rientra dal rf può essere solo un registro general purpose
				rf_read_addr_2 = 6'h0;
			end
			else begin
				case (rf_source_1_sel)
					2'h0: rf_read_addr_1 = op1_All[5:0];
					2'h1: rf_read_addr_1 = op2_All[5:0];
					2'h2: rf_read_addr_1 = op3_All[5:0];
					2'h3: rf_read_addr_1 = REGISTER_RA; // usato da RET che è una JRG a registro speciale
					default: rf_read_addr_1 = 9'h0;
				endcase

				case (rf_source_2_sel)
					2'h0: rf_read_addr_2 = op1_All[5:0];
					2'h1: rf_read_addr_2 = op2_All[5:0];
					2'h2: rf_read_addr_2 = op3_All[5:0];
					2'h3: rf_read_addr_2 = REGISTER_RA; // usato da RET che è una JRG a registro speciale
					default: rf_read_addr_2 = 9'h0;
				endcase
			end
		end
		else if (load_address_from_ivt) begin
			rf_read_addr_1 = rf_read_addr_1_ff;
			rf_read_addr_2 = rf_read_addr_2_ff;
			mem_address_to_access = MEM_ADDR_IVT_BASE + {22'b0, op1_All[7:0], 2'b00};
			mem_data_to_write = rf_read_data_2; // Non c'è problemi, non è una write questa
		end
		else begin
			rf_read_addr_1 = rf_read_addr_1_ff;
			rf_read_addr_2 = rf_read_addr_2_ff;
			mem_address_to_access = rf_read_data_1;
			mem_data_to_write = rf_read_data_2;
		end
	end
	assign cpu_rst = rst | dbg_rst;
	assign cpu_rst_out = cpu_rst;
	assign rf_write_data = store_rf_source ? rf_read_data_1 : rf_write_data_ctrl;
	assign jump_destination = ctrl_load_address_from_rf ? rf_read_data_1 : ctrl_load_address_immediate_value;
	assign load_address_pc = ctrl_load_address_immediate | ctrl_load_address_from_rf;

	assign mem_req   = memcpy_bus_owner ? extmem_req_memcpy   : extmem_req_mem;
	assign mem_write = memcpy_bus_owner ? extmem_write_memcpy : extmem_write_mem;
	assign mem_addr  = memcpy_bus_owner ? extmem_addr_memcpy  : extmem_addr_mem;
	assign mem_wdata = memcpy_bus_owner ? extmem_wdata_memcpy : extmem_wdata_mem;
endmodule