VIVADO ?= vivado
VIVADOFLAGS ?= -nojournal -mode batch -source

IP_NAME = axi_noc
IP_DIR = $(CURDIR)

all: $(IP_DIR)/$(IP_NAME).xci

$(IP_DIR)/$(IP_NAME).xci: $(IP_DIR)/tcl/axi_noc.tcl
	@echo "Generating $(IP_NAME) IP..."
	@cd $(IP_DIR) && $(VIVADO) $(VIVADOFLAGS) tcl/axi_noc.tcl

clean:
	rm -rf $(IP_DIR)/$(IP_NAME) $(IP_DIR)/*.log $(IP_DIR)/*.jou $(IP_DIR)/temp_proj

.PHONY: all clean