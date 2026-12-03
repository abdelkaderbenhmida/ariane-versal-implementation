run 1 us
puts "rom_req=[get_value /tb_vck190/dut/rom_req] rom_addr=[get_value /tb_vck190/dut/rom_addr] rom_rdata=[get_value /tb_vck190/dut/rom_rdata]"
puts "ic_state=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q] axi_rsp=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/axi_resp_i]"
puts "fe_data=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_data_q] fe_v=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_valid_q] fe_iv=[get_value /tb_vck190/dut/i_ariane/i_frontend/instruction_valid]"
run 2 us
puts "--- 3us ---"
puts "rom_req=[get_value /tb_vck190/dut/rom_req] rom_addr=[get_value /tb_vck190/dut/rom_addr] rom_rdata=[get_value /tb_vck190/dut/rom_rdata]"
puts "fe_data=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_data_q] fe_v=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_valid_q]"
puts "ex_valid=[get_value /tb_vck190/dut/i_ariane/ex_valid] issue=[get_value /tb_vck190/dut/i_ariane/issue_ack]"
quit
