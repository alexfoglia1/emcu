
`timescale 1ns/1ps

module emcu_dbg_tb;
import emcu_tb_pkg::*;
import emcu_isa_pkg::*;

logic clk = 1'b0;
logic rst = 1'b1;

logic fault = 1'b0;
logic [31:0] program_counter = 32'h0;
logic [7:0] opcode = _NOP;
logic [31:0] op1 = 32'h0;
logic [31:0] op2 = 32'h0;
logic [31:0] op3 = 32'h0;
logic [3:0] alu_error = {1'b0, 1'b0, 1'b0};
logic alu_busy = 1'b0;
logic rxd = 1'b1;
logic txd;
logic mem_error = 1'b0;
logic mem_busy = 1'b0;
logic halt_request;
logic step_request;
logic continue_request;

emcu_cpu_dbg dut(.*);

always begin
    #(CLK_PERIOD_NS / 2.0) clk = ~clk;
end

initial begin
    repeat (4) @(negedge clk);
    // Deasserisco reset
    rst = 1'b0;

    // Aspetto 20 cicli
    repeat (20) @(negedge clk);
    // Muovo rxd per mandare 01101000 (0x68 = 'h')
    // Start
    rxd <= 1'b0;
    repeat (434) @(negedge clk);
    // bit0
    rxd <= 1'b0;
    repeat (434) @(negedge clk);
    // bit1
    rxd <= 1'b0;
    repeat (434) @(negedge clk);
    // bit2
    rxd <= 1'b0;
    repeat (434) @(negedge clk);
    // bit3
    rxd <= 1'b1;
    repeat (434) @(negedge clk);
    // bit4
    rxd <= 1'b0;
    repeat (434) @(negedge clk);
    // bit5
    rxd <= 1'b1;
    repeat (434) @(negedge clk);
    // bit6
    rxd <= 1'b1;
    repeat (434) @(negedge clk);
    // bit7
    rxd <= 1'b0;
    repeat (434) @(negedge clk);
    // Stop
    rxd <= 1'b1;
    repeat (434) @(negedge clk);

    // Aspetto 50 cicli extra;
    repeat (50) @(negedge clk);

    $display("Simulation completed");
    $finish;
end

endmodule