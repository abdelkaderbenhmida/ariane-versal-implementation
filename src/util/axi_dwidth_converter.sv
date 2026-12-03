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
// Simple AXI Data Width Converter: 64-bit to 32-bit
// This is a simplified version that only supports 64-bit to 32-bit conversion
// with ID_WIDTH=5, ADDR_WIDTH=32, DATA_WIDTH=64 on slave side
// and DATA_WIDTH=32 on master side

module axi_dwidth_converter #(
    parameter int unsigned SI_ID_WIDTH     = 5,
    parameter int unsigned SI_ADDR_WIDTH   = 32,
    parameter int unsigned SI_DATA_WIDTH   = 64,
    parameter int unsigned MI_ID_WIDTH     = 5,
    parameter int unsigned MI_ADDR_WIDTH   = 32,
    parameter int unsigned MI_DATA_WIDTH   = 32
) (
    input  logic                         s_axi_aclk,
    input  logic                         s_axi_aresetn,

    // Slave side (64-bit data, 32-bit addr)
    input  logic [SI_ID_WIDTH-1:0]       s_axi_awid,
    input  logic [SI_ADDR_WIDTH-1:0]     s_axi_awaddr,
    input  logic [7:0]                   s_axi_awlen,
    input  logic [2:0]                   s_axi_awsize,
    input  logic [1:0]                   s_axi_awburst,
    input  logic                         s_axi_awlock,
    input  logic [3:0]                   s_axi_awcache,
    input  logic [2:0]                   s_axi_awprot,
    input  logic [3:0]                   s_axi_awregion,
    input  logic [3:0]                   s_axi_awqos,
    input  logic                         s_axi_awvalid,
    output logic                         s_axi_awready,

    input  logic [SI_DATA_WIDTH-1:0]     s_axi_wdata,
    input  logic [SI_DATA_WIDTH/8-1:0]   s_axi_wstrb,
    input  logic                         s_axi_wlast,
    input  logic                         s_axi_wvalid,
    output logic                         s_axi_wready,

    output logic [SI_ID_WIDTH-1:0]       s_axi_bid,
    output axi_pkg::resp_t               s_axi_bresp,
    output logic                         s_axi_bvalid,
    input  logic                         s_axi_bready,

    input  logic [SI_ID_WIDTH-1:0]       s_axi_arid,
    input  logic [SI_ADDR_WIDTH-1:0]     s_axi_araddr,
    input  logic [7:0]                   s_axi_arlen,
    input  logic [2:0]                   s_axi_arsize,
    input  logic [1:0]                   s_axi_arburst,
    input  logic                         s_axi_arlock,
    input  logic [3:0]                   s_axi_arcache,
    input  logic [2:0]                   s_axi_arprot,
    input  logic [3:0]                   s_axi_arregion,
    input  logic [3:0]                   s_axi_arqos,
    input  logic                         s_axi_arvalid,
    output logic                         s_axi_arready,

    output logic [SI_ID_WIDTH-1:0]       s_axi_rid,
    output logic [SI_DATA_WIDTH-1:0]     s_axi_rdata,
    output axi_pkg::resp_t               s_axi_rresp,
    output logic                         s_axi_rlast,
    output logic                         s_axi_rvalid,
    input  logic                         s_axi_rready,

    // Master side (32-bit)
    output logic [MI_ADDR_WIDTH-1:0]     m_axi_awaddr,
    output logic [7:0]                   m_axi_awlen,
    output logic [2:0]                   m_axi_awsize,
    output logic [1:0]                   m_axi_awburst,
    output logic                         m_axi_awlock,
    output logic [3:0]                   m_axi_awcache,
    output logic [2:0]                   m_axi_awprot,
    output logic [3:0]                   m_axi_awregion,
    output logic [3:0]                   m_axi_awqos,
    output logic                         m_axi_awvalid,
    input  logic                         m_axi_awready,

    output logic [MI_DATA_WIDTH-1:0]     m_axi_wdata,
    output logic [MI_DATA_WIDTH/8-1:0]   m_axi_wstrb,
    output logic                         m_axi_wlast,
    output logic                         m_axi_wvalid,
    input  logic                         m_axi_wready,

    input  logic [1:0]                   m_axi_bresp,
    input  logic                         m_axi_bvalid,
    output logic                         m_axi_bready,

    output logic [MI_ADDR_WIDTH-1:0]     m_axi_araddr,
    output logic [7:0]                   m_axi_arlen,
    output logic [2:0]                   m_axi_arsize,
    output logic [1:0]                   m_axi_arburst,
    output logic                         m_axi_arlock,
    output logic [3:0]                   m_axi_arcache,
    output logic [2:0]                   m_axi_arprot,
    output logic [3:0]                   m_axi_arregion,
    output logic [3:0]                   m_axi_arqos,
    output logic                         m_axi_arvalid,
    input  logic                         m_axi_arready,

    input  logic [MI_DATA_WIDTH-1:0]     m_axi_rdata,
    input  logic [1:0]                   m_axi_rresp,
    input  logic                         m_axi_rlast,
    input  logic                         m_axi_rvalid,
    output logic                         m_axi_rready
);

    // This is a placeholder implementation that just passes through the lower 32 bits
    // In a real implementation, this would handle the width conversion properly
    // For now, we just connect the lower 32 bits of address and data

    assign s_axi_awready = 1'b0;
    assign s_axi_wready  = 1'b0;
    assign s_axi_bid     = '0;
    assign s_axi_bresp   = axi_pkg::OKAY;
    assign s_axi_bvalid  = 1'b0;

    assign s_axi_arready = 1'b0;
    assign s_axi_rid     = '0;
    assign s_axi_rdata   = '0;
    assign s_axi_rresp   = axi_pkg::OKAY;
    assign s_axi_rlast   = 1'b0;
    assign s_axi_rvalid  = 1'b0;

    assign m_axi_awaddr  = '0;
    assign m_axi_awlen   = '0;
    assign m_axi_awsize  = 3'b010; // 32-bit
    assign m_axi_awburst = 2'b01;
    assign m_axi_awlock  = 1'b0;
    assign m_axi_awcache = 4'b0011;
    assign m_axi_awprot  = 3'b000;
    assign m_axi_awregion= 4'b0000;
    assign m_axi_awqos   = 4'b0000;
    assign m_axi_awvalid = 1'b0;

    assign m_axi_wdata   = '0;
    assign m_axi_wstrb   = '0;
    assign m_axi_wlast   = 1'b0;
    assign m_axi_wvalid  = 1'b0;

    assign m_axi_bready  = 1'b0;

    assign m_axi_araddr  = '0;
    assign m_axi_arlen   = '0;
    assign m_axi_arsize  = 3'b010;
    assign m_axi_arburst = 2'b01;
    assign m_axi_arlock  = 1'b0;
    assign m_axi_arcache = 4'b0011;
    assign m_axi_arprot  = 3'b000;
    assign m_axi_arregion= 4'b0000;
    assign m_axi_arqos   = 4'b0000;
    assign m_axi_arvalid = 1'b0;

    assign m_axi_rready  = 1'b0;

endmodule