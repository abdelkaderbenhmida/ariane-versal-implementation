#!/bin/bash
# Clean XSIM compile of the Ariane VCK190 port.
# Replaces the old compile_all.tcl, whose file list was duplicated 4x
# (causing bogus "already declared" errors) and which never compiled
# ariane_regfile_ff.sv (the file that actually defines `ariane_regfile`).
set -u
export VIVADO=/data/Xilinx/2026.1/Vivado
export PATH=$VIVADO/bin:$PATH
cd "$(dirname "$0")" || exit 1

LOG=compile.log
rm -rf xsim.dir xvlog.pb xvlog.log .Xil
: > "$LOG"

R=..
PKGS="
$R/tb/ariane_soc_pkg.sv
$R/include/riscv_pkg.sv
$R/include/axi_pkg.sv
$R/src/debug/dm_pkg.sv
$R/include/ariane_pkg.sv
$R/include/ariane_axi_pkg.sv
$R/include/axi_intf.sv
$R/include/std_cache_pkg.sv
$R/include/serpent_cache_pkg.sv
$R/src/util/instruction_tracer_pkg.sv
"

RTL="
$R/src/fpga-support/rtl/SyncSpRamBeNx64.sv
$R/src/util/sram.sv
$R/src/axi_mem_if/src/axi2mem.sv
$R/src/util/fifo_v2.sv
$R/src/util/fifo.sv
$R/src/util/fifo_v3.sv
$R/src/util/reg_intf.sv
$R/src/util/stream_arbiter.sv
$R/src/util/stream_arbiter_flushable.sv
$R/src/util/rr_arb_tree.sv
$R/src/util/stream_mux.sv
$R/src/util/stream_demux.sv
$R/src/util/axi_master_connect.sv
$R/src/util/axi_master_connect_rev.sv
$R/src/util/axi_slave_connect.sv
$R/src/util/axi_slave_connect_rev.sv
$R/src/util/apb_to_reg.sv
$R/src/util/sync.sv
$R/src/util/sync_wedge.sv
$R/src/util/pulp_clock_gating.sv
$R/src/util/tc_clk.sv
$R/src/util/rstgen.sv
$R/src/util/pipe_reg_simple.sv
$R/src/util/lzc.sv
$R/src/util/lfsr_8bit.sv
$R/src/util/cdc_2phase.sv
$R/src/util/cluster_clock_inverter.sv
$R/src/util/pulp_clock_mux2.sv
$R/src/util/instruction_tracer_if.sv
$R/src/util/axi_dwidth_converter.sv
$R/src/util/axi_gpio.sv
$R/src/apb_uart/src/apb_uart.sv
$R/src/apb_uart/src/apb_uart_wrap.sv
$R/src/apb_uart/src/slib_clock_div.sv
$R/src/apb_uart/src/slib_counter.sv
$R/src/apb_uart/src/slib_edge_detect.sv
$R/src/apb_uart/src/slib_fifo.sv
$R/src/apb_uart/src/slib_input_filter.sv
$R/src/apb_uart/src/slib_input_sync.sv
$R/src/apb_uart/src/slib_mv_filter.sv
$R/src/apb_uart/src/uart_baudgen.sv
$R/src/apb_uart/src/uart_interrupt.sv
$R/src/apb_uart/src/uart_receiver.sv
$R/src/apb_uart/src/uart_transmitter.sv
$R/src/axi2apb/src/axi2apb_64_32.sv
$R/src/axi_slice/src/axi_slice.sv
$R/src/axi_slice/src/axi_single_slice.sv
$R/src/axi_slice/src/axi_aw_buffer.sv
$R/src/axi_slice/src/axi_ar_buffer.sv
$R/src/axi_slice/src/axi_w_buffer.sv
$R/src/axi_slice/src/axi_r_buffer.sv
$R/src/axi_slice/src/axi_b_buffer.sv
$R/src/axi_slice/src/axi_slice_wrap.sv
$R/src/axi_node/axi_node_wrap_with_slices.sv
$R/src/axi_adapter.sv
$R/src/axi_adapter2.sv
$R/src/plic/plic.sv
$R/src/plic/plic_interface.sv
$R/src/plic/plic_gateway.sv
$R/src/plic/plic_target_slice.sv
$R/src/plic/plic_comparator.sv
$R/src/plic/plic_find_max.sv
$R/src/plic/plic_claim_complete_tracker.sv
$R/src/cache_subsystem/std_cache_subsystem.sv
$R/src/cache_subsystem/std_icache.sv
$R/src/cache_subsystem/std_nbdcache.sv
$R/src/cache_subsystem/amo_alu.sv
$R/src/cache_subsystem/cache_ctrl.sv
$R/src/cache_subsystem/miss_handler.sv
$R/src/cache_subsystem/tag_cmp.sv
$R/src/clint/clint.sv
$R/src/clint/axi_lite_interface.sv
$R/src/debug/dm_csrs.sv
$R/src/debug/dm_mem.sv
$R/src/debug/dm_top.sv
$R/src/debug/dm_sba.sv
$R/src/debug/dmi_cdc.sv
$R/src/debug/dmi_jtag.sv
$R/src/debug/dmi_jtag_tap.sv
$R/src/debug/debug_rom/debug_rom.sv
$R/src/frontend/frontend.sv
$R/src/frontend/ras.sv
$R/src/frontend/btb.sv
$R/src/frontend/bht.sv
$R/src/frontend/instr_scan.sv
$R/src/instr_realigner.sv
$R/src/compressed_decoder.sv
$R/src/decoder.sv
$R/src/id_stage.sv
$R/src/re_name.sv
$R/src/scoreboard.sv
$R/src/issue_stage.sv
$R/src/issue_read_operands.sv
$R/src/alu.sv
$R/src/branch_unit.sv
$R/src/csr_buffer.sv
$R/src/mult.sv
$R/src/multiplier.sv
$R/src/serdiv.sv
$R/src/mmu.sv
$R/src/tlb.sv
$R/src/ptw.sv
$R/src/load_unit.sv
$R/src/store_unit.sv
$R/src/store_buffer.sv
$R/src/load_store_unit.sv
$R/src/ex_stage.sv
$R/src/commit_stage.sv
$R/src/amo_buffer.sv
$R/src/fpu_wrap.sv
$R/src/csr_regfile.sv
$R/src/perf_counters.sv
$R/src/controller.sv
$R/src/ariane_regfile.sv
$R/src/ariane_regfile_ff.sv
$R/src/ariane.sv
$R/fpga/src/bootrom/bootrom.sv
"

FPGA="
$R/fpga/src/ariane_peripherals_xilinx.sv
$R/fpga/src/ariane_xilinx.sv
"

TB="
$R/tb/tb_vck190.sv
"

fail() { echo "COMPILE FAILED ($1)"; grep -E "^(ERROR|Error)" "$LOG" | head -20; exit 1; }

echo "== packages =="
xvlog -sv -d XSIM $PKGS >>"$LOG" 2>&1 || fail packages
echo "== rtl =="
xvlog -sv -d XSIM $RTL >>"$LOG" 2>&1 || fail rtl
echo "== vck190 top =="
xvlog -sv -d XSIM -d VCK190 -d VCK190_SIM $FPGA >>"$LOG" 2>&1 || fail fpga
echo "== tb =="
xvlog -sv -d XSIM -d VCK190 -d VCK190_SIM $TB >>"$LOG" 2>&1 || fail tb

echo "COMPILE OK"
grep -cE "^(ERROR|Error)" "$LOG" | xargs echo "error lines:"
