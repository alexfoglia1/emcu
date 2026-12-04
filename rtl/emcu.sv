`timescale 1ns/1ps

module emcu_mux(input wire a,
				input wire b,
				input wire sel,
				output reg y);
					 
always @ (a or b or sel) begin
		y = 0;
		if (sel == 0) begin
			y = a;
		end else begin
			y = b;
		end
	end
endmodule

module emcu_demux(input wire a,
				   input wire sel,
				   output reg y1,
				   output reg y2);
						
always @ (a or sel) begin
		y1 = a;
		y2 = 0;
		if (sel == 0) begin
			y1 = a;
			y2 = 0;
		end else begin
			y1 = 0;
			y2 = a;
		end
	end
endmodule

module emcu(input wire a,
            input wire b,
			input wire sel_mux,
			input wire sel_demux,
			output reg[1:0] y);

wire mux_out;

emcu_mux 	mux(.a(a), .b(b), .sel(sel_mux), .y(mux_out));
emcu_demux  demux(.a(mux_out), .sel(sel_demux), .y1(y[0]), .y2(y[1]));
endmodule
	