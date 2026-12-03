run 6 us
for {set i 0} {$i < 4} {incr i} {
  puts "idx$i tag=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/tag_rdata[$i]] data=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/data_rdata[$i]]"
}
puts "state=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/state_q] areq_req=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/areq_o.fetch_req] areq_v=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/areq_i.fetch_valid]"
puts "dreq_i=[get_value /tb_vck190/dut/i_ariane/i_cache_subsystem/i_icache/dreq_i]"
quit
