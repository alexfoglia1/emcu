package emcu_mem_pkg;

typedef enum logic[31:0]
{  
    MMAP_ADDR_UART_IO    = 32'h10000,
    MMAP_ADDR_UART_RXLEN = 32'h10001,
    MMAP_ADDR_UART_TXLEN = 32'h10002
} emcu_mmap_addr_t;

typedef enum logic[31:0]
{
    MEM_ADDR_BOOTLOADER_BASE = 32'h00000000,
    MEM_ADDR_BOOTLOADER_END  = 32'h00000B52,
    MEM_ADDR_IVT_BASE        = 32'h00000BA0,
    MEM_ADDR_IVT_END         = 32'h00000F9F,
    MEM_ADDR_BOOT_RXBUF_BASE = 32'h00000FA0,
    MEM_ADDR_BOOT_RXBUF_END  = 32'h00000FAF,
    MEM_ADDR_APP_BASE        = 32'h00001000,
    MEM_ADDR_VRAM_BASE       = 32'hF0040000,
    MEM_ADDR_VRAM_END        = 32'hF0052BFF,
    MEM_ADDR_PALETTE_BASE    = 32'hF0060000,
    MEM_ADDR_PALETTE_END     = 32'hF00601FF
} emcu_reserved_addr_t;
endpackage