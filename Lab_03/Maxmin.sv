`timescale 1ns/1ps
module Maxmin (
  input              clk,
  input              rst_n,
  input        [7:0] in_num,
  input              in_valid,
  output logic [7:0] out_max,
  output logic [7:0] out_min,
  output logic       out_valid
);

  logic [7:0] out_max_nxt, out_min_nxt;
  logic       in_valid_d;
  logic       out_valid_nxt;

  //==============================================================
  // 上排：out_max
  //==============================================================
  // 【MUX & Comparator (>?)】
  always_comb begin
    out_max_nxt = out_max;                       // 預設：維持
    if (out_valid)
      out_max_nxt = 8'd0;                        // 輸出完，清回初始值
    else if (in_valid && (in_num > out_max))
      out_max_nxt = in_num;                      // 新的數比較大
  end

  // 【DFF】
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) out_max <= 8'd0;
    else        out_max <= out_max_nxt;
  end

  //==============================================================
  // 下排：out_min
  //==============================================================
  // 【MUX & Comparator (<?)】
  always_comb begin
    out_min_nxt = out_min;
    if (out_valid)
      out_min_nxt = 8'd255;
    else if (in_valid && (in_num < out_min))
      out_min_nxt = in_num;
  end

  // 【DFF】
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) out_min <= 8'd255;
    else        out_min <= out_min_nxt;
  end

  //==============================================================
  // 方塊圖沒畫，自己補的：記住上一拍的 in_valid
  //==============================================================
  // 【DFF】
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) in_valid_d <= 1'b0;
    else        in_valid_d <= in_valid;
  end

  //==============================================================
  // 方塊圖沒畫，自己補的：out_valid
  //==============================================================
  // 偵測 in_valid 從 1 變 0（上一拍 1、這一拍 0）
  assign out_valid_nxt = in_valid_d && !in_valid;

  // 【DFF】
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) out_valid <= 1'b0;
    else        out_valid <= out_valid_nxt;
  end

endmodule