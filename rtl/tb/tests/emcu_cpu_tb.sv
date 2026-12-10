`timescale 1ns/1ps

module emcu_cpu_tb;

import emcu_tb_pkg::*;
import emcu_isa_pkg::*;

localparam logic [31:0] STACK_BASE = 32'h00000200;
localparam logic [31:0] STACK_VAL_1 = 32'h12345678;
localparam logic [31:0] STACK_VAL_2 = 32'h89ABCDEF;

// Nested call test: main -> A -> B -> A -> main.
localparam logic [31:0] PC_MAIN_JAL = 32'h000000C3;
localparam logic [31:0] PC_MAIN_RET = 32'h000000D0;
localparam logic [31:0] PC_JMP      = 32'h000000DD;
localparam logic [31:0] PC_FUNC_A   = 32'h000000EA;
localparam logic [31:0] PC_A_JAL    = 32'h000000F7;
localparam logic [31:0] PC_A_RET    = 32'h00000104;
localparam logic [31:0] PC_A_RET_OP = 32'h00000111;
localparam logic [31:0] PC_FUNC_B   = 32'h0000011E;
localparam logic [31:0] PC_B_RET_OP = 32'h0000012B;
localparam logic [31:0] FUNC_B_VAL  = 32'hCAFEBABE;
localparam logic [31:0] MAIN_VAL    = 32'hDEADBEEF;

logic clk = 1'b0;
always #(CLK_PERIOD_NS / 2.0) clk = ~clk;

logic rst = 1'b1;
logic mem_req, mem_write, mem_ready, mem_error;
logic [31:0] mem_addr;
logic [7:0] mem_wdata, mem_rdata;
logic [7:0] to_display[4];
logic debug_rxd;
logic debug_txd;

emcu_cpu dut (.*);

// Byte-addressable, zero-wait-state memory model.
logic [7:0] memory [0:MEM_SIZE - 1];

always_comb begin
    mem_error = mem_req && (mem_addr >= MEM_SIZE);
    mem_ready = mem_req && !mem_error;
    mem_rdata = 8'h00;

    if (mem_addr < MEM_SIZE)
        mem_rdata = memory[mem_addr];
end

// Handle accepted memory writes.
always @(posedge clk) begin
    if (!rst && mem_req && mem_ready && mem_write)
        memory[mem_addr] <= mem_wdata;
end

int unsigned fetch_count = 0;
int unsigned byte_index = 0;
int unsigned write_count = 0;
int unsigned stack_byte_count = 0;
int unsigned sp_change_count = 0;

logic [31:0] expected_base;
logic [31:0] expected_stack_addr;
logic [31:0] expected_stack_word;
logic [31:0] expected_sp;
logic [31:0] last_sp;

logic expected_stack_write;
logic [7:0] expected_stack_byte;

// Check RF write-back.
task automatic check_rf_write(
    input string instr_name,
    input logic [8:0] expected_addr,
    input logic [31:0] expected_data,
    input logic [31:0] expected_pc
);
    if (dut.rf_write_addr !== expected_addr ||
        dut.rf_write_data !== expected_data ||
        dut.program_counter !== expected_pc)
        $fatal(1,
            "%s failed: addr=%h data=%h pc=%h",
            instr_name,
            dut.rf_write_addr,
            dut.rf_write_data,
            dut.program_counter);
endtask

// Sample at posedge before NBA.
always @(posedge clk) begin
    if (rst) begin
        fetch_count = 0;
        byte_index = 0;
        write_count = 0;
        stack_byte_count = 0;
        sp_change_count = 0;
        last_sp = 32'h0;
    end else begin

        // =========================================================
        // STACK POINTER INTERNAL REGISTER CHECK
        // =========================================================

        if (dut.register_file.stack_pointer !== last_sp) begin

            case (sp_change_count)
                0: expected_sp = 32'h04;
                1: expected_sp = 32'h08;
                2: expected_sp = 32'h04;
                3: expected_sp = 32'h00;
                4: expected_sp = 32'h04; // PSH RA in A
                5: expected_sp = 32'h00; // POP RA in A

                default:
                    $fatal(1, "Unexpected SP change");
            endcase

            if (dut.register_file.stack_pointer !== expected_sp)
                $fatal(1,
                    "SP change %0d: expected %08h, got %08h",
                    sp_change_count,
                    expected_sp,
                    dut.register_file.stack_pointer);

            $display(
                "[PASS] SP changed: %08h -> %08h",
                last_sp,
                dut.register_file.stack_pointer);

            last_sp = dut.register_file.stack_pointer;
            sp_change_count++;
        end

        // =========================================================
        // REGISTER FILE WRITE CHECK
        // =========================================================

        if (dut.rf_write_enable === 1'b1) begin

            case (write_count)

                0: check_rf_write(
                    "LIM L0", 9'h000, 32'd10, 32'h0D);

                1: check_rf_write(
                    "LIM G1", 9'h021, 32'd20, 32'h1A);

                2: check_rf_write(
                    "SUM L2", 9'h002, 32'd30, 32'h27);

                3: check_rf_write(
                    "SUM G3", 9'h023, 32'd40, 32'h34);

                4: check_rf_write(
                    "LIM G4", 9'h024, 32'd40, 32'h41);

                5: check_rf_write(
                    "SUB G5", 9'h025, 32'd30, 32'h4E);

                6: check_rf_write(
                    "MOV G6", 9'h026, 32'd30, 32'h5B);

                // Frame Pointer
                7: check_rf_write(
                    "LIM FP", 9'h080, STACK_BASE, 32'h68);

                // Values to push
                8: check_rf_write(
                    "LIM L7", 9'h007, STACK_VAL_1, 32'h75);

                9: check_rf_write(
                    "LIM G8", 9'h028, STACK_VAL_2, 32'h82);

                // POP must retrieve values in reverse order
                10: check_rf_write(
                    "POP L9", 9'h009, STACK_VAL_2, 32'hA9);

                11: check_rf_write(
                    "POP G10", 9'h02A, STACK_VAL_1, 32'hB6);

                12: check_rf_write(
                    "JAL A", 9'h040, PC_MAIN_RET, PC_MAIN_JAL);

                13: check_rf_write(
                    "JAL B", 9'h040, PC_A_RET, PC_A_JAL);

                14: check_rf_write(
                    "LIM G11 in B", 9'h02B, FUNC_B_VAL, PC_FUNC_B);

                15: check_rf_write(
                    "POP RA in A", 9'h040, PC_MAIN_RET, PC_A_RET);

                16: check_rf_write(
                    "LIM L10 after return", 9'h00A, MAIN_VAL, PC_MAIN_RET);

                default:
                    $fatal(1,
                        "Unexpected RF write: addr=%h data=%h",
                        dut.rf_write_addr,
                        dut.rf_write_data);
            endcase

            $display(
                "[PASS] RF[%03h] = %08h, PC = %08h",
                dut.rf_write_addr,
                dut.rf_write_data,
                dut.program_counter);

            write_count++;
        end

        // =========================================================
        // MEMORY TRANSACTION CHECK
        // =========================================================

        if (mem_req === 1'b1) begin

            if (mem_error !== 1'b0)
                $fatal(1,
                    "Unexpected memory error at %08h",
                    mem_addr);

            if (mem_ready === 1'b1) begin

                // =================================================
                // STACK DATA TRANSFER
                // =================================================

                if (mem_addr >= STACK_BASE) begin

                    case (stack_byte_count / 4)

                        // PSH L7
                        0: begin
                            expected_stack_addr = STACK_BASE;
                            expected_stack_word = STACK_VAL_1;
                            expected_stack_write = 1'b1;
                        end

                        // PSH G8
                        1: begin
                            expected_stack_addr = STACK_BASE + 4;
                            expected_stack_word = STACK_VAL_2;
                            expected_stack_write = 1'b1;
                        end

                        // POP L9
                        2: begin
                            expected_stack_addr = STACK_BASE + 4;
                            expected_stack_word = STACK_VAL_2;
                            expected_stack_write = 1'b0;
                        end

                        // POP G10
                        3: begin
                            expected_stack_addr = STACK_BASE;
                            expected_stack_word = STACK_VAL_1;
                            expected_stack_write = 1'b0;
                        end

                        // PSH RA in A: save the return address to main.
                        4: begin
                            expected_stack_addr = STACK_BASE;
                            expected_stack_word = PC_MAIN_RET;
                            expected_stack_write = 1'b1;
                        end

                        // POP RA in A: restore the return address to main.
                        5: begin
                            expected_stack_addr = STACK_BASE;
                            expected_stack_word = PC_MAIN_RET;
                            expected_stack_write = 1'b0;
                        end

                        default:
                            $fatal(1,
                                "Unexpected stack transaction");
                    endcase

                    expected_stack_addr =
                        expected_stack_addr +
                        (stack_byte_count % 4);

                    // Little-endian byte order.
                    expected_stack_byte =
                        expected_stack_word[
                            (stack_byte_count % 4) * 8 +: 8
                        ];

                    if (mem_addr !== expected_stack_addr)
                        $fatal(1,
                            "Stack address: expected %08h, got %08h",
                            expected_stack_addr,
                            mem_addr);

                    if (mem_write !== expected_stack_write)
                        $fatal(1,
                            "Incorrect stack transfer direction");

                    if (mem_write) begin

                        if (mem_wdata !== expected_stack_byte)
                            $fatal(1,
                                "Stack write: expected %02h, got %02h",
                                expected_stack_byte,
                                mem_wdata);

                        $display(
                            "[PASS] STACK WRITE [%08h] = %02h",
                            mem_addr,
                            mem_wdata);

                    end else begin

                        if (mem_rdata !== expected_stack_byte)
                            $fatal(1,
                                "Stack read: expected %02h, got %02h",
                                expected_stack_byte,
                                mem_rdata);

                        $display(
                            "[PASS] STACK READ [%08h] = %02h",
                            mem_addr,
                            mem_rdata);
                    end

                    stack_byte_count++;

                end else begin

                    // =============================================
                    // INSTRUCTION FETCH
                    // =============================================

                    if (mem_write !== 1'b0)
                        $fatal(1,
                            "Unexpected write to %08h",
                            mem_addr);

                    if (fetch_count < 16) begin
                        expected_base = fetch_count * 13;
                    end else begin
                        case (fetch_count)
                            16: expected_base = PC_FUNC_A;
                            17: expected_base = PC_A_JAL;
                            18: expected_base = PC_FUNC_B;
                            19: expected_base = PC_B_RET_OP;
                            20: expected_base = PC_A_RET;
                            21: expected_base = PC_A_RET_OP;
                            22: expected_base = PC_MAIN_RET;
                            23, 24, 25: expected_base = PC_JMP;
                            default: $fatal(1, "Unexpected fetch %0d", fetch_count);
                        endcase
                    end

                    if (mem_addr !== expected_base + byte_index)
                        $fatal(1,
                            "Fetch %0d byte %0d: expected %08h, got %08h",
                            fetch_count,
                            byte_index,
                            expected_base + byte_index,
                            mem_addr);

                    if (dut.program_counter !== expected_base)
                        $fatal(1,
                            "PC changed during fetch: expected %08h, got %08h",
                            expected_base,
                            dut.program_counter);

                    // Verify SP at instruction boundaries.
                    if (byte_index == 0) begin

                        case (fetch_count)

                            // Fetch second PSH
                            12: expected_sp = 32'h04;

                            // Fetch first POP
                            13: expected_sp = 32'h08;

                            // Fetch second POP and instructions while RA is saved.
                            14, 17, 18, 19, 20: expected_sp = 32'h04;

                            // Before PSH and after each matching POP
                            default: expected_sp = 32'h00;

                        endcase

                        if (dut.register_file.stack_pointer
                            !== expected_sp)
                            $fatal(1,
                                "Fetch %0d: expected SP=%08h, got %08h",
                                fetch_count,
                                expected_sp,
                                dut.register_file.stack_pointer);
                    end

                    if (byte_index == 12) begin

                        $display(
                            "[PASS] Fetch %0d at PC=%08h (13 bytes)",
                            fetch_count,
                            expected_base);

                        fetch_count++;
                        byte_index = 0;

                    end else begin
                        byte_index++;
                    end
                end
            end
        end
    end
end

initial begin
    logic [31:0] next_addr;

    for (int i = 0; i < MEM_SIZE; i++)
        memory[i] = 8'h00;

    next_addr = 32'h0;

    // =============================================================
    // ORIGINAL TESTS
    // =============================================================

    load_instruction_to_memory(
        memory, next_addr, _NOP, 0, 0, 0);

    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h00, 10, 0);

    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h21, 20, 0);

    load_instruction_to_memory(
        memory, next_addr, _SUM, 'h02, 'h00, 'h21);

    load_instruction_to_memory(
        memory, next_addr, _SUM, 'h23, 'h02, 'h00);

    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h24, 40, 0);

    load_instruction_to_memory(
        memory, next_addr, _SUB, 'h25, 'h24, 'h00);

    load_instruction_to_memory(
        memory, next_addr, _MOV, 'h26, 'h25, 0);

    // =============================================================
    // STACK TESTS
    // =============================================================

    // LIM FP, 200h
    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h80, STACK_BASE, 0);

    // LIM L7, 12345678h
    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h07, STACK_VAL_1, 0);

    // LIM G8, 89ABCDEFh
    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h28, STACK_VAL_2, 0);

    // PSH L7
    load_instruction_to_memory(
        memory, next_addr, _PSH, 'h07, 0, 0);

    // PSH G8
    load_instruction_to_memory(
        memory, next_addr, _PSH, 'h28, 0, 0);

    // POP L9
    load_instruction_to_memory(
        memory, next_addr, _POP, 'h09, 0, 0);

    // POP G10
    load_instruction_to_memory(
        memory, next_addr, _POP, 'h2A, 0, 0);

    // =============================================================
    // NESTED CALL TEST: main -> A -> B -> A -> main
    // =============================================================

    if (next_addr !== PC_MAIN_JAL)
        $fatal(1, "Unexpected main JAL address: %08h", next_addr);

    // main: JAL A (RA = PC_MAIN_RET)
    load_instruction_to_memory(
        memory, next_addr, _JAL, PC_FUNC_A, 0, 0);

    // Execute only after both functions have returned.
    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h0A, MAIN_VAL, 0);

    // JMP self: prevent main from falling through into function bodies.
    load_instruction_to_memory(
        memory, next_addr, _JMP, PC_JMP, 0, 0);

    if (next_addr !== PC_FUNC_A)
        $fatal(1, "Unexpected function A address: %08h", next_addr);

    // A: PSH RA; JAL B; POP RA; RET
    load_instruction_to_memory(
        memory, next_addr, _PSH, 'h40, 0, 0);
    load_instruction_to_memory(
        memory, next_addr, _JAL, PC_FUNC_B, 0, 0);
    load_instruction_to_memory(
        memory, next_addr, _POP, 'h40, 0, 0);
    load_instruction_to_memory(
        memory, next_addr, _RET, 0, 0, 0);

    if (next_addr !== PC_FUNC_B)
        $fatal(1, "Unexpected function B address: %08h", next_addr);

    // B: LIM G11, CAFEBABEh; RET
    load_instruction_to_memory(
        memory, next_addr, _LIM, 'h2B, FUNC_B_VAL, 0);
    load_instruction_to_memory(
        memory, next_addr, _RET, 0, 0, 0);

    repeat (4) @(negedge clk);
    rst = 1'b0;

    // Fetch 23 is JMP (zero-based); fetches 24 and 25 confirm two jumps.
    wait (fetch_count >= 26);

    @(negedge clk);

    // =============================================================
    // FINAL ASSERTIONS
    // =============================================================

    if (write_count != 17)
        $fatal(1,
            "Expected 17 RF writes, got %0d",
            write_count);

    if (stack_byte_count != 24)
        $fatal(1,
            "Expected 24 stack byte transfers, got %0d",
            stack_byte_count);

    if (sp_change_count != 6)
        $fatal(1,
            "Expected 6 SP changes, got %0d",
            sp_change_count);

    if (dut.register_file.stack_pointer !== 32'h0)
        $fatal(1,
            "Final SP must be zero, got %08h",
            dut.register_file.stack_pointer);

    if (dut.register_file.frame_pointer !== STACK_BASE)
        $fatal(1,
            "Final FP must be %08h, got %08h",
            STACK_BASE,
            dut.register_file.frame_pointer);

    // Compare actual source and destination registers.
    if (dut.register_file.registers[9] !==
        dut.register_file.registers[40])
        $fatal(1, "L9 differs from G8");

    if (dut.register_file.registers[42] !==
        dut.register_file.registers[7])
        $fatal(1, "G10 differs from L7");

    if (dut.register_file.registers[9] !== STACK_VAL_2)
        $fatal(1, "Incorrect final L9 value");

    if (dut.register_file.registers[42] !== STACK_VAL_1)
        $fatal(1, "Incorrect final G10 value");

    if (dut.register_file.return_address !== PC_MAIN_RET)
        $fatal(1, "Final RA: expected %08h, got %08h",
               PC_MAIN_RET, dut.register_file.return_address);

    if (dut.register_file.registers[43] !== FUNC_B_VAL)
        $fatal(1, "Function B did not write G11 correctly");

    if (dut.register_file.registers[10] !== MAIN_VAL)
        $fatal(1, "Main did not resume correctly after nested calls");

    if (dut.program_counter !== PC_JMP)
        $fatal(1,
            "Expected final PC=%08h, got %08h",
            PC_JMP,
            dut.program_counter);

    $display("========================================");
    $display("ALL CPU TESTS PASSED");
    $display("  RF writes:            %0d", write_count);
    $display("  Instruction fetches:  %0d", fetch_count);
    $display("  Stack byte transfers: %0d", stack_byte_count);
    $display("  SP changes:           %0d", sp_change_count);
    $display("  Completed JALs:       2");
    $display("  Completed RETs:       2");
    $display("  Completed self-jumps: 2");
    $display("========================================");

    $finish;
end

initial begin
    #100000;
    $fatal(1,
        "CPU watchdog timeout: PC=%08h, fetches=%0d, writes=%0d, stack_bytes=%0d",
        dut.program_counter,
        fetch_count,
        write_count,
        stack_byte_count);
end

endmodule
