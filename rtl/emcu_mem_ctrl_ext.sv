module emcu_mem_ctrl_ext(input logic mem_clk,
                         input logic mem_rst,

                         input logic mem_req,
                         input logic mem_write,
                         input logic [31:0] mem_addr,
                         input logic [7:0] mem_wdata,

                         output logic [7:0] mem_rdata,
                         output logic mem_ready,
                         output logic mem_error,
                         output logic uart_txd);

    logic [7:0] memory[0:511]; // 0.5 KiB of internal FPGA memory
    logic [7:0] uart_tx_byte; // The byte to UART transmit
    logic uart_tx_request;

    initial begin
        $readmemh("test_binaries/uart_mem.bin.hex", memory); 
    end

    emcu_uart m_uart(.clk(mem_clk), .rst(mem_rst), .tx(uart_tx_request), .tx_byte(uart_tx_byte), .txd(uart_txd));

    always @(posedge mem_clk or posedge mem_rst) begin
        if (mem_rst) begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'h0;
            mem_error <= 1'h0;
            uart_tx_request <= 1'h0;
        end
        else begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'h0;
            mem_error <= 1'h0;
            uart_tx_request <= 1'h0;

            if (mem_req && !mem_ready) begin
                if (mem_addr == 4096 && mem_write)  begin /** UART TX memory mappato a indirizzo 4096 **/
                    uart_tx_request <= 1'b1;
                    uart_tx_byte <= mem_wdata;
                    mem_ready <= 1'h1;
                end
                else begin
                    if (mem_addr > 511) begin
                        mem_error <= 1'h1;
                    end
                    else begin                    
                        mem_ready <= 1'h1;
                        if (mem_write) begin
                            memory[mem_addr[8:0]] <= mem_wdata;
                        end
                        else begin
                            mem_rdata <= memory[mem_addr[8:0]];
                        end
                    end
                end
            end
        end
    end

endmodule