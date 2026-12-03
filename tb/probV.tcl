puts "=== children of i_ariane_peripherals ==="
puts [lrange [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane_peripherals/.*}] 0 120]
quit
