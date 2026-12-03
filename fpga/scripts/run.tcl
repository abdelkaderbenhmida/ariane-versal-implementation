# Copyright 2018 ETH Zurich and University of Bologna.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#       http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Author: Florian Zaruba <zarubaf@iis.ee.ethz.ch>

# Board selection via BOARD environment variable: genesys2 or vck190
if {![info exists ::env(BOARD)]} {
    puts "ERROR: BOARD environment variable not set (genesys2 or vck190)"
    exit 1
}

if {$::env(BOARD) eq "genesys2"} {
    # Genesys-2 specific IPs
    read_ip xilinx/xlnx_mig_7_ddr3/ip/xlnx_mig_7_ddr3.xci
    read_ip xilinx/xlnx_clk_gen/ip/xlnx_clk_gen.xci
    read_ip xilinx/xlnx_axi_dwidth_converter/ip/xlnx_axi_dwidth_converter.xci
    read_ip xilinx/xlnx_axi_clock_converter/ip/xlnx_axi_clock_converter.xci
    read_ip xilinx/xlnx_axi_quad_spi/ip/xlnx_axi_quad_spi.xci

    set project "ariane_genesys2"
    add_files -fileset constrs_1 -norecurse constraints/genesys-2.xdc

    read_verilog -sv {src/genesysii.svh}
    set file "src/genesysii.svh"

} elseif {$::env(BOARD) eq "vck190"} {
    # VCK190 specific IPs (Versal) - BRAM build: only SPI flash
    read_ip xilinx/xlnx_axi_quad_spi/ip/xlnx_axi_quad_spi.xci

    set project "ariane_vck190"
    add_files -fileset constrs_1 -norecurse constraints/vck190.xdc

    read_verilog -sv {src/vck190.svh}
    set file "src/vck190.svh"

} else {
    puts "ERROR: Unknown BOARD: $::env(BOARD) (must be genesys2 or vck190)"
    exit 1
}

# Include board define as global header
set file_obj [get_files -of_objects [get_filesets sources_1] [list "*$file"]]
set_property -dict { file_type {Verilog Header} is_global_include 1} -objects $file_obj

