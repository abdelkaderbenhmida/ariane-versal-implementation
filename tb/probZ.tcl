run 5 us
puts "rom_req=[get_value /tb_vck190/dut/rom_req] rom_addr=[get_value /tb_vck190/dut/rom_addr]"
puts "sa0=[get_value /tb_vck190/dut/i_axi_xbar/start_addr_i[0]] sa7=[get_value /tb_vck190/dut/i_axi_xbar/start_addr_i[7]] sa8=[get_value /tb_vck190/dut/i_axi_xbar/start_addr_i[8]]"
puts "ea7=[get_value /tb_vck190/dut/i_axi_xbar/end_addr_i[7]]"
puts "ar_addr_s0=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_addr[0]] s1=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_addr[1]]"
puts "s_ar_valid0=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_valid[0]] s1=[get_value /tb_vck190/dut/i_axi_xbar/s_ar_valid[1]]"
puts "match1_7=[get_value /tb_vck190/dut/i_axi_xbar/ar_match[1][7]] match1_8=[get_value /tb_vck190/dut/i_axi_xbar/ar_match[1][8]]"
puts "gnt7_1=[get_value /tb_vck190/dut/i_axi_xbar/ar_gnt[7][1]] gnt0_1=[get_value /tb_vck190/dut/i_axi_xbar/ar_gnt[0][1]]"
puts "rd_owned0=[get_value /tb_vck190/dut/i_axi_xbar/rd_owned[0]] rd_owned7=[get_value /tb_vck190/dut/i_axi_xbar/rd_owned[7]] rd_busy1=[get_value /tb_vck190/dut/i_axi_xbar/rd_busy[1]]"
quit
