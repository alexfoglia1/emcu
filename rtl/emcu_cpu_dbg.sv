module emcu_cpu_dbg(input wire  clk,
                    input wire  rst,
                    input logic fault,

                    /** Segnali che mi interessa monitorare **/
                    input logic [31:0]  program_counter,
                    input logic [7:0]   opcode,
                    input logic [31:0]  op1,
                    input logic [31:0]  op2,
                    input logic [31:0]  op3,
                    input logic         alu_busy,
                    input logic         mem_error,
                    input logic         mem_busy,
                    input logic [8:0]   err_reg,

                    /** Comandi ricevuti da UART debug da propagare **/
                    output logic halt_request,
                    output logic step_request,
                    output logic continue_request,
                    output logic reset_request,
                    output logic [31:0] breakpoint_value,
                         
                    /** Messaggi binari da propagare alla UART **/
                    input logic [31:0] rf_read_data_1,
                    input logic [31:0] rf_read_data_2,
                    input logic [8:0]  rf_read_addr_1,
                    input logic [8:0]  rf_read_addr_2,

                    input logic [31:0] stack_pointer,
                    input logic [31:0] frame_pointer,
                    input logic [31:0] return_address,
                    input logic breakpoint_hit,

                    /** Debug UART **/
                    input logic rxd,
                    output logic txd);

    localparam S_HEADER   = "CPU HARDWARE FAULT\r\n---------------------\r\n";
    localparam S_PC       = "PROGRAM COUNTER: ";
    localparam S_OPCODE   = "OPCODE: ";
    localparam S_OP1      = "OP1: ";
    localparam S_OP2      = "OP2: ";
    localparam S_OP3      = "OP3: ";
    localparam S_REG_ERR  = "REG ERROR: ";
    localparam S_ALU_BUSY = "ALU BUSY: ";
    localparam S_MEM_ERR  = "MEM ERROR: ";
    localparam S_MEM_BUSY = "MEM BUSY: ";

    localparam int HEADER_LEN = $bits(S_HEADER) / 8;
    localparam int LABEL_WIDTH = $bits(S_PC);
    localparam int N_FIELDS = 9;

    typedef enum logic [4:0] {
        IDLE,
        TX_HEADER,
        TX_LABEL,
        TX_VALUE,
        TX_CR,
        TX_LF,
        DONE,
        WAIT_BREAKPOINT,
        READ_BREAKPOINT,
        STORE_BREAKPOINT,
        ECHO_BREAKPOINT,
        ECHO_BREAKPOINT_HIT,
        DONE_BREAKPOINT,
        ECHO,
        DUMP_PC,
        DUMP_OPCODE,
        DUMP_OPERAND_1,
        DUMP_OPERAND_2,
        DUMP_OPERAND_3,
        DUMP_REG_ERR,
        DUMP_RF_READ_DATA_1,
        DUMP_RF_READ_DATA_2,
        DUMP_RF_READ_ADDR_1,
        DUMP_RF_READ_ADDR_2,
        DUMP_RETADDR,
        DUMP_SP,
        DUMP_FP
    } debug_state;

    debug_state state;

    logic write_uart;
    logic [7:0] tx_fifo_len;
    logic [7:0] tx_byte;
    logic [7:0] tx_bytes;
    logic [31:0] internal_err_reg;

    logic [3:0] field_index;
    logic breakpoint_pending;

    /** Faccio una foto allo stato della CPU **/
    logic [31:0] snapshot [0:N_FIELDS-1];

    /** Questi sono la label che voglio printare su UART **/
    logic [LABEL_WIDTH-1:0] field_label;
    logic [7:0] field_label_len;
    logic [31:0] field_value;
    logic [3:0] field_digits;

    logic uart_available;

    assign uart_available = (tx_fifo_len == 0) && !write_uart;
    assign field_value = snapshot[field_index];

    logic en_rx;

    logic [7:0] rx_byte;
    logic [7:0] rx_fifo_len;
    logic [7:0] last_rx_byte;
    logic [31:0] breakpoint_buffer;
	logic fault_dumped;

    emcu_uart uart(
        .clk(clk),
        .rst(rst),
        .rx(en_rx),
        .tx(write_uart),
        .rx_byte(rx_byte),
        .tx_byte(tx_byte),
        .uart_rx_fifo_len(rx_fifo_len),
        .uart_tx_fifo_len(tx_fifo_len),
        .rxd(rxd),
        .txd(txd)
    );

    /** Funzioncina per tradurre un nibble in ascii in un digit hex ascii nella forma %X **/
    function automatic logic [7:0] hex_to_ascii(input logic [3:0] nibble);
        if (nibble < 4'd10)
            return 8'h30 + {4'b0, nibble};
        else
            return 8'h37 + {4'b0, nibble};
    endfunction

    function automatic logic [3:0] ascii_to_hex(input logic [7:0] ascii_byte);
        if ((ascii_byte >= 8'h61) && (ascii_byte < 8'h67)) begin /** 'a' <= ascii_byte <= 'f' **/
            return ascii_byte - 8'h57;
        end
        else if ((ascii_byte >= 8'h41) && (ascii_byte < 8'h47)) begin /** 'A' <= ascii_byte <= 'F' **/
            return ascii_byte - 8'h37;
        end
        else begin
            return ascii_byte - 8'h30;
        end
    endfunction

    /** Assegnazione combinatoria di internal err reg per printare/dumpare sempre un intero unsigned a 32 bit **/
    assign internal_err_reg = {23'h0, err_reg};

    /** Assegnazione combinatoria di label, lunghezza e numero di cifre in base a field_index. In questo modo ho sempre disponibile la riga da printare **/
    always_comb begin
        field_label = '0;
        field_label_len = 8'd0;
        field_digits = 4'd8;

        case (field_index)
            4'd0: begin
                field_label = S_PC;
                field_label_len = $bits(S_PC) / 8;
                field_digits = 4'd8;
            end
            4'd1: begin
                field_label = S_OPCODE;
                field_label_len = $bits(S_OPCODE) / 8;
                field_digits = 4'd2;
            end
            4'd2: begin
                field_label = S_OP1;
                field_label_len = $bits(S_OP1) / 8;
                field_digits = 4'd8;
            end
            4'd3: begin
                field_label = S_OP2;
                field_label_len = $bits(S_OP2) / 8;
                field_digits = 4'd8;
            end
            4'd4: begin
                field_label = S_OP3;
                field_label_len = $bits(S_OP3) / 8;
                field_digits = 4'd8;
            end
            4'd5: begin
                field_label = S_REG_ERR;
                field_label_len = $bits(S_REG_ERR) / 8;
                field_digits = 4'd4;
            end
            4'd6: begin
                field_label = S_ALU_BUSY;
                field_label_len = $bits(S_ALU_BUSY) / 8;
                field_digits = 4'd1;
            end
            4'd7: begin
                field_label = S_MEM_ERR;
                field_label_len = $bits(S_MEM_ERR) / 8;
                field_digits = 4'd1;
            end
            4'd8: begin
                field_label = S_MEM_BUSY;
                field_label_len = $bits(S_MEM_BUSY) / 8;
                field_digits = 4'd1;
            end
            default: begin
                field_label = '0;
                field_label_len = 8'd0;
                field_digits = 4'd1;
            end
        endcase
    end

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            write_uart <= 1'b0;
            tx_byte <= 8'h0;
            tx_bytes <= 8'h0;
            field_index <= 4'h0;
            en_rx <= 1'b0;
            halt_request <= 1'b0;
            step_request <= 1'b0;
            continue_request <= 1'b0;
            last_rx_byte <= 8'h0;
			fault_dumped <= 1'b0;
            reset_request <= 1'b0;
            breakpoint_value <= 32'hffffffff;
            breakpoint_pending <= 1'b0;

            for (int i = 0; i < N_FIELDS; i++)
                snapshot[i] <= 32'h0;

            state <= IDLE;
        end
        else begin
            write_uart <= 1'b0;
            en_rx <= 1'b0;
            halt_request <= 1'b0;
            step_request <= 1'b0;
            continue_request <= 1'b0;
            reset_request <= 1'b0;
            if (breakpoint_hit)
                breakpoint_pending <= 1'b1;
                
            if (!fault)
                fault_dumped <= 1'b0;
            
            case (state)
                    ECHO_BREAKPOINT_HIT: begin
                        if (uart_available) begin
                            write_uart <= 1'b1;
                            tx_byte <= 8'h62;
                            state <= ECHO_BREAKPOINT;
                        end
                    end
                    IDLE: begin
                        if (breakpoint_pending) begin
                            breakpoint_pending <= 1'b0;
                            tx_bytes <= 8'h0;
                            state <= ECHO_BREAKPOINT_HIT;
                        end
                        else if (fault && !fault_dumped) begin
                            /** Qui faccio la fotografia allo stato, in questo modo anche se dovessero essere deasseriti dei segnali (E NON DOVREBBE SUCCEDERE) comunque mando quelli che erano veri appena il fault è stato asserito **/
                            snapshot[0] <= program_counter;
                            snapshot[1] <= {24'h0, opcode};
                            snapshot[2] <= op1;
                            snapshot[3] <= op2;
                            snapshot[4] <= op3;
                            snapshot[5] <= internal_err_reg;
                            snapshot[6] <= {31'h0, alu_busy};
                            snapshot[7] <= {31'h0, mem_error};
                            snapshot[8] <= {31'h0, mem_busy};

                            tx_bytes <= 8'h0;
                            field_index <= 4'h0;
                            fault_dumped <= 1'b1;

                            state <= TX_HEADER;
                        end
                        else begin
                            /** Try to receive a command **/
                            if (rx_fifo_len > 0) begin
                                last_rx_byte <= 8'h0;
                                en_rx <= 1'b1;
                        end
                        else begin
                            if (rx_byte != last_rx_byte) begin
                                last_rx_byte <= rx_byte;
                                
                                case (rx_byte) 
                                8'h68 : begin /** 'h' **/
                                    halt_request <= 1'b1;
                                    state <= ECHO;
                                end
                                8'h73: begin /** 's' **/
                                    step_request <= 1'b1;
                                    state <= ECHO;
                                end
                                8'h62: begin /** 'b' **/
                                    tx_bytes <= 8'h0;
                                    breakpoint_buffer <= 32'h0;
                                    breakpoint_value <= 32'hffffffff;
                                    state <= WAIT_BREAKPOINT;
                                end
                                8'h63: begin /** 'c' **/
                                    continue_request <= 1'b1;
                                    state <= ECHO;
                                end
                                8'h70: begin /** 'p' **/ 
                                    state <= DUMP_PC;
                                    tx_bytes <= 8'h0;
                                end
                                8'h72: begin /** 'r' **/
                                state <= ECHO;
                                    reset_request <= 1'b1;
                                end
                                default: state <= IDLE; // Inutile ma mettiamo il default daei
                                endcase
                            end
                        end
                    end
                end
                WAIT_BREAKPOINT: begin
                    if (rx_fifo_len != 0) begin
                        en_rx <= 1'b1;
                        state <= READ_BREAKPOINT;
                        end
                end
                READ_BREAKPOINT: begin
                    state <= STORE_BREAKPOINT;
                end
                STORE_BREAKPOINT: begin
                    breakpoint_buffer <= {breakpoint_buffer[27:0], ascii_to_hex(rx_byte)};

                    if (tx_bytes == 8'h7) begin
                        tx_bytes <= 8'h0;
                        state <= DONE_BREAKPOINT;
                    end
                    else begin
                        tx_bytes <= tx_bytes + 8'h1;
                        state <= WAIT_BREAKPOINT;
                    end
                end
                DONE_BREAKPOINT: begin
                    breakpoint_value <= breakpoint_buffer;
                    last_rx_byte <= rx_byte;
                    state <= ECHO_BREAKPOINT;
                end
                ECHO_BREAKPOINT: begin
                    if (uart_available) begin                    
                        write_uart <= 1'b1;
                        
                        tx_byte <= hex_to_ascii(breakpoint_value[31 - tx_bytes * 4 -: 4]);
                        if (tx_bytes == 8'h7) begin
                            tx_bytes <= 8'h0;
                            state <= IDLE;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end                    
                    end                    
                end
                DUMP_PC: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        tx_byte <= program_counter[$bits(program_counter) - 1 - tx_bytes * 8 -: 8];
                         
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_OPCODE;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end
                    end
                end
                DUMP_OPCODE: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        tx_byte <= opcode;
                        state <= DUMP_OPERAND_1;
                    end
                end
                DUMP_OPERAND_1: begin
                    if (uart_available) begin                    
                        write_uart <= 1'b1;
                        
                        tx_byte <= op1[$bits(op1) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_OPERAND_2;
                        end
                            else begin
                                tx_bytes <= tx_bytes + 8'd1;
                            end                    
                    end
                end
                DUMP_OPERAND_2: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                            
                        tx_byte <= op2[$bits(op2) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_OPERAND_3;
                        end
                            else begin
                                tx_bytes <= tx_bytes + 8'd1;
                            end                    
                    end
                end    
                DUMP_OPERAND_3: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        
                        tx_byte <= op3[$bits(op3) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_REG_ERR;
                        end
                            else begin
                                tx_bytes <= tx_bytes + 8'd1;
                            end                    
                    end
                end
                DUMP_REG_ERR : begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        
                        tx_byte <= internal_err_reg[$bits(internal_err_reg) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_RF_READ_DATA_1;
                        end
                        else begin
                        tx_bytes <= tx_bytes + 8'd1;
                        end                    
                    end                    
                end
                DUMP_RF_READ_DATA_1: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        
                        tx_byte <= rf_read_data_1[$bits(rf_read_data_1) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_RF_READ_DATA_2;
                        end
                            else begin
                                tx_bytes <= tx_bytes + 8'd1;
                            end                    
                    end
                end
                DUMP_RF_READ_DATA_2: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                            
                        tx_byte <= rf_read_data_2[$bits(rf_read_data_2) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_RF_READ_ADDR_1;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end   
                    end
                end
                DUMP_RF_READ_ADDR_1: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;

                        if (tx_bytes == 8'h0) begin
                            tx_byte <= {7'h0, rf_read_addr_1[8]};
                            tx_bytes <= 8'h1;
                        end
                        else begin
                            tx_byte <= rf_read_addr_1[7:0];
                            tx_bytes <= 8'h0;
                            state <= DUMP_RF_READ_ADDR_2;
                        end
                    end
                end
                DUMP_RF_READ_ADDR_2: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;

                        if (tx_bytes == 8'h0) begin
                            tx_byte <= {7'h0, rf_read_addr_2[8]};
                            tx_bytes <= 8'h1;
                        end
                        else begin
                            tx_byte <= rf_read_addr_2[7:0];
                            tx_bytes <= 8'h0;
                            state <= DUMP_RETADDR;
                        end
                    end
                end
                DUMP_RETADDR: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                            
                        tx_byte <= return_address[$bits(return_address) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_SP;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end                    
                    end
                end
                DUMP_SP: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                            
                        tx_byte <= stack_pointer[$bits(stack_pointer) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= DUMP_FP;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end                    
                    end
                end
                DUMP_FP: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                            
                        tx_byte <= frame_pointer[$bits(frame_pointer) - 1 - tx_bytes * 8 -: 8];
                        if (tx_bytes == 8'h3) begin
                            tx_bytes <= 8'h0;
                            state <= IDLE;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end                    
                    end
                end                                                                                                 
                TX_HEADER: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;

                        tx_byte <= S_HEADER[$bits(S_HEADER) - 1- tx_bytes * 8 -: 8];

                        if (tx_bytes == HEADER_LEN - 1) begin
                            tx_bytes <= 8'h0;
                            state <= TX_LABEL;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end
                    end
                end
                TX_LABEL: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;

                        tx_byte <= field_label[field_label_len * 8 - 1- tx_bytes * 8 -: 8];

                        if (tx_bytes == field_label_len - 1) begin
                            tx_bytes <= 8'h0;
                            state <= TX_VALUE;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end
                    end
                end
                TX_VALUE: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;

                        tx_byte <= hex_to_ascii(field_value[field_digits * 4 - 1- tx_bytes * 4 -: 4]);

                        if (tx_bytes == field_digits - 1) begin
                            tx_bytes <= 8'h0;
                            state <= TX_CR;
                        end
                        else begin
                            tx_bytes <= tx_bytes + 8'd1;
                        end
                    end
                end
                TX_CR: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        tx_byte <= 8'h0D;
                        state <= TX_LF;
                    end
                end
                TX_LF: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        tx_byte <= 8'h0A;

                        if (field_index == N_FIELDS - 1) begin
                            state <= DONE;
                        end
                        else begin
                            field_index <= field_index + 4'd1;
                            tx_bytes <= 8'h0;
                            state <= TX_LABEL;
                        end
                    end
                end
                ECHO: begin
                    if (uart_available) begin
                        write_uart <= 1'b1;
                        tx_byte <= rx_byte;
                        state <= IDLE;
                    end
                end
                    DONE: begin
                    state <= IDLE;
                end
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule