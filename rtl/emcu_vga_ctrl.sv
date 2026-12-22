module emcu_vga_ctrl(input wire clk,
                     input wire rst,
                     input logic [11:0] rgb,
                     
                     output logic [16:0] vram_addr,
                     output logic vga_hsync,
                     output logic vga_vsync,
                     output logic [3:0] pin_r,
                     output logic [3:0] pin_g,
                     output logic [3:0] pin_b,
                     output logic vblank);

logic [9:0] h_index;
logic [9:0] v_index;
logic pixel_enable;
logic visible;
logic visible_d1;
logic visible_d2;
logic hsync;
logic hsync_d1;
logic hsync_d2;
logic vsync;
logic vsync_d1;
logic vsync_d2;

assign vram_addr = visible ? (v_index >> 1) * 320 + (h_index >> 1): 17'd0;
assign hsync   = !(h_index >= 656 && h_index < 752); // Active low
assign vsync   = !(v_index >= 490 && v_index < 492); // Active low
assign visible = (h_index < 640 && v_index < 480);
assign vga_hsync = hsync_d2;
assign vga_vsync = vsync_d2;
assign vblank = (v_index >= 480);

assign pin_r = visible_d2 ? rgb[11:8] : 4'h0;
assign pin_g = visible_d2 ? rgb[7:4]  : 4'h0;
assign pin_b = visible_d2 ? rgb[3:0]  : 4'h0;

always_ff @ (posedge clk or posedge rst) begin
    if (rst) begin
        h_index <= 10'h0;
        v_index <= 10'h0;
        pixel_enable <= 1'b0;

        visible_d1 <= 1'b0;
        visible_d2 <= 1'b0;

        hsync_d1 <= 1'b1;
        hsync_d2 <= 1'b1;

        vsync_d1 <= 1'b1;
        vsync_d2 <= 1'b1;
    end
    else begin
        visible_d1 <= visible;
        visible_d2 <= visible_d1;

        hsync_d1 <= hsync;
        hsync_d2 <= hsync_d1;

        vsync_d1 <= vsync;
        vsync_d2 <= vsync_d1;
        /** Assumo clock a 50 MHz, avanzo ogni 2 cicli, frequenza reale 25 MHz **/
        pixel_enable <= ~pixel_enable;

        if (pixel_enable) begin
            h_index <= h_index + 10'h1;
            
            /** Queste costanti dipendono da vga mode 60 Hz, clock 25 MHz **/
            if (h_index == 10'd799) begin
                h_index <= 10'h0;
                v_index <= v_index + 10'h1;

                if (v_index == 10'd524) begin
                    v_index <= 10'h0;
                end
            end
        end
    end
end

endmodule