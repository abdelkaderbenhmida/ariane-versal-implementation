open_checkpoint ariane_vck190.runs/impl_1/ariane_xilinx_routed.dcp
set b [get_cells -hier -filter {REF_NAME =~ RAMB*}]
puts "RAMB cells: [llength $b]"
if {[llength $b]} {
  set c [lindex $b 0]
  puts "First RAMB: $c"
  foreach p {INIT_00 INIT_01 INIT_02} {
    if {![catch {get_property $p $c} v]} { puts "$p=$v" }
  }
}
set u [get_cells -hier -filter {REF_NAME =~ URAM*}]
puts "URAM cells: [llength $u]"
