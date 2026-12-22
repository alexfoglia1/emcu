module emcu_audio(input wire clk,
                  input wire rst,
                  
                  input logic[15:0] freq, 
                  output logic aux);

logic [29:0] phase;

always_ff @(posedge clk or posedge rst)
    if (rst)
        phase <= 30'h0;
    else if (freq == 16'h0)
        phase <= 30'h0;
    else
        phase <= phase + freq;

assign aux = phase[29];

endmodule