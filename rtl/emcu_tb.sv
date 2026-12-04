
module emcu_tb;

timeunit 1ns;
timeprecision 1ps;

logic clk = 2'b0;
logic rst = 2'b1;
logic increment = 2'b0;
logic load = 2'b0;
logic [31:0] to_display;

always begin
	#5 clk = ~clk; 
end

initial begin
	#10 increment = 2'b1;
	#20 rst = 2'b0;
	#50 load = 2'b1;
	#100 load = 2'b0;
	#200 increment = 2'b0;
	#300 rst = 2'b1;
	#400 $stop;
end

emcu dut(.clk(clk), .rst(rst), .increment(increment), .load(load), .to_display(to_display));

endmodule