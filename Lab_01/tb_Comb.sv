`timescale 1ns/1ps

module tb_Comb;

  logic [3:0] in_num0, in_num1, in_num2, in_num3;
  logic [4:0] out_num0, out_num1;

  // DUT
  Comb dut (
    .in_num0 (in_num0),
    .in_num1 (in_num1),
    .in_num2 (in_num2),
    .in_num3 (in_num3),
    .out_num0(out_num0),
    .out_num1(out_num1)
  );

  // Golden model: 照 spec 獨立算出正確答案
  function automatic void golden(
    input  logic [3:0] n0, n1, n2, n3,
    output logic [4:0] lo, hi
  );
    logic [3:0] ra, rb, rc, rd;
    logic [4:0] s1, s2;
    ra = ~(n0 ^ n1);              // 4-bit 運算，結果存 4 bit
    rb = n1 | n3;
    rc = n0 & n2;
    rd = n2 ^ n3;
    s1 = {1'b0, ra} + {1'b0, rb}; // 明確補 0 擴成 5 bit 再相加
    s2 = {1'b0, rc} + {1'b0, rd};
    lo = (s1 < s2) ? s1 : s2;
    hi = (s1 < s2) ? s2 : s1;
  endfunction

  logic [4:0] exp0, exp1;
  int err_cnt = 0;

  initial begin
    // 窮舉所有 65536 種輸入
    for (int i = 0; i < 65536; i++) begin
      {in_num0, in_num1, in_num2, in_num3} = i[15:0];
      #1;                                    // 等組合邏輯穩定
      golden(in_num0, in_num1, in_num2, in_num3, exp0, exp1);

      if (out_num0 !== exp0 || out_num1 !== exp1) begin
        err_cnt++;
        if (err_cnt <= 10)                   // 最多印 10 筆錯誤
          $display("[FAIL] in=%0d %0d %0d %0d  got=%0d %0d  exp=%0d %0d",
                   in_num0, in_num1, in_num2, in_num3,
                   out_num0, out_num1, exp0, exp1);
      end
    end

    if (err_cnt == 0) $display("===== ALL 65536 PATTERNS PASS =====");
    else              $display("===== %0d PATTERNS FAIL =====", err_cnt);
    $finish;
  end

endmodule