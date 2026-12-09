module emcu_soc(
    //input logic cpu_clk,
    //input logic cpu_rst,
    //input logic mem_clk,
    //input logic mem_rst, TODO clock domain crossing
    input wire clk,
    input wire rst,

    output logic rst_debug,
    output logic uart_txd,
    input  logic uart_rxd,
    output logic debug_txd,
    input logic debug_rxd,
    output logic [7:0] to_display[4]
);

    logic mem_req;
    logic mem_write;
    logic [31:0] mem_addr;
    logic [7:0] mem_wdata;
    logic [7:0] mem_rdata;
    logic mem_ready;
    logic mem_error;

    logic rst_to_cpu;
    logic rst_to_mem;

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
                 .debug_rxd(debug_rxd));

    emcu_mem_ctrl_ext mem_ctrl(.mem_clk(clk),
                               .mem_rst(rst_to_mem),
                               .mem_req(mem_req),
                               .mem_write(mem_write),
                               .mem_addr(mem_addr),
                               .mem_wdata(mem_wdata),
                               .mem_rdata(mem_rdata),
                               .mem_ready(mem_ready),
                               .mem_error(mem_error),
                               .uart_txd(uart_txd),
                               .uart_rxd(uart_rxd));

    always_ff @(posedge clk) begin
        rst_to_cpu <= rst;
        rst_to_mem <= rst;
    end

endmodule