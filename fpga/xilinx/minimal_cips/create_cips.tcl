# Create minimal CIPS for Versal (PMC only, no DDRMC/NoC/PL)
create_project min_cips ./temp_proj -force -part xcvc1902-vsva2197-2MP-e-S

# Create block design
create_bd_design "min_cips"

# Add CIPS IP
create_bd_cell -type ip -vlnv xilinx.com:ip:versal_cips:3.4 cips

# Configure CIPS: PMC only, disable everything else
set_property -dict [list \
    CONFIG.DESIGN_MODE {1} \
    CONFIG.PS_BOARD_INTERFACE {Custom} \
    CONFIG.DDR_MEMORY_MODE {Custom} \
    CONFIG.DDR_MEMORY_MODE_1 {Custom} \
    CONFIG.CLOCK_MODE {Custom} \
    CONFIG.DEBUG_MODE {Custom} \
    CONFIG.DEVICE_INTEGRITY_MODE {Custom} \
    CONFIG.IO_CONFIG_MODE {Custom} \
    CONFIG.CPM_CONFIG {CPM_PCIE0_MODES None} \
    CONFIG.PS_PMC_CONFIG {SMON_ALARMS Set_Alarms_On SMON_ENABLE_TEMP_AVERAGING 0 SMON_TEMP_AVERAGING_SAMPLES 0} \
    CONFIG.PS_PMC_CONFIG_APPLIED {0} \
    CONFIG.XRAM_CONFIG {XRAM_USE_S_AXI_XRAM0 0} \
    CONFIG.BOOT_MODE {Custom} \
] [get_bd_cells cips]

# Enable only PMC domain, disable LPD/FPD/PS
set_property CONFIG.CIPS_PMC_ENABLE {1} [get_bd_cells cips]
set_property CONFIG.CIPS_LPD_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.CIPS_FPD_ENABLE {0} [get_bd_cells cips]

# Disable all PS peripherals
set_property CONFIG.PS_UART0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_UART1_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_I2C0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_I2C1_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_SPI0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_SPI1_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_CAN0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_CAN1_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_GEM0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_GEM1_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_GEM2_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_GEM3_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_USB0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_SD0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_SD1_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_QSPI_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_OSPI_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_NAND_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_GPIO_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_PWM0_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_PWM1_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_PWM2_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.PS_PWM3_ENABLE {0} [get_bd_cells cips]

# Disable DDRMC
set_property CONFIG.DDRMC_ENABLE {0} [get_bd_cells cips]
set_property CONFIG.DDRMC1_ENABLE {0} [get_bd_cells cips]

# Disable NoC
set_property CONFIG.NOC_ENABLE {0} [get_bd_cells cips]

# Validate and generate
validate_bd_design
generate_target all [get_files min_cips.bd]

# Export XCI
file mkdir ./ip
file copy -force ./temp_proj/min_cips.gen/sources_1/bd/min_cips/min_cips.xci ./ip/min_cips.xci

close_project
file delete -force ./temp_proj

puts "Minimal CIPS IP generated: ./ip/min_cips.xci"