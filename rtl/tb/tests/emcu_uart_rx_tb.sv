module emcu_uart_rx_tb;

    timeunit 1ns;
    timeprecision 1ps;

    localparam realtime CLK_PERIOD = 20.0;
    localparam realtime BIT_PERIOD = 1.0e9 / 115200.0;

    logic clk = 1'b0;
    logic rst;
    logic rx;
    logic rxd_async;
    wire [7:0] rx_byte;

    emcu_uart_rx dut (
        .clk(clk),
        .rst(rst),
        .rx(rx),
        .rx_byte(rx_byte),
        .rxd_async(rxd_async)
    );

    always #(CLK_PERIOD / 2.0) clk = ~clk;

    // Trasmettitore UART simulato.
    // 8N1, LSB first.
    task automatic send_byte(
        input logic [7:0] data,
        input realtime period = BIT_PERIOD
    );
        // Start bit
        rxd_async = 1'b0;
        #(period);

        // Data bits
        for (int i = 0; i < 8; i++) begin
            rxd_async = data[i];
            #(period);
        end

        // Stop bit
        rxd_async = 1'b1;
        #(period);

        $display("[%0t] UART TX: 0x%02h",
                 $time, data);
    endtask

    // Estrae un byte dalla FIFO e verifica il contenuto.
    task automatic check_byte(
        input logic [7:0] expected
    );
        @(negedge clk);

        if (dut.fifo_empty !== 1'b0)
            $fatal(1, "[%0t] RX FIFO EMPTY, expected 0x%02h",
                   $time, expected);

        rx = 1'b1;

        @(negedge clk);
        rx = 1'b0;

        if (rx_byte !== expected)
            $fatal(1, "[%0t] RX ERROR: expected 0x%02h, got 0x%02h",
                   $time, expected, rx_byte);

        $display("[%0t] RX OK: 0x%02h",
                 $time, rx_byte);
    endtask

    task automatic check_empty;
        @(negedge clk);

        if (dut.fifo_empty !== 1'b1)
            $fatal(1, "[%0t] Unexpected data in RX FIFO",
                   $time);
    endtask

    initial begin

        rst       = 1'b1;
        rx        = 1'b0;
        rxd_async = 1'b1;

        repeat (10) @(negedge clk);
        rst = 1'b0;

        repeat (10) @(negedge clk);

        check_empty();

        // TEST 1: singolo byte
        $display("=== TEST 1: SINGLE BYTE ===");

        send_byte(8'hA5);
        check_byte(8'hA5);
        check_empty();

        // TEST 2: pattern differenti
        $display("=== TEST 2: BYTE PATTERNS ===");

        send_byte(8'h00);
        send_byte(8'hFF);
        send_byte(8'h55);
        send_byte(8'hAA);
        send_byte(8'h01);
        send_byte(8'h80);
        send_byte(8'hA7);

        check_byte(8'h00);
        check_byte(8'hFF);
        check_byte(8'h55);
        check_byte(8'hAA);
        check_byte(8'h01);
        check_byte(8'h80);
        check_byte(8'hA7);
        check_empty();

        // TEST 3: trasmissione consecutiva senza pause
        $display("=== TEST 3: CONTINUOUS STREAM ===");

        send_byte(8'h63); // c
        send_byte(8'h69); // i
        send_byte(8'h61); // a
        send_byte(8'h6F); // o

        check_byte(8'h63);
        check_byte(8'h69);
        check_byte(8'h61);
        check_byte(8'h6F);
        check_empty();

        // TEST 4: trasmettitore più veloce del 2%
        $display("=== TEST 4: BAUD RATE +2%% ===");

        send_byte(8'hA7, BIT_PERIOD / 1.02);
        send_byte(8'h81, BIT_PERIOD / 1.02);

        check_byte(8'hA7);
        check_byte(8'h81);
        check_empty();

        // TEST 5: trasmettitore più lento del 2%
        $display("=== TEST 5: BAUD RATE -2%% ===");

        send_byte(8'hA7, BIT_PERIOD / 0.98);
        send_byte(8'h81, BIT_PERIOD / 0.98);

        check_byte(8'hA7);
        check_byte(8'h81);
        check_empty();

        // TEST 6: falso start
        $display("=== TEST 6: FALSE START ===");

        rxd_async = 1'b0;
        #(BIT_PERIOD / 4.0);
        rxd_async = 1'b1;

        #(BIT_PERIOD * 12.0);

        check_empty();

        $display("=================================");
        $display("ALL UART RX TESTS PASSED");
        $display("=================================");

        $finish;
    end

    // Watchdog
    initial begin
        #10_000_000;
        $fatal(1, "UART RX TESTBENCH TIMEOUT");
    end

endmodule