module emcu_cpu_shift_jump_tb;

    timeunit 1ns;
    timeprecision 1ps;

    import emcu_isa_pkg::*;

    logic clk = 1'b0;
    logic rst;

    wire        mem_req;
    wire        mem_write;
    wire [31:0] mem_addr;
    wire [7:0]  mem_wdata;

    logic [7:0] mem_rdata;
    logic       mem_ready;
    logic       mem_error;

    logic [7:0] memory [0:1023];

    emcu_cpu dut (
        .clk(clk),
        .rst(rst),

        .mem_req(mem_req),
        .mem_write(mem_write),
        .mem_addr(mem_addr),
        .mem_wdata(mem_wdata),

        .mem_rdata(mem_rdata),
        .mem_ready(mem_ready),
        .mem_error(mem_error)
    );

    // 50 MHz
    always #10 clk = ~clk;

    // =========================================================
    // MEMORY MODEL
    // =========================================================

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            mem_rdata <= 8'h0;
        end
        else begin
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            mem_rdata <= 8'h0;

            if (mem_req && !mem_ready) begin

                if (mem_addr >= 1024) begin
                    $fatal(1,
                        "Memory access out of bounds: 0x%08h",
                        mem_addr);
                end
                else if (mem_write) begin
                    $fatal(1,
                        "Unexpected memory write: 0x%08h",
                        mem_addr);
                end
                else begin
                    mem_rdata <= memory[mem_addr];
                    mem_ready <= 1'b1;
                end

            end
        end
    end

    // =========================================================
    // INSTRUCTION ENCODING
    // =========================================================

    function automatic logic [31:0] addr(
        input int unsigned index
    );
        return index * 13;
    endfunction

    task automatic put_instr(
        input int unsigned index,
        input logic [7:0] opcode,
        input logic [31:0] op1 = 0,
        input logic [31:0] op2 = 0,
        input logic [31:0] op3 = 0
    );

        logic [103:0] instr;

        instr = {op3, op2, op1, opcode};

        for (int i = 0; i < 13; i++) begin
            memory[addr(index) + i] = instr[i*8 +: 8];
        end

    endtask

    // =========================================================
    // REGISTER FILE SCOREBOARD
    // =========================================================

    logic [5:0]  expected_rf_addr [0:63];
    logic [31:0] expected_rf_data [0:63];

    int expected_count = 0;
    int checked_count = 0;

    task automatic expect_rf(
        input logic [5:0] reg_addr,
        input logic [31:0] value
    );

        expected_rf_addr[expected_count] = reg_addr;
        expected_rf_data[expected_count] = value;

        expected_count++;

    endtask

    always @(posedge clk) begin
        if (!rst && dut.rf_write_enable) begin

            if (checked_count >= expected_count)
                $fatal(1, "Unexpected RF write");

            if (dut.rf_write_addr !==
                expected_rf_addr[checked_count])
                $fatal(1,
                    "RF ADDRESS ERROR: expected %0d, got %0d",
                    expected_rf_addr[checked_count],
                    dut.rf_write_addr);

            if (dut.rf_write_data !==
                expected_rf_data[checked_count])
                $fatal(1,
                    "RF DATA ERROR: R%0d expected 0x%08h, got 0x%08h",
                    dut.rf_write_addr,
                    expected_rf_data[checked_count],
                    dut.rf_write_data);

            $display(
                "[%0t] RF WRITE OK: R%0d = 0x%08h",
                $time,
                dut.rf_write_addr,
                dut.rf_write_data
            );

            checked_count++;

        end
    end

    // =========================================================
    // TEST PROGRAM
    // =========================================================

    initial begin

        rst = 1'b1;

        foreach (memory[i])
            memory[i] = 8'h00;

        // -----------------------------------------------------
        // TEST 1: BASIC SHL / SHR
        // -----------------------------------------------------

        put_instr(0, _LIM, 0, 1);
        expect_rf(0, 1);

        put_instr(1, _LIM, 1, 4);
        expect_rf(1, 4);

        // shl l2 l0 l1
        put_instr(2, _SHL, 2, 0, 1);
        expect_rf(2, 16);

        // shl l3 l2 l1
        put_instr(3, _SHL, 3, 2, 1);
        expect_rf(3, 256);

        // shr l4 l3 l1
        put_instr(4, _SHR, 4, 3, 1);
        expect_rf(4, 16);

        // shr l5 l4 l1
        put_instr(5, _SHR, 5, 4, 1);
        expect_rf(5, 1);

        // -----------------------------------------------------
        // TEST 2: HIGH BIT / LOGICAL SHIFT
        // -----------------------------------------------------

        put_instr(6, _LIM, 6, 32'h80000000);
        expect_rf(6, 32'h80000000);

        put_instr(7, _LIM, 7, 1);
        expect_rf(7, 1);

        // Logical SHR, not arithmetic
        put_instr(8, _SHR, 8, 6, 7);
        expect_rf(8, 32'h40000000);

        // Discard shifted-out bits
        put_instr(9, _SHL, 9, 6, 7);
        expect_rf(9, 32'h00000000);

        // -----------------------------------------------------
        // TEST 3: SHIFT BY 31
        // -----------------------------------------------------

        put_instr(10, _LIM, 10, 31);
        expect_rf(10, 31);

        put_instr(11, _SHL, 11, 7, 10);
        expect_rf(11, 32'h80000000);

        // -----------------------------------------------------
        // TEST 4: SHIFT BY ZERO
        // -----------------------------------------------------

        put_instr(12, _LIM, 12, 0);
        expect_rf(12, 0);

        put_instr(13, _SHR, 13, 6, 12);
        expect_rf(13, 32'h80000000);

        put_instr(14, _SHL, 14, 6, 12);
        expect_rf(14, 32'h80000000);

        // -----------------------------------------------------
        // TEST 5: SHIFT BY 32
        // -----------------------------------------------------

        put_instr(15, _LIM, 15, 32);
        expect_rf(15, 32);

        put_instr(16, _SHL, 16, 7, 15);
        expect_rf(16, 0);

        put_instr(17, _SHR, 17, 6, 15);
        expect_rf(17, 0);

        // -----------------------------------------------------
        // TEST 6: JRG FORWARD THROUGH GLOBAL REGISTER
        // -----------------------------------------------------

        // lim g0 addr(23)
        put_instr(18, _LIM, 32, addr(23));
        expect_rf(32, addr(23));

        // jrg g0
        put_instr(19, _JRG, 32);

        // Must never execute
        put_instr(20, _LIM, 31, 32'hDEADBEEF);

        // Backward jump destination
        put_instr(21, _LIM, 19, 32'h12345678);

        // Immediate JMP regression test
        put_instr(22, _JMP, addr(27));

        // -----------------------------------------------------
        // TEST 7: JRG BACKWARD THROUGH LOCAL REGISTER
        // -----------------------------------------------------

        put_instr(23, _LIM, 18, addr(21));
        expect_rf(18, addr(21));

        // jrg l18
        put_instr(24, _JRG, 18);

        // Must never execute
        put_instr(25, _LIM, 31, 32'hDEADBEEF);
        put_instr(26, _JMP, addr(26));

        // Expected write after backward jump
        expect_rf(19, 32'h12345678);

        // -----------------------------------------------------
        // TEST COMPLETION
        // -----------------------------------------------------

        put_instr(27, _LIM, 20, 32'hCAFEBABE);
        expect_rf(20, 32'hCAFEBABE);

        // Final infinite loop
        put_instr(28, _JMP, addr(28));

        // -----------------------------------------------------
        // START CPU
        // -----------------------------------------------------

        repeat (10) @(negedge clk);
        rst = 1'b0;

        wait (checked_count == expected_count);

        wait (dut.program_counter == addr(28));

        // Verify that the final JMP keeps working.
        repeat (500) begin
            @(negedge clk);

            if (dut.program_counter !== addr(28))
                $fatal(1,
                    "Unexpected PC: 0x%08h",
                    dut.program_counter);
        end

        $display("========================================");
        $display("ALL CPU SHL/SHR/JRG TESTS PASSED");
        $display("Verified RF writes: %0d", checked_count);
        $display("Final PC: 0x%08h", dut.program_counter);
        $display("========================================");

        $finish;

    end

    // =========================================================
    // WATCHDOG
    // =========================================================

    initial begin
        #1_000_000;

        $fatal(1,
            "CPU TEST TIMEOUT: PC=0x%08h, RF checks=%0d/%0d",
            dut.program_counter,
            checked_count,
            expected_count);
    end

endmodule