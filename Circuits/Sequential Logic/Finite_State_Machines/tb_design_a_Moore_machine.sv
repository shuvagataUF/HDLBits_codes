`timescale 1ns/1ps

module tb_top_module;

  logic clk;
  logic reset;
  logic [3:1] s;
  logic fr3, fr2, fr1, dfr;

  // Instantiate DUT
  top_module dut (
    .clk(clk),
    .reset(reset),
    .s(s),
    .fr3(fr3),
    .fr2(fr2),
    .fr1(fr1),
    .dfr(dfr)
  );

  // Clock generation
  initial clk = 0;
  always #5 clk = ~clk; // 10ns period

  // Test sequence
  initial begin
    //$display("Time\tclk\treset\ts\tfr3\tfr2\tfr1\tdfr");
    //$monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b\t%b", $time, clk, reset, s, fr3, fr2, fr1, dfr);

    // Apply reset
    reset = 1;
    s = 3'b000;
    @(posedge clk);
    reset = 0;
    //repeat(4) @(posedge clk);
    //@(negedge clk);
    //reset = 1;
    //repeat(2) @(posedge clk);
    //reset = 0;

    // Step through states: START -> RISING_S1 -> RISING_S2 -> FULL
    s = 3'b000; @(posedge clk); // START
    s = 3'b001; @(posedge clk); // RISING_S1
    s = 3'b011; @(posedge clk); // RISING_S2
    s = 3'b111; @(posedge clk); @(posedge clk); // FULL

    // Now fall back: FULL -> FALLING_S2 -> FALLING_S1 -> START
    s = 3'b011; @(posedge clk); @(posedge clk); // FALLING_S2
    //s = 3'b001; @(posedge clk); // FALLING_S1
    //s = 3'b000; @(posedge clk); // START

    // Test zig-zag pattern
    //s = 3'b011; @(posedge clk); // RISING_S2
    //s = 3'b111; @(posedge clk); // FULL
    s = 3'b001; @(posedge clk); @(posedge clk); // FALLING_S1
    //s = 3'b111; @(posedge clk); // FULL
    //s = 3'b011; @(posedge clk); // FALLING_S2
    s = 3'b000; @(posedge clk); @(posedge clk);// START

    // Finish
    $finish;
  end

endmodule
