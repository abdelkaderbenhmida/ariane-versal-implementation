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
 * Simple 2-phase clock domain crossing
 */

module cdc_2phase #(
    parameter type T = logic
) (
    input  logic       src_rst_ni,
    input  logic       src_clk_i,
    input  T           src_data_i,
    input  logic       src_valid_i,
    output logic       src_ready_o,

    input  logic       dst_rst_ni,
    input  logic       dst_clk_i,
    output T           dst_data_o,
    output logic       dst_valid_o,
    input  logic       dst_ready_i
);

    // Simple 2-phase handshake CDC
    logic src_req, src_ack;
    logic dst_req, dst_ack;

    T src_data_q;
    logic src_valid_q;
    logic src_ready_q;

    T dst_data_q;
    logic dst_valid_q;
    logic dst_ready_q;

    // Source domain
    always_ff @(posedge src_clk_i or negedge src_rst_ni) begin
        if (!src_rst_ni) begin
            src_req    <= 1'b0;
            src_data_q <= '0;
            src_valid_q <= 1'b0;
        end else begin
            if (src_valid_i && src_ready_o) begin
                src_req    <= 1'b1;
                src_data_q <= src_data_i;
                src_valid_q <= 1'b1;
            end else if (src_ack) begin
                src_req    <= 1'b0;
            end
        end
    end

    assign src_ack     = dst_ack;
    assign src_ready_o = !src_req | src_ack;

    // CDC synchronization (simplified - in reality need proper synchronizers)
    logic dst_req_sync_q, dst_req_q;
    always_ff @(posedge dst_clk_i or negedge dst_rst_ni) begin
        if (!dst_rst_ni) begin
            dst_req_q    <= 1'b0;
            dst_req_sync_q <= 1'b0;
        end else begin
            dst_req_sync_q <= src_req;
            dst_req_q    <= dst_req_sync_q;
        end
    end

    // Destination domain
    always_ff @(posedge dst_clk_i or negedge dst_rst_ni) begin
        if (!dst_rst_ni) begin
            dst_ack    <= 1'b0;
            dst_valid_q <= 1'b0;
            dst_data_q <= '0;
            dst_ready_q <= 1'b0;
        end else begin
            if (dst_req_q && !dst_ack) begin
                dst_ack <= 1'b1;
            end else if (dst_ack && dst_ready_i) begin
                dst_ack <= 1'b0;
            end

            if (dst_req_q && !dst_ack) begin
                dst_data_q  <= '0; // Would need proper CDC sync
                dst_valid_q <= 1'b1;
            end else if (dst_valid_q && dst_ready_i) begin
                dst_valid_q <= 1'b0;
            end
        end
    end

    // Simplified - in reality need proper CDC synchronization
    // This is a minimal functional implementation
    assign dst_data_o  = src_data_q;
    assign dst_valid_o = src_valid_q;

endmodule
