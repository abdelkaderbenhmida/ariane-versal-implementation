# -----------------------------------------------------------------------------
# fix_gui_project.tcl
#
# Repairs the Vivado GUI project after sources were added manually.
#
# Problem this fixes:
#   Several real SystemVerilog sources (ariane_pkg.sv, axi_pkg.sv, axi_intf.sv,
#   dm_pkg.sv, ariane_soc_pkg.sv, reg_intf.sv, ...) had been flagged as
#   "Verilog Header". Vivado then parses them in Verilog-95/2001 mode, where
#   `package` and `interface` do not exist, producing errors such as:
#       [Synth 8-8896] 'package' is an unknown type
#       [Synth 8-8891] '<CONST>' is already declared
#       [Synth 8-10307] Verilog 2000 keyword 'unsigned' used in incorrect context
#
# Usage (Vivado Tcl console, working directory = <repo>/fpga):
#       source scripts/fix_gui_project.tcl
#
# Then run synthesis from the Flow Navigator.
# -----------------------------------------------------------------------------

set fs sources_1

if {[catch {current_project} prj]} {
    error "No project open. Open ariane_vck190.xpr first."
}
puts "INFO: project = [get_property NAME $prj]"

# --- 1. Reference file_type value, taken from a known-good .sv source --------
set ref [get_files -quiet -of_objects [get_filesets $fs] *ariane_xilinx.sv]
if {[llength $ref] == 0} {
    error "ariane_xilinx.sv not found in sources_1 - project is not the Ariane project"
}
set sv_type [get_property file_type [lindex $ref 0]]
puts "INFO: reference file_type for .sv = '$sv_type'"

# --- 2. Every .sv -> SystemVerilog source, not a header ----------------------
set fixed 0
foreach f [get_files -of_objects [get_filesets $fs]] {
    if {[string match "*.sv" $f]} {
        catch { set_property file_type $sv_type $f }
        catch { set_property is_global_include 0 $f }
        incr fixed
    }
}
puts "INFO: normalised $fixed SystemVerilog sources"

# --- 3. Only the board define file stays a global Verilog header -------------
foreach f [get_files -of_objects [get_filesets $fs]] {
    if {[string match "*.svh" $f]} {
        catch { set_property file_type {Verilog Header} $f }
        catch { set_property is_global_include 1 $f }
        puts "INFO: global header kept: [file tail $f]"
    }
}

# --- 4. IP: make sure the quad-SPI core is a real IP with products ----------
set xci [get_files -quiet -of_objects [get_filesets $fs] *xlnx_axi_quad_spi.xci]
set ips [get_ips -quiet]
puts "INFO: IPs currently in project: [llength $ips] -> $ips"

if {[llength $ips] == 0 && [llength $xci] > 0} {
    # .xci was added as a plain file; re-add it through read_ip
    puts "INFO: re-importing quad SPI .xci via read_ip"
    set xci_path [get_property FILE_NAME [lindex $xci 0]]
    remove_files -fileset $fs [lindex $xci 0]
    read_ip $xci_path
    set ips [get_ips -quiet]
}

if {[llength $ips] > 0} {
    puts "INFO: generating IP output products for $ips"
    generate_target all $ips
    puts "INFO: IP products done"
} else {
    puts "WARNING: no IP in project. If synthesis reports"
    puts "WARNING: 'Could not find module xlnx_axi_quad_spi', run:"
    puts "WARNING:   read_ip xilinx/xlnx_axi_quad_spi/ip/xlnx_axi_quad_spi.xci"
    puts "WARNING:   generate_target all \[get_ips\]"
}

# --- 5. Top, compile order ---------------------------------------------------
set_property source_mgmt_mode None [current_project]
set_property top ariane_xilinx [current_fileset]
update_compile_order -fileset $fs
catch { update_compile_order -fileset sim_1 }

puts "INFO: top module = [get_property top [current_fileset]]"
puts "INFO: DONE. Now click Run Synthesis."
