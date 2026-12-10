`timescale 1ns/1ps

module emcu_cpu_tb;

import emcu_tb_pkg::*;
import emcu_isa_pkg::*;

logic clk = 1'b0;
always #(CLK_PERIOD_NS / 2.0) clk = ~clk;

logic rst = 1'b1;
logic mem_req, mem_write, mem_ready, mem_error;
logic [31:0] mem_addr;
logic [7:0] mem_wdata, mem_rdata;
logic [7:0] to_display[4];
logic debug_txd;
logic debug_rxd;

emcu_cpu dut (.*);

// Byte-addressable, zero-wait-state memory model.
logic [7:0] memory [0:MEM_SIZE - 1];
always_comb begin
    mem_ready = mem_req;
    mem_error = mem_req && (mem_addr >= MEM_SIZE);
    mem_rdata = 8'h00;
    if (mem_addr < MEM_SIZE)
        mem_rdata = memory[mem_addr[9:0]];
end

int unsigned fetch_count = 0;
int unsigned byte_index = 0;
int unsigned write_count = 0;
logic [31:0] expected_base;

// Check every accepted fetch byte and every RF write.
// Sample at posedge before NBA: these are the values consumed by the DUT.
always @(posedge clk) begin
    if (rst) begin
        fetch_count = 0;
        byte_index = 0;
        write_count = 0;
    end else begin
        if (dut.rf_write_enable === 1'b1) begin
            case (write_count)
                0: if (dut.rf_write_addr !== 6'h00 ||
                       dut.rf_write_data !== 32'd10 ||
                       dut.program_counter !== 32'h0D)
                   $fatal(1, "LIM L0 failed: addr=%h data=%h pc=%h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);
                1: if (dut.rf_write_addr !== 6'h21 ||
                       dut.rf_write_data !== 32'd20 ||
                       dut.program_counter !== 32'h1A)
                   $fatal(1, "LIM G1 failed: addr=%h data=%h pc=%h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);
                2: if (dut.rf_write_addr !== 6'h02 ||
                       dut.rf_write_data !== 32'd30 ||
                       dut.program_counter !== 32'h27)
                    $fatal(1, "SUM L2 failed: addr=%h data=%h pc=%h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);
                3: if (dut.rf_write_addr !== 6'h23 ||
                       dut.rf_write_data !== 32'd40 ||
                       dut.program_counter !== 32'h34)
                    $fatal(1, "SUM G3 failed: addr=%h data=%h pc=%h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);
                4: if (dut.rf_write_addr !== 6'h24 ||
                       dut.rf_write_data !== 32'd40 ||
                       dut.program_counter !== 32'h41)
                   $fatal(1, "LIM G4 failed: addr=%h data=%h pc=%h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);                    
                5: if (dut.rf_write_addr !== 6'h25 ||
                       dut.rf_write_data !== 32'd30 ||
                       dut.program_counter !== 32'h4e)
                    $fatal(1, "SUB G5 failed: addr=%h data=%h pc=%h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);     
                6: if (dut.rf_write_addr !== 6'h26 ||
                    dut.rf_write_data !== 32'd30 ||
                    dut.program_counter !== 32'h5B)
                    $fatal(1, "MOV G6 failed: addr=%h data=%h pc=%h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);                                   
                default: $fatal(1, "Unexpected RF write: addr=%h data=%h", dut.rf_write_addr, dut.rf_write_data);
            endcase

				$display("[PASS] RF[%0d] = %0d, PC = %08h", dut.rf_write_addr, dut.rf_write_data, dut.program_counter);
            write_count++;
        end

        if (mem_req === 1'b1) begin
            if (mem_error !== 1'b0 || mem_write !== 1'b0)
                $fatal(1, "Unexpected memory write/error at %08h", mem_addr);
            if (mem_ready) begin
                expected_base = (fetch_count < 9) ? fetch_count * 13 : 32'h68;
                if (mem_addr !== expected_base + byte_index)
                    $fatal(1, "Fetch %0d byte %0d: expected %08h, got %08h", fetch_count, byte_index, expected_base + byte_index, mem_addr);
                if (dut.program_counter !== expected_base)
                    $fatal(1, "PC changed during fetch: expected %08h, got %08h", expected_base, dut.program_counter);

                if (byte_index == 12) begin
                    $display("[PASS] Fetch %0d at PC=%08h (13 bytes)", fetch_count, expected_base);
                    fetch_count++;
                    byte_index = 0;
                end else begin
                    byte_index++;
                end
            end
        end
    end
end

initial begin
    logic [31:0] next_addr;
	 
    for (int i = 0; i < 1024; i++) memory[i] = 8'h00;
	 next_addr = 32'h0;

    load_instruction_to_memory(memory, next_addr, _NOP, 0, 0, 0);           // NOP
    load_instruction_to_memory(memory, next_addr, _LIM, 'h00, 10, 0);       // LIM L0, 10
    load_instruction_to_memory(memory, next_addr, _LIM, 'h21, 20, 0);       // LIM G1, 20
    load_instruction_to_memory(memory, next_addr, _SUM, 'h02, 'h00, 'h21);  // SUM L2, L0, G1
    load_instruction_to_memory(memory, next_addr, _SUM, 'h23, 'h02, 'h00);  // SUM G3, L2, L0
    load_instruction_to_memory(memory, next_addr, _LIM, 'h24, 40, 0);       // LIM G4, 40
    load_instruction_to_memory(memory, next_addr, _SUB, 'h25, 'h24, 'h00);  // SUB G5, G4, L0
    load_instruction_to_memory(memory, next_addr, _MOV, 'h26, 'h25, 'h00);  // MOV G6, G5
    load_instruction_to_memory(memory, next_addr, _JMP, next_addr, 0, 0);   // JMP self (self-loop)

	 repeat (4) @(negedge clk);
		rst = 1'b0;

    // The ninth fetch is JMP; two more fetches confirm two completed jumps.
    wait (fetch_count >= 11);
    @(negedge clk);

    if (write_count != 7)
        $fatal(1, "Expected 7 RF writes, got %0d", write_count);

    if (dut.program_counter !== (next_addr - 32'hd))
        $fatal(1, "Expected final PC=%08h, got %08h",
            next_addr - 32'hd, dut.program_counter);

    $display("ALL CPU TESTS PASSED (7 RF writes, 11 fetches, 2 jumps)");
    $finish;
end

    initial begin
        #100000;
        $fatal(1, "CPU watchdog timeout: PC=%08h, fetches=%0d, writes=%0d", dut.program_counter, fetch_count, write_count);
    end
endmodule
