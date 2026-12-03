create_project temp ./temp_proj -force -part xcvc1902-vsva2197-2MP-e-S
create_ip -name ddr4_pl -vendor xilinx.com -library ip -version 1.0 -module_name test_ddr
report_property [get_ips test_ddr]
close_project
file delete -force ./temp_proj