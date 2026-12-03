// -----------------------------------------------------------------------------
// tb_vck190.sv - board-level testbench for the VCK190 BRAM build
//
// Instantiates the real top level (ariane_xilinx), generates the 200 MHz
// differential board clock, releases reset, and decodes uart_tx at 115200 8N1
// so the boot program's output appears in the simulator console.
//
// Expected output after reset:
//     Ariane on VCK190 alive
//     BRAM boot OK
//
// The program comes from tb/boot.hex, preloaded into the BRAM by $readmemh.
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module tb_vck190;

  // ---------------------------------------------------------------- clocks
  logic sys_clk_p = 1'b0;
  logic sys_clk_n = 1'b1;
  logic cpu_resetn = 1'b0;

  // 200 MHz differential (5 ns period), board oscillator
  always #2.5 begin
    sys_clk_p = ~sys_clk_p;
    sys_clk_n = ~sys_clk_n;
  end

  // ---------------------------------------------------------------- DUT
  logic       uart_rx = 1'b1;
  logic       uart_tx;
  logic [3:0] led;
  logic btn = 1'b1;

  ariane_xilinx dut (
    .sys_clk_p   ( sys_clk_p   ),
    .sys_clk_n   ( sys_clk_n   ),
    .cpu_resetn  ( cpu_resetn  ),
    .uart_rx     ( uart_rx     ),
    .uart_tx     ( uart_tx     ),
    .led         ( led         ),
    .btn         ( btn         )
  );

  // ---------------------------------------------------------------- UART rx
  // 100 MHz fabric clock / (16 * divisor 54) = 115200 baud
  localparam real BIT_NS = 1.0e9 / 115200.0;   // 8680.5 ns

  int unsigned chars_seen = 0;

  initial begin : uart_decode
    logic [7:0] b;
    time t_start, t_prev;
    t_prev = 0;
    forever begin
      @(negedge uart_tx);            // start bit
      t_start = $time;
      #(BIT_NS * 1.5);               // middle of bit 0
      for (int i = 0; i < 8; i++) begin
        b[i] = uart_tx;
        #(BIT_NS);
      end
      chars_seen++;
      $display("[tb] start@%0t (dt=%0t) byte=%02x stop=%b", t_start-1000000, t_start-t_prev, b, uart_tx);
      $fflush();
      t_prev = t_start;
    end
  end

  // ---------------------------------------------------------------- bus probes
  int unsigned bram_ops = 0;
  int unsigned apb_ops  = 0;
  always @(posedge dut.clk) begin
    if (dut.bram_req && bram_ops < 12) begin
      bram_ops++;
      $display("[bram] %0t addr=%h we=%b be=%h wdata=%h rdata=%h",
               $time, dut.bram_addr, dut.bram_we, dut.bram_be,
               dut.bram_wdata, dut.bram_rdata);
    end
    if (dut.i_ariane_peripherals.uart_psel &&
        dut.i_ariane_peripherals.uart_penable &&
        dut.i_ariane_peripherals.uart_pwrite && apb_ops < 12) begin
      apb_ops++;
      $display("[apb ] %0t addr=%h data=%h",
               $time, dut.i_ariane_peripherals.uart_paddr,
               dut.i_ariane_peripherals.uart_pwdata);
    end
  end

  // ---------------------------------------------------------------- control
  initial begin
    $display("[tb] VCK190 BRAM boot testbench");
    #200 cpu_resetn = 1'b1;          // release reset
    $display("[tb] reset released");

    // ~5 ms is enough for the whole message at 115200 baud
    #5_000_000;
    $display("\n[tb] %0d UART characters received", chars_seen);
    if (chars_seen == 0)
      $display("[tb] RESULT: FAIL - no UART activity");
    else
      $display("[tb] RESULT: PASS - UART transmitted");
    $finish;
  end

  // watch the LEDs (boot program does not touch them, but report changes)
  logic [3:0] led_q = 4'b0;
  always @(led) begin
    if (led !== led_q) begin
      $display("[tb] led = %b", led);
      led_q <= led;
    end
  end

  // global watchdog
  initial begin
    #10_000_000;
    $display("[tb] WATCHDOG: simulation exceeded 10 ms");
    $finish;
  end

endmodule
