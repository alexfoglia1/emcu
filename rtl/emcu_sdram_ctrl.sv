module emcu_sdram_ctrl(input wire clk,
                       input wire rst,

                       inout  wire [15:0] dram_dq,
                       output logic [12:0] dram_addr,
                       output logic [1:0]  dram_ba,

                       output logic dram_clk,
                       output logic dram_cke,
                       output logic dram_ldqm,
                       output logic dram_udqm,
                       output logic dram_we_n,
                       output logic dram_cas_n,
                       output logic dram_ras_n,
                       output logic dram_ncs,

                       input  logic        req,
                       input  logic        write_enable,
                       input  logic [24:0] addr,
                       input  logic [15:0] wdata,
                       input  logic [1:0]  byte_enable,

                       output logic [15:0] rdata,
                       output logic        busy,
                       output logic        done,
                       output logic        init_done
);

localparam POWERUP_WAIT_CYCLES_50MHz       = 10000;
localparam PRECHARGE_ALL_WAIT_CYCLES_50MHz = 1;
localparam LOAD_MODE_REG_WAIT_CYCLES_50MHz = 2;
localparam REFRESH_INTERVAL_CYCLES_50MHz   = 375;
localparam ACTIVATE_WAIT_CYCLES_50MHz      = 1;
localparam WRITE_WAIT_CYCLES_50MHz         = 5;
localparam CAS_LATENCY                     = 3'b010;
localparam READ_WAIT_CYCLES_50MHz          = 3 + CAS_LATENCY;

typedef enum logic[3:0]
{  
    POWERUP_WAIT,
    PRECHARGE_ALL,
    AUTO_REFRESH,
    LOAD_MODE_REG,
    IDLE,
    PERIODIC_REFRESH,
    ACTIVATE,
    WRITE_MEM,
    READ_MEM
} sdram_state_t;

sdram_state_t state;
sdram_state_t post_activate_state;
logic [13:0] cycle_count;
logic [8:0]  refresh_count;
logic [15:0] dram_dq_out;
logic [15:0] dram_dq_in;
logic        dram_dq_oe;

assign dram_dq    = dram_dq_oe ? dram_dq_out : 16'hZZZZ; // Lascio DQ in high-impedence : me lo pilota lui, ho il dato in dram_dq_in
assign dram_dq_in = dram_dq;
assign dram_clk = ~clk;
assign busy = (state != IDLE) ||
              (refresh_count == REFRESH_INTERVAL_CYCLES_50MHz);
typedef enum logic [3:0]
{
    DESELECT  = 4'b1111,
    NOP       = 4'b0111,
    ACTIVE    = 4'b0011,
    READ      = 4'b0101,
    WRITE     = 4'b0100,
    PRECHARGE = 4'b0010,
    AUTO_REF  = 4'b0001,
    LD_MD_REG = 4'b0000,
    BRST_TERM = 4'b0110
} dram_command_t;

dram_command_t command;

assign {dram_ncs, dram_ras_n, dram_cas_n, dram_we_n} = command;

