VIVADO ?= vivado
VIVADOFLAGS ?= -nojournal -mode batch -source scripts/prologue.tcl

work-dir := work-fpga
bit := $(work-dir)/ariane_xilinx.bit
mcs := $(work-dir)/ariane_xilinx.mcs
pdi := $(work-dir)/ariane_xilinx.pdi
ip-dir := xilinx

# Genesys-2 IPs
ips_genesys2 := xlnx_axi_clock_converter.xci  \
                xlnx_axi_dwidth_converter.xci \
                xlnx_axi_quad_spi.xci         \
                xlnx_axi_gpio.xci             \
                xlnx_clk_gen.xci              \
                xlnx_mig_7_ddr3.xci

# VCK190 IPs (Versal) - BRAM build: only SPI flash for boot
ips_vck190 := xlnx_axi_quad_spi.xci
# Note: xlnx_axi_gpio.xci not needed - using custom axi_gpio.sv

# Select IP list based on BOARD
ifeq ($(BOARD),vck190)
    ips := $(ips_vck190)
    project := ariane_vck190
    # For BRAM build: stop at bitstream (no CIPS needed for JTAG programming)
    target := $(bit)
else
    ips := $(ips_genesys2)
    project := ariane_genesys2
    target := $(mcs)
endif

ips := $(addprefix $(work-dir)/, $(ips))
ips-target := $(join $(addsuffix /ip/, $(addprefix $(ip-dir)/, $(basename $(ips)))), $(ips))

all: $(target)

# Generate PDI for VCK190
$(pdi): $(bit)
	$(VIVADO) $(VIVADOFLAGS) -source scripts/create_pdi.tcl -tclargs $@ $^

# Generate MCS for Genesys-2
$(mcs): $(bit)
	$(VIVADO) $(VIVADOFLAGS) -source scripts/write_cfgmem.tcl -tclargs $@ $^

$(bit): $(ips)
	mkdir -p $(work-dir)
	BOARD=$(BOARD) $(VIVADO) $(VIVADOFLAGS) -source scripts/run.tcl
	cp $(project).runs/impl_1/ariane_xilinx_routed.dcp ./$(work-dir)/
	cp $(work-dir)/$(project).pdi ./$(work-dir)/ 2>/dev/null || true

$(ips): %.xci :
	mkdir -p $(work-dir)
	@echo Generating $(@F)
	@cd $(ip-dir)/$(basename $(@F)) && make clean && make
	@cp $(ip-dir)/$(basename $(@F))/ip/$(@F) $@

pdi: $(pdi)
mcs: $(mcs)

program:
	$(VIVADO) $(VIVADOFLAGS) -source scripts/program.tcl

clean:
	rm -rf *.log *.jou *.str *.mif *.xpr $(work-dir) ariane.cache ariane.hw ariane.ip_user_files ariane.xsa ariane.bif *.pdi

.PHONY: all pdi mcs program clean