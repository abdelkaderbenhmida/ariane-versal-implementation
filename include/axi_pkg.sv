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
 * Minimal AXI package for Ariane - extracted from pulp-platform/axi
 */

package axi_pkg;

    // AXI len: burst length - 1 (0 = 1 beat, 15 = 16 beats)
    typedef logic [7:0] len_t;

    // AXI size: 2^size bytes per beat (0=1, 1=2, 2=4, 3=8, 4=16, 5=32, 6=64, 7=128)
    typedef logic [2:0] size_t;

    // AXI burst type
    typedef enum logic [1:0] {
        FIXED  = 2'b00,
        INCR   = 2'b01,
        WRAP   = 2'b10
    } burst_t;

    // AXI lock
    typedef logic lock_t;

    // AXI cache
    typedef logic [3:0] cache_t;

    // AXI prot
    typedef logic [2:0] prot_t;

    // AXI qos
    typedef logic [3:0] qos_t;

    // AXI region
    typedef logic [3:0] region_t;

    // AXI atop (atomic operations)
    typedef logic [5:0] atop_t;

    // AXI response
    typedef enum logic [1:0] {
        OKAY   = 2'b00,
        EXOKAY = 2'b01,
        SLVERR = 2'b10,
        DECERR = 2'b11
    } resp_t;

    // AXI user (custom)
    typedef logic user_t;

endpackage