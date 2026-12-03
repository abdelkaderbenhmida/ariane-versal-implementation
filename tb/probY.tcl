run 5 us
puts "rom_req=[get_value /tb_vck190/dut/rom_req] rom_addr=[get_value /tb_vck190/dut/rom_addr] rom_rdata=[get_value /tb_vck190/dut/rom_rdata]"
puts "bootrom addr_q=[get_value /tb_vck190/dut/i_bootrom/addr_q] rdata=[get_value /tb_vck190/dut/i_bootrom/rdata_o]"
puts "icache state=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q]"
puts "axi_req=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/axi_req_o]"
puts "axi_rsp=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/axi_resp_i]"
puts "fe instr_valid=[get_value /tb_vck190/dut/i_ariane/i_frontend/instruction_valid] fe_valid=[get_value /tb_vck190/dut/i_ariane/i_frontend/fetch_entry_valid_o]"
run 10 us
puts "--- 15us ---"
puts "pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q] icache_state=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q]"
puts "rom_req=[get_value /tb_vck190/dut/rom_req] rom_addr=[get_value /tb_vck190/dut/rom_addr] rom_rdata=[get_value /tb_vck190/dut/rom_rdata]"
quit
