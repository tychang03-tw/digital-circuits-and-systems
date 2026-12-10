# Lab 01 — Combinational Circuit

四個 4-bit 輸入經過位元運算與加法後，比較兩個結果並由小到大輸出。自寫 golden model，**窮舉全部 65,536 種輸入**驗證。

## 設計

四個 4-bit 輸入先做四組位元運算（XNOR、OR、AND、XOR），兩兩相加得到兩個 5-bit 的和，再比較大小，較小者輸出到 `out_num0`、較大者輸出到 `out_num1`。

<p align="center">
  <img src="figures/Lab01_block_diagram.png" width="700" alt="Comb 的方塊圖">
  <br>
  Block Diagram
</p>

**實作重點**

- **加法結果用 5 bit 存**，保留進位（兩個 4-bit 相加最大是 30）。
- **全部用 `assign` 寫成純組合邏輯**，不會產生 Latch。

程式：[`Comb.sv`](Comb.sv)

## 驗證

自己撰寫測資 `PATTERN.sv`，內含計算正確答案的程式（golden model），把全部 65,536 種輸入都跑一遍，逐一和電路的輸出比對。結果全部正確。

程式：[`PATTERN.sv`](PATTERN.sv)、[`TESTBENCH.sv`](TESTBENCH.sv)

<p align="center">
  <img src="figures/waveform.jpg" width="800" alt="Comb 的模擬波形">
  <br>
  <code>in_num0</code>～<code>in_num2</code> = 0、<code>in_num3</code> 遞增時，<code>out_num0</code> = <code>in_num3</code>、<code>out_num1</code> = 15 + <code>in_num3</code>
</p>

## 執行方式

- 編譯 `Comb.sv`、`PATTERN.sv`、`TESTBENCH.sv`，top module 為 `TESTBENCH`。
- 全部通過時會印出 `You have passed all patterns!`。

## 檔案列表

| 檔案 | 說明 |
|---|---|
| [`Comb.sv`](Comb.sv) | 組合邏輯電路設計 |
| [`TESTBENCH.sv`](TESTBENCH.sv) | 連接 `Comb` 與 `PATTERN` 的 top module |
| [`PATTERN.sv`](PATTERN.sv) | 自行撰寫的測資與 golden model，窮舉全部輸入 |
| [`figures/`](figures/) | 方塊圖與模擬波形截圖 |
