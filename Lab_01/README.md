# Lab 01 — 組合邏輯

四個 4-bit 輸入經過位元運算與加法後，比較兩個結果並由小到大輸出。自寫 golden model，**窮舉全部 65,536 種輸入**驗證。

## 設計

輸入四個 4-bit 數字 `in_num0`～`in_num3`，輸出兩個 5-bit 數字並由小到大排序：

1. 四組位元運算：`in_num0 XNOR in_num1`、`in_num1 OR in_num3`、`in_num0 AND in_num2`、`in_num2 XOR in_num3`
2. 兩兩相加，得到兩個 5-bit 的和
3. 比較兩個和，較小者輸出到 `out_num0`，較大者輸出到 `out_num1`

程式：[`Comb.sv`](Comb.sv)

<p align="center">
  <img src="figures/Lab01_block_diagram.png" width="700" alt="Comb 的方塊圖">
  <br>
  Block Diagram
</p>

<details>
<summary>Vivado RTL Schematic</summary>

<p align="center">
  <img src="figures/schematic.jpg" width="800" alt="Comb 的 RTL Schematic">
  <br>
  Vivado RTL Schematic：四組位元運算 → 兩個加法器 → <code>&lt;=</code> 比較器控制兩個 MUX 排序輸出
</p>

</details>

## 驗證

testbench 另外寫了一段計算正確答案的程式（golden model），把全部 65,536 種輸入都跑一遍，逐一和電路的輸出比對。結果全部正確（`ALL 65536 PATTERNS PASS`）。

程式：[`tb_Comb.sv`](tb_Comb.sv)

<p align="center">
  <img src="figures/waveform.jpg" width="800" alt="Comb 的模擬波形">
  <br>
  <code>in_num0</code>～<code>in_num2</code> = 0、<code>in_num3</code> 遞增時，<code>out_num0</code> = <code>in_num3</code>、<code>out_num1</code> = 15 + <code>in_num3</code>
</p>

## 實作結果

Vivado Implementation 後的資源使用量：

| 資源 | 使用量 |
|---|---|
| LUT | 20 |
| FF | 0（純組合邏輯） |
| Latch | 0 |
| IOB | 26（4 × 4-bit 輸入 + 2 × 5-bit 輸出） |

## 執行方式

- 編譯 `Comb.sv`、`tb_Comb.sv`，top module 為 `tb_Comb`。
- 全部通過時會印出 `===== ALL 65536 PATTERNS PASS =====`。

## 檔案列表

| 檔案 | 說明 |
|---|---|
| [`Comb.sv`](Comb.sv) | 組合邏輯電路設計 |
| [`tb_Comb.sv`](tb_Comb.sv) | testbench + golden model，窮舉全部輸入 |
| [`figures/`](figures/) | 方塊圖、RTL Schematic 與模擬波形截圖 |
