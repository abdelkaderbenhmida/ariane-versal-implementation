// Copyright 2018 ETH Zurich and University of Bologna.
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 0.51 (the "License"); you may not use this file except in
// compliance with the License.  You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.
//
// Author: Michael Schaffner <schaffner@iis.ee.ethz.ch>, ETH Zurich
// Date: 15.05.2019
// Description: Round-robin arbiter with simple req/ack interface

module rrarbiter #(
  parameter int unsigned NUM_REQ = 2,
  parameter bit          LOCK_IN = 1'b1
) (
  input  logic                    clk_i,
  input  logic                    rst_ni,
  input  logic                    flush_i,
  input  logic                    en_i,
  input  logic [NUM_REQ-1:0]      req_i,
  output logic [NUM_REQ-1:0]      ack_o,
  output logic                    vld_o,
  output logic [$clog2(NUM_REQ)-1:0] idx_o
);

  logic [NUM_REQ-1:0] req_masked;
  logic [$clog2(NUM_REQ)-1:0] rr_q, rr_d;
  logic [$clog2(NUM_REQ)-1:0] gnt_idx;
  logic gnt_vld;

  // Mask requests with enable
  assign req_masked = req_i & {NUM_REQ{en_i}};

  // Simple round-robin arbitration
  always_comb begin
    gnt_idx = '0;
    gnt_vld = 1'b0;
    
    // Check from current round-robin position
    for (int i = 0; i < NUM_REQ; i++) begin
      int idx = (rr_q + i) % NUM_REQ;
      if (req_masked[idx] && !gnt_vld) begin
        gnt_idx = idx[$clog2(NUM_REQ)-1:0];
        gnt_vld = 1'b1;
      end
    end
  end

  // Generate acknowledge
  always_comb begin
    ack_o = '0;
    if (gnt_vld) begin
      ack_o[gnt_idx] = 1'b1;
    end
  end

  assign vld_o = gnt_vld;
  assign idx_o = gnt_idx;

  // Round-robin state update
  always_comb begin
    rr_d = rr_q;
    if (gnt_vld && LOCK_IN) begin
      rr_d = (gnt_idx + 1) % NUM_REQ;
    end else if (!LOCK_IN) begin
      rr_d = (rr_q + 1) % NUM_REQ;
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      rr_q <= '0;
    end else if (flush_i) begin
      rr_q <= '0;
    end else begin
      rr_q <= rr_d;
    end
  end

endmodule