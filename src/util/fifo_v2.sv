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
 * Simple FIFO v2
 */

module fifo_v2 #(
    parameter type dtype = logic,
    parameter int unsigned DEPTH = 2,
    parameter int unsigned ALM_EMPTY_TH = 1,
    parameter int unsigned ALM_FULL_TH  = 1
) (
    input  logic       clk_i,
    input  logic       rst_ni,
    input  logic       flush_i,
    input  logic       testmode_i,
    output logic       full_o,
    output logic       empty_o,
    output logic       alm_full_o,
    output logic       alm_empty_o,
    output logic [$clog2(DEPTH):0] usage_o,
    input  dtype       data_i,
    input  logic       push_i,
    output dtype       data_o,
    input  logic       pop_i
);

    localparam int unsigned PTR_WIDTH = (DEPTH == 1) ? 1 : $clog2(DEPTH);
    localparam int unsigned DATA_WIDTH = $bits(dtype);

    logic [PTR_WIDTH:0] head_q, head_d;
    logic [PTR_WIDTH:0] tail_q, tail_d;

    logic full, empty;
    assign full  = (head_q[PTR_WIDTH] != tail_q[PTR_WIDTH]) && (head_q[PTR_WIDTH-1:0] == tail_q[PTR_WIDTH-1:0]);
    assign empty = (head_q == tail_q);

    logic alm_full, alm_empty;
    assign alm_full  = (head_q[PTR_WIDTH] != tail_q[PTR_WIDTH]) && ((head_q[PTR_WIDTH-1:0] + ALM_FULL_TH) >= tail_q[PTR_WIDTH-1:0]);
    assign alm_empty = (head_q == tail_q) || ((head_q[PTR_WIDTH] != tail_q[PTR_WIDTH]) && (head_q[PTR_WIDTH-1:0] + ALM_EMPTY_TH >= tail_q[PTR_WIDTH-1:0]));

    assign full_o      = full;
    assign empty_o     = empty;
    assign alm_full_o  = alm_full;
    assign alm_empty_o = alm_empty;
    assign usage_o     = head_q - tail_q;

    // Push/Pop logic
    logic push, pop;
    assign push = push_i & ~full;
    assign pop  = pop_i  & ~empty;

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            head_q <= '0;
            tail_q <= '0;
        end else begin
            if (push) head_q <= head_q + 1'b1;
            if (pop)  tail_q <= tail_q + 1'b1;
        end
    end

    // Storage
    logic [DEPTH*DATA_WIDTH-1:0] mem_q, mem_d;

    // Write
    always_ff @(posedge clk_i) begin
        if (push) begin
            mem_d = mem_q;
            mem_d[head_q[PTR_WIDTH-1:0]*DATA_WIDTH +: DATA_WIDTH] = data_i;
        end
    end

    assign data_o = mem_q[tail_q[PTR_WIDTH-1:0]*DATA_WIDTH +: DATA_WIDTH];

endmodule
