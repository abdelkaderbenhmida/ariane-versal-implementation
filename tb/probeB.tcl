run 100 ns
puts "100ns ndmreset_n=[get_value /tb_vck190/dut/ndmreset_n] rst_n=[get_value /tb_vck190/dut/rst_n] pll=[get_value /tb_vck190/dut/pll_locked] ndmreset=[get_value /tb_vck190/dut/ndmreset]"
run 150 ns
puts "250ns ndmreset_n=[get_value /tb_vck190/dut/ndmreset_n] rst_n=[get_value /tb_vck190/dut/rst_n] ndmreset=[get_value /tb_vck190/dut/ndmreset]"
run 250 ns
puts "500ns ndmreset_n=[get_value /tb_vck190/dut/ndmreset_n] rst_n=[get_value /tb_vck190/dut/rst_n]"
run 1500 ns
puts "2us npc_q=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] rst_ni=[get_value /tb_vck190/dut/i_ariane/rst_ni]"
quit
