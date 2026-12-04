
module emcu_tb;

timeunit 1ns;
timeprecision 1ps;

reg a = 0;
reg b = 1;
reg sel_mux = 0;
reg sel_demux = 0;
reg [1:0] out;

initial begin
	#0
	sel_demux = 0;	
	sel_mux = 0;
	#100
	sel_demux = 0;
	sel_mux = 1;
	#200
	sel_demux = 1;
	sel_mux = 0;
	#300
	sel_demux = 1;
	sel_mux = 1;
	#400 $stop;
end

emcu dut(.a(a), .b(b), .sel_mux(sel_mux), .sel_demux(sel_demux), .y(out));

endmodule