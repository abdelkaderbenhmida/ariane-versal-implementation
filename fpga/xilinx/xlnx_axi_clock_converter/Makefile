VIVADO ?= vivado
VIVADOFLAGS ?= -nojournal -mode batch -source

IP_NAME = xlnx_axi_clock_converter
IP_DIR = $(CURDIR)

all: $(IP_DIR)/$(IP_NAME).xci

$(IP_DIR)/$(IP_NAME).xci: $(IP_DIR)/tcl/run.tcl
	@echo "Generating $(IP_NAME) IP..."
	@cd $(IP_DIR) && $(VIVADO) $(VIVADOFLAGS) tcl/run.tcl

clean:
	rm -rf $(IP_DIR)/$(IP_NAME) $(IP_DIR)/*.log $(IP_DIR)/*.jou $(IP_DIR)/temp_proj

.PHONY: all clean