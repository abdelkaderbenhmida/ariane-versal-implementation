/* ------------------------------------------------------------------------
 * uart_hello.S - bare-metal UART "hello" for Ariane on VCK190 (BRAM build)
 *
 * Memory map (tb/ariane_soc_pkg.sv):
 *   BRAM  : 0x8000_0000  (512 KB, preloaded from tb/boot.hex)
 *   UART  : 0x1000_0000  (16550-compatible, apb_uart)
 *
 * Clock: 100 MHz.  Baud: 115200 8N1.
 *   divisor = 100e6 / (16 * 115200) = 54
 *
 * All accesses use 32-bit words on purpose: axi2apb_64_32 handles word
 * transfers cleanly, and the 16550 register file is 32-bit wide.
 * ------------------------------------------------------------------------ */

    .section .text
    .globl _start
_start:
    /* write a marker to BRAM to prove we're executing from it */
    li      t0, 0x80000000
    li      t1, 0xDEADBEEF
    sw      t1, 0x100(t0)        /* 0x80000100 - within 12-bit offset */

    li      t0, 0x10000000          /* UART base                      */

    li      t1, 0x83                /* LCR: 8N1 + DLAB=1              */
    sw      t1, 0x0C(t0)
    li      t1, 54                  /* DLL = 54  -> 115200 @ 100 MHz  */
    sw      t1, 0x00(t0)
    li      t1, 0                  /* DLM = 0                        */
    sw      t1, 0x04(t0)
    li      t1, 0x03                /* LCR: 8N1, DLAB=0               */
    sw      t1, 0x0C(t0)

    la      s0, msg

1:  lbu     a0, 0(s0)               /* next char                      */
    beqz    a0, 3f                  /* NUL -> done                    */

2:  lw      t2, 0x14(t0)            /* LSR                            */
    andi    t2, t2, 0x20            /* THR empty?                     */
    beqz    t2, 2b
    sw      a0, 0x00(t0)            /* THR <- char                    */
    addi    s0, s0, 1
    j       1b

3:  j       3b                      /* spin forever                   */

    .section .rodata
msg:
    .asciz  "\r\nAriane on VCK190 alive\r\nBRAM boot OK\r\n"
