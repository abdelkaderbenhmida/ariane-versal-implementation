create_project temp ./temp_proj -force -part xcvc1902-vsva2197-2MP-e-S
create_ip -name clk_wizard -vendor xilinx.com -library ip -version 1.0 -module_name test_clk
report_property [get_ips test_clk]
close_project
file delete -force ./temp_proj