open_vcd dump.vcd
log_vcd /tb_vck190/sys_clk_p
log_vcd /tb_vck190/dut/clk
log_vcd /tb_vck190/dut/rst_n
log_vcd /tb_vck190/dut/ndmreset_n
log_vcd /tb_vck190/dut/i_ariane.pc_commit
log_vcd /tb_vck190/dut/i_ariane.commit_ack
log_vcd /tb_vck190/uart_tx
run 20 us
close_vcd
