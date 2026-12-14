module emcu_ticks_counter(input wire clk,
                          input wire rst,
                          input logic rd_en,
                          
                          output logic[31:0] microseconds);

    logic [5:0] prescaler;
    logic [31:0] ticks;
    always_ff @ (posedge clk or posedge rst)
        if (rst) begin
            ticks <= 32'h0;
            microseconds <= 32'h0;
            prescaler <= 6'h0;
        end
        else begin
            if (rd_en) begin
                microseconds <= ticks;
            end
            prescaler <= prescaler + 6'h1;

            if (prescaler == 6'd49) begin
                ticks <= ticks + 32'h1;
                prescaler <= 6'h0;
            end
        end

endmodule