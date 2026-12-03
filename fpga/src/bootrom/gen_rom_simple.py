#!/usr/bin/env python3
import sys
import os

if len(sys.argv) < 2:
    print("Usage: gen_rom_simple.py <filename.img>")
    sys.exit(1)

file = sys.argv[1]
filename = os.path.splitext(file)[0]

# Read binary file
with open(file, "rb") as f:
    data = f.read()

# Convert to list of hex bytes
rom = [f"{b:02x}" for b in data]

# Align to 64 bits (8 bytes)
align = (int((len(rom) + 7) / 8)) * 8
for i in range(len(rom), align):
    rom.append("00")

# Generate SystemVerilog memory content (reversed for little-endian)
rom_str = ""
for i in reversed(range(int(len(rom) / 8))):
    hi = "".join(rom[i*8+4:i*8+8][::-1])
    lo = "".join(rom[i*8:i*8+4][::-1])
    rom_str += f"        64'h{hi}_{lo},\n"

# Remove trailing comma
rom_str = rom_str[:-2]

size = int(len(rom) / 8)
# clog2(size) = number of bits needed to address size entries
clog2_size = (size - 1).bit_length() if size > 1 else 1
addr_width = clog2_size - 1  # clog2(size) - 1

sv = f"""/* Copyright 2018 ETH Zurich and University of Bologna.
 * Copyright and related rights are licensed under the Solderpad Hardware
 * License, Version 0.51 (the "License"); you may not use this file except in
 * compliance with the License.  You may obtain a copy of the License at
 * http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
 * or agreed to in writing, software, hardware and materials distributed under
 * this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
 * CONDITIONS OF ANY KIND, either express or implied. See the License for the
 * specific language governing permissions and limitations under the License.
 *
 * File: {filename}.v
 *
 * Description: Auto-generated bootrom
 */

// Auto-generated code
module bootrom (
   input  logic         clk_i,
   input  logic         req_i,
   input  logic [63:0]  addr_i,
   output logic [63:0]  rdata_o
);
    localparam int RomSize = {size};

    const logic [RomSize-1:0][63:0] mem = {{
{rom_str}
    }};

    logic [{addr_width}:0] addr_q;

    always_ff @(posedge clk_i) begin
        if (req_i) begin
            addr_q <= addr_i[{addr_width + 3}:3];
        end
    end

    // this prevents spurious Xes from propagating into
    // the speculative fetch stage of the core
    assign rdata_o = (addr_q < RomSize) ? mem[addr_q] : '0;
endmodule
"""

with open(filename + ".sv", "w") as f:
    f.write(sv)

print(f"Generated {filename}.sv with {size} 64-bit words")
