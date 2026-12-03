puts "=== uart-related ==="
puts [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane_peripherals/[^ ]*uart[^ ]*}]
puts "=== gen blocks ==="
puts [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane_peripherals/gen_[^ ]*}]
quit
