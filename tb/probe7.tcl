puts [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane/i_[a-z_]*/?$}]
puts "---frontend children---"
puts [lrange [get_objects -quiet -regexp {/tb_vck190/dut/i_ariane/i_frontend/.*}] 0 40]
quit
