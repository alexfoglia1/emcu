package emcu_mem_pkg;

typedef enum logic[31:0]
{  
    MMAP_ADDR_UART_IO    = 32'h10000,
    MMAP_ADDR_UART_RXLEN = 32'h10001,
    MMAP_ADDR_UART_TXLEN = 32'h10002
} emcu_mmap_addr_t;

typedef enum logic[31:0]
{
    MEM_ADDR_BOOTLOADER_BASE = 32'h0000,
    MEM_ADDR_BOOTLOADER_END  = 32'h0B52,
    MEM_ADDR_IVT_BASE        = 32'h0BA0,
    MEM_ADDR_IVT_END         = 32'h0F9F,
    MEM_ADDR_BOOT_RXBUF_BASE = 32'h0FA0,
    MEM_ADDR_BOOT_RXBUF_END  = 32'h0FAF,
    MEM_ADDR_APP_BASE        = 32'h1000
} emcu_reserved_addr_t;
endpackage