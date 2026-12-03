# versal_ddr.tcl - Generate DDR4 PL IP for VCK190

create_project temp_versal_ddr ./temp_proj -force -part xcvc1902-vsva2197-2MP-e-S

create_ip -name ddr4_pl -vendor xilinx.com -library ip -version 1.0 -module_name versal_ddr

set_property CONFIG.ControllerType {DDR4_SDRAM} [get_ips versal_ddr]
set_property CONFIG.DDR4_MEMORY_SPEEDGRADE {DDR4-3200AC(24-24-24)} [get_ips versal_ddr]
set_property CONFIG.DDR4_INPUT_FREQUENCY {200.000} [get_ips versal_ddr]
set_property CONFIG.DDR4_FREQ_SEL {SYS_CLK_FROM_MEMORY_CLK} [get_ips versal_ddr]
set_property CONFIG.DDR4_MCS_ECC {true} [get_ips versal_ddr]

generate_target all [get_ips versal_ddr]

# Create ip directory and copy XCI there (matches Makefile expectation)
file mkdir ./ip
file copy -force ./temp_proj/temp_versal_ddr.srcs/sources_1/ip/versal_ddr/versal_ddr.xci ./ip/versal_ddr.xci

close_project
file delete -force ./temp_proj

puts "Versal DDR4 PL IP generated: ./ip/versal_ddr.xci"