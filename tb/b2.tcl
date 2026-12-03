open_vcd b2.vcd
log_vcd /tb_vck190/dut/clk
log_vcd /tb_vck190/uart_tx
run 300 us
close_vcd
quit
