// Copyright 2018 ETH Zurich and University of Bologna.
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 0.51 (the "License"); you may not use this file except in
// compliance with the License.  You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.

package instruction_tracer_pkg;

  typedef struct packed {
    logic valid;
    logic [63:0] pc;
    logic [31:0] instr;
    logic [4:0]  rd;
    logic [63:0] rd_val;
    logic [4:0]  rs1;
    logic [63:0] rs1_val;
    logic [4:0]  rs2;
    logic [63:0] rs2_val;
    logic [63:0] rs3_val;
    logic [6:0]  opcode;
    logic [2:0]  funct3;
    logic [6:0]  funct7;
    logic [11:0] csr;
    logic        csr_we;
    logic [63:0] csr_val;
    logic [63:0] mem_addr;
    logic [63:0] mem_data;
    logic        mem_we;
    logic [7:0]  mem_be;
    logic [3:0]  mode;
  } instruction_t;

  function automatic void trace_instruction(instruction_t instr);
  endfunction

  // Stub class for simulation without UVM
  class instruction_tracer;
    virtual instruction_tracer_if tracer_if;

    function new(virtual instruction_tracer_if tracer_if, logic display_instructions);
      this.tracer_if = tracer_if;
    endfunction

    task trace();
      // Stub - do nothing
    endtask

    function void create_file(logic [63:0] hart_id);
    endfunction

    function void close();
    endfunction

    function void flushDecode();
    endfunction

    function void flush();
    endfunction

    function void printInstr(input logic [63:0] dummy);
    endfunction

    function void printException(input logic [63:0] dummy1, input logic [63:0] dummy2, input logic [63:0] dummy3);
    endfunction

  endclass : instruction_tracer

endpackage