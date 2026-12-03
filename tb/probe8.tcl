run 2 us
puts "t=2us npc_q=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] dreq_o=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_dreq_o] valid=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_valid_q]"
run 20 us
puts "t=22us npc_q=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] dreq_o=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_dreq_o] valid=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_valid_q] instr_valid=[get_value /tb_vck190/dut/i_ariane/i_frontend/instruction_valid]"
puts "bht/btb pred=[get_value /tb_vck190/dut/i_ariane/i_frontend/btb_prediction]"
quit
