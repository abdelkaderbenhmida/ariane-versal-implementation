puts [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane/pc.*}]
puts [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane/.*commit.*}]
run 1 us
puts "clk=[get_value /tb_vck190/dut/clk] rst_n=[get_value /tb_vck190/dut/rst_n] ndm=[get_value /tb_vck190/dut/ndmreset_n]"
run 10 us
puts "pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack]"
run 10 us
puts "pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack]"
quit
