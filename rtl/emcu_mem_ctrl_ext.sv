module emcu_ram(input logic clk,
                input logic enable,
                input logic write_enable,
                input logic [31:0] addr,
                input logic [7:0] wdata,

                output logic [7:0] rdata
);

    logic [7:0] memory [0:65535];

    initial begin
        $readmemh("test_binaries/bootloader.hex", memory); 
    end

    always @(posedge clk) begin
        if (enable) begin
            if (write_enable)
                memory[addr[15:0]] <= wdata;
            else
                rdata <= memory[addr[15:0]];
        end
    end

endmodule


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
    import emcu_mem_pkg::*;

    typedef enum logic[2:0]
    {  
        WAIT_MMAP,
        READ_MMAP,
        WAIT_RAM,
        READ_RAM,
        READY
    } mem_ctrl_state_t;

    logic [7:0] uart_tx_byte; // The byte to UART transmit
    logic [7:0] uart_rx_byte; // The byte received from UART
    logic [7:0] uart_rx_fifo_len; // Number of available bytes in UART rx fifo
    logic [7:0] uart_tx_fifo_len; // Number of bytes ready to be transmitted to UART

    logic [31:0] mmap_addr_to_read; // The address to be read when a MMIO operation is detected
    logic [31:0] ram_addr_to_read; // The address to be read from RAM
    logic ram_enable;
    logic ram_wr_en;
    logic [7:0] ram_wdata;
    logic [7:0] ram_rdata;

    logic uart_tx_request;
    logic uart_rx_request;
    mem_ctrl_state_t state;

    //initial begin
    //    $readmemh("test_binaries/echo.bin.hex", ram); 
    //end
    emcu_ram m_ram(.clk(mem_clk), .enable(ram_enable), .write_enable(ram_wr_en), .addr(ram_addr_to_read), .wdata(ram_wdata), .rdata(ram_rdata));

    emcu_uart m_uart(.clk(mem_clk), .rst(mem_rst), .tx(uart_tx_request), .rx(uart_rx_request), .uart_rx_fifo_len(uart_rx_fifo_len),
                     .tx_byte(uart_tx_byte), .rx_byte(uart_rx_byte), .txd(uart_txd), .rxd(uart_rxd), .uart_tx_fifo_len(uart_tx_fifo_len));

    always_ff @(posedge mem_clk or posedge mem_rst) begin
        if (mem_rst) begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            uart_tx_request <= 1'b0;
            uart_rx_request <= 1'b0;
            ram_wr_en <= 1'b0;
            ram_enable <= 1'b0;
            ram_wdata <= 8'h0;
            ram_addr_to_read <= 32'h0;

            state <= READY;
        end
        else begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            uart_tx_request <= 1'b0;
            uart_rx_request <= 1'b0;
            ram_wr_en <= 1'b0;
            ram_enable <= 1'b0;

            case (state)
            WAIT_MMAP: begin
                state <= READ_MMAP;
            end
            WAIT_RAM: begin
                state <= READ_RAM;
            end
            READ_MMAP: begin
                state <= READY;
                case (mmap_addr_to_read)
                MMAP_ADDR_UART_IO: begin
                    mem_ready <= 1'b1;
                    mem_rdata <= uart_rx_byte;
                end
                MMAP_ADDR_UART_RXLEN: begin
                    mem_ready <= 1'b1;
                    mem_rdata <= uart_rx_fifo_len;
                end
                MMAP_ADDR_UART_TXLEN: begin
                    mem_ready <= 1'b1;
                    mem_rdata <= uart_tx_fifo_len;
                end
					 default: begin
						mem_ready <= 1'b1;
						mem_rdata <= 8'h0; // Gli dico che ho letto zero, ma in read_mmap ci vado solo se il mmap_addr_to_read è h10000 h10001 o h10002
					 end
                endcase
            end
            READ_RAM: begin
                state <= READY;
                mem_ready <= 1'b1;
                mem_rdata <= ram_rdata;

                ram_enable <= 1'b0;
            end
            READY: begin
                if (mem_req && !mem_ready) begin
                    if (mem_addr == 32'h10000 && mem_write)  begin
                        uart_tx_request <= 1'b1;
                        uart_tx_byte <= mem_wdata;
                        mem_ready <= 1'b1;
                    end
                    else if (mem_addr == 32'h10000 && !mem_write) begin
                        uart_rx_request <= 1'b1;
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;

                        // TODO : controllare se rx byte disponibile, altrimenti leggo l'ultimo per implementazione della FIFO **/
                    end
                    else if (mem_addr == 32'h10001 && !mem_write) begin
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;
                        
                    end
                    else if (mem_addr == 32'h10002 && !mem_write) begin
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;
                    end                
                    else begin
                        if (mem_addr > 32'hffff) begin
                            mem_ready <= 1'b1;
                            mem_error <= 1'b1;
                        end
                        else begin
                            ram_enable <= 1'b1;
                            ram_addr_to_read <= mem_addr;

                            if (mem_write) begin
                                ram_wr_en <= 1'b1;
                                ram_wdata <= mem_wdata;
                                mem_ready <= 1'b1;
                            end
                            else begin
                                state <= WAIT_RAM;
                            end
                        end
                    end
                end
            end
            endcase
        end
    end

endmodule