create_project temp ./temp_proj -force -part xcvc1902-vsva2197-2MP-e-S
create_ip -name axi_noc -vendor xilinx.com -library ip -version 1.1 -module_name test_noc
report_property [get_ips test_noc]
close_project
file delete -force ./temp_proj