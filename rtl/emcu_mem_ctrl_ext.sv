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

module emcu_vram(input logic clk,
                 input logic enable,
                 input logic write_enable,
                 input logic [16:0] addr,
                 input logic [7:0] wdata,
                 input  logic [16:0] vga_addr,

                 output logic [7:0] vga_rdata,
                 output logic [7:0] rdata);
	logic [7:0] video_mem [0:76799];

	// PORT A - CPU
	always @(posedge clk) begin
		 if (enable && write_enable)
			  video_mem[addr] <= wdata;

		 rdata <= video_mem[addr];
	end

	// PORT B - VGA
	always @(posedge clk) begin
		 vga_rdata <= video_mem[vga_addr];
	end
endmodule

module emcu_palette(input logic clk,
                    input logic enable,
                    input logic write_enable,
                    input logic byte_sel,
                    input logic [7:0] addr,
                    input logic [7:0] wdata,
                    input logic [7:0] vga_addr,

                    output logic [11:0] rdata,
                    output logic [11:0] vga_rdata);

    logic [7:0] palette_low  [0:255];
    logic [3:0] palette_high [0:255];

    always_ff @(posedge clk) begin
        if (enable) begin
            if (write_enable) begin
                if (byte_sel)
                    palette_high[addr] <= wdata[3:0];
                else
                    palette_low[addr] <= wdata;
            end
            else begin
                rdata[11:8] <= palette_high[addr];
                rdata[7:0]  <= palette_low[addr];
            end
        end

        vga_rdata[11:8] <= palette_high[vga_addr];
        vga_rdata[7:0]  <= palette_low[vga_addr];
    end
endmodule


module emcu_mem_ctrl_ext(input logic mem_clk,
                         input logic mem_rst,
                         input logic cpu_rst,

                         input logic mem_req,
                         input logic mem_write,
                         input logic [31:0] mem_addr,
                         input logic [7:0] mem_wdata,

                         inout  wire [15:0] dram_dq,
                         output logic [12:0] dram_addr,
                         output logic [1:0]  dram_ba,

                         output logic dram_clk,
                         output logic dram_cke,
                         output logic dram_ldqm,
                         output logic dram_udqm,
                         output logic dram_we_n,
                         output logic dram_cas_n,
                         output logic dram_ras_n,
                         output logic dram_ncs,

                         input logic [31:0] ticks_count,
                         output logic rd_ticks,

                         input logic [16:0] vga_vram_address,
                         output logic [11:0] vga_palette_color_out,
                         input logic vga_vblank,
                         output logic [7:0] mem_rdata,
								 
						 output logic [15:0] tone,
                         
                         output logic mem_ready,
                         output logic mem_error,
                         output logic uart_txd,
                         input  logic uart_rxd,
                         
                         input logic [15:0] pad_buttons,
                         input logic pad_present);

    import emcu_mem_pkg::*;

    typedef enum logic[4:0]
    {  
        WAIT_MMAP,
        READ_MMAP,
        WAIT_RAM,
        WAIT_DRAM_WRITE,
        WAIT_DRAM_READ,
        WAIT_VRAM,
        WAIT_PALETTE,
        READ_RAM,
        READ_VRAM,
        READ_PALETTE,
        READY,
        ISSUE_DRAM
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

    logic vram_enable;
    logic vram_wr_en;
    logic palette_enable;
    logic palette_wr_en;

    logic uart_tx_request;
    logic uart_rx_request;
    mem_ctrl_state_t state;

    logic vram_access;
    logic palette_access;
    logic [16:0] vram_address;
    logic [7:0] palette_address;
    logic [7:0] vram_px_in;
    logic [7:0] vram_px_out;
    logic palette_byte_sel;
    logic [7:0] palette_color_in;
    logic [11:0] palette_color_out;
	logic [7:0] m_tone;

    logic [7:0] vga_vram_px_out;

    logic dram_req;
    logic dram_wr_en;

    logic dram_byte_sel;
    logic [15:0] dram_wdata;
    logic [15:0] dram_rdata;
    logic [1:0] dram_byte_en;
    logic [31:0] dram_offset;
    logic [24:0] dram_full_addr;
    logic dram_busy;
    logic dram_done;
    logic dram_initalized;
    logic ctrl_rst;

    assign dram_offset = mem_addr - MEM_ADDR_SDRAM_BASE;
    assign ctrl_rst = mem_rst | cpu_rst;

    emcu_ram m_ram(.clk(mem_clk), .enable(ram_enable), .write_enable(ram_wr_en), .addr(ram_addr_to_read), .wdata(ram_wdata), .rdata(ram_rdata));
    emcu_sdram_ctrl m_sdram(.clk(mem_clk), .rst(mem_rst),
                            .dram_dq(dram_dq), .dram_clk(dram_clk), .dram_ba(dram_ba), .dram_addr(dram_addr), .dram_cke(dram_cke), .dram_ldqm(dram_ldqm), .dram_udqm(dram_udqm), .dram_we_n(dram_we_n), .dram_cas_n(dram_cas_n), .dram_ras_n(dram_ras_n), .dram_ncs(dram_ncs),
                            .req(dram_req), .write_enable(dram_wr_en), .byte_enable(dram_byte_en), .rdata(dram_rdata), .wdata(dram_wdata), .addr(dram_full_addr), .busy(dram_busy), .done(dram_done), .init_done(dram_initalized)
                            );

    emcu_uart m_uart(.clk(mem_clk), .rst(ctrl_rst), .tx(uart_tx_request), .rx(uart_rx_request), .uart_rx_fifo_len(uart_rx_fifo_len),
                     .tx_byte(uart_tx_byte), .rx_byte(uart_rx_byte), .txd(uart_txd), .rxd(uart_rxd), .uart_tx_fifo_len(uart_tx_fifo_len));

    emcu_vram m_vram(.clk(mem_clk), .enable(vram_enable), .write_enable(vram_wr_en), .addr(vram_address), .wdata(vram_px_in), .rdata(vram_px_out), .vga_addr(vga_vram_address), .vga_rdata(vga_vram_px_out));
    emcu_palette m_palette(.clk(mem_clk), .enable(palette_enable), .write_enable(palette_wr_en), .byte_sel(palette_byte_sel), .addr(palette_address), .wdata(palette_color_in), .rdata(palette_color_out), .vga_addr(vga_vram_px_out), .vga_rdata(vga_palette_color_out));
    
    assign vram_access = ((mem_addr >= MEM_ADDR_VRAM_BASE) && (mem_addr <= MEM_ADDR_VRAM_END));
    assign palette_access = ((mem_addr >= MEM_ADDR_PALETTE_BASE) && (mem_addr <= MEM_ADDR_PALETTE_END));



    always_ff @(posedge mem_clk or posedge ctrl_rst) begin
        if (ctrl_rst) begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            uart_tx_request <= 1'b0;
            uart_rx_request <= 1'b0;
            rd_ticks <= 1'b0;
            ram_wr_en <= 1'b0;
            ram_enable <= 1'b0;
            ram_wdata <= 8'h0;
            ram_addr_to_read <= 32'h0;
            vram_address <= 17'h0;
            palette_address <= 8'h0;
            vram_px_in <= 8'h0;
            palette_color_in <= 8'h0;
            vram_enable <= 1'b0;
            vram_wr_en <= 1'b0;
            palette_enable <= 1'b0;
            palette_wr_en <= 1'b0;
            palette_byte_sel <= 1'b0;
			m_tone <= 8'h0;
			tone <= 16'h0;

            dram_req <= 1'b0;
            dram_wr_en <= 1'b0;
            dram_wdata <= 16'h0;
            dram_byte_en <= 2'b11;
            dram_full_addr <= 25'h0;
            dram_byte_sel <= 1'b0;

            state <= READY;
        end
        else begin
            mem_rdata <= 8'h0;
            mem_ready <= 1'b0;
            mem_error <= 1'b0;
            uart_tx_request <= 1'b0;
            uart_rx_request <= 1'b0;
            rd_ticks <= 1'b0;
            ram_wr_en <= 1'b0;
            ram_enable <= 1'b0;
            vram_enable <= 1'b0;
            vram_wr_en <= 1'b0;
            palette_enable <= 1'b0;
            palette_wr_en <= 1'b0;

            // Dram full addr deve rimanere stabile, perchè in piu cicli di clock mi campiona una volta bank e row, poi column
            case (state)
            WAIT_MMAP: begin
                state <= READ_MMAP;
            end
            WAIT_RAM: begin
                state <= READ_RAM;
            end
            WAIT_VRAM: begin
                state <= READ_VRAM;
            end
            WAIT_PALETTE : begin
                state <= READ_PALETTE;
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
					MMAP_ADDR_TICKS_CNT, MMAP_ADDR_TICKS_CNT + 32'h1, MMAP_ADDR_TICKS_CNT + 32'h2, MMAP_ADDR_TICKS_CNT + 32'h3: begin
                    mem_ready <= 1'b1;
                    case (mmap_addr_to_read[1:0])
                        2'b00: mem_rdata <= ticks_count[7:0];
                        2'b01: mem_rdata <= ticks_count[15:8];
                        2'b10: mem_rdata <= ticks_count[23:16];
                        2'b11: mem_rdata <= ticks_count[31:24];
                        default: /** Impossible a succedere **/ mem_rdata <= 8'h0;
                    endcase
                end
                default: begin
					mem_ready <= 1'b1;
					mem_rdata <= 8'h0; // Gli dico che ho letto zero, ma in read_mmap ci vado solo se il mmap_addr_to_read è h10000 h10001 h10002 o h20000
				end
                endcase
            end
            READ_RAM: begin
                state <= READY;
                mem_ready <= 1'b1;
                mem_rdata <= ram_rdata;

                ram_enable <= 1'b0;
            end
            READ_VRAM: begin
                state <= READY;
                mem_ready <= 1'b1;
                mem_rdata <= vram_px_out;

                vram_enable <= 1'b0;
            end
            READ_PALETTE: begin
                state <= READY;
                // Ho bisogno di palette_byte_sel perchè palette mi caga 12 bit, la ram sempre 8, quindi quando emcu_mem mi chiede un indirizzo di memoria, quello è l'indirizzo che devo leggere dalla vera ram. In questo caso no: il bit meno significativo indirizza parte alta o parte bassa della lettura da palette allo stesso indirizzo!
                mem_rdata <= palette_byte_sel ? {4'b0, palette_color_out[11:8]} : palette_color_out[7:0]; // Il trasferimento multi-byte è gestito dall'interfeccia emcu_mem dentro emcu_cpu, qua devo ACKare e trasferire un byte alla volta come faccio con la RAM
                mem_ready <= 1'b1;
                palette_enable <= 1'b0;
            end
            ISSUE_DRAM: begin
                if (!dram_busy) begin // Potrebbe essere scattato un refresh timeout per cui la SDRAM mi potrebbe dare busy ora
                    dram_req <= 1'b0;

                    if (dram_wr_en)
                        state <= WAIT_DRAM_WRITE;
                    else
                        state <= WAIT_DRAM_READ;
                end
            end            
            WAIT_DRAM_WRITE: begin
                if (dram_done) begin
                    state <= READY;
                    mem_ready <= 1'b1;
                end
            end
            WAIT_DRAM_READ: begin
                if (dram_done) begin
                    state <= READY;
                    mem_rdata <= dram_byte_sel ?
                                dram_rdata[15:8] :
                                dram_rdata[7:0];
                    mem_ready <= 1'b1;
                end
            end
            READY: begin
                if (mem_req && !mem_ready) begin
                    /** MMIO **/
                    if (mem_addr == MMAP_ADDR_UART_IO && mem_write)  begin
                        uart_tx_request <= 1'b1;
                        uart_tx_byte <= mem_wdata;
                        mem_ready <= 1'b1;
                    end
                    else if (mem_addr == MMAP_ADDR_UART_IO && !mem_write) begin
                        uart_rx_request <= 1'b1;
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;

                        // TODO : controllare se rx byte disponibile, altrimenti leggo l'ultimo per implementazione della FIFO **/
                    end
                    else if (mem_addr == MMAP_ADDR_UART_RXLEN && !mem_write) begin
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;
                        
                    end
                    else if (mem_addr == MMAP_ADDR_UART_TXLEN && !mem_write) begin
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;
                    end
                    else if (mem_addr >= MMAP_ADDR_TICKS_CNT && mem_addr <= MMAP_ADDR_TICKS_CNT + 32'h3 && !mem_write) begin
                        rd_ticks <= (mem_addr == MMAP_ADDR_TICKS_CNT);
                        state <= WAIT_MMAP;
                        mmap_addr_to_read <= mem_addr;
                    end
                    else if (mem_addr == MEM_ADDR_PSPAD_BASE && !mem_write) begin
                        mem_ready <= 1'b1;
                        if (pad_present) begin
                            mem_rdata <= pad_buttons[7:0];
                        end
                        else begin
                            mem_rdata <= 8'h0;
                        end
                    end
                    else if (mem_addr == MEM_ADDR_PSPAD_BASE + 32'h1 && !mem_write) begin
                        mem_ready <= 1'b1;
                        if (pad_present) begin
                            mem_rdata <= pad_buttons[15:8];
                        end
                        else begin
                            mem_rdata <= 8'h0;
                        end
                    end
                    else if (mem_addr == MMAP_ADDR_VBLANK && !mem_write) begin
                        mem_ready <= 1'b1;
                        mem_rdata <= {7'h0, vga_vblank};
                    end
						  else if (mem_addr == MMAP_ADDR_TONE && mem_write) begin
							mem_ready <= 1'b1;
							m_tone <= mem_wdata;
						  end
						  else if (mem_addr == MMAP_ADDR_TONE + 32'h1 && mem_write) begin
							mem_ready <= 1'b1;
							tone <= {mem_wdata, m_tone};
						  end
                    else begin
                        if ((mem_addr > MEM_ADDR_M9K_END && !palette_access && !vram_access))
                        begin
                            if (mem_addr > MEM_ADDR_SDRAM_END) begin
                                mem_ready <= 1'b1;
                                mem_error <= 1'b1;
                            end
                            else begin
                                /** SDRAM **/
                                if (dram_initalized && !dram_busy) begin
                                    dram_full_addr <= dram_offset[25:1];
                                    dram_byte_sel <= mem_addr[0];
                                    dram_byte_en <= mem_addr[0] ? 2'b10 : 2'b01;
                                    dram_wdata <= {2{mem_wdata}};
                                    dram_wr_en <= mem_write;
                                    dram_req <= 1'b1;

                                    state <= ISSUE_DRAM;
                                end
                            end
                        end
                        else begin
                            /** M9K **/
                            if (vram_access) begin
                                vram_enable <= 1'b1;
                                vram_address <= mem_addr[16:0];

                                if (mem_write) begin
                                    vram_wr_en <= 1'b1;
                                    vram_px_in <= mem_wdata;
                                    mem_ready <= 1'b1;
                                end
                                else begin
                                    state <= WAIT_VRAM;
                                end
                            end
                            else if (palette_access) begin
                                palette_address <= mem_addr[8:1];
                                palette_byte_sel <= mem_addr[0];
                                palette_enable <= 1'b1;
                                if (mem_write) begin
                                    palette_color_in[7:0] <= mem_wdata;
                                    palette_wr_en <= 1'b1;
                                    mem_ready <= 1'b1;
                                end
                                else begin
                                    state <= WAIT_PALETTE;
                                end
                            end
                            else begin
                                ram_enable <= 1'b1;
                                ram_addr_to_read <= mem_addr;

                                if (mem_write) begin
									if (mem_addr <= MEM_ADDR_BOOTLOADER_END) begin
										mem_ready <= 1'b1;
										mem_error <= 1'b1;
									end
									else begin
										ram_wr_en <= 1'b1;
										ram_wdata <= mem_wdata;
										mem_ready <= 1'b1;
									end
                                end
                                else begin
                                    state <= WAIT_RAM;
                                end
                            end
                        end
                    end
                end
            end
            endcase
        end
    end

endmodule