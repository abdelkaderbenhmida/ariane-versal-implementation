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
 * Simple pipeline register
 */

module pipe_reg_simple #(
    parameter type dtype = logic,
    parameter int unsigned Depth = 1
) (
    input  logic       clk_i,
    input  logic       rst_ni,
    input  dtype       d_i,
    output dtype       d_o
);

    localparam int unsigned PIPE_DEPTH = (Depth == 0) ? 1 : Depth;

    logic [PIPE_DEPTH:0][$bits(dtype)-1:0] pipe_q;

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            pipe_q <= '0;
        end else begin
            pipe_q <= {pipe_q[PIPE_DEPTH-1:0], d_i};
        end
    end

    assign d_o = pipe_q[PIPE_DEPTH];

endmodule
