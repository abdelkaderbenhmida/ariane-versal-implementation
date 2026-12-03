run 2 us
foreach n {/tb_vck190/dut/clk /tb_vck190/dut/rst_n /tb_vck190/dut/ndmreset_n /tb_vck190/dut/pll_locked} {
  puts "$n = [get_value $n]"
}
run 50 us
puts "--- after 52us ---"
foreach n {/tb_vck190/uart_tx /tb_vck190/dut/clk /tb_vck190/dut/rst_n} { puts "$n = [get_value $n]" }
quit
