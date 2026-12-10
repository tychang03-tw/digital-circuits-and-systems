`timescale 1ns/1ps
module TESTBENCH();

logic       clk, rst_n;
logic       in_data, in_state_reset;
logic [2:0] out_cur_state;
logic       out;

Seq I_Seq
(
	.clk           (clk),
	.rst_n         (rst_n),
	.in_data       (in_data),
	.in_state_reset(in_state_reset),
	.out_cur_state (out_cur_state),
	.out           (out)
);

PATTERN I_PATTERN
(
	.clk           (clk),
	.rst_n         (rst_n),
	.in_data       (in_data),
	.in_state_reset(in_state_reset),
	.out_cur_state (out_cur_state),
	.out           (out)
);

endmodule
