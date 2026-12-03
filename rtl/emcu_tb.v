module emcu_tb;

reg a = 0;
reg b = 1;
reg sel = 0;

wire [1:0] out;

emcu emux (
	.a(a),
	.b(b),
	.sel(sel),
	.y(out)
);

initial begin
	#100 sel = 1;
	#200 sel = 0;
	#300 $stop;
end

endmodule