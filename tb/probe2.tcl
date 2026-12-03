puts "=== clk/rst ==="
foreach n {/tb_vck190/dut/clk /tb_vck190/dut/rst_n /tb_vck190/dut/ndmreset_n /tb_vck190/dut/pll_locked /tb_vck190/dut/test_en} {
  if {[llength [get_objects -quiet $n]] > 0} { puts "$n = [get_value $n]" } else { puts "$n MISSING" }
}
puts "=== pc-ish ==="
puts [get_objects -quiet -regexp {.*pc_commit.*}]
puts [get_objects -quiet -regexp {.*i_ariane/boot_addr.*}]
quit
