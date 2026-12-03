foreach t {1000 5000 20000 100000} {
  run $t
  puts "t=[get_value /tb_vck190/dut/i_ariane/pc_commit] npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] state=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q] arv0=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_valid[0]] arv1=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_valid[1]]"
}
quit
