# Building Ariane for VCK190

## Prerequisites
- Vivado 2024.1 or later
- Vitis 2024.1 or later (for PDI generation)
- VCK190 board files installed in Vivado (xilinx.com:vck190:part0:1.0)

## Quick Start

```bash
cd /home/gadour/Desktop/ariane_versal/fpga

# Generate IPs (run once)
make -C xilinx/versal_cips
make -C xilinx/axi_noc
make -C xilinx/versal_clk_wiz
make -C xilinx/xlnx_axi_clock_converter
make -C xilinx/xlnx_axi_gpio
make -C xilinx/xlnx_axi_quad_spi

# Build for VCK190 (generates PDI)
BOARD=vck190 make

# Or build for Genesys-2 (generates MCS)
BOARD=genesys2 make
```

## Output Files

| Board | Output | Location |
|-------|--------|----------|
| VCK190 | `ariane_xilinx.pdi` | `work-fpga/` |
| Genesys-2 | `ariane_xilinx.mcs` | `work-fpga/` |

## Programming

### VCK190 (JTAG → OSPI)
```bash
# Using XSCT (Vitis)
xsct
connect
program_hw_device -device 0 -file work-fpga/ariane_xilinx.pdi
```

### Genesys-2 (JTAG → Quad-SPI)
```bash
make program
```

## Debug Connection (OpenOCD)

### VCK190
```bash
openocd -f vck190.cfg
# Then connect GDB to localhost:3333
```

### Genesys-2
```bash
openocd -f ariane.cfg
```

## Key Differences: VCK190 vs Genesys-2

| Feature | Genesys-2 | VCK190 |
|---------|-----------|--------|
| DDR | DDR3 (MIG) | DDR4 (CIPS DDRMC + NoC) |
| Clock | xlnx_clk_gen | CIPS pl0_ref_clk → versal_clk_wiz |
| Boot | .mcs (Quad-SPI) | .pdi (OSPI, includes PLM) |
| JTAG | FTDI Channel 0 | FTDI Channel 1 |
| UART | PL PMOD | PMC MIO[42:43] |
| PCIe | None | CPM5 (optional, in CIPS) |

## IP Generation Details

### versal_cips (xilinx/versal_cips/)
- Device: VC1902-VSVA2197-2MP-e-S
- DDR4 UDIMM, 3200 MT/s, 8GB, Single Rank
- PL0_REF_CLK = 300 MHz, PL0_RESETN enabled
- NoC enabled, OSPI boot mode
- UART0 on MIO[42:43]

### axi_noc (xilinx/axi_noc/)
- 2x NSU (64-bit, ID=4)
- NSU0: Base 0x8000_0000, 2GB → Remap to 0x0000_0000 (DDR)
- NSU1: Base 0x0000_0000, 64KB (Debug)
- READ_RESP_OPT = 1 (prevents over-fetch)

### versal_clk_wiz (xilinx/versal_clk_wiz/)
- Input: pl0_ref_clk (300 MHz)
- clk_out1: 50 MHz (core)
- clk_out2: 125 MHz (ETH)
- clk_out3: 125 MHz (PHY TX)

## Bring-Up Checklist

1. [ ] CIPS + NoC + Clock Wizard build standalone
2. [ ] DDR calibration passes (`ddr_calib_done`)
3. [ ] Full design builds, timing met
4. [ ] PDI generated successfully
5. [ ] PLM prints on PMC UART (MIO 42:43)
6. [ ] OpenOCD connects via FTDI Channel 1
7. [ ] GDB loads test program
8. [ ] DDR memory test passes

## Troubleshooting

### DDR Calibration Fails
- Verify DDRMC config matches Micron MTA9ADF1G72AZ-3G2E1
- Check XPIO bank assignments (700, 701, 702)
- Run Memory IP Example Design first

### NoC Address Remap Issues
- Use Vivado Address Editor to verify NSU0 mapping
- Check Hardware Manager for AXI transaction addresses

### PLM Boot Hang
- Ensure CIPS is instantiated in top-level
- Verify boot mode (OSPI) matches board configuration
- Check PMC UART for PLM error messages

### Timing Violations
- Use `RuntimeOptimized` directives (set in run.tcl)
- Floorplan NoC/Ariane boundary
- Check clock domain crossings (clk ↔ noc_axi_clk)

## File Structure

```
ariane_versal/
├── fpga/
│   ├── src/
│   │   ├── ariane_xilinx.sv      # Top-level (multi-board)
│   │   ├── vck190.svh            # VCK190 define
│   │   ├── genesysii.svh         # Genesys-2 define
│   │   └── vcu118.svh            # VCU118 define
│   ├── constraints/
│   │   ├── vck190.xdc            # VCK190 pin constraints
│   │   └── genesys-2.xdc         # Genesys-2 pin constraints
│   ├── scripts/
│   │   ├── run.tcl               # Build script (multi-board)
│   │   ├── prologue.tcl          # Project setup
│   │   ├── create_pdi.tcl        # PDI generation (VCK190)
│   │   ├── write_cfgmem.tcl      # MCS generation (Genesys-2)
│   │   └── program.tcl           # JTAG programming
│   ├── xilinx/
│   │   ├── versal_cips/          # CIPS IP (VCK190)
│   │   ├── axi_noc/              # AXI NoC IP (VCK190)
│   │   ├── versal_clk_wiz/       # Clock Wizard (VCK190)
│   │   ├── xlnx_axi_clock_converter/
│   │   ├── xlnx_axi_gpio/
│   │   └── xlnx_axi_quad_spi/
│   ├── Makefile                  # Build system (multi-board)
│   ├── vck190.cfg                # OpenOCD config (VCK190)
│   └── ariane.cfg                # OpenOCD config (Genesys-2)
└── src/                          # Ariane RTL (unchanged)
```