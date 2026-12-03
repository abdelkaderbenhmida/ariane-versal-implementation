# xlnx_axi_quad_spi.tcl - Generate AXI Quad SPI IP

set partNumber xcvc1902-vsva2197-2MP-e-S

create_project xlnx_axi_quad_spi ./temp_proj -force -part $partNumber

set ipName xlnx_axi_quad_spi

create_ip -name axi_quad_spi -vendor xilinx.com -library ip -module_name $ipName
set_property -dict [list \
    CONFIG.C_USE_STARTUP {0} \
    CONFIG.C_SCK_RATIO {4} \
    CONFIG.C_FIFO_DEPTH {256} \
    CONFIG.C_TYPE_OF_AXI4_INTERFACE {1} \
    CONFIG.C_S_AXI4_ID_WIDTH {0} \
] [get_ips $ipName]

generate_target all [get_ips $ipName]

file mkdir ./ip
file copy -force ./temp_proj/xlnx_axi_quad_spi.srcs/sources_1/ip/xlnx_axi_quad_spi/xlnx_axi_quad_spi.xci ./ip/xlnx_axi_quad_spi.xci

close_project
file delete -force ./temp_proj

puts "AXI Quad SPI IP generated: ./ip/xlnx_axi_quad_spi.xci"