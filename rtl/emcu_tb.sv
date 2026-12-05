`timescale 1ns/1ps

module emcu_tb;
    logic clk = 0;
    always #10 clk = ~clk; // 50 MHz

    logic rst = 0, en = 0;
    logic d_or_i = 0, read_or_write = 1;
    logic [3:0] transfer_width = 0;
    logic [31:0] program_counter = 0, data_address = 0, data_to_mem = 0;
    logic [103:0] data_from_mem;
    logic busy, done, err;
    logic [7:0] mem_rdata;
    logic mem_ready, mem_error, mem_req, mem_write;
    logic [31:0] mem_addr;
    logic [7:0] mem_wdata;

    emcu dut (.*);

    // Byte-addressable memory, with configurable wait states and errors.
    logic [7:0] memory [0:255];
    bit wait_states = 0, force_stall = 0, inject_error = 0, idle_error = 0;
    logic [31:0] error_address = 0;
    int unsigned cycles = 0;

    always @(posedge clk) cycles <= cycles + 1;

    always_comb begin
        mem_ready = mem_req && !force_stall &&
                    (!wait_states || (cycles % 4 == 3));
        mem_error = mem_req ? (mem_addr >= 32'd256 ||
                    (inject_error && mem_addr == error_address)) : idle_error;
        mem_rdata = 8'h00;
        if (mem_addr < 32'd256)
            mem_rdata = memory[mem_addr[7:0]];
    end

    // Independent bus scoreboard: inspect every requested byte.
    bit monitor_active = 0;
    logic [31:0] expected_base, expected_wdata;
    bit expected_write;
    int expected_length, accepted = 0, failed = 0, stalls = 0;
    bit stalled_last = 0;
    logic [31:0] last_addr;
    logic [7:0] last_wdata;
    logic last_write;
    int passed = 0;

    always @(posedge clk) begin
        if (rst) begin
            stalled_last = 0;
        end else begin
            if (stalled_last) begin
                if (mem_req !== 1'b1 || mem_addr !== last_addr ||
                    mem_write !== last_write || mem_wdata !== last_wdata)
                    $fatal(1, "Bus changed during wait state");
            end
            stalled_last = 0;
            if (mem_req) begin
                if (!monitor_active || accepted >= expected_length)
                    $fatal(1, "Unexpected bus request at %08h", mem_addr);
                if (mem_addr !== expected_base + accepted ||
                    mem_write !== expected_write)
                    $fatal(1, "Wrong bus address/direction: address=%08h index=%0d", mem_addr, accepted);
                if (expected_write &&
                    mem_wdata !== expected_wdata[accepted*8 +: 8])
                    $fatal(1, "Wrong write byte at index %0d: %02h", accepted, mem_wdata);

                // Error has priority over ready; a failed byte is not accepted.
                if (mem_error) begin
                    failed = failed + 1;
                end else if (mem_ready) begin
                    if (mem_write) memory[mem_addr[7:0]] <= mem_wdata;
                    accepted = accepted + 1;
                end else begin
                    stalls = stalls + 1;
                    stalled_last = 1;
                    last_addr = mem_addr;
                    last_wdata = mem_wdata;
                    last_write = mem_write;
                end
            end
        end
    end

    function automatic logic [103:0] pack_bytes(input int addr, input int n);
        logic [103:0] value;
        value = '0;
        for (int i = 0; i < n; i++)
            value[i*8 +: 8] = memory[addr+i];
        return value;
    endfunction

    task automatic start_request(
        input bit is_data, input bit is_read, input logic [3:0] width,
        input logic [31:0] addr, input logic [31:0] wdata,
        input int bus_length
    );
        @(negedge clk);
        if (busy !== 0 || done !== 0 || mem_req !== 0)
            $fatal(1, "Controller not idle before request");
        expected_base = addr;
        expected_wdata = wdata;
        expected_write = is_data && !is_read;
        expected_length = bus_length;
        accepted = 0;
        failed = 0;
        monitor_active = 1;

        d_or_i = is_data;
        read_or_write = is_read;
        transfer_width = width;
        program_counter = is_data ? 32'hDEADBEEF : addr;
        data_address = is_data ? addr : 32'hDEADBEEF;
        data_to_mem = wdata;
        en = 1;
        @(posedge clk); #1;
        if (busy !== 1 || done !== 0)
            $fatal(1, "Request was not accepted");

        // One-cycle request; deliberately change live inputs afterward.
        @(negedge clk);
        en = 0;
        d_or_i = !is_data;
        read_or_write = !is_read;
        transfer_width = 0;
        program_counter = 32'hFFFFFFFF;
        data_address = 32'hFFFFFFFF;
        data_to_mem = ~wdata;
    endtask

    task automatic run_test(
        input string name,
        input bit is_data, input bit is_read, input logic [3:0] width,
        input logic [31:0] addr, input logic [31:0] wdata,
        input int bus_length, input int expected_accepted,
        input bit expected_error, input int expected_failed,
        input logic [103:0] expected_data
    );
        start_request(is_data, is_read, width, addr, wdata, bus_length);
        for (int i = 0; i < 150 && done !== 1'b1; i++) begin
            @(posedge clk); #1;
            if (done !== 1'b1 && busy !== 1'b1)
                $fatal(1, "%s: busy deasserted before done", name);
        end
        if (done !== 1'b1) $fatal(1, "%s: timeout", name);
        if (busy !== 0 || mem_req !== 0 || err !== expected_error ||
            data_from_mem !== expected_data || accepted != expected_accepted ||
            failed != expected_failed) begin
            $display("[FAIL] %s", name);
            $display("data=%026h expected=%026h", data_from_mem, expected_data);
            $display("err=%b expected=%b, busy=%b req=%b", err, expected_error, busy, mem_req);
            $display("accepted=%0d expected=%0d failed=%0d expected=%0d",
                     accepted, expected_accepted, failed, expected_failed);
            $fatal(1, "Memory controller test failed");
        end
        @(posedge clk); #1;
        if (done !== 0 || busy !== 0 || mem_req !== 0 || err !== expected_error)
            $fatal(1, "%s: done must be one cycle and err must be retained", name);
        monitor_active = 0;
        passed++;
        $display("[PASS] %s", name);
    endtask

    task automatic check_reset;
        if ({busy,done,err,mem_req,mem_write} !== 5'b0 ||
            data_from_mem !== 104'b0 || mem_addr !== 32'b0 || mem_wdata !== 8'b0)
            $fatal(1, "Reset outputs incorrect");
    endtask

    initial begin
        for (int i = 0; i < 256; i++) memory[i] = i[7:0] ^ 8'hA5;
        // Known EELF instruction: opcode=02, OP1=12345678, OP2=AABBCCDD, OP3=11223344.
        {memory[28],memory[27],memory[26],memory[25],memory[24],memory[23],
         memory[22],memory[21],memory[20],memory[19],memory[18],memory[17],memory[16]}
            = 104'h11223344_AABBCCDD_12345678_02;

        @(negedge clk); rst = 1;
        @(posedge clk); #1; check_reset();
        @(negedge clk); rst = 0;
        passed++;
        $display("[PASS] Initial synchronous reset");

        run_test("Fetch little endian, ignore direction/width",0,0,0,16,0,13,13,0,0,
                 104'h11223344_AABBCCDD_12345678_02);
        run_test("Read byte",1,1,1,35,0,1,1,0,0,pack_bytes(35,1));
        run_test("Read word unaligned",1,1,2,37,0,2,2,0,0,pack_bytes(37,2));
        run_test("Read long unaligned",1,1,4,39,0,4,4,0,0,pack_bytes(39,4));

        wait_states = 1;
        run_test("Fetch with wait states",0,1,15,51,0,13,13,0,0,pack_bytes(51,13));
        run_test("Write byte",1,0,1,81,32'h11223344,1,1,0,0,0);
        if (memory[81] !== 8'h44 || memory[80] !== (8'd80 ^ 8'hA5) ||
            memory[82] !== (8'd82 ^ 8'hA5)) $fatal(1,"Byte write corrupted neighbors");
        run_test("Write word unaligned",1,0,2,83,32'h11223344,2,2,0,0,0);
        if ({memory[84],memory[83]} !== 16'h3344 || memory[85] !== (8'd85 ^ 8'hA5))
            $fatal(1,"Word write incorrect");
        run_test("Write long unaligned",1,0,4,87,32'hAABBCCDD,4,4,0,0,0);
        if ({memory[90],memory[89],memory[88],memory[87]} !== 32'hAABBCCDD ||
            memory[86] !== (8'd86 ^ 8'hA5) || memory[91] !== (8'd91 ^ 8'hA5))
            $fatal(1,"Long write incorrect");
        run_test("Read back long",1,1,4,87,0,4,4,0,0,104'hAABBCCDD);
        if (stalls == 0) $fatal(1,"No wait states exercised");

        for (int w = 0; w < 16; w++) begin
            if (w != 1 && w != 2 && w != 4) begin
                run_test($sformatf("Invalid read width %0d",w),1,1,w[3:0],100,0,0,0,1,0,0);
                run_test($sformatf("Invalid write width %0d",w),1,0,w[3:0],100,32'hFFFFFFFF,0,0,1,0,0);
            end
        end

        wait_states = 0; // ready and error may coincide: error must win.
        inject_error = 1; error_address = 122;
        run_test("Read error on third byte",1,1,4,120,0,4,2,1,1,pack_bytes(120,2));
        error_address = 132;
        run_test("Write error on third byte",1,0,4,130,32'hAABBCCDD,4,2,1,1,0);
        if ({memory[131],memory[130]} !== 16'hCCDD ||
            memory[132] !== (8'd132 ^ 8'hA5) || memory[133] !== (8'd133 ^ 8'hA5))
            $fatal(1,"Failed write committed wrong bytes");
        error_address = 144;
        run_test("Fetch error on fifth byte",0,1,13,140,0,13,4,1,1,pack_bytes(140,4));
        inject_error = 0;
        idle_error = 1;
        run_test("Recover, ignore error while idle",1,1,1,42,0,1,1,0,0,pack_bytes(42,1));
        idle_error = 0;

        // Reset a pending request while the slave is stalled.
        force_stall = 1;
        start_request(1,0,4,200,32'h12345678,4);
        repeat (3) begin
            @(posedge clk); #1;
            if (busy !== 1 || done !== 0 || mem_req !== 1 || accepted != 0)
                $fatal(1,"Stalled request not held");
        end
        @(negedge clk); rst = 1;
        @(posedge clk); #1; check_reset();
        if (memory[200] !== (8'd200 ^ 8'hA5)) $fatal(1,"Stalled write committed during reset");
        monitor_active = 0;
        @(negedge clk); rst = 0; force_stall = 0;
        passed++;
        $display("[PASS] Reset during stalled write");
        run_test("Post-reset fetch",0,1,0,16,0,13,13,0,0,
                 104'h11223344_AABBCCDD_12345678_02);
        $display("ALL %0d TESTS PASSED (wait cycles: %0d)", passed, stalls);
        $finish;
    end

    initial begin
        #100000;
        $fatal(1,"Global watchdog timeout");
    end
endmodule
