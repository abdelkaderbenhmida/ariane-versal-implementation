run 3 us
puts "mem0=[get_value /tb_vck190/dut/i_bootrom/mem[0]] rd=[get_value /tb_vck190/dut/i_bootrom/rdata_o]"
puts "npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack]"
run 20 us
puts "--- 23us ---"
puts "npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack]"
puts "bram_req=[get_value /tb_vck190/dut/bram_req] addr=[get_value /tb_vck190/dut/bram_addr] rdata=[get_value /tb_vck190/dut/bram_rdata]"
puts "icache_state=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q] arv1=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_valid[1]] ar_addr1=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_addr[1]]"
puts "uart_tx=[get_value /tb_vck190/uart_tx]"
quit
