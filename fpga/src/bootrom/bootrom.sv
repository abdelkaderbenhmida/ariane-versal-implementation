/* Copyright 2018 ETH Zurich and University of Bologna.
 * Copyright and related rights are licensed under the Solderpad Hardware
 * License, Version 0.51 (the "License"); you may not use this file except in
 * compliance with the License.  You may obtain a copy of the License at
 * http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
 * or agreed to in writing, software, hardware and materials distributed under
 * this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
 * CONDITIONS OF ANY KIND, either express or implied. See the License for the
 * specific language governing permissions and limitations under the License.
 *
 * File: bootrom.v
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
    localparam int RomSize = 2;

    const logic [RomSize-1:0][63:0] mem = {
        // NOTE: a packed-array initializer assigns the rightmost element to
        // index 0, so the executable jump word must be written LAST here.
        // Word 1: padding (nop / nop)
        64'h00000013_00000013,
        // Word 0 (PC=0x1_0000):
        //   auipc t0, 0x7fff0   -> t0 = 0x1_0000 + 0x7fff_0000 = 0x8000_0000
        //   jalr  x0, 0(t0)     -> jump to DRAM/BRAM
        64'h00028067_7fff0297
    };

    // Must be initialised: XSIM leaves it X, so the very first ROM read would
    // return mem[X] = X and poison the instruction stream (PC goes X).
    logic [1:0] addr_q = 2'b00;

    always_ff @(posedge clk_i) begin
        if (req_i) begin
            addr_q <= addr_i[4:3];
        end
    end

    // this prevents spurious Xes from propagating into
    // the speculative fetch stage of the core
    assign rdata_o = (addr_q < RomSize) ? mem[addr_q] : '0;
endmodule
