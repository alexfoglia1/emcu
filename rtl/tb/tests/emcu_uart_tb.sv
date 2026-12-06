`timescale 1ns/1ps

module emcu_uart_tb;

import emcu_tb_pkg::*;

logic clk = 1'b0;
logic rst = 1'b1;
logic wr_en = 1'b0;
logic rd_en = 1'b0;
logic [7:0] wr_data;
logic [7:0] rd_data;
logic fifo_full;
logic fifo_empty;

emcu_uart_fifo dut(.*); 

always begin
    #(CLK_PERIOD_NS / 2.0) clk = ~clk;
end

int unsigned test_phase = 0;

always @(negedge clk) begin
    if (test_phase == 0) begin
        test_phase = 1;
        rst = 0;
        wr_en = 1;
        wr_data = 8'haa;
    end
    else if (test_phase == 1) begin
        test_phase = 2;
        rst = 0;
        wr_en = 0;
        rd_en = 1;
    end
    else if (test_phase == 2) begin
        test_phase = 3;
        rst = 0;
        wr_en = 1;
        rd_en = 0;
        wr_data = 8'hbc;
    end    
    else if (test_phase == 3) begin
        test_phase = 4;
        rst = 0;
        wr_en = 1;
        rd_en = 1;
    end
    else if (test_phase == 4) begin
        test_phase = 0;
        rst = 0;
        wr_en = 0;
        rd_en = 0;
    end
end

initial begin
#500;
    $display("UART TEST END");
    $finish;
end

endmodule