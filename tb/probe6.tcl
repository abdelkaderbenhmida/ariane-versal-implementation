puts [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane/i_frontend/(pc_q|state_q|fifo_credits_q|icache_dreq_o|icache_dreq_i|fetch_entry_valid_o|fetch_entry_o)}]
run 20 us
foreach n {/tb_vck190/dut/i_ariane/i_frontend/pc_q /tb_vck190/dut/i_ariane/i_frontend/state_q /tb_vck190/dut/i_ariane/i_frontend/fifo_credits_q} {
  puts "$n = [get_value $n]"
}
puts "dreq_o=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_dreq_o]"
puts "dreq_i=[get_value /tb_vck190/dut/i_ariane/i_frontend/icache_dreq_i]"
quit
