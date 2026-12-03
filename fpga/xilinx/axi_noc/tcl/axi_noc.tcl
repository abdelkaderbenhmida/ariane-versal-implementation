# axi_noc.tcl - Generate AXI NoC IP for VCK190

create_project temp_axi_noc ./temp_proj -force -part xcvc1902-vsva2197-2MP-e-S

create_ip -name axi_noc -vendor xilinx.com -library ip -version 1.1 -module_name axi_noc

set_property CONFIG.Component_Name {axi_noc} [get_ips axi_noc]
set_property CONFIG.CONTROLLERTYPE {DDR4_SDRAM} [get_ips axi_noc]

generate_target all [get_ips axi_noc]

file mkdir ./ip
file copy -force ./temp_proj/temp_axi_noc.srcs/sources_1/ip/axi_noc/axi_noc.xci ./ip/axi_noc.xci

close_project
file delete -force ./temp_proj

puts "AXI NoC IP generated: ./ip/axi_noc.xci"