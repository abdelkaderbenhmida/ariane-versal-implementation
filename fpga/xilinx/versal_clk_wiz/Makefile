VIVADO ?= vivado
VIVADOFLAGS ?= -nojournal -mode batch -source

IP_NAME = versal_clk_wiz
IP_DIR = $(CURDIR)

all: $(IP_DIR)/$(IP_NAME).xci

$(IP_DIR)/$(IP_NAME).xci: $(IP_DIR)/tcl/versal_clk_wiz.tcl
	@echo "Generating $(IP_NAME) IP..."
	@cd $(IP_DIR) && $(VIVADO) $(VIVADOFLAGS) tcl/versal_clk_wiz.tcl

clean:
	rm -rf $(IP_DIR)/$(IP_NAME) $(IP_DIR)/*.log $(IP_DIR)/*.jou $(IP_DIR)/temp_proj

.PHONY: all clean