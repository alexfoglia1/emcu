module emcu_uart_fifo(input wire clk,
                      input wire rst,
                      input logic wr_en,
                      input logic[7:0] wr_data,
                      input logic rd_en, 
                 
                      output logic[7:0] rd_data,
                      output logic fifo_full,
                      output logic fifo_empty);

logic [7:0] m_fifo[0:255];

logic [7:0] fifo_wr_index;
logic [7:0] fifo_rd_index;
logic [8:0] fifo_count;

logic[1:0] cmd_status;

assign cmd_status = {wr_en, rd_en};

always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
        fifo_wr_index <= 32'h0;
        fifo_rd_index <= 32'h0;
        fifo_count <= 9'h0;

        rd_data <= 32'h0;
        fifo_full <= 1'b0;
        fifo_empty <= 1'b0;
    end
    else begin
        fifo_full <= 1'b0;
        fifo_empty <= 1'b0;
        case (cmd_status)
        2'b01, 2'b11 : begin /** wr = 0, rd = 1  E wr = 1, rd = 1 (read ha la precedenza) **/
            if (fifo_count == 9'h0) begin
                fifo_empty <= 1'b1;
            end
            else begin
                rd_data <= m_fifo[fifo_rd_index];
                fifo_rd_index <= fifo_rd_index + 8'h1;
                fifo_count <= fifo_count - 9'h1;
            end
        end
        2'b10 : begin /** wr = 1, rd = 0 **/
            if (fifo_count == 32'h100) begin
                fifo_full <= 1'b1;
            end
            else begin
                m_fifo[fifo_wr_index] <= wr_data;
                fifo_wr_index <= fifo_wr_index + 8'h1;
                fifo_count <= fifo_count + 9'h1;
            end
        end
        /** wr = 0, rd = 0 non faccio niente **/
        endcase
    end
end
endmodule