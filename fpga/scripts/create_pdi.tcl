# create_pdi.tcl - Generate Versal PDI from bitstream
# Usage: vivado -source create_pdi.tcl -tclargs output.pdi input.bit
# Replaces write_cfgmem.tcl for Versal boot flow

set pdi_file [lindex $argv 0]
set bit_file [lindex $argv 1]

if {$pdi_file == "" || $bit_file == ""} {
    puts "ERROR: Usage: vivado -source create_pdi.tcl -tclargs output.pdi input.bit"
    exit 1
}

puts "Generating PDI: $pdi_file from bitstream: $bit_file"

# 1. Export hardware platform (XSA) with bitstream
puts "Exporting hardware platform (XSA)..."
write_hw_platform -hw [get_files $bit_file] -include_bit -force ariane.xsa

# 2. Create BIF for bootgen
puts "Creating BIF file..."
set bif_content "the_ROM_image:\n{\n  [bootloader, destination_cpu=pmc] plm.elf\n  [destination_device=pl] [get_property FILE_NAME [get_files $bit_file]]\n  [destination_cpu=pmc] pmc_data.cdo\n}"

# 3. Write BIF file
set bif_file "ariane.bif"
file delete -force $bif_file
set fh [open $bif_file w]
puts $fh $bif_content
close $fh

# 4. Run bootgen to create PDI
puts "Running bootgen..."
exec bootgen -arch versal -image $bif_file -w -o $pdi_file

# 5. Verify PDI exists
if {[file exists $pdi_file]} {
    puts "SUCCESS: PDI created: $pdi_file"
    puts "Size: [file size $pdi_file] bytes"
} else {
    puts "ERROR: PDI generation failed"
    exit 1
}

# 6. Cleanup temporary files
file delete -force ariane.xsa
file delete -force ariane.bif
file delete -force plm.elf
file delete -force pmc_data.cdo

puts "Done."