# EMCU — RTL signal map & datapath

[← Back to documentation](../README.md#documentation)

**Snapshot:** 8 dicembre 2026, RAM 64 KiB, bootloader UART operativo (TEXT).


## 1. Sorgenti e gerarchia

```text
emcu_soc
├── cpu : emcu_cpu
│   ├── pc : emcu_pc
│   ├── instr_dec : emcu_instr_dec
│   ├── register_file : emcu_rf
│   ├── alu : emcu_alu
│   ├── mem_interface : emcu_memory
│   ├── cpu_controller : emcu_cpu_control
│   ├── debugger : emcu_cpu_debugger
│   └── dec1..dec4 : emcu_hexdec_builtin_led
└── mem_ctrl : emcu_mem_ctrl_ext
    ├── m_ram : emcu_ram
    └── m_uart : emcu_uart
        ├── uart_tx : emcu_uart_tx
        │   └── fifo : emcu_uart_fifo
        └── uart_rx : emcu_uart_rx
            └── fifo : emcu_uart_fifo
```

## 2. Clock e reset

| Blocco | Clock | Reset | Effetto |
| --- | --- | --- | --- |
| SoC | clk | rst esterno, campionato a posedge | rst_to_cpu e rst_to_mem registrati; rst_debug = rst |
| CPU wrapper / PC / RF / ALU | clk | rst_to_cpu, asincrono alto | IR=0; PC=0; RF=0; ALU FSM OPER_ACQUIRE |
| CU / emcu_memory | clk | rst_to_cpu, sincrono alto | CU FETCH; memory IDLE, bus e output azzerati |
| Memory controller / UART TX / RX / FIFO | clk (mem_clk) | rst_to_mem, asincrono alto | READY / IDLE, FIFO vuote, TX idle alto |
| RAM | clk (mem_clk) | nessuno | Contenuto inizializzato con $readmemh; reset non ripristina i dati |
| Decoder istruzione / HEX | combinatorio | nessuno | Propagazione combinatoria |

`rst_to_cpu` e `rst_to_mem` sono due assegnazioni registrate dello stesso reset, non due sincronizzatori a due stadi. `rxd_async` invece attraversa `rxd_ff` e `rxd`.

## 3. Routing dei segnali — connessioni reali

### 3.1 `emcu_soc` (`rtl/emcu_soc.sv`)

Istanze: `cpu` (emcu_cpu), `mem_ctrl` (emcu_mem_ctrl_ext).

| Net nel modulo | Bit | Driver | Destinazioni / fan-out | Semantica |
| --- | --- | --- | --- | --- |
| `clk` | 1 | porta emcu_soc.clk | cpu.clk; mem_ctrl.mem_clk | Clock comune CPU e memoria; nessun CDC tra loro. |
| `rst` | 1 | porta emcu_soc.rst | FF rst_to_cpu / rst_to_mem; assign rst_debug | Reset esterno attivo alto, campionato da un FF per ramo. |
| `rst_debug` | 1 | assign rst | porta emcu_soc.rst_debug | Copia combinatoria del reset esterno, non del reset registrato. |
| `uart_txd` | 1 | mem_ctrl.uart_txd | porta emcu_soc.uart_txd | — |
| `uart_rxd` | 1 | porta emcu_soc.uart_rxd | mem_ctrl.uart_rxd | — |
| `debug_txd` | 1 | cpu.debug_txd | porta emcu_soc.debug_txd | — |
| `debug_rxd` | 1 | porta emcu_soc.debug_rxd | cpu.debug_rxd | — |
| `to_display` | 8 × 4 | cpu.to_display | porta emcu_soc.to_display | Quattro cifre HEX attive basse. |
| `rst_to_cpu` | 1 | FF: rst | cpu.rst | — |
| `mem_req` | 1 | cpu.mem_req | mem_ctrl.mem_req | Richiesta a livello, può restare alta tra byte consecutivi. |
| `mem_write` | 1 | cpu.mem_write | mem_ctrl.mem_write | 0 lettura, 1 scrittura; valido con mem_req. |
| `mem_addr` | 32 | cpu.mem_addr | mem_ctrl.mem_addr | Indirizzo byte a 32 bit; cambia dopo mem_ready. |
| `mem_wdata` | 8 | cpu.mem_wdata | mem_ctrl.mem_wdata | Byte valido durante richiesta write. |
| `mem_rdata` | 8 | mem_ctrl.mem_rdata | cpu.mem_rdata | Byte valido con mem_ready e senza mem_error. |
| `mem_ready` | 1 | mem_ctrl.mem_ready | cpu.mem_ready | Risposta positiva per un byte; errore prioritario in emcu_memory. |
| `mem_error` | 1 | mem_ctrl.mem_error | cpu.mem_error | Risposta negativa; non richiede mem_ready per terminare. |
| `rst_to_mem` | 1 | FF: rst | mem_ctrl.mem_rst | — |

### 3.2 `emcu_cpu` (`rtl/emcu_cpu.sv`)

Istanze: `pc` (emcu_pc), `instr_dec` (emcu_instr_dec), `register_file` (emcu_rf), `alu` (emcu_alu), `mem_interface` (emcu_memory), `cpu_controller` (emcu_cpu_control), `dec1` (emcu_hexdec_builtin_led), `dec2` (emcu_hexdec_builtin_led), `dec3` (emcu_hexdec_builtin_led), `dec4` (emcu_hexdec_builtin_led), `debugger` (emcu_cpu_debugger).

| Net nel modulo | Bit | Driver | Destinazioni / fan-out | Semantica |
| --- | --- | --- | --- | --- |
| `clk` | 1 | porta emcu_cpu.clk | pc.clk; register_file.clk; alu.clk; mem_interface.clk; cpu_controller.clk; FF instruction_register | — |
| `rst` | 1 | porta emcu_cpu.rst | pc.rst; register_file.rst; alu.rst; mem_interface.rst; cpu_controller.rst; reset instruction_register | — |
| `mem_req` | 1 | mem_interface.mem_req | porta emcu_cpu.mem_req | Richiesta a livello, può restare alta tra byte consecutivi. |
| `mem_write` | 1 | mem_interface.mem_write | porta emcu_cpu.mem_write | 0 lettura, 1 scrittura; valido con mem_req. |
| `mem_addr` | 32 | mem_interface.mem_addr | porta emcu_cpu.mem_addr | Indirizzo byte a 32 bit; cambia dopo mem_ready. |
| `mem_wdata` | 8 | mem_interface.mem_wdata | porta emcu_cpu.mem_wdata | Byte valido durante richiesta write. |
| `mem_rdata` | 8 | porta emcu_cpu.mem_rdata | mem_interface.mem_rdata | Byte valido con mem_ready e senza mem_error. |
| `mem_ready` | 1 | porta emcu_cpu.mem_ready | mem_interface.mem_ready | Risposta positiva per un byte; errore prioritario in emcu_memory. |
| `mem_error` | 1 | porta emcu_cpu.mem_error | mem_interface.mem_error | Risposta negativa; non richiede mem_ready per terminare. |
| `to_display` | 8 × 4 | assign dig1..dig4 | porta emcu_cpu.to_display | — |
| `increment_pc` | 1 | cpu_controller.cpu_increment_pc | pc.increment | Impulso CU per PC + 13. |
| `load_address_pc` | 1 | OR dei due enable di salto | pc.load | OR dei due comandi di salto. |
| `jump_destination` | 32 | MUX immediato / RF | pc.address | RF ha priorità nella selezione della destinazione. |
| `program_counter` | 32 | pc.pc | mem_interface.program_counter; dec1.to_encode (net [3:0]); dec2.to_encode (net [7:4]); dec3.to_encode (net [11:8]); dec4.to_encode (net [15:12]); debugger.program_counter | PC 32 bit; incrementa di 13, load prioritario. |
| `instruction_register` | 104 | FF da mem_data_read, enable load_instruction_commanded_by_control | instr_dec.instruction | 104 bit; caricato solo al completamento del fetch riuscito. |
| `opcode` | 8 | instr_dec.opcode | alu.operation_instr; cpu_controller.opcode; debugger.opcode | Byte 0 dell’istruzione; fan-out CU e ALU. |
| `op1_All` | 32 | instr_dec.op1_All | cpu_controller.op1_All; MUX indirizzi RF (bit [5:0]); debugger.op1 | Byte 1–4, operando completo. |
| `op2_All` | 32 | instr_dec.op2_All | cpu_controller.op2_All; MUX indirizzi RF (bit [5:0]); debugger.op2 | Byte 5–8, operando completo. |
| `op3_All` | 32 | instr_dec.op3_All | cpu_controller.op3_All; MUX indirizzi RF (bit [5:0]); debugger.op3 | Byte 9–12, operando completo. |
| `rf_write_enable` | 1 | cpu_controller.store_rf | register_file.wr_en | Impulso CU; scrittura al fronte successivo. |
| `rf_write_addr` | 6 | cpu_controller.store_rf_register | register_file.wr_addr | Indice 6 bit, OP1[5:0] nei write-back implementati. |
| `rf_write_data_ctrl` | 32 | cpu_controller.store_rf_value |  — | Valore immediato, risultato ALU, dato letto da memoria o registro. |
| `store_rf_source`| 1 | cpu_controller.store_rf_source | MUX RF1 | Impulso CU; indica di prelevare il dato in ingresso a RF da RF stesso,  |
| `rf_write_data` | 32 | MUX store_rf_source ? rf_read_data_1 : rf_write_data_ctrl | register_file.wr_data | Valore immediato, risultato ALU, dato letto da memoria o dato letto da registro. |
| `rf_read_addr_1` | 6 | MUX RF 1 | register_file.rd_addr_1 | — |
| `rf_read_addr_2` | 6 | MUX RF 2 | register_file.rd_addr_2 | — |
| `rf_read_data_1` | 32 | register_file.rd_data_1 | alu.operand_1_rf; MUX jump_destination; mem_address_to_access | Valore letto asincrono, condiviso da ALU, memoria e JRG. |
| `rf_read_data_2` | 32 | register_file.rd_data_2 | alu.operand_2_rf; mem_data_to_write | Valore letto asincrono, condiviso da ALU e store. |
| `alu_enable` | 1 | cpu_controller.enable_alu | alu.en | Impulso CU; acquisizione in OPER_ACQUIRE. |
| `alu_result` | 32 | alu.result | cpu_controller.last_alu_result | Risultato registrato signed 32 bit; permane fino a nuovo risultato. |
| `alu_error` | 4 | alu.err_invalid_op (net [0]); alu.err_zero_div (net [1]); alu.err_overflow (net [2]); alu.err_underflow (net [3]); | debugger.alu_error | [0] invalid op, [1] zero div, [2] overflow, [3] underflow; non arrivano alla CU. |
| `alu_busy` | 1 | alu.busy | cpu_controller.alu_busy; debugger.alu_busy | ALU in elaborazione. |
| `alu_done` | 1 | alu.done | cpu_controller.alu_done | Impulso, anche per operazione non valida o divisione per zero. |
| `mem_enable` | 1 | cpu_controller.enable_mem | mem_interface.en; MUX RF e gating indirizzo/dato memoria | Impulso CU; seleziona anche i MUX delle porte RF. |
| `mem_operation_about_data_or_instruction` | 1 | cpu_controller.mem_operation_about_data_or_instruction | mem_interface.d_or_i | 0 istruzione, 1 dati. |
| `mem_read_or_write` | 1 | cpu_controller.mem_read_or_write | mem_interface.read_or_write | 0 scrittura, 1 lettura (opposto a mem_write). |
| `mem_transfer_width` | 4 | cpu_controller.mem_transfer_width | mem_interface.transfer_width | 1/2/4 byte dati; fetch forza 13. |
| `mem_address_to_access` | 32 | MUX: mem_enable ? rf_read_data_1 : 0 | mem_interface.data_address | — |
| `mem_data_to_write` | 32 | MUX: mem_enable ? rf_read_data_2 : 0 | mem_interface.data_to_mem | — |
| `mem_data_read` | 104 | mem_interface.data_from_mem | cpu_controller.recv_from_mem (net [31:0]); instruction_register.D (104 bit) | Little-endian; i dati per CU sono solo [31:0]. |
| `mem_busy` | 1 | mem_interface.busy | cpu_controller.mem_busy; debugger.mem_busy | Operazione multibyte in corso. |
| `mem_done` | 1 | mem_interface.done | cpu_controller.mem_done; debugger.mem_done | Impulso di completamento anche in caso di errore. |
| `mem_internal_error` | 1 | mem_interface.err | cpu_controller.mem_err | Errore di operazione interna, permane fino alla nuova richiesta. |
| `rf_read_addr_1_ff` | 6 | cpu_controller.mem_transfer_addr_rf_register | MUX rf_read_addr_1, mem_enable=1 | Indice RF per indirizzo memoria, non un indirizzo RAM. |
| `rf_read_addr_2_ff` | 6 | cpu_controller.mem_transfer_val_rf_register | MUX rf_read_addr_2, mem_enable=1 | Indice RF per dato di store. |
| `ctrl_load_address_immediate` | 1 | cpu_controller.cpu_set_pc_address | OR load_address_pc | Impulso di salto immediato. |
| `ctrl_load_address_immediate_value` | 32 | cpu_controller.cpu_pc_address_value | MUX jump_destination | Destinazione immediata OP1. |
| `ctrl_load_address_from_rf` | 1 | cpu_controller.cpu_set_pc_address_rf | OR load_address_pc; selezione jump_destination | Impulso JRG, selezione sorgente RF. |
| `rf_source_1_index_in_instr` | 2 | cpu_controller.rf_source_1_index_in_instr | MUX rf_read_addr_1 | — |
| `rf_source_2_index_in_instr` | 2 | cpu_controller.rf_source_2_index_in_instr | MUX rf_read_addr_2 | — |
| `load_instruction_commanded_by_control` | 1 | cpu_controller.cpu_load_instruction | enable instruction_register | Impulso CU per aggiornare instruction_register. |
| `dig1` | 8 | dec1.decoded | assign to_display[0] | — |
| `dig2` | 8 | dec2.decoded | assign to_display[1] | — |
| `dig3` | 8 | dec3.decoded | assign to_display[2] | — |
| `dig4` | 8 | dec4.decoded | assign to_display[3] | — |
| `cpu_fault` | 1 | cpu_controller.fault | debugger.fault | — |
| `debug_txd` | 1 | porta emcu_cpu.debug_txd | debugger.txd | — |
| `debug_rxd` | 1 | porta emcu_cpu.debug_rxd | debugger.rxd | — |

### 3.3 `emcu_mem_ctrl_ext` (`rtl/emcu_mem_ctrl_ext.sv`)

Istanze: `m_ram` (emcu_ram), `m_uart` (emcu_uart).

| Net nel modulo | Bit | Driver | Destinazioni / fan-out | Semantica |
| --- | --- | --- | --- | --- |
| `mem_clk` | 1 | porta emcu_mem_ctrl_ext.mem_clk | m_ram.clk; m_uart.clk; FSM clock | — |
| `mem_rst` | 1 | porta emcu_mem_ctrl_ext.mem_rst | m_uart.rst; FSM reset | — |
| `mem_req` | 1 | porta emcu_mem_ctrl_ext.mem_req | FSM READY | Richiesta a livello, può restare alta tra byte consecutivi. |
| `mem_write` | 1 | porta emcu_mem_ctrl_ext.mem_write | FSM READY | 0 lettura, 1 scrittura; valido con mem_req. |
| `mem_addr` | 32 | porta emcu_mem_ctrl_ext.mem_addr | FSM READY / decodifica indirizzi | Indirizzo byte a 32 bit; cambia dopo mem_ready. |
| `mem_wdata` | 8 | porta emcu_mem_ctrl_ext.mem_wdata | FSM READY | Byte valido durante richiesta write. |
| `mem_rdata` | 8 | FSM | porta emcu_mem_ctrl_ext.mem_rdata | Byte valido con mem_ready e senza mem_error. |
| `mem_ready` | 1 | FSM | porta emcu_mem_ctrl_ext.mem_ready; FSM READY (guardia !mem_ready) | Risposta positiva per un byte; errore prioritario in emcu_memory. |
| `mem_error` | 1 | FSM | porta emcu_mem_ctrl_ext.mem_error | Nella revisione allegata indirizzo illegale asserisce anche mem_ready. |
| `uart_txd` | 1 | m_uart.txd | porta emcu_mem_ctrl_ext.uart_txd | — |
| `uart_rxd` | 1 | porta emcu_mem_ctrl_ext.uart_rxd | m_uart.rxd | — |
| `ram_enable` | 1 | FSM | m_ram.enable | Impulso registrato; RAM lo campiona al fronte successivo. |
| `ram_wr_en` | 1 | FSM | m_ram.write_enable | 1 scrittura, 0 lettura, valido con ram_enable. |
| `ram_addr_to_read` | 32 | FSM: mem_addr | m_ram.addr | 32 bit sulla porta, solo [15:0] usati; vale anche per write. |
| `ram_wdata` | 8 | FSM: mem_wdata | m_ram.wdata | — |
| `ram_rdata` | 8 | m_ram.rdata | FSM READ_RAM | Uscita registrata, conserva ultimo dato letto. |
| `uart_tx_request` | 1 | FSM | m_uart.tx | Impulso enqueue; mem_ready non garantisce accettazione FIFO. |
| `uart_rx_request` | 1 | FSM | m_uart.rx | Impulso dequeue; nessun controllo FIFO non vuota. |
| `uart_rx_fifo_len` | 8 | m_uart.uart_rx_fifo_len | FSM READ_MMAP | Contatore modulo 256. |
| `uart_tx_byte` | 8 | FSM: mem_wdata | m_uart.tx_byte | — |
| `uart_rx_byte` | 8 | m_uart.rx_byte | FSM READ_MMAP | — |
| `uart_tx_fifo_len` | 8 | m_uart.uart_tx_fifo_len | FSM READ_MMAP | Contatore modulo 256; non include byte in trasmissione. |

### 3.4 `emcu_uart` (`rtl/emcu_uart.sv`)

Istanze: `uart_tx` (emcu_uart_tx), `uart_rx` (emcu_uart_rx).

| Net nel modulo | Bit | Driver | Destinazioni / fan-out | Semantica |
| --- | --- | --- | --- | --- |
| `clk` | 1 | porta emcu_uart.clk | uart_tx.clk; uart_rx.clk | — |
| `rst` | 1 | porta emcu_uart.rst | uart_tx.rst; uart_rx.rst | — |
| `rx` | 1 | porta emcu_uart.rx | uart_rx.rx | — |
| `tx` | 1 | porta emcu_uart.tx | uart_tx.tx | — |
| `uart_rx_fifo_len` | 8 | uart_rx.uart_rx_fifo_len | porta emcu_uart.uart_rx_fifo_len | — |
| `uart_tx_fifo_len` | 8 | uart_tx.uart_tx_fifo_len | porta emcu_uart.uart_tx_fifo_len | — |
| `tx_byte` | 8 | porta emcu_uart.tx_byte | uart_tx.tx_byte | — |
| `rx_byte` | 8 | uart_rx.rx_byte | porta emcu_uart.rx_byte | — |
| `rxd` | 1 | porta emcu_uart.rxd | uart_rx.rxd_async | — |
| `txd` | 1 | uart_tx.txd | porta emcu_uart.txd | — |

### 3.5 `emcu_uart_tx` (`rtl/emcu_uart.sv`)

Istanze: `fifo` (emcu_uart_fifo).

| Net nel modulo | Bit | Driver | Destinazioni / fan-out | Semantica |
| --- | --- | --- | --- | --- |
| `clk` | 1 | porta emcu_uart_tx.clk | fifo.clk; FSM TX | — |
| `rst` | 1 | porta emcu_uart_tx.rst | fifo.rst; FSM TX | — |
| `tx` | 1 | porta emcu_uart_tx.tx | fifo.wr_en | — |
| `tx_byte` | 8 | porta emcu_uart_tx.tx_byte | fifo.wr_data | — |
| `txd` | 1 | FSM TX | porta emcu_uart_tx.txd | Idle alto; start basso, 8 bit LSB-first, stop alto. |
| `uart_tx_fifo_len` | 8 | fifo.fifo_count_8bit | porta emcu_uart_tx.uart_tx_fifo_len | Conteggio FIFO, non include byte già estratto. |
| `rd_en` | 1 | FSM TX | fifo.rd_en | Impulso in IDLE, deasserito in FIFO_WAIT. |
| `byte_to_transmit` | 8 | fifo.rd_data | FSM TX / serializzatore | Uscita registrata FIFO e sorgente del serializzatore. |
| `fifo_full` | 1 | fifo.fifo_full | non utilizzato | Impulso su tentativo di scrittura a FIFO piena; ignorato. |
| `fifo_empty` | 1 | fifo.fifo_empty | FSM IDLE | — |

### 3.6 `emcu_uart_rx` (`rtl/emcu_uart.sv`)

Istanze: `fifo` (emcu_uart_fifo).

| Net nel modulo | Bit | Driver | Destinazioni / fan-out | Semantica |
| --- | --- | --- | --- | --- |
| `clk` | 1 | porta emcu_uart_rx.clk | fifo.clk; FSM RX / sincronizzatore | — |
| `rst` | 1 | porta emcu_uart_rx.rst | fifo.rst; FSM RX / sincronizzatore | — |
| `rx` | 1 | porta emcu_uart_rx.rx | fifo.rd_en | — |
| `rx_byte` | 8 | fifo.rd_data | porta emcu_uart_rx.rx_byte | Ultimo byte estratto; conserva il valore su lettura a FIFO vuota. |
| `rxd_async` | 1 | porta emcu_uart_rx.rxd_async | FF rxd_ff | Ingresso asincrono, sincronizzato con due FF. |
| `uart_rx_fifo_len` | 8 | fifo.fifo_count_8bit | porta emcu_uart_rx.uart_rx_fifo_len | — |
| `wr_en` | 1 | FSM RX | fifo.wr_en | Impulso dopo stop valido; FIFO acquisisce al fronte successivo. |
| `byte_decoded` | 8 | FSM RX | fifo.wr_data | Byte assemblato LSB-first dalla FSM. |
| `fifo_full` | 1 | fifo.fifo_full | non utilizzato | Impulso rifiuto scrittura, ignorato. |
| `fifo_empty` | 1 | fifo.fifo_empty | non utilizzato | Non usato dal wrapper RX. |

### 3.6 `emcu_cpu_debugger` (`rtl/emcu_cpu_debugger.sv`)

Istanze: `uart` (emcu_uart).

| Net nel modulo | Bit | Driver | Destinazioni / fan-out | Semantica |
| --- | --- | --- | --- | --- |
| `clk` | 1 | porta emcu_cpu_debugger.clk | uart.clk; FSM TX | — |
| `rst` | 1 | porta emcu_cpu_debugger.rst | uart.rst; FSM TX / sincronizzatore | — |
| `fault` | 1 | porta emcu_cpu_debugger.fault | FSM TX | Indica che il bit di fault è stato asserito dalla logica di controllo e devo dumpare lo stato della CPU su uart debug |
| `program_counter` | 32 | porta emcu_cpu_debugger.program_counter | FSM TX | Valore di program counter da dumpare |
| `opcode` | 8 | porta emcu_cpu_debugger.opcode | FSM | Valore di opcode da dumpare |
| `op1` | 8 | porta emcu_cpu_debugger.op1 | FSM | Valore di operando 1 istruzione da dumpare |
| `op2` | 8 | porta emcu_cpu_debugger.op2 | FSM | Valore di operando 2 da dumpare |
| `op3` | 8 | porta emcu_cpu_debugger.op3 | FSM | Valore di operando 3 da dumpare |
| `alu_error` | 4 | porta emcu_cpu_debugger.alu_error | FSM TX | Contiene la codifica dell'errore ALU (bitmask) da dumpare |
| `alu_busy` | 1 | porta emcu_cpu_debugger.alu_busy | FSM TX | Contiene il valore del segnale ALU busy da dumpare |
| `mem_error` | 1 | porta emcu_cpu_debugger.mem_error | FSM TX | Contiene il valore del segnale mem_error da dumpare |
| `mem_busy` | 1 | porta emcu_cpu_debugger.mem_busy | FSM TX | Contiene il valore del segnale mem_busy da dumpare |
| `rxd` | 1 | porta emcu_cpu_debugger.rxd | uart.rxd | — |
| `txd` | 1 | porta emcu_cpu_debugger.txd  | uart.txd | — |

## 4. Logica combinatoria e registri del wrapper CPU

Le connessioni non sono tutte semplici wire: i seguenti MUX e FF cambiano il percorso dei dati.

### 4.1 Instruction register e decoder

- `instruction_register[103:0]` viene azzerato dal reset asincrono; al fronte di clock con `load_instruction_commanded_by_control=1` acquisisce `mem_data_read`.
- `opcode = instruction_register[7:0]`; `op1_All = instruction_register[39:8]`; `op2_All = instruction_register[71:40]`; `op3_All = instruction_register[103:72]`.
- Il decoder è combinatorio, non una FSM. La CU seleziona gli operandi dal decoder e determina il percorso.

### 4.2 MUX RF e memoria

| Condizione | rf_read_addr_1 | rf_read_addr_2 | mem_address_to_access | mem_data_to_write |
| --- | --- | --- | --- | --- |
| mem_enable=0 | MUX(OP1/OP2/OP3[5:0], rf_source_1_index_in_instr) | MUX(OP1/OP2/OP3[5:0], rf_source_2_index_in_instr) | 0 | 0 |
| mem_enable=1 | rf_read_addr_1_ff | rf_read_addr_2_ff | rf_read_data_1 | rf_read_data_2 |

Entrambi i MUX degli operandi: selettore 0 → OP1, 1 → OP2, 2 → OP3, 3 → registro 0. Le letture RF sono asincrone. Il valore è acquisito dall’ALU o dalla memoria al fronte utile; dopo l’acquisizione non occorre mantenere il MUX selezionato. Il RF ha 64 registri × 32 bit, una scrittura sincrona e due letture combinatorie.

### 4.3 MUX PC

```text
jump_destination = ctrl_load_address_from_rf ? rf_read_data_1 : ctrl_load_address_immediate_value
load_address_pc  = ctrl_load_address_immediate | ctrl_load_address_from_rf
pc next          = rst ? 0 : load_address_pc ? jump_destination : increment_pc ? pc + 13 : pc
```

Le quattro cifre HEX mostrano solo `program_counter[15:0]` (nibble meno significativo su `to_display[0]`).

## 5. Contratti e sequenze temporali

### 5.1 CPU → emcu_memory (operazione multibyte)

I comandi della CU sono registrati e gli enable sono impulsi di un ciclo. `emcu_memory` acquisisce indirizzo e dato in IDLE al fronte in cui vede `en=1`. Non serve mantenerli fino al completamento. `d_or_i=0` forza una lettura da PC di 13 byte, ignorando `read_or_write` e `transfer_width`; `d_or_i=1` usa l’indirizzo dati, la direzione e la larghezza (1, 2, 4). La memoria azzera `data_from_mem` all’inizio della richiesta: le letture brevi sono zero-extended. `mem_req` può rimanere alto tra byte consecutivi, non è un impulso per ogni byte. Gli indirizzi aumentano di uno; il byte meno significativo viene trasferito per primo.

| busy | done | err | Interpretazione |
| --- | --- | --- | --- |
| 1 | 0 | 0 | Operazione in corso |
| 1 | 0 | 1 | Errore acquisito; COMPLETE ancora da eseguire |
| 0 | 1 | 0 | Completamento riuscito |
| 0 | 1 | 1 | Completamento fallito |
| 0 | 0 | 0/1 | Idle; err conserva lo stato fino alla prossima richiesta |

**`done` significa terminato, non riuscito.** In READ e WRITE `mem_error` ha precedenza su `mem_ready`; entrambi portano a COMPLETE secondo le rispettive condizioni. Il controller esterno allegato li asserisce insieme su indirizzi illegali, ma l’interfaccia interna non richiede questa simultaneità.

### 5.2 CPU ↔ controller esterno (singolo byte)

| mem_req | mem_ready | mem_error | Esito al fronte di campionamento |
| --- | --- | --- | --- |
| 1 | 0 | 0 | Attesa |
| 1 | 1 | 0 | Byte completato; rdata valido per lettura |
| 1 | 0 | 1 | Fallimento, termina operazione |
| 1 | 1 | 1 | Fallimento (mem_error prioritario) |
| 0 | — | — | Nessuna nuova richiesta |

Il controller esterno accetta una richiesta in READY con `mem_req && !mem_ready`; il controllo sul valore precedente di `mem_ready` evita di accettare nuovamente lo stesso byte prima che il master avanzi.

### 5.3 Sequenza per RAM e UART MMIO

| Operazione | Fronte N: READY accetta | N+1 | N+2 | N+3 |
| --- | --- | --- | --- | --- |
| RAM read | ram_enable=1, ram_addr_to_read=mem_addr; WAIT_RAM | RAM registra rdata; controller → READ_RAM | mem_rdata=ram_rdata, mem_ready=1; READY | emcu_memory acquisisce byte |
| RAM write | ram_enable=1, ram_wr_en=1, ram_wdata; mem_ready=1 | RAM scrive; emcu_memory campiona ready | — | — |
| UART TX write | uart_tx_request=1, uart_tx_byte; mem_ready=1 | FIFO tenta enqueue; emcu_memory campiona ready | — | — |
| UART RX read | uart_rx_request=1; mmap_addr_to_read=mem_addr; WAIT_MMAP | FIFO tenta dequeue; controller → READ_MMAP | mem_rdata=uart_rx_byte, mem_ready=1; READY | emcu_memory acquisisce byte |
| UART count read | salva mmap_addr_to_read; WAIT_MMAP | READ_MMAP | campiona count, mem_ready=1 | emcu_memory acquisisce byte |

N è il fronte in cui READY accetta il byte; i valori assegnati con `<=` diventano visibili dopo quel fronte. Tutto con il clock comune dello snapshot.

### 5.4 CU → ALU

```text
CU EXECUTE : enable_alu <= 1; selettori RF = 1,2; → ALU_WAIT
ALU OPER_ACQUIRE : acquisisce operand_1_rf, operand_2_rf, operation_instr
ALU COMPUTING : calcolo oppure → DIVIDING
ALU CHECK : result <= temp_res[31:0]; done <= 1; overflow/underflow
CU ALU_WAIT : osserva alu_done; → WR_BACK
CU WR_BACK : genera write-back RF o comando PC
RF/PC : campiona comandi al fronte successivo
```

DIV usa sottrazioni ripetute con scorciatoie per operandi uguali non nulli e divisore di modulo 1; latenza variabile. Divisione per zero e opcode ALU invalido asseriscono `done` e il rispettivo flag senza aggiornare `result`. `result` resta registrato. I flag sono impulsi, e non sono collegati alla CU.

## 6. Datapath per famiglia di istruzioni

| Istruzione | Operandi / origine | Percorso principale | Effetto architetturale | Stati CU dopo DECODE |
| --- | --- | --- | --- | --- |
| NOP | — | CU → increment_pc → PC | PC + 13 | EXECUTE → WR_BACK → FETCH |
| LIM | OP1 indice, OP2 immediato | Decoder → CU → rf_write_data/addr/en → RF | RF[OP1] = OP2; PC + 13 | EXECUTE → WR_BACK → FETCH |
| MOV | OP1 indice destinazione, OP2 indice sorgente | Decoder → CU → rf_write_data/addr/en/source → RF | RF[OP1] = RF[OP2]; PC + 13 | EXECUTE → WR_BACK → FETCH | 
| SUM/SUB/MUL/DIV/SHL/SHR | RF[OP2], RF[OP3] | RF → ALU → alu_result → CU → RF | RF[OP1] = risultato; PC + 13 | EXECUTE → ALU_WAIT → WR_BACK → FETCH |
| JMP | OP1 immediato | Decoder → CU → ctrl_load_address_immediate_value → MUX PC | PC = OP1 | EXECUTE → WR_BACK → FETCH |
| JRG | RF[OP1] | CU selettore RF1=0 → RF → rf_read_data_1 → MUX PC | PC = RF[OP1] | EXECUTE → WR_BACK → FETCH |
| JEQ/JNE/JGT/JLT | OP1 target, RF[OP2], RF[OP3] | RF → ALU → alu_result → CU → MUX PC | PC = OP1 se risultato non nullo, altrimenti PC + 13 | EXECUTE → ALU_WAIT → WR_BACK → FETCH |
| SBY/SWD/SLN | RF[OP1] indirizzo, RF[OP2] dato | RF → mem_address_to_access / mem_data_to_write → emcu_memory → bus → RAM/MMIO | Scrive 1/2/4 byte; PC + 13 | EXECUTE → WR_BACK → WR_BACK_WAIT → FETCH |
| LBY/LWD/LLN | RF[OP2] indirizzo | RF → emcu_memory → bus → RAM/MMIO → mem_data_read[31:0] → CU → RF | RF[OP1] = dato 1/2/4 byte; PC + 13 | EXECUTE → WR_BACK → WR_BACK_WAIT → FETCH |
| AND/ORR/XOR/NOR/NND/NOT | ALU contiene implementazione | CU non li avvia nella revisione allegata | Default CU: PC + 13, nessun write-back | EXECUTE → WR_BACK → FETCH |
| Altri opcode non gestiti | — | Default CU | PC + 13; REGERR non implementato | EXECUTE → WR_BACK → FETCH |

Il fetch è comune: `FETCH` (attende !mem_busy && !mem_done) → `FETCH_WAIT` (mem_done; mem_err → FETCH, altrimenti carica IR) → `DECODE` → `EXECUTE`. JGT e JLT confrontano unsigned; JEQ/JNE confrontano bit pattern; operazioni aritmetiche signed. SHL/SHR lavorano su 32 bit, shift logico.

### 6.1 Esempio: traccia end-to-end di LLN l8 l12

```text
cpu_controller.mem_transfer_addr_rf_register
 → rf_read_addr_1_ff → MUX (mem_enable=1) → rf_read_addr_1
 → register_file.rd_addr_1 → register_file.rd_data_1 → rf_read_data_1
 → mem_address_to_access → mem_interface.data_address → cpu_mem_addr
 → current_address / mem_addr → soc.mem_addr → mem_ctrl.mem_addr
 → ram_addr_to_read → m_ram.addr → memory[addr[15:0]]
 → m_ram.rdata → ram_rdata → mem_ctrl.mem_rdata → soc.mem_rdata
 → mem_interface.mem_rdata → data_from_mem[byte_transfer_index*8 +: 8]
 → mem_data_read[31:0] → cpu_controller.recv_from_mem
 → cpu_controller.store_rf_value → rf_write_data → register_file.wr_data
 → register_file.registers[8] (con wr_en e wr_addr=8)
```

Il completamento arriva separatamente: `mem_ctrl.mem_ready` per ogni byte → `mem_interface.done` al termine dei quattro byte → `mem_done` → `cpu_controller.mem_done` → write-back.

### 6.2 Esempio: percorso di un errore memoria

```text
mem_ctrl.mem_error → emcu_soc.mem_error → cpu.mem_error
 → mem_interface.mem_error → mem_interface.err → mem_internal_error
 → cpu_controller.mem_err
mem_interface.done → mem_done → cpu_controller.mem_done
```

`err` viene asserito su rilevazione di errore; `done` viene asserito in COMPLETE. Nel fetch l’errore fa riprovare lo stesso PC; in WR_BACK_WAIT la CU non lo controlla ancora.

## 7. Stato interno dei moduli foglia

Queste tabelle coprono i registri, contatori e combinazioni locali rilevanti per il debug. I nomi sono relativi all’istanza del modulo. I segnali già elencati nel routing non vengono ripetuti tutti.

### `emcu_pc`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `pc` | 32 | reset/load/increment | Reset=0; load prioritario; +13 se increment. |

### `emcu_rf`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `registers` | 64 × 32 | wr_en, wr_addr, wr_data | Reset a zero; due letture asincrone rd_addr_1/2. |

### `emcu_instr_dec`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `instruction` | 104 | IR | Slice combinatorie: opcode [7:0], OP1 [39:8], OP2 [71:40], OP3 [103:72]. |

### `emcu_cpu_control`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `state` | 3 | FSM | FETCH, FETCH_WAIT, DECODE, EXECUTE, ALU_WAIT, WR_BACK, WR_BACK_WAIT (ordine 0..6). |

### `emcu_alu`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `state` | 2 | FSM | OPER_ACQUIRE, COMPUTING, DIVIDING, CHECK (0..3). |
| `operand_1 / operand_2` | 32 ciascuno, signed | operand_1_rf / operand_2_rf | Registrati in OPER_ACQUIRE. |
| `operation` | 8 | operation_instr | Opcode acquisito in OPER_ACQUIRE. |
| `temp_res` | 64 signed | COMPUTING / DIVIDING | Risultato esteso; CHECK controlla range signed. |
| `divided / divisor` | 32 ciascuno, unsigned | moduli operandi | Dividendo residuo / divisore. |
| `quotient` | 32 signed | DIVIDING | Incrementato a ogni sottrazione. |
| `neg_div` | 1 | XOR bit di segno | Determina segno quoziente. |

### `emcu_memory`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `state` | 2 | FSM | IDLE, WRITE, READ, COMPLETE (0..3). |
| `byte_transfer_index` | 4 | IDLE / READ / WRITE | Indice byte, inizializzato a zero; cresce su mem_ready. |
| `n_bytes_to_transfer` | 4 | IDLE | 13 fetch; 1,2,4 dati. |
| `current_address` | 32 | cpu_mem_addr / +1 | Indirizzo corrente, cresce su mem_ready. |
| `write_buffer` | 32 | data_to_mem | Acquisito in IDLE; sorgente byte successivi. |
| `cpu_mem_addr` | 32 | d_or_i ? data_address : program_counter | Combinatorio. |
| `invalid_data_transfer_width` | 1 | transfer_width | Vero se diverso da 1,2,4; rilevante solo per dati. |
| `data_from_mem` | 104 | READ / IDLE | Azzerato a inizio trasferimento; assemblato byte per byte. |

### `emcu_mem_ctrl_ext`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `state` | 3 | FSM | WAIT_MMAP=0, READ_MMAP=1, WAIT_RAM=2, READ_RAM=3, READY=4. |
| `mmap_addr_to_read` | 32 | mem_addr | Acquisito in READY sulle letture MMIO; selezione in READ_MMAP. |

### `emcu_ram`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `memory` | 65536 × 8 | $readmemh / write_enable | Init test_binaries/bootloader.bin.hex; indirizzo effettivo addr[15:0]. |
| `rdata` | 8 | memory[addr[15:0]] | Registrato su enable && !write_enable; altrimenti mantiene valore. |

### `emcu_uart_fifo`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `m_fifo` | 256 × 8 | wr_data | Memoria FIFO; non azzerata dal reset. |
| `fifo_wr_index` | 8 | write riuscita | Puntatore circolare; reset=0. |
| `fifo_rd_index` | 8 | read riuscita | Puntatore circolare; reset=0. |
| `fifo_count` | 9 | read/write riuscita | Intervallo 0..256; reset=0. |
| `cmd_status` | 2 | {wr_en, rd_en} | 00 idle, 01 read, 10 write, 11 read prioritario. |
| `fifo_count_8bit` | 8 | fifo_count[7:0] | A 256 restituisce 0. |
| `fifo_empty` | 1 | fifo_count == 0 | Indicazione combinatoria di FIFO vuota. |
| `fifo_full` | 1 | write quando count=256 | Impulso di rifiuto, non stato permanente. |
| `rd_data` | 8 | m_fifo[fifo_rd_index] | Aggiornato solo su read non vuota; conserva ultimo valore. |

### `emcu_uart_tx`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `uart_state` | 2 | FSM | IDLE, FIFO_WAIT, TRANSMIT, COMPLETE (0..3). |
| `clk_count` | 9 | TRANSMIT | 0..433: 434 cicli per bit. |
| `cycle_count` | 4 | TRANSMIT | 0 idle, 1 start, 2..9 dati, 10 stop, 11 uscita. |

### `emcu_uart_rx`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `uart_state` | 2 | FSM | IDLE, START, RECEIVE, COMPLETE (0..3). |
| `rxd_ff / rxd` | 1 ciascuno | rxd_async / rxd_ff | Due FF di sincronizzazione; reset=1. |
| `clk_count` | 9 | FSM | 434 cicli/bit; campionamento a indice 216. |
| `cycle_count` | 4 | RECEIVE | Indice bit 0..7. |
| `byte_decoded` | 8 | RECEIVE | Assemblaggio LSB-first; enqueue se stop valido. |

### `emcu_hexdec_builtin_led`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `decoded` | 8 | to_encode[3:0] | Codifica combinatoria sette segmenti attiva bassa. |

### `emcu_counter`

| Segnale / registro | Bit | Sorgente / aggiornamento | Semantica |
| --- | --- | --- | --- |
| `counter` | 26 | clk | Reset=0; modulo 50.000.000; non istanziato. |

## 8. Mappa memoria e periferiche

| Indirizzo | Read | Write | Nota |
| --- | --- | --- | --- |
| 0x00000000–0x0000FFFF | RAM | RAM | 64 KiB; indirizzamento byte |
| 0x00010000 | UART RX dequeue | UART TX enqueue | Accesso a un byte |
| 0x00010001 | RX FIFO count | Errore | 8 bit, modulo 256 |
| 0x00010002 | TX FIFO count | Errore | 8 bit, modulo 256 |
| > 0x00010002 | Errore | Errore | Nessuna VRAM nel controller allegato |

Il bootloader è inizializzato tramite `test_binaries/bootloader.bin.hex`. La riserva software del bootloader (primi 4 KiB, se mantenuta) non è protetta dal controller RAM. UART: 50 MHz nominali, 434 cicli/bit ≈ 115207 baud, 8N1; TX aggiunge uno slot idle prima di ogni start. RX verifica start e stop a metà bit e campiona i dati a metà bit.

## 9. TODO List

| Punto | Comportamento attuale | Implicazione |
| --- | --- | --- |
| Fetch error | CU torna a FETCH senza avanzare PC | Possibile retry infinito |
| WR_BACK_WAIT | CU guarda mem_done ma non mem_err | Load scrive dato nullo/parziale; store avanza PC anche se fallito |
| Store multibyte | Trasferimenti per byte, senza rollback | Scrittura parziale se errore dopo uno o più byte |
| ALU errors | alu_error[3:0] non raggiunge CU | Possibile write-back di risultato vecchio o troncato |
| Opcode non supportato | Default incrementa PC | Nessun fault/REGERR; operazioni bitwise presenti solo in ALU |
| FIFO simultanea | Read ha precedenza anche a FIFO vuota | Write ignorata senza segnalazione |
| FIFO piena | fifo_full è impulso di write rifiutata, non livello | TX/RX ignorano il flag; mem_ready non prova enqueue riuscita |
| Count FIFO | Solo 8 bit esposti, interno 9 bit | 256 appare come 0 |
| RX vuota | FIFO conserva rd_data, controller restituisce il dato | Lettura a vuoto non segnalata |
| Reset | RAM non ha reset; reset SoC campionato con singolo FF per ramo | Reset CPU non ricarica bootloader o RAM; nessun debounce/CDC completo |
| Debug | HEX mostra solo PC[15:0] | PC fuori regione può essere indistinguibile da PC basso |