
`timescale 1ns/1ps

module emcu_soc_tb;

    import emcu_tb_pkg::*;

    logic clk = 1'b0;
    logic rst = 1'b1;
    wire uart_txd;
    wire [7:0] to_display[4];

    emcu_soc dut(
        .clk(clk),
        .rst(rst),
        .uart_txd(uart_txd),
        .to_display(to_display)
    );

    always begin
        #(CLK_PERIOD_NS / 2.0) clk = ~clk;
    end

    initial begin
        repeat (10) @(negedge clk);
        rst = 1'b0;

        #1_000_000;

        $display("SOC SIMULATION END");
        $finish;
    end

endmodule
