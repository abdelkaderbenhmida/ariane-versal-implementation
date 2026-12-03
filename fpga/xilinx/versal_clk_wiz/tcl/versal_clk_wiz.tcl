# versal_clk_wiz.tcl - DISABLED - using simple clock divider in RTL instead
# The clock wizard IP parameters are disabled after creation.
# We use a simple /2 divider in ariane_xilinx.sv to get 100 MHz from 200 MHz sys_clk.

puts "Clock wizard disabled - using RTL clock divider"
exit 0