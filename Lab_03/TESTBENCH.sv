`timescale 1ns/1ps
module TESTBENCH();

logic [7:0] in_num;
logic       in_valid, rst_n, clk;

logic [7:0] out_max, out_min;
logic       out_valid;

Maxmin I_Maxmin
(
	.in_num   (in_num),
	.in_valid (in_valid),
	.rst_n    (rst_n),
	.clk      (clk),
	.out_valid(out_valid),
	.out_max  (out_max),
	.out_min  (out_min)
);

PATTERN I_PATTERN
(
	.in_num   (in_num),
	.in_valid (in_valid),
	.rst_n    (rst_n),
	.clk      (clk),
	.out_valid(out_valid),
	.out_max  (out_max),
	.out_min  (out_min)
);

endmodule