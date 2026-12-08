module emcu_mem_ctrl_ext(input logic mem_clk,
                         input logic mem_rst,

                         input logic mem_req,
                         input logic mem_write,
                         input logic [31:0] mem_addr,
                         input logic [7:0] mem_wdata,

                         output logic [7:0] mem_rdata,
                         output logic mem_ready,
                         output logic mem_error,
                         output logic uart_txd,
                         input  logic uart_rxd);
    typedef enum logic[1:0]
    {  
        WAIT_MMAP,
        READ_MMAP,
        READY
    } mem_ctrl_state_t;

    logic [7:0] memory[0:511]; // 0.5 KiB of internal FPGA memory
    logic [7:0] uart_tx_byte; // The byte to UART transmit
    logic [7:0] uart_rx_byte; // The byte received from UART
    logic [7:0] uart_rx_fifo_len; // Number of available bytes in UART rx fifo
    logic [7:0] uart_tx_fifo_len; // Number of bytes ready to be transmitted to UART
    logic [31:0] mmap_addr_to_read; // The address to be read when a MMIO operation is detected
    logic uart_tx_request;
    logic uart_rx_request;
    mem_ctrl_state_t state;

    initial begin
        $readmemh("test_binaries/echo.bin.hex", memory); 
    end


    emcu_uart m_uart(.clk(mem_clk), .rst(mem_rst), .tx(uart_tx_request), .rx(uart_rx_request), .uart_rx_fifo_len(uart_rx_fifo_len),
                     .tx_byte(uart_tx_byte), .rx_byte(uart_rx_byte), .txd(uart_txd), .rxd(uart_rxd), .uart_tx_fifo_len(uart_tx_fifo_len));

    always @(posedge mem_clk or posedge mem_rst) begin
        if (mem_rst) begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            uart_tx_request <= 1'b0;
            uart_rx_request <= 1'b0;
            state <= READY;
        end
        else begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            uart_tx_request <= 1'b0;
            uart_rx_request <= 1'b0;
            case (state)
            WAIT_MMAP: begin
                state <= READ_MMAP;
            end
            READ_MMAP: begin
                state <= READY;
                case (mmap_addr_to_read)
                32'd4096: begin
                    mem_ready <= 1'b1;
                    mem_rdata <= uart_rx_byte;
                end
                32'd4097: begin
                    mem_ready <= 1'b1;
                    mem_rdata <= uart_rx_fifo_len;
                end
                32'd4098: begin
                    mem_ready <= 1'b1;
                    mem_rdata <= uart_tx_fifo_len;
                end                
                endcase
            end
            READY: begin
                if (mem_req && !mem_ready) begin
                    if (mem_addr == 4096 && mem_write)  begin
                        uart_tx_request <= 1'b1;
                        uart_tx_byte <= mem_wdata;
                        mem_ready <= 1'b1;
                    end
                    else if (mem_addr == 32'd4096 && !mem_write) begin
                        uart_rx_request <= 1'b1;
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;

                        // TODO : controllare se rx byte disponibile, altrimenti leggo l'ultimo per implementazione della FIFO **/
                    end
                    else if (mem_addr == 32'd4097 && !mem_write) begin
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;
                        
                    end
                    else if (mem_addr == 32'd4098 && !mem_write) begin
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;
                    end                
                    else begin
                        if (mem_addr > 511) begin
                            mem_error <= 1'b1;
                        end
                        else begin                    
                            mem_ready <= 1'b1;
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
            endcase
        end
    end

endmodule