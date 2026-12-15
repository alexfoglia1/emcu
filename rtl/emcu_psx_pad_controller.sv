module emcu_psx_pad_controller(input  wire clk,
                               input  wire rst,
                               output logic [15:0] rd_data,
                               output logic connected,
                               output logic psx_att,
                               output logic psx_sclk,
                               output logic psx_cmd,
                               input  wire psx_data,
                               input  wire psx_ack);

    typedef enum logic[2:0]
    {
        IDLE,
        SELECT,
        TRANSFER,
        WAIT_ACK,
        COMPLETE,
        ERROR
    } state_t;

    state_t state;
    logic [6:0] prescaler;
    logic [18:0] clk_counter;
    logic [7:0] tx_data;
    logic [2:0] byte_index;
    logic [2:0] bit_index;
    logic [7:0] rx_data;
    logic [7:0] buttons_low;
    logic ack_meta, ack_sync;
    logic data_meta, data_sync;	 

    always_comb begin
        case (byte_index)
            0: tx_data = 8'h01;
            1: tx_data = 8'h42;
            default: tx_data = 8'h00;
        endcase
    end

    always_ff @ (posedge clk or posedge rst)
        if (rst) begin
            rd_data   <= 16'h0000;
            connected <= 1'b0;
            psx_att   <= 1'b1;
            psx_sclk  <= 1'b1;
            psx_cmd   <= 1'b1;
            prescaler <= 7'h0;
            clk_counter <= 19'h0;
            byte_index <= 3'h0;
            bit_index <= 3'h0;
            rx_data <= 8'h0;
            buttons_low <= 8'h0;
				ack_meta  <= 1'b1;
            ack_sync  <= 1'b1;
            data_meta <= 1'b1;
            data_sync <= 1'b1;
            state <= IDLE;
        end
        else begin
            ack_meta  <= psx_ack;
            ack_sync  <= ack_meta;
            data_meta <= psx_data;
            data_sync <= data_meta;
				
            case (state)
            IDLE: begin
            clk_counter <= clk_counter + 19'h1;

            if (clk_counter == 19'd499999) begin
                psx_att <= 1'b0;   
                state <= SELECT; 
                clk_counter <= 19'h0;
            end
            end
            SELECT: begin
                clk_counter <= clk_counter + 19'h1;
                if (clk_counter == 19'd2499) begin
                    clk_counter <= 19'h0;
                    prescaler <= 7'd0;
                    byte_index <= 3'h0;
                    bit_index <= 3'h0;
                    state <= TRANSFER;
                end
            end
            TRANSFER: begin
            if (prescaler == 7'd99) begin
                prescaler <= 7'd0;
                psx_sclk <= ~psx_sclk;

                if (psx_sclk) begin
                    psx_cmd <= tx_data[bit_index];
                end
                else begin
                    rx_data[bit_index] <= data_sync;

                    if (bit_index == 3'd7) begin
                        bit_index <= 3'd0;
                        clk_counter <= 19'd0;

                        if (byte_index == 3'd4)
                            state <= COMPLETE;
                        else
                            state <= WAIT_ACK;
                    end
                    else begin
                        bit_index <= bit_index + 3'd1;
                    end
                end
            end
            else begin
                    prescaler <= prescaler + 7'd1;
            end
            end
            WAIT_ACK: begin
                clk_counter <= clk_counter + 19'd1;
                if (!ack_sync) begin
                    if (byte_index == 3'd3)
                        buttons_low <= rx_data;

                    byte_index <= byte_index + 3'd1;
                    prescaler <= 7'd0;
                    clk_counter <= 19'd0;
                    state <= TRANSFER;
                end
                else if (clk_counter == 19'd4999) begin
                    state <= ERROR;
                end
            end
            COMPLETE: begin
                rd_data <= ~{rx_data, buttons_low};
                connected <= 1'b1;
                psx_att <= 1'b1;
                psx_cmd <= 1'b1;
                psx_sclk <= 1'b1;
                clk_counter <= 19'd0;
                state <= IDLE;
            end
            ERROR: begin
                rd_data <= 16'h0000;
                connected <= 1'b0;
                psx_att <= 1'b1;
                psx_cmd <= 1'b1;
                psx_sclk <= 1'b1;
                clk_counter <= 19'd0;
                state <= IDLE;
            end
            default: begin
                state <= ERROR;
            end
            endcase            
        end

endmodule