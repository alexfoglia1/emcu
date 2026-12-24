create_clock -name clk -period 20.000 [get_ports {clk}]
create_generated_clock -name dram_clk -source [get_ports {clk}] -divide_by 1 -invert [get_ports {DRAM_CLK}]