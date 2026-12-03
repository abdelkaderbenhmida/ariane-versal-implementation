## VCK190 Constraints File - BRAM Build
## Based on board file: xilinx.com:vck190:part0:3.4
## Device: VC1902-VSVA2197-2MP-e-S

## ============================================================
## System Clock (Si5332 on DDR4 SMA connector, AE42/AF43)
## Programmable via I2C, default 200 MHz, LVDS15
## ============================================================
set_property -dict {PACKAGE_PIN AE42  IOSTANDARD LVDS15} [get_ports sys_clk_p]
set_property -dict {PACKAGE_PIN AF43  IOSTANDARD LVDS15} [get_ports sys_clk_n]
create_clock -name sys_clk -period 5.000 [get_ports sys_clk_p]

## ============================================================
## CPU Reset (GPIO_PB0 - push button, G37)
## ============================================================
set_property -dict {PACKAGE_PIN G37  IOSTANDARD LVCMOS18} [get_ports cpu_resetn]
set_property PULLUP true [get_ports cpu_resetn]

## ============================================================
## PL UART -> on-board CP2105 USB-to-UART bridge (component uart2_bank306)
##   TX = L33 (uart2_bank306_tx, PL -> bridge)
##   RX = K33 (uart2_bank306_rx, bridge -> PL)
## Appears on the host as /dev/ttyUSB* (second CP2105 channel)
## ============================================================
set_property -dict {PACKAGE_PIN L33  IOSTANDARD LVCMOS18} [get_ports uart_tx]
set_property -dict {PACKAGE_PIN K33  IOSTANDARD LVCMOS18} [get_ports uart_rx]

## ============================================================
## User LEDs (4 LEDs available)
## ============================================================
set_property -dict {PACKAGE_PIN H34  IOSTANDARD LVCMOS18} [get_ports {led[0]}]
set_property -dict {PACKAGE_PIN J33  IOSTANDARD LVCMOS18} [get_ports {led[1]}]
set_property -dict {PACKAGE_PIN K36  IOSTANDARD LVCMOS18} [get_ports {led[2]}]
set_property -dict {PACKAGE_PIN L35  IOSTANDARD LVCMOS18} [get_ports {led[3]}]

## ============================================================
## Push Button (1 usable as GPIO)
## GPIO_PB0 (G37) is wired to cpu_resetn above and cannot also be read as btn.
## GPIO_PB1 (G36) is the only button exposed as a GPIO input.
## ============================================================
set_property -dict {PACKAGE_PIN G36  IOSTANDARD LVCMOS18} [get_ports {btn}]
set_property PULLUP true [get_ports {btn}]

## ============================================================
## JTAG - use BSCANE2 primitive (dedicated pins, not PL fabric)
## Remove fabric JTAG ports from design; use dmi_jtag BSCANE2 version
## ============================================================

## ============================================================
## Power Budget (VCK190 max 125W)
## ============================================================
set_operating_conditions -design_power_budget 125