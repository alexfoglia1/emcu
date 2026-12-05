`timescale 1ns/1ps

module emcu_tb;

    logic clk = 0;
    logic rst = 0;
    logic en = 0;

    logic [7:0] operation;

    logic signed [31:0] operand_1;
    logic signed [31:0] operand_2;
    logic signed [31:0] result;

    logic err_invalid_op;
    logic err_zero_div;
    logic err_overflow;
    logic err_underflow;

    int passed = 0;

    // 50 MHz
    always #10 clk = ~clk;

    emcu_alu dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .operation(operation),
        .operand_1(operand_1),
        .operand_2(operand_2),
        .result(result),
        .err_invalid_op(err_invalid_op),
        .err_zero_div(err_zero_div),
        .err_overflow(err_overflow),
        .err_underflow(err_underflow)
    );

    wire [3:0] errors;

    assign errors = {
        err_invalid_op,
        err_zero_div,
        err_overflow,
        err_underflow
    };

    localparam logic [3:0] NO_ERROR     = 4'b0000;
    localparam logic [3:0] INVALID_OP   = 4'b1000;
    localparam logic [3:0] ZERO_DIV     = 4'b0100;
    localparam logic [3:0] OVERFLOW     = 4'b0010;
    localparam logic [3:0] UNDERFLOW    = 4'b0001;

    localparam logic signed [31:0] INT_MAX = 32'sh7FFFFFFF;
    localparam logic signed [31:0] INT_MIN = 32'sh80000000;

    // --------------------------------------------------
    // Check outputs
    // --------------------------------------------------

    task automatic check(
        input string name,
        input logic signed [31:0] expected,
        input logic [3:0] expected_errors
    );
        begin
            if ((result !== expected) ||
                (errors !== expected_errors)) begin

                $display("[FAIL] %s", name);

                $display("  Result:   %0d (0x%08h)",
                         result, result);

                $display("  Expected: %0d (0x%08h)",
                         expected, expected);

                $display("  Errors:   %04b", errors);
                $display("  Expected: %04b", expected_errors);

                $fatal(1, "ALU TEST FAILED");
            end
            else begin
                passed++;

                $display(
                    "[PASS] %-28s result=%0d (0x%08h) errors=%04b",
                    name, result, result, errors
                );
            end
        end
    endtask

    // --------------------------------------------------
    // Execute operation
    // --------------------------------------------------

    task automatic execute(
        input string name,
        input logic [7:0] opcode,
        input logic signed [31:0] a,
        input logic signed [31:0] b,
        input logic signed [31:0] expected,
        input logic [3:0] expected_errors = NO_ERROR
    );
        begin
            @(negedge clk);

            en        = 1;
            operation = opcode;
            operand_1 = a;
            operand_2 = b;

            @(posedge clk);
            #1;

            check(name, expected, expected_errors);
        end
    endtask

    // --------------------------------------------------
    // Test sequence
    // --------------------------------------------------

    initial begin

        $display("========================================");
        $display("           EasyMCU ALU TEST");
        $display("========================================");

        operation = 0;
        operand_1 = 0;
        operand_2 = 0;

        // Asynchronous reset

        #2;
        rst = 1;

        #1;
        check("Initial reset", 0, NO_ERROR);

        @(negedge clk);
        rst = 0;

        // ----------------------------------------------
        // SUM - 0x02
        // ----------------------------------------------

        execute("SUM positive",       8'h02, 10, 20, 30);
        execute("SUM negative",       8'h02, -10, -20, -30);
        execute("SUM mixed",          8'h02, -10, 20, 10);
        execute("SUM zero",           8'h02, 0, 0, 0);
        execute("SUM cancellation",   8'h02, -50, 50, 0);

        execute("SUM maximum",
                8'h02, INT_MAX, 0, INT_MAX);

        execute("SUM overflow",
                8'h02, INT_MAX, 1, INT_MIN, OVERFLOW);

        execute("SUM clear overflow",
                8'h02, 1, 2, 3);

        execute("SUM underflow",
                8'h02, INT_MIN, -1, INT_MAX, UNDERFLOW);

        execute("SUM clear underflow",
                8'h02, 2, 3, 5);

        // ----------------------------------------------
        // SUB - 0x03
        // ----------------------------------------------

        execute("SUB positive",       8'h03, 20, 10, 10);
        execute("SUB negative",       8'h03, 10, 20, -10);
        execute("SUB mixed",          8'h03, -10, -20, 10);
        execute("SUB zero",           8'h03, 50, 50, 0);

        execute("SUB overflow",
                8'h03, INT_MAX, -1, INT_MIN, OVERFLOW);

        execute("SUB underflow",
                8'h03, INT_MIN, 1, INT_MAX, UNDERFLOW);

        execute("SUB clear errors",
                8'h03, 10, 5, 5);

        // ----------------------------------------------
        // MUL - 0x04
        // ----------------------------------------------

        execute("MUL positive",       8'h04, 7, 8, 56);
        execute("MUL negative",       8'h04, -7, 8, -56);
        execute("MUL both negative",  8'h04, -7, -8, 56);
        execute("MUL zero",           8'h04, 12345, 0, 0);

        execute("MUL overflow",
                8'h04, INT_MAX, 2, -2, OVERFLOW);

        execute("MUL underflow",
                8'h04, INT_MIN, 2, 0, UNDERFLOW);

        execute("MUL INT_MIN negation",
                8'h04, INT_MIN, -1, INT_MIN, OVERFLOW);

        execute("MUL clear errors",
                8'h04, 5, 5, 25);

        // ----------------------------------------------
        // DIV - 0x05
        // ----------------------------------------------

        execute("DIV positive",       8'h05, 100, 4, 25);
        execute("DIV negative",       8'h05, -100, 4, -25);
        execute("DIV both negative",  8'h05, -100, -4, 25);
        execute("DIV truncation",     8'h05, 7, 2, 3);
        execute("DIV neg truncation", 8'h05, -7, 2, -3);
        execute("DIV zero dividend",  8'h05, 0, 10, 0);

        execute("DIV minimum",
                8'h05, INT_MIN, 1, INT_MIN);

        execute("DIV overflow",
                8'h05, INT_MIN, -1, INT_MIN, OVERFLOW);

        execute("DIV clear overflow",
                8'h05, 100, 2, 50);

        // Result must remain unchanged
        execute("DIV by zero",
                8'h05, 123, 0, 50, ZERO_DIV);

        execute("DIV clear zero error",
                8'h05, 200, 2, 100);

        // ----------------------------------------------
        // Bitwise operations
        // ----------------------------------------------

        execute("NOR",
                8'h0D, 32'hFF00FF00, 32'hF0F0F0F0,
                32'h000F000F);

        execute("ORR",
                8'h0E, 32'hFF00FF00, 32'hF0F0F0F0,
                32'hFFF0FFF0);

        execute("AND",
                8'h0F, 32'hFF00FF00, 32'hF0F0F0F0,
                32'hF000F000);

        execute("NOT",
                8'h10, 32'hAAAAAAAA, 0,
                32'h55555555);

        execute("XOR",
                8'h11, 32'hFF00FF00, 32'hF0F0F0F0,
                32'h0FF00FF0);

        execute("NND",
                8'h12, 32'hFF00FF00, 32'hF0F0F0F0,
                32'h0FFF0FFF);

        execute("NOT zero",
                8'h10, 0, 0, 32'hFFFFFFFF);

        execute("NOT all ones",
                8'h10, 32'hFFFFFFFF, 0, 0);

        execute("NOT INT_MAX",
                8'h10, INT_MAX, 0, INT_MIN);

        // ----------------------------------------------
        // Invalid opcode
        // ----------------------------------------------

        execute("Prepare invalid test",
                8'h02, 10, 20, 30);

        execute("Invalid opcode FF",
                8'hFF, 0, 0, 30, INVALID_OP);

        execute("Invalid opcode 00",
                8'h00, 0, 0, 30, INVALID_OP);

        execute("Clear invalid opcode",
                8'h02, 1, 1, 2);

        // ----------------------------------------------
        // Enable
        // ----------------------------------------------

        @(negedge clk);

        en = 0;
        operation = 8'h04;
        operand_1 = 100;
        operand_2 = 100;

        repeat (5) begin
            @(posedge clk);
            #1;
            check("Enable disabled", 2, NO_ERROR);
        end

        execute("Enable restored",
                8'h04, 100, 100, 10000);

        // Verify that error flags also retain their state
        execute("Prepare error hold",
                8'h05, 100, 0, 10000, ZERO_DIV);

        @(negedge clk);

        en = 0;
        operation = 8'h02;
        operand_1 = 10;
        operand_2 = 20;

        @(posedge clk);
        #1;
        check("Enable disabled with error", 10000, ZERO_DIV);

        // ----------------------------------------------
        // Asynchronous reset during operation
        // ----------------------------------------------

        @(negedge clk);

        #2;
        rst = 1;

        #1;
        check("Asynchronous reset", 0, NO_ERROR);

        @(negedge clk);
        rst = 0;

        execute("Post-reset operation",
                8'h02, 123, 456, 579);

        // ----------------------------------------------
        // End
        // ----------------------------------------------

        $display("========================================");
        $display(" ALL %0d TESTS PASSED", passed);
        $display("========================================");

        $finish;

    end

endmodule