# Add all RTL sources (from main src/ directory)
add_files -fileset sources_1 -norecurse {
    ../src/alu.sv
    ../src/amo_buffer.sv
    ../src/ariane_regfile_ff.sv
    ../src/ariane_regfile.sv
    ../src/ariane.sv
    ../src/axi_adapter.sv
    ../src/axi_adapter2.sv
    ../src/axi_node/axi_node_wrap_with_slices.sv
    ../src/branch_unit.sv
    ../src/cache_subsystem/amo_alu.sv
    ../src/cache_subsystem/cache_ctrl.sv
    ../src/cache_subsystem/miss_handler.sv
    ../src/cache_subsystem/tag_cmp.sv
    ../src/cache_subsystem/std_cache_subsystem.sv
    ../src/cache_subsystem/std_icache.sv
    ../src/cache_subsystem/std_nbdcache.sv
    ../src/clint/axi_lite_interface.sv
    ../src/clint/clint.sv
    ../src/compressed_decoder.sv
    ../src/commit_stage.sv
    ../src/controller.sv
    ../src/csr_buffer.sv
    ../src/csr_regfile.sv
    ../src/decoder.sv
    ../src/debug/debug_rom/debug_rom.sv
    ../src/debug/dm_csrs.sv
    ../src/debug/dm_mem.sv
    ../src/debug/dm_pkg.sv
    ../src/debug/dm_top.sv
    ../src/debug/dmi_cdc.sv
    ../src/debug/dmi_jtag.sv
    ../src/debug/dmi_jtag_tap.sv
    ../src/debug/dm_sba.sv
    ../src/debug/dmi_jtag_tap.sv
    ../src/ex_stage.sv
    ../src/frontend/btb.sv
    ../src/frontend/bht.sv
    ../src/frontend/frontend.sv
    ../src/frontend/instr_scan.sv
    ../src/frontend/ras.sv
    ../src/fpu_wrap.sv
    ../src/id_stage.sv
    ../src/instr_realigner.sv
    ../src/issue_read_operands.sv
    ../src/issue_stage.sv
    ../src/load_store_unit.sv
    ../src/load_unit.sv
    ../src/mmu.sv
    ../src/mult.sv
    ../src/multiplier.sv
    ../src/perf_counters.sv
    ../src/ptw.sv
    ../src/re_name.sv
    ../src/scoreboard.sv
    ../src/serdiv.sv
    ../src/store_buffer.sv
    ../src/store_unit.sv
    ../src/tlb.sv
    ../src/util/rstgen.sv
    ../src/util/cluster_clock_inverter.sv
    ../src/util/pulp_clock_mux2.sv
    ../src/util/cdc_2phase.sv
    ../src/util/fifo_v2.sv
    ../src/util/fifo.sv
    ../src/util/apb_to_reg.sv
    ../src/plic/plic.sv
    ../src/plic/plic_interface.sv
    ../src/plic/plic_gateway.sv
    ../src/plic/plic_target_slice.sv
    ../src/plic/plic_comparator.sv
    ../src/plic/plic_find_max.sv
    ../src/plic/plic_claim_complete_tracker.sv
    ../src/util/lzc.sv
    ../src/util/pipe_reg_simple.sv
    ../src/util/sram.sv
    ../src/util/lfsr_8bit.sv
    ../src/util/fifo_v3.sv
    ../src/util/stream_arbiter.sv
    ../src/util/stream_arbiter_flushable.sv
    ../src/util/rr_arb_tree.sv
    ../src/util/stream_mux.sv
    ../src/util/stream_demux.sv
    ../src/util/sync.sv
    ../src/util/sync_wedge.sv
    ../src/util/pulp_clock_gating.sv
    ../src/util/tc_clk.sv
    ../src/util/axi_dwidth_converter.sv
    ../src/util/axi_gpio.sv
    ../src/util/reg_intf.sv
    ../src/axi_slice/src/axi_slice.sv
    ../src/axi_slice/src/axi_single_slice.sv
    ../src/axi_slice/src/axi_aw_buffer.sv
    ../src/axi_slice/src/axi_ar_buffer.sv
    ../src/axi_slice/src/axi_w_buffer.sv
    ../src/axi_slice/src/axi_r_buffer.sv
    ../src/axi_slice/src/axi_b_buffer.sv
    ../src/axi_slice/src/axi_slice_wrap.sv
    ../src/util/axi_slave_connect.sv
    ../src/util/axi_slave_connect_rev.sv
    ../src/util/axi_master_connect.sv
    ../src/util/axi_master_connect_rev.sv
    ../src/fpga-support/rtl/SyncSpRamBeNx64.sv
    ../src/axi2apb/src/axi2apb_64_32.sv
    ../src/apb_uart/src/apb_uart.sv
    ../src/apb_uart/src/apb_uart_wrap.sv
    ../src/apb_uart/src/slib_clock_div.sv
    ../src/apb_uart/src/slib_counter.sv
    ../src/apb_uart/src/slib_edge_detect.sv
    ../src/apb_uart/src/slib_fifo.sv
    ../src/apb_uart/src/slib_input_filter.sv
    ../src/apb_uart/src/slib_input_sync.sv
    ../src/apb_uart/src/slib_mv_filter.sv
    ../src/apb_uart/src/uart_baudgen.sv
    ../src/apb_uart/src/uart_interrupt.sv
    ../src/apb_uart/src/uart_receiver.sv
    ../src/apb_uart/src/uart_transmitter.sv
    ../src/axi_mem_if/src/axi2mem.sv
    src/min_cips/min_cips_wrapper.v
    src/min_cips/min_cips.v
    src/min_cips/min_cips_cips_0.v
    src/min_cips/bd_f9af.v
    src/min_cips/bd_f9af_pspmc_0_0.v
    src/min_cips/pspmc_v1_4_8.v
    ../tb/ariane_soc_pkg.sv
    ../include/ariane_pkg.sv
    ../include/ariane_axi_pkg.sv
    ../include/axi_intf.sv
    ../include/axi_pkg.sv
    ../include/riscv_pkg.sv
    ../include/std_cache_pkg.sv
    ../include/serpent_cache_pkg.sv
    ../src/util/instruction_tracer_pkg.sv
    ../src/util/instruction_tracer_if.sv
}

# Simulation-only sources
add_files -fileset sim_1 -norecurse {
    ../tb/ariane_soc_pkg.sv
    ../tb/boot.hex
    ../tb/ariane_testharness.sv
    ../tb/ariane_tb.sv
    ../tb/common/core_mem.sv
    ../tb/common/dp_ram.sv
    ../tb/common/mock_uart.sv
    ../tb/common/SimDTM.sv
    ../tb/common/SimJTAG.sv
    ../tb/common/tb.svh
    ../tb/common/string_buffer.svh
    ../tb/common/uart.sv
    ../tb/dpi/bootrom.h
    ../tb/dpi/elfloader.cc
    ../tb/dpi/msim_helper.cc
    ../tb/dpi/msim_helper.h
    ../tb/dpi/remote_bitbang.cc
    ../tb/dpi/remote_bitbang.h
    ../tb/dpi/SimDTM.cc
    ../tb/dpi/SimJTAG.cc
    ../tb/dpi/verilator.h
}

# VCK190-specific testbench top (uses the BRAM/UART boot path, not the
# Genesys/VCU118 DDR testharness above)
if {$::env(BOARD) eq "vck190"} {
    add_files -fileset sim_1 -norecurse {
        ../tb/tb_vck190.sv
    }
    set_property top tb_vck190 [get_filesets sim_1]
    # XSIM: skip SVA constructs XSIM's elaborator doesn't support (see rr_arb_tree.sv).
    # VCK190_SIM: tb_vck190.sv/ariane_xilinx.sv sim-only branches.
    set_property verilog_define {XSIM VCK190_SIM} [get_filesets sim_1]
}

# FPGA-specific sources
add_files -fileset sources_1 -norecurse {
    src/ariane_xilinx.sv
    src/ariane_peripherals_xilinx.sv
    src/fan_ctrl.sv
    src/bootrom/bootrom.sv
}

# Include board define as global header
set file_obj [get_files -of_objects [get_filesets sources_1] [list "*$file"]]
set_property -dict { file_type {Verilog Header} is_global_include 1} -objects $file_obj

# Generate IP output products BEFORE compile order is computed, so the IP
# RTL/netlists are part of the source list during elaboration.
generate_target all [get_ips]

# Set hierarchy update mode to manual to avoid top module issues
set_property source_mgmt_mode None [current_project]

# Top module is always ariane_xilinx
set_property top ariane_xilinx [current_fileset]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

# Constraints
if {$::env(BOARD) eq "vck190"} {
    add_files -fileset constrs_1 -norecurse constraints/vck190.xdc
} else {
    add_files -fileset constrs_1 -norecurse constraints/$project.xdc
}

# Synthesis
synth_design -rtl -name rtl_1

launch_runs synth_1
wait_on_run synth_1
open_run synth_1

# Optional early exit: used to verify BRAM inference / memory preload without
# paying for implementation.  SYNTH_ONLY=1 make
if {[info exists ::env(SYNTH_ONLY)]} {
    exec mkdir -p reports
    report_utilization -hierarchical -file reports/${project}.synth_utilization.rpt
    set ramb [get_cells -hier -filter {REF_NAME =~ RAMB*}]
    set uram [get_cells -hier -filter {REF_NAME =~ URAM*}]
    puts "SYNTH_ONLY: RAMB=[llength $ramb] URAM=[llength $uram]"
    if {[llength $ramb]} {
        set c [lindex $ramb 0]
        if {![catch {get_property INIT_00 $c} v]} {
            puts "SYNTH_ONLY: first RAMB INIT_00=$v"
        }
    }
    close_project
    exit 0
}

exec mkdir -p reports/
exec rm -rf reports/*

check_timing -verbose                                                   -file reports/$project.check_timing.rpt
report_timing -max_paths 100 -nworst 100 -delay_type max -sort_by slack -file reports/$project.timing_WORST_100.rpt
report_timing -nworst 1 -delay_type max -sort_by group                  -file reports/$project.timing.rpt
report_utilization -hierarchical                                        -file reports/$project.utilization.rpt
report_cdc                                                              -file reports/$project.cdc.rpt
report_clock_interaction                                                -file reports/$project.clock_interaction.rpt

# Implementation with RuntimeOptimized directive
set_property "steps.place_design.args.directive" "RuntimeOptimized" [get_runs impl_1]
set_property "steps.route_design.args.directive" "RuntimeOptimized" [get_runs impl_1]

launch_runs impl_1
wait_on_run impl_1

# Waive CIPS-2 DRC (Versal CIPS exists check) for PL-only BRAM build
set_property SEVERITY Warning [get_drc_checks CIPS-2]

# Implementation is already complete (cached), open and generate device image
open_run impl_1

# Generate PDI (device image) - required for Versal instead of write_bitstream
write_device_image -force work-fpga/${project}.pdi

# Output Verilog netlist + SDC for timing simulation
write_verilog -force -mode funcsim work-fpga/${project}_funcsim.v
write_verilog -force -mode timesim work-fpga/${project}_timesim.v
write_sdf     -force work-fpga/${project}_timesim.sdf

# Post-implementation reports
exec mkdir -p reports/
exec rm -rf reports/*
check_timing                                                              -file reports/${project}.check_timing.rpt
report_timing -max_paths 100 -nworst 100 -delay_type max -sort_by slack   -file reports/${project}.timing_WORST_100.rpt
report_timing -nworst 1 -delay_type max -sort_by group                    -file reports/${project}.timing.rpt
report_utilization -hierarchical                                          -file reports/${project}.utilization.rpt