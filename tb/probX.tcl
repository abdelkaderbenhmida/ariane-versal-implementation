run 2 us
puts "rst_n=[get_value /tb_vck190/dut/rst_n] ndm=[get_value /tb_vck190/dut/ndmreset_n] clk=[get_value /tb_vck190/dut/clk]"
puts "pc_commit=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack]"
puts "npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q]"
run 20 us
puts "pc_commit=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack]"
puts "npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] uart_tx=[get_value /tb_vck190/uart_tx]"
quit
