run 2 us
foreach n {/tb_vck190/dut/i_ariane/clk_i /tb_vck190/dut/i_ariane/rst_ni /tb_vck190/dut/i_ariane/i_frontend/clk_i /tb_vck190/dut/i_ariane/i_frontend/rst_ni /tb_vck190/dut/i_ariane/i_frontend/boot_addr_i /tb_vck190/dut/i_ariane/i_frontend/flush_i /tb_vck190/dut/i_ariane/i_frontend/icache_dreq_o} {
  puts "$n = [get_value $n]"
}
quit
