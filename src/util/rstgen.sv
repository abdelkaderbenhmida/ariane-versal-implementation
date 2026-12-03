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
 * Reset generator with synchronous reset output
 */

module rstgen #(
    parameter int unsigned STAGES = 3
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic test_mode_i,
    output logic rst_no,
    output logic init_no
);

    logic [STAGES-1:0] rst_n_q, rst_n_d;
    logic [STAGES-1:0] init_q, init_d;

    always_comb begin
        rst_n_d = {rst_n_q[STAGES-2:0], rst_ni};
        init_d  = {init_q[STAGES-2:0], 1'b1};
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            rst_n_q <= '0;
            init_q  <= '0;
        end else begin
            rst_n_q <= rst_n_d;
            init_q  <= init_d;
        end
    end

    assign rst_no = rst_n_q[STAGES-1];
    assign init_no = init_q[STAGES-1];

endmodule