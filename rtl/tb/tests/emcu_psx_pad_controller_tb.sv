
`timescale 1ns/1ps

module emcu_psx_pad_controller_tb;
import emcu_tb_pkg::*;

logic clk = 1'b0;
logic rst = 1'b1;

logic [15:0] rd_data;
logic connected;
logic psx_att;
logic psx_sclk;
logic psx_cmd;
logic psx_data;
logic psx_ack;

emcu_psx_pad_controller dut(.*);

always begin
    #(CLK_PERIOD_NS / 2.0) clk = ~clk;
end

initial begin
    // Deasserisco reset
    repeat (4) @(negedge clk);
    rst = 1'b0;

    // Aspetto che fsm vadi in SELECT
    repeat (500000) @(negedge clk);

    // Aspetto che fsm vadi in TRANSFER
    repeat (2500) @(negedge clk);

    // Aspetto che termini una transazione
    repeat (8 * 4 * 500) @(negedge clk);

    // Aspetto che termini il WAIT_ACK
    repeat (2500) @(negedge clk);
    psx_ack = 1'b0;

    // Aspetto che torni IDLE
    repeat (1) @(negedge clk);

    $display("Simulation completed");
    $finish;
end

endmodule
