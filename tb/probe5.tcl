puts [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/(state_q|areq_o.*|dreq_o.*|axi.*)}]
run 20 us
puts "icache state=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q]"
puts "axi_req arvalid=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/axi_req_o]"
puts "icache areq_o=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/areq_o]"
quit
