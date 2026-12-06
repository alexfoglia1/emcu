module emcu_soc(
    input logic cpu_clk,
    input logic cpu_rst,
    input logic mem_clk,
    input logic mem_rst
);

    logic mem_req;
    logic mem_write;
    logic [31:0] mem_addr;
    logic [7:0] mem_wdata;
    logic [7:0] mem_rdata;
    logic mem_ready;
    logic mem_error;

    emcu_cpu cpu(.clk(cpu_clk),
                 .rst(cpu_rst),
                 .mem_req(mem_req),
                 .mem_write(mem_write),
                 .mem_addr(mem_addr),
                 .mem_wdata(mem_wdata),
                 .mem_rdata(mem_rdata),
                 .mem_ready(mem_ready),
                 .mem_error(mem_error)
    );

    emcu_mem_ctrl_ext mem_ctrl(.mem_clk(mem_clk),
                               .mem_rst(mem_rst),
                               .mem_req(mem_req),
                               .mem_write(mem_write),
                               .mem_addr(mem_addr),
                               .mem_wdata(mem_wdata),
                               .mem_rdata(mem_rdata),
                               .mem_ready(mem_ready),
                               .mem_error(mem_error));

    // Istanza emcu_mem_ctrl_ext

endmodule