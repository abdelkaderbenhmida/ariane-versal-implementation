for {set i 0} {$i < 20} {incr i} {
  run 5us
  puts "t=$i st=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q] npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] bram=[get_value /tb_vck190/dut/bram_req] baddr=[get_value /tb_vck190/dut/bram_addr] utx=[get_value /tb_vck190/uart_tx]"
}
quit
