for {set i 0} {$i < 10} {incr i} {
  run 200ns
  puts "i=$i npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] fe_data=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_data_q] fe_v=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_valid_q] iv=[get_value /tb_vck190/dut/i_ariane/i_frontend/instruction_valid] fev=[get_value /tb_vck190/dut/i_ariane/i_frontend/fetch_entry_valid_o] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack] pc=[get_value /tb_vck190/dut/i_ariane/pc_commit]"
}
quit
