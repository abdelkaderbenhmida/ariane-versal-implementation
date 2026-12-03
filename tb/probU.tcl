puts "=== apb uart objects ==="
puts [lrange [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane_peripherals/gen_uart/i_apb_uart/.*}] 0 200]
quit
