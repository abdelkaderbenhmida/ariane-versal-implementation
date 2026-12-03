run 3 us
puts "boot_mem0=[get_value /tb_vck190/dut/i_bootrom/mem[0]]"
puts "boot_mem1=[get_value /tb_vck190/dut/i_bootrom/mem[1]]"
puts "boot_rdata=[get_value /tb_vck190/dut/i_bootrom/rdata_o] boot_addrq=[get_value /tb_vck190/dut/i_bootrom/addr_q]"
puts "rom_req=[get_value /tb_vck190/dut/rom_req] rom_addr=[get_value /tb_vck190/dut/rom_addr] rom_rdata=[get_value /tb_vck190/dut/rom_rdata]"
run 7 us
puts "pc=[get_value /tb_vck190/dut/i_ariane/pc_commit] ack=[get_value /tb_vck190/dut/i_ariane/commit_ack] npc=[get_value /tb_vck190/dut/i_ariane/i_frontend/npc_q]"
puts "fe_iv=[get_value /tb_vck190/dut/i_ariane/i_frontend/instruction_valid] fe_fev=[get_value /tb_vck190/dut/i_ariane/i_frontend/fetch_entry_valid_o]"
quit
