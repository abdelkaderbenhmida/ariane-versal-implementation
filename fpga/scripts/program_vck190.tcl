# -----------------------------------------------------------------------------
# program_vck190.tcl - program the VCK190 with the Ariane BRAM image
#
# Versal does not use .bit files: the boot image is a .pdi (programmable device
# image), produced by write_device_image.
#
# Usage:
#   vivado -mode batch -source scripts/program_vck190.tcl
#
# The hardware target is auto-detected, so the JTAG cable serial number does
# not have to be hardcoded (the Genesys-2 script hardcodes one).
# -----------------------------------------------------------------------------

set pdi [file normalize work-fpga/ariane_vck190.pdi]
if {![file exists $pdi]} {
    error "PDI not found: $pdi  (run 'make' first)"
}
puts "INFO: programming $pdi"

open_hw_manager

# Start a local hw_server if none is running, then connect
if {[catch {connect_hw_server -url localhost:3121} msg]} {
    puts "INFO: no hw_server on localhost:3121, starting one"
    exec hw_server -d
    after 2000
    connect_hw_server -url localhost:3121
}

set targets [get_hw_targets]
if {[llength $targets] == 0} {
    error "No JTAG target found. Is the VCK190 powered on and the USB-JTAG cable connected?"
}
puts "INFO: targets: $targets"

open_hw_target [lindex $targets 0]

set dev [lindex [get_hw_devices] 0]
current_hw_device $dev
puts "INFO: device: $dev"

# Versal: program the PDI
set_property PROGRAM.FILE $pdi $dev
program_hw_devices $dev
refresh_hw_device -update_hw_probes false $dev

puts "INFO: done. Open the CP2105 second channel at 115200 8N1:"
puts "INFO:   ls /dev/ttyUSB*   then   picocom -b 115200 /dev/ttyUSB1"

close_hw_target
disconnect_hw_server
close_hw_manager
