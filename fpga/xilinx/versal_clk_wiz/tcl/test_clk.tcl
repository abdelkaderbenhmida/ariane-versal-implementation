create_project temp_clk_wiz ./temp_proj -force -part xcvc1902-vsva2197-2MP-e-S
create_ip -name clk_wizard -vendor xilinx.com -library ip -version 1.0 -module_name versal_clk_wiz

# Try setting just the basics that work
set_property CONFIG.PRIM_SOURCE {Differential_clock_capable_pin} [get_ips versal_clk_wiz]
set_property CONFIG.CLKIN1_PERIOD {5.0} [get_ips versal_clk_wiz]
set_property CONFIG.CLKOUT_PORT {clk_out1,clk_out2,clk_out3} [get_ips versal_clk_wiz]
set_property CONFIG.CLKOUT_USED {true,true,true,false,false,false,false} [get_ips versal_clk_wiz]
set_property CONFIG.LOCKED_PORT {locked} [get_ips versal_clk_wiz]
set_property CONFIG.RESET_PORT {reset} [get_ips versal_clk_wiz]

generate_target all [get_ips versal_clk_wiz]

# Keep project for inspection
