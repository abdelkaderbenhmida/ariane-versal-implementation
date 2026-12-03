#include "uart.h"
#include "spi.h"
#include "sd.h"
#include "gpt.h"

int main()
{
    // Minimal bootrom: just return, startup.S will jump to DRAM_BASE (0x8000_0000)
    return 0;
}

void handle_trap(void)
{
    // print_uart("trap\r\n");
}