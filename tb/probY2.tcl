run 2500ns
for {set i 0} {$i < 16} {incr i} {
  run 100ns
  puts "i=$i st=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q] npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] data=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/dreq_o] pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack]"
}
quit
