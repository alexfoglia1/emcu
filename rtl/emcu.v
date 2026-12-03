module emcu(input wire a,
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
