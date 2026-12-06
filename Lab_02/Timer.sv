`timescale 1ns/1ps
module Timer (
  input              clk,
  input              rst_n,
  input              in_valid,
  input        [4:0] in,
  output logic       out_valid
);

  logic [4:0] mux_out;    // Multiplexer 的輸出
  logic [4:0] in_reg;     // 上排 DFF 的輸出
  logic [4:0] cnt;        // 下排 DFF 的輸出
  logic [4:0] cnt_add;    // Counter 的輸出

  //==============================================================
  // 【Multiplexer】
  //   in_valid=1 → 選新的 in
  //   in_valid=0 → 選回授線上的 in_reg（維持原值）
  //==============================================================
  assign mux_out = (in_valid) ? in : in_reg;

  //==============================================================
  // 【上排 DFF】存下要數到幾
  //==============================================================
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) in_reg <= 5'd0;
    else        in_reg <= mux_out;
  end

  //==============================================================
  // 【Counter】cnt + 1，結果透過回授線送回下排 DFF
  //   ※ 方塊圖沒畫：收到新輸入時要從 0 重新開始數
  //==============================================================
  assign cnt_add = (in_valid) ? 5'd0 : cnt + 5'd1;

  //==============================================================
  // 【下排 DFF】存下目前數到幾
  //==============================================================
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) cnt <= 5'd0;
    else        cnt <= cnt_add;
  end

  //==============================================================
  // 【Comparator】數到目標值時輸出 1
  //   ※ 方塊圖沒畫：in_reg 為 0 代表還沒收過輸入，不能觸發
  //     （reset 後 cnt=in_reg=0，不加這條會誤觸發）
  //==============================================================
  assign out_valid = (cnt == in_reg) && (in_reg != 5'd0);

endmodule