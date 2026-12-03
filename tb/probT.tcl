for {set i 0} {$i < 16} {incr i} {
  run 250ns
  puts "i=$i st=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q] own7=[get_value /tb_vck190/dut/i_axi_xbar/rd_owned[7]] rv7=[get_value /tb_vck190/dut/i_axi_xbar/m_r_valid[7]] rl7=[get_value /tb_vck190/dut/i_axi_xbar/m_r_last[7]] rdy7=[get_value /tb_vck190/dut/i_axi_xbar/m_r_ready[7]] ics_rv=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/axi_resp_i.r_valid] rom_req=[get_value /tb_vck190/dut/rom_req]"
}
quit
