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
assign fifo_empty = (fifo_count == 9'h0);

always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
        fifo_wr_index <= 8'h0;
        fifo_rd_index <= 8'h0;
        fifo_count <= 9'h0;

        rd_data <= 8'h0;
        fifo_full <= 1'b0;
    end
    else begin
        fifo_full <= 1'b0;
        case (cmd_status)
        2'b01, 2'b11 : begin /** wr = 0, rd = 1  E wr = 1, rd = 1 (read ha la precedenza) **/
            if (!fifo_empty) begin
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

module emcu_uart(input wire clk,
                 input wire rst,
                 input wire tx,

                 input logic[7:0] tx_byte,

                 output logic txd);

	typedef enum logic [1:0] {
    IDLE, 		//2'b00
    FIFO_WAIT,	//2'b01
	TRANSMIT,	//2'b10
    COMPLETE 	//2'b11
	} state_t;

    state_t uart_state;
    logic rd_en;
    logic fifo_full;
    logic fifo_empty;
    logic [7:0] byte_to_transmit;
    logic [8:0] clk_count;
    logic [3:0] cycle_count;

    emcu_uart_fifo fifo(.clk(clk), .rst(rst),
                        .wr_en(tx), .wr_data(tx_byte),
                        .rd_en(rd_en), .rd_data(byte_to_transmit),
                        .fifo_full(fifo_full), .fifo_empty(fifo_empty));

    always_ff @( posedge clk or posedge rst ) begin
        if (rst) begin
            txd <= 1'b1; // Pull down
            rd_en <= 1'b0;
            clk_count <= 9'h0;
            cycle_count <= 4'h0;
            uart_state <= IDLE;
        end
        else begin
            case (uart_state)
            IDLE : begin
                if (!fifo_empty) begin
                    rd_en <= 1'b1;
                    uart_state <= FIFO_WAIT;
                end
            end
            FIFO_WAIT : begin
                /** In questo stato devo de-asserire rd_en, ho il dato in byte_to_transmit, e non voglio sovrascriverlo a ogni fronte **/
                rd_en <= 1'b0;
                clk_count <= 9'h0;
                cycle_count <= 4'h0;
                uart_state <= TRANSMIT;
            end
            TRANSMIT : begin
                /** Qua sto assumendo intanto txonly, poi clock 50 MHz e baud rate 115200 fisso (434 cicli per bit) e 8N1 **/
                case (cycle_count)
                    0  : txd <= 1'b1; // IDLE
                    1  : txd <= 1'b0; // START
                    2  : txd <= (byte_to_transmit & 8'b00000001) > 0 ? 1'b1 : 1'b0;
                    3  : txd <= (byte_to_transmit & 8'b00000010) > 0 ? 1'b1 : 1'b0;
                    4  : txd <= (byte_to_transmit & 8'b00000100) > 0 ? 1'b1 : 1'b0;
                    5  : txd <= (byte_to_transmit & 8'b00001000) > 0 ? 1'b1 : 1'b0;
                    6  : txd <= (byte_to_transmit & 8'b00010000) > 0 ? 1'b1 : 1'b0;
                    7  : txd <= (byte_to_transmit & 8'b00100000) > 0 ? 1'b1 : 1'b0;
                    8  : txd <= (byte_to_transmit & 8'b01000000) > 0 ? 1'b1 : 1'b0;
                    9  : txd <= (byte_to_transmit & 8'b10000000) > 0 ? 1'b1 : 1'b0;
                    10 : txd <= 1'b1; // STOP
                    default : uart_state <= COMPLETE;
                endcase
                
                if (clk_count + 9'h1 == 9'h1b2) begin
                    clk_count <= 9'h0;
                    cycle_count <= cycle_count + 4'h1;
                end
                else begin
                    clk_count <= clk_count + 9'h1;
                end
            end
            COMPLETE : begin
                uart_state <= IDLE;
            end
            endcase
        end
    end
endmodule