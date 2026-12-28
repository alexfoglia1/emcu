module emcu_soc(
    //input logic cpu_clk,
    //input logic cpu_rst,
    //input logic mem_clk,
    //input logic mem_rst, TODO clock domain crossing
    input wire clk,
    input wire rst,

    // SDRAM
    inout  wire  [15:0] DRAM_DQ,
    output logic [12:0] DRAM_ADDR,
    output logic [1:0]  DRAM_BA,

    output logic DRAM_CLK,
    output logic DRAM_CKE,
    output logic DRAM_LDQM,
    output logic DRAM_UDQM,
    output logic DRAM_WE_N,
    output logic DRAM_CAS_N,
    output logic DRAM_RAS_N,
    output logic DRAM_CS_N,

    output logic rst_debug,
    output logic uart_txd,
    input  logic uart_rxd,
    output logic debug_txd,
    input logic debug_rxd,
    output logic [7:0] to_display[4],

    output logic [3:0] vga_r,
    output logic [3:0] vga_g,
    output logic [3:0] vga_b,
    output logic vga_hsync,
    output logic vga_vsync,
	 
	 input  wire psx_data,
	 input  wire psx_ack,

	 output logic psx_cmd,
	 output logic psx_att,
	 output logic psx_sclk,
	 
	 output logic aux
);
    logic [11:0] vga_rgb;
    logic [16:0] vga_vram_address;

    logic mem_req;
    logic mem_write;
    logic [31:0] mem_addr;
    logic [7:0] mem_wdata;
    logic [7:0] mem_rdata;
    logic mem_ready;
    logic mem_error;

    logic rst_to_cpu;
    logic rst_to_mem;
    logic ticks_rd_en;
    logic [31:0] ticks;
    logic [15:0] pad_buttons;
    logic pad_present;
    logic vga_vblank;
    logic cpu_rst;
	 
	logic [15:0] audio_freq;

    assign rst_debug = rst;

    emcu_cpu cpu(.clk(clk),
                 .rst(rst_to_cpu),
                 .mem_req(mem_req),
                 .mem_write(mem_write),
                 .mem_addr(mem_addr),
                 .mem_wdata(mem_wdata),
                 .mem_rdata(mem_rdata),
                 .mem_ready(mem_ready),
                 .mem_error(mem_error),
                 .to_display(to_display),
                 .debug_txd(debug_txd),
                 .debug_rxd(debug_rxd),
                 .cpu_rst_out(cpu_rst));

    emcu_ticks_counter ticks_counter(.clk(clk), .rst(rst_to_mem), .rd_en(ticks_rd_en), .microseconds(ticks));

    emcu_psx_pad_controller psx_pad(.clk(clk), .rst(rst_to_mem), .psx_data(psx_data), .psx_ack(psx_ack), .rd_data(pad_buttons), .connected(pad_present), .psx_att(psx_att), .psx_cmd(psx_cmd), .psx_sclk(psx_sclk));

    emcu_mem_ctrl_ext mem_ctrl(.mem_clk(clk),
                               .mem_rst(rst_to_mem),
                               .cpu_rst(cpu_rst),
                               .mem_req(mem_req),
                               .mem_write(mem_write),
                               .mem_addr(mem_addr),
                               .mem_wdata(mem_wdata),
                               .ticks_count(ticks),
                               .rd_ticks(ticks_rd_en),
                               .mem_rdata(mem_rdata),
                               .mem_ready(mem_ready),
                               .mem_error(mem_error),
                               .uart_txd(uart_txd),
                               .uart_rxd(uart_rxd),
                               .vga_palette_color_out(vga_rgb),
                               .vga_vram_address(vga_vram_address),
                               .vga_vblank(vga_vblank),
                               .pad_present(pad_present),
                               .pad_buttons(pad_buttons),
							   .tone(audio_freq),
                               .dram_dq(DRAM_DQ),
                               .dram_addr(DRAM_ADDR),
                               .dram_ba(DRAM_BA),
                               .dram_clk(DRAM_CLK),
                               .dram_cke(DRAM_CKE),
                               .dram_ldqm(DRAM_LDQM),
                               .dram_udqm(DRAM_UDQM),
                               .dram_we_n(DRAM_WE_N),
                               .dram_cas_n(DRAM_CAS_N),
                               .dram_ras_n(DRAM_RAS_N),
                               .dram_ncs(DRAM_CS_N));

    emcu_vga_ctrl vga_ctrl(.clk(clk), .rst(rst_to_mem), .rgb(vga_rgb), .vram_addr(vga_vram_address), .vga_hsync(vga_hsync), .vga_vsync(vga_vsync), .pin_r(vga_r), .pin_g(vga_g), .pin_b(vga_b), .vblank(vga_vblank));

	emcu_audio audio_ctrl(.clk(clk), .rst(rst_to_mem), .freq(audio_freq), .aux(aux));
	 
    always_ff @(posedge clk) begin
        rst_to_cpu <= rst;
        rst_to_mem <= rst;
    end

endmodule