# xlnx_axi_clock_converter.tcl - Generate AXI Clock Converter IP

set partNumber xcvc1902-vsva2197-2MP-e-S

create_project xlnx_axi_clock_converter ./temp_proj -force -part $partNumber

set ipName xlnx_axi_clock_converter

create_ip -name axi_clock_converter -vendor xilinx.com -library ip -module_name $ipName

set_property -dict [list \
    CONFIG.ADDR_WIDTH {64} \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.ID_WIDTH {5} \
] [get_ips $ipName]

generate_target all [get_ips $ipName]

file copy -force ./temp_proj/temp_proj.srcs/sources_1/ip/xlnx_axi_clock_converter/xlnx_axi_clock_converter.xci ./xlnx_axi_clock_converter.xci

close_project
file delete -force ./temp_proj

puts "AXI Clock Converter IP generated: ./xlnx_axi_clock_converter.xci"