
`timescale 1ns/1ps

module emcu_uart_tb;

import emcu_tb_pkg::*;

logic clk = 1'b0;
logic rst = 1'b1;

logic tx = 1'b0;
logic [7:0] tx_byte = 8'h00;
logic txd;

emcu_uart dut(.*);

always begin
    #(CLK_PERIOD_NS / 2.0) clk = ~clk;
end

initial begin
    // Asserisco reset
    repeat (4) @(negedge clk);
    rst = 1'b0;

    // Invio un byte a caso (0xA5)
    @(negedge clk);
    tx_byte = 8'hA5;
    tx = 1'b1;

    // Qua per come ho progettato la UART, tx deve essere un impulso altrimenti invio a dritto
    @(negedge clk);
    tx = 1'b0;

    $display("Requested TX byte: 0x%02h", tx_byte);

    // 434 clock per bit, 11 fronti passati in FSM transmit, piu stato complete. lo aspetto per sicurezza e mi guardo l'osciloscopino in wave
    repeat (12 * 434) @(negedge clk);

    $display("Simulation completed");
    $finish;
end

endmodule