always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
        dram_cke <= 1'b0;
        dram_ldqm <= 1'b1;
        dram_udqm <= 1'b1;
        dram_dq_oe <= 1'b0;
        dram_ba <= 2'b00;
        dram_addr <= 13'h000;
        command <= NOP;

        rdata <= 16'h0;
        done <= 1'b0;
        init_done <= 1'b0;

        cycle_count <= 14'h0;
        refresh_count <= 9'h0;
        state <= POWERUP_WAIT;
        post_activate_state <= WRITE_MEM;
    end
    else begin
        done <= 1'b0;
        command <= NOP;
        if (refresh_count < REFRESH_INTERVAL_CYCLES_50MHz)
            refresh_count <= refresh_count + 9'h1;

        case (state)
        POWERUP_WAIT: begin
            cycle_count <= cycle_count + 14'h1;

            dram_cke <= 1'b1;
            dram_ldqm <= 1'b1;
            dram_udqm <= 1'b1;
            dram_dq_oe <= 1'b0;

            if (cycle_count + 14'h1 == POWERUP_WAIT_CYCLES_50MHz) begin
                state <= PRECHARGE_ALL;
                cycle_count <= 14'h0;
            end
        end
        PRECHARGE_ALL: begin
            cycle_count <= cycle_count + 14'h1;

            if (cycle_count == 14'h0)
                command <= PRECHARGE;
            else 
                command <= NOP;

            dram_addr <= 13'h400;
            dram_ba <= 2'b00;

            /** A 50 MHz faccio tutto in un ciclo di clock, ma mantengo per future estensioni a clock diversi da 50 MHz **/
            if (cycle_count + 14'h1 == PRECHARGE_ALL_WAIT_CYCLES_50MHz) begin
                cycle_count <= 14'h0;
                state <= AUTO_REFRESH;
            end
        end
        AUTO_REFRESH: begin
            cycle_count <= cycle_count + 14'h1;

            case (cycle_count)
            14'h00 : command <= AUTO_REF;
            14'h01 : command <= NOP;
            14'h02 : command <= NOP;
            14'h03 : command <= AUTO_REF;
            14'h04 : command <= NOP;
            14'h05 : command <= NOP;
            14'h06 : command <= AUTO_REF;
            14'h07 : command <= NOP;
            14'h08 : command <= NOP;
            14'h09 : command <= AUTO_REF;
            14'h0a : command <= NOP;
            14'h0b : command <= NOP;
            14'h0c : command <= AUTO_REF;
            14'h0d : command <= NOP;
            14'h0e : command <= NOP;
            14'h0f : command <= AUTO_REF;
            14'h10 : command <= NOP;
            14'h11 : command <= NOP;
            14'h12 : command <= AUTO_REF;
            14'h13 : command <= NOP;
            14'h14 : command <= NOP;
            14'h15 : command <= AUTO_REF;
            14'h16 : command <= NOP;
            14'h17 : command <= NOP;
            14'h18 : command <= AUTO_REF;
            14'h19 : command <= NOP;
            14'h1a : command <= NOP;
            14'h1b : command <= AUTO_REF;   
            14'h1c : command <= NOP;
            14'h1d : command <= NOP;             
            endcase

            dram_addr <= 13'h000;
            dram_ba <= 2'b00;

            if (cycle_count == 14'h1d) begin
                cycle_count <= 14'h0;
                state <= LOAD_MODE_REG;
            end
        end
        LOAD_MODE_REG: begin
            cycle_count <= cycle_count + 14'h1;
            dram_addr <= {
                3'b000, // A12:A10 Reserved
                1'b0,   // A9      Write Burst Mode
                2'b00,  // A8:A7   Operating Mode
                CAS_LATENCY, // A6:A4   CAS Latency
                1'b0,   // A3      Burst Type
                3'b000  // A2:A0   Burst Length
            };

            dram_ba <= 2'b00;

            if (cycle_count == 0)
                command <= LD_MD_REG;
            else
                command <= NOP;
            
            if (cycle_count + 14'h1 == LOAD_MODE_REG_WAIT_CYCLES_50MHz) begin
                cycle_count <= 14'h0;
                refresh_count <= 9'h0;
                state <= IDLE;
                init_done <= 1'b1;
            end
        end
        IDLE: begin
            command <= NOP;
            dram_dq_oe <= 1'b0;

            if (refresh_count == REFRESH_INTERVAL_CYCLES_50MHz) begin
                state <= PERIODIC_REFRESH;
                refresh_count <= 9'h0;
                cycle_count <= 14'h0;
            end
            else if (req) begin
                state <= ACTIVATE;
                post_activate_state <= write_enable ? WRITE_MEM : READ_MEM;
                cycle_count <= 14'h0;
            end
        end
        PERIODIC_REFRESH: begin
            cycle_count <= cycle_count + 14'h1;

            if (cycle_count == 14'd0)
                command <= AUTO_REF;
            else
                command <= NOP;

            if (cycle_count == 14'd2) begin
                cycle_count <= 14'h0;
                state <= IDLE;
            end
        end
        ACTIVATE: begin
            cycle_count <= cycle_count + 14'h1;

            if (cycle_count == 0) begin
                command <= ACTIVE;
                dram_ba <= addr[24:23];   // Seleziono bank
                dram_addr <= addr[22:10]; // Seleziono row               
            end

            /** Anche qua, sarebbe inutile perchè a 50 MHz faccio tutto in un ciclo di clock, ma se mi cambia la frequenza un domani non ci devo rimettere mano **/
            if (cycle_count + 14'h1 == ACTIVATE_WAIT_CYCLES_50MHz) begin
                state <= post_activate_state;
                cycle_count <= 14'h0;
            end
        end
        WRITE_MEM: begin
            cycle_count <= cycle_count + 14'h1;

            if (cycle_count == 0) begin
                command <= WRITE;
                dram_dq_oe <= 1'b1;
                dram_dq_out <= wdata;
                dram_ba <= addr[24:23];
                dram_addr <= {2'b00, 1'b1, addr[9:0]}; // Seleziono column e scrivo
                dram_ldqm <= ~byte_enable[0];
                dram_udqm <= ~byte_enable[1];
            end
            else begin 
                if (cycle_count == WRITE_WAIT_CYCLES_50MHz) begin
                    done <= 1'b1;
                    cycle_count <= 14'h0;
                    state <= IDLE;
                end
                else begin
                    dram_dq_oe <= 1'b0;
                    dram_ldqm <= 1'b1;
                    dram_udqm <= 1'b1;
                end
            end
        end
        READ_MEM: begin
            cycle_count <= cycle_count + 14'h1;

            if (cycle_count == 0) begin
                command <= READ;
                dram_ba <= addr[24:23];
                dram_addr <= {2'b00, 1'b1, addr[9:0]}; // Seleziono column e leggo
                dram_ldqm <= 1'b0;
                dram_udqm <= 1'b0;
            end
            else begin
                if (cycle_count == CAS_LATENCY - 1) begin
                    dram_ldqm <= 1'b1;
                    dram_udqm <= 1'b1;
                end
                else if (cycle_count == CAS_LATENCY + 1) begin
                    rdata <= dram_dq_in;
                end
                else if (cycle_count == READ_WAIT_CYCLES_50MHz) begin
                    done <= 1'b1;
                    cycle_count <= 14'h0;
                    state <= IDLE;
                end
            end
        end
        endcase
    end
end

endmodule