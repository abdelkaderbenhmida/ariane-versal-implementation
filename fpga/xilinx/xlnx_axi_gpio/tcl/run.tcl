# xlnx_axi_gpio.tcl - Generate AXI GPIO IP

set partNumber xcvc1902-vsva2197-2MP-e-S

create_project xlnx_axi_gpio ./temp_proj -force -part $partNumber

set ipName xlnx_axi_gpio

create_ip -name axi_gpio -vendor xilinx.com -library ip -module_name $ipName
set_property -dict [list \
    CONFIG.C_GPIO_WIDTH {8} \
    CONFIG.C_GPIO2_WIDTH {8} \
    CONFIG.C_IS_DUAL {1} \
    CONFIG.C_ALL_INPUTS_2 {1} \
    CONFIG.C_INTERRUPT_PRESENT {0} \
] [get_ips $ipName]

generate_target all [get_ips $ipName]

file mkdir ./ip
file copy -force ./temp_proj/xlnx_axi_gpio.srcs/sources_1/ip/xlnx_axi_gpio/xlnx_axi_gpio.xci ./ip/xlnx_axi_gpio.xci

close_project
file delete -force ./temp_proj

puts "AXI GPIO IP generated: ./ip/xlnx_axi_gpio.xci"