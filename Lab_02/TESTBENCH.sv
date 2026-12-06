`timescale 1ns/1ps
module TESTBENCH;
  logic       clk, rst_n, in_valid, out_valid;
  logic [4:0] in;

  Timer   u_Timer   (.clk(clk), .rst_n(rst_n), .in_valid(in_valid),
                     .in(in), .out_valid(out_valid));
  PATTERN u_PATTERN (.clk(clk), .rst_n(rst_n), .in_valid(in_valid),
                     .in(in), .out_valid(out_valid));
endmodule