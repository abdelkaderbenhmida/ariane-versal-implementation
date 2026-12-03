run 6 us
puts "tag0=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/tag_rdata[0]]"
puts "data0=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/data_rdata[0]]"
puts "dreq_o=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/dreq_o]"
puts "vaddr_q=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/vaddr_q]"
puts "fe vaddr=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_vaddr_q] data=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_data_q] v=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_valid_q]"
quit
