# Lab 02 — 循序邏輯

可設定目標值的計時器：讀入目標值後開始計數，數到時輸出 `out_valid`。實作時補上方塊圖沒畫到的歸零與 reset 誤觸發處理。

## 設計

`in_valid` 拉高時讀入 5-bit 目標值 `in`，接著每個 cycle 計數加 1，數到目標值時 `out_valid` 輸出 1。

| 元件 | 功能 |
|---|---|
| Multiplexer | `in_valid` = 1 時選新的輸入，否則透過回授線保留原值 |
| 上排 DFF | 存目標值（非同步 active-low reset） |
| Counter | 計數值加 1；收到新輸入時歸零重新計數 |
| 下排 DFF | 存目前計數值（非同步 active-low reset） |
| Comparator | 計數值等於目標值時輸出 1 |

實作時補上了兩個方塊圖沒畫到的細節：

- **收到新輸入時 counter 要歸零**，否則會接續上一筆的計數值。
- **目標值為 0 時不觸發**：reset 後計數值與目標值都是 0，若不加這個條件，`out_valid` 會在還沒收到任何輸入時就誤觸發。

程式：[`Timer.sv`](Timer.sv)

<p align="center">
  <img src="figures/Lab02_block_diagram.png" width="700" alt="Timer 的方塊圖">
  <br>
  Block Diagram
</p>

<details>
<summary>Vivado RTL Schematic</summary>

<p align="center">
  <img src="figures/schematic.jpg" width="800" alt="Timer 的 RTL Schematic">
  <br>
  Vivado RTL Schematic：輸入端的 MUX 被合成為 <code>in_reg</code> 的 Clock Enable（<code>in_valid</code> 接 CE）；<code>cnt</code> 經加法器與 MUX 回授，<code>=</code> 與 <code>!=</code> 比較器經 AND 產生 <code>out_valid</code>
</p>

</details>

## 驗證

用測資 `PATTERN.sv` 隨機產生 500 個目標值，檢查每一次 `out_valid` 是否在正確的時間拉高。結果全部正確。

<p align="center">
  <img src="figures/waveform.jpg" width="800" alt="Timer 的模擬波形">
  <br>
  reset 後 <code>in_reg</code> = 0，<code>out_valid</code> 不會誤觸發；<code>in_valid</code> 讀入 8 後 <code>cnt</code> 歸零重新計數，數到 8 時 <code>out_valid</code> 拉高一個 cycle
</p>

## 實作結果

Vivado Implementation 後的結果（時脈約束 10 ns，即 100 MHz）：

| 項目 | 結果 |
|---|---|
| LUT | 7 |
| FF | 10（目標值、計數值各 5 bit） |
| Latch | 0 |
| IOB | 9（clk、rst_n、in_valid、5-bit in、out_valid） |
| WNS（setup） | 8.995 ns |
| WHS（hold） | 0.192 ns |

時序全部符合，沒有失敗的路徑。

## 執行方式

- 編譯 `Timer.sv`、`PATTERN.sv`、`TESTBENCH.sv`，top module 為 `TESTBENCH`。
- 每筆通過時會印出 `PASS PATTERN NO.xxx`。
- 跑 Implementation 時加入約束檔 `timer.xdc`（時脈週期 10 ns）。

## 檔案列表

| 檔案 | 說明 |
|---|---|
| [`Timer.sv`](Timer.sv) | 計時器電路設計 |
| [`TESTBENCH.sv`](TESTBENCH.sv) | 連接 `Timer` 與 `PATTERN` 的 top module |
| [`PATTERN.sv`](PATTERN.sv) | 隨機測資與答案檢查 |
| [`timer.xdc`](timer.xdc) | 時脈約束（10 ns） |
| [`figures/`](figures/) | 方塊圖、RTL Schematic 與模擬波形截圖 |
