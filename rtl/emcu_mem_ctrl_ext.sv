module emcu_mem_ctrl_ext(input logic mem_clk,
                         input logic mem_rst,

                         input logic mem_req,
                         input logic mem_write,
                         input logic [31:0] mem_addr,
                         input logic [7:0] mem_wdata,

                         output logic [7:0] mem_rdata,
                         output logic mem_ready,
                         output logic mem_error);

    logic [7:0] memory[0:4095]; // 4 KiB of internal FPGA memory
    initial begin
        $readmemh("program.bin.hex", memory);
    end

    always @(posedge mem_clk or posedge mem_rst) begin
        if (mem_rst) begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'h0;
            mem_error <= 1'h0;
        end
        else begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'h0;
            mem_error <= 1'h0;

            if (mem_req && !mem_ready) begin
                if (mem_addr > 4095) begin
                    mem_error <= 1'h1;
                end
                else begin                    
                    mem_ready <= 1'h1;
                    if (mem_write) begin
                        memory[mem_addr[11:0]] <= mem_wdata;
                    end
                    else begin
                        mem_rdata <= memory[mem_addr[11:0]];
                    end
                end
            end
        end
    end

endmodule