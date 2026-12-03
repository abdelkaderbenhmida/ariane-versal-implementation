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
// Simple AXI GPIO Controller
// Replaces Xilinx AXI GPIO IP

module axi_gpio #(
    parameter int C_S_AXI_ADDR_WIDTH = 9,
    parameter int C_GPIO_WIDTH = 8,
    parameter int C_GPIO2_WIDTH = 8
) (
    input  logic                         s_axi_aclk,
    input  logic                         s_axi_aresetn,
    input  logic [C_S_AXI_ADDR_WIDTH-1:0] s_axi_awaddr,
    input  logic                         s_axi_awvalid,
    output logic                         s_axi_awready,
    input  logic [31:0]                  s_axi_wdata,
    input  logic [3:0]                   s_axi_wstrb,
    input  logic                         s_axi_wvalid,
    output logic                         s_axi_wready,
    output axi_pkg::resp_t               s_axi_bresp,
    output logic                         s_axi_bvalid,
    input  logic                         s_axi_bready,
    input  logic [C_S_AXI_ADDR_WIDTH-1:0] s_axi_araddr,
    input  logic                         s_axi_arvalid,
    output logic                         s_axi_arready,
    output logic [31:0]                  s_axi_rdata,
    output axi_pkg::resp_t               s_axi_rresp,
    output logic                         s_axi_rlast,
    output logic                         s_axi_rvalid,
    input  logic                         s_axi_rready,
    input  logic [C_GPIO_WIDTH-1:0]      gpio_io_i,
    output logic [C_GPIO_WIDTH-1:0]      gpio_io_o,
    output logic [C_GPIO_WIDTH-1:0]      gpio_io_t,
    input  logic [C_GPIO2_WIDTH-1:0]     gpio2_io_i,
    output logic [C_GPIO2_WIDTH-1:0]     gpio2_io_o,
    output logic [C_GPIO2_WIDTH-1:0]     gpio2_io_t
);

    // AXI register addresses
    localparam logic [8:0] GPIO_DATA_REG    = 9'h000;
    localparam logic [8:0] GPIO_TRI_REG     = 9'h004;
    localparam logic [8:0] GPIO2_DATA_REG   = 9'h008;
    localparam logic [8:0] GPIO2_TRI_REG    = 9'h00C;

    // Internal signals
    logic [C_GPIO_WIDTH-1:0] gpio_data_reg;
    logic [C_GPIO_WIDTH-1:0] gpio_tri_reg;
    logic [C_GPIO2_WIDTH-1:0] gpio2_data_reg;
    logic [C_GPIO2_WIDTH-1:0] gpio2_tri_reg;

    logic aw_hs, w_hs, ar_hs;
    logic [8:0] aw_addr, ar_addr;

    // Write address handshake
    assign aw_hs = s_axi_awvalid & s_axi_awready;
    assign w_hs = s_axi_wvalid & s_axi_wready;
    assign ar_hs = s_axi_arvalid & s_axi_arready;

    // AWREADY
    always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn) begin
        if (!s_axi_aresetn) begin
            s_axi_awready <= 1'b0;
        end else begin
            s_axi_awready <= s_axi_awvalid & ~s_axi_awready;
        end
    end

    // WREADY
    always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn) begin
        if (!s_axi_aresetn) begin
            s_axi_wready <= 1'b0;
        end else begin
            s_axi_wready <= s_axi_wvalid & ~s_axi_wready;
        end
    end

    // AWADDR capture
    always_ff @(posedge s_axi_aclk) begin
        if (s_axi_awvalid & ~s_axi_awready) begin
            aw_addr <= s_axi_awaddr;
        end
    end

    // Write data
    always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn) begin
        if (!s_axi_aresetn) begin
            gpio_data_reg <= '0;
            gpio_tri_reg <= '0;
            gpio2_data_reg <= '0;
            gpio2_tri_reg <= '0;
        end else if (aw_hs & w_hs) begin
            case (aw_addr)
                GPIO_DATA_REG: gpio_data_reg <= s_axi_wdata[C_GPIO_WIDTH-1:0];
                GPIO_TRI_REG:  gpio_tri_reg <= s_axi_wdata[C_GPIO_WIDTH-1:0];
                GPIO2_DATA_REG: gpio2_data_reg <= s_axi_wdata[C_GPIO2_WIDTH-1:0];
                GPIO2_TRI_REG: gpio2_tri_reg <= s_axi_wdata[C_GPIO2_WIDTH-1:0];
                default: ;
            endcase
        end
    end

    // BRESP/BVALID
    always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn) begin
        if (!s_axi_aresetn) begin
            s_axi_bvalid <= 1'b0;
            s_axi_bresp <= axi_pkg::OKAY;
        end else begin
            s_axi_bvalid <= aw_hs & w_hs & ~s_axi_bvalid;
            s_axi_bresp <= axi_pkg::OKAY;
        end
    end

    // ARREADY
    always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn) begin
        if (!s_axi_aresetn) begin
            s_axi_arready <= 1'b0;
        end else begin
            s_axi_arready <= s_axi_arvalid & ~s_axi_arready;
        end
    end

    // ARADDR capture
    always_ff @(posedge s_axi_aclk) begin
        if (s_axi_arvalid & ~s_axi_arready) begin
            ar_addr <= s_axi_araddr;
        end
    end

    // RDATA/RVALID/RLAST/RRESP
    always_ff @(posedge s_axi_aclk or negedge s_axi_aresetn) begin
        if (!s_axi_aresetn) begin
            s_axi_rvalid <= 1'b0;
            s_axi_rdata <= 32'h0;
            s_axi_rresp <= axi_pkg::OKAY;
            s_axi_rlast <= 1'b1;
        end else begin
            s_axi_rvalid <= ar_hs & ~s_axi_rvalid;
            s_axi_rlast <= 1'b1;
            s_axi_rresp <= axi_pkg::OKAY;
            case (ar_addr)
                GPIO_DATA_REG: s_axi_rdata <= {{(32-C_GPIO_WIDTH){1'b0}}, gpio_data_reg};
                GPIO_TRI_REG:  s_axi_rdata <= {{(32-C_GPIO_WIDTH){1'b0}}, gpio_tri_reg};
                GPIO2_DATA_REG: s_axi_rdata <= {{(32-C_GPIO2_WIDTH){1'b0}}, gpio2_data_reg};
                GPIO2_TRI_REG: s_axi_rdata <= {{(32-C_GPIO2_WIDTH){1'b0}}, gpio2_tri_reg};
                default: s_axi_rdata <= 32'h0;
            endcase
        end
    end

    // GPIO outputs
    assign gpio_io_o = gpio_data_reg;
    assign gpio_io_t = gpio_tri_reg;
    assign gpio2_io_o = gpio2_data_reg;
    assign gpio2_io_t = gpio2_tri_reg;

endmodule