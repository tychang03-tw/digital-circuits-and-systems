# Lab 03 — 循序邏輯

連續輸入一串 8-bit 數字，即時追蹤最大值與最小值；輸入結束後拉高 `out_valid` 一個 cycle 輸出結果。實作時補上方塊圖沒畫到的 `out_valid` 產生邏輯。

## 設計

`in_valid` 為 1 時，每個 cycle 讀入一個 8-bit 數字 `in_num`，與目前的最大值、最小值比較並更新。`in_valid` 結束後輸出結果，接著把最大值、最小值清回初始值（0 與 255），準備下一組資料。

| 元件 | 功能 |
|---|---|
| 上排 Comparator（>）+ MUX | `in_num` 比目前最大值大時，選新的數字，否則維持原值 |
| 上排 DFF | 存目前最大值（reset 為 0） |
| 下排 Comparator（<）+ MUX | `in_num` 比目前最小值小時，選新的數字，否則維持原值 |
| 下排 DFF | 存目前最小值（reset 為 255） |

實作時補上了方塊圖沒畫到的 `out_valid` 產生邏輯：

- **多用一個 DFF 記住上一拍的 `in_valid`**，當上一拍是 1、這一拍是 0，就代表輸入剛結束，下一拍拉高 `out_valid`。

程式：[`Maxmin.sv`](Maxmin.sv)

<p align="center">
  <img src="figures/Lab03_block_diagram.png" width="700" alt="Maxmin 的方塊圖">
  <br>
  Block Diagram
</p>

<details>
<summary>Vivado RTL Schematic</summary>

<p align="center">
  <img src="figures/schematic.jpg" width="800" alt="Maxmin 的 RTL Schematic">
  <br>
  Vivado RTL Schematic：上下兩排各為比較器 + MUX + 暫存器，分別追蹤最大值與最小值；<code>out_max</code> 的 reset 值 0 使用 CLR 腳，<code>out_min</code> 的 reset 值 255 則使用 PRE（preset）腳；左上方的 <code>in_valid_d</code> 與 AND 閘負責產生 <code>out_valid</code>
</p>

</details>

## 驗證

用測資 `PATTERN.sv` 隨機產生 1000 組資料（每組 15 個數字），檢查每一組的最大值與最小值是否正確。結果全部正確。

<p align="center">
  <img src="figures/waveform.jpg" width="800" alt="Maxmin 的模擬波形">
  <br>
  第一組數字輸入時，<code>out_max</code> 依序更新為 8、121、219、233，<code>out_min</code> 為 8；輸入結束後 <code>out_valid</code> 拉高一個 cycle 輸出結果，接著清回 0 與 255，開始下一組
</p>

## 實作結果

Vivado Implementation 後的結果（時脈約束 10 ns，即 100 MHz）：

| 項目 | 結果 |
|---|---|
| LUT | 19 |
| FF | 19（程式中 18 個：`out_max` 8、`out_min` 8、`in_valid_d` 1、`out_valid` 1；另 1 個是 Vivado 自動複製的 `out_valid`） |
| Latch | 0 |
| IOB | 28（clk、rst_n、in_valid、8-bit in_num、8-bit out_max、8-bit out_min、out_valid） |
| WNS（setup） | 7.349 ns |
| WHS（hold） | 0.197 ns |

時序全部符合，沒有失敗的路徑。

## 執行方式

- 編譯 `Maxmin.sv`、`PATTERN.sv`、`TESTBENCH.sv`，top module 為 `TESTBENCH`。
- 全部通過時會印出 `You have passed all patterns!`。
- 跑 Implementation 時加入約束檔 `maxmin.xdc`（時脈週期 10 ns）。

## 檔案列表

| 檔案 | 說明 |
|---|---|
| [`Maxmin.sv`](Maxmin.sv) | 最大值／最小值電路設計 |
| [`TESTBENCH.sv`](TESTBENCH.sv) | 連接 `Maxmin` 與 `PATTERN` 的 top module |
| [`PATTERN.sv`](PATTERN.sv) | 隨機測資與答案檢查 |
| [`maxmin.xdc`](maxmin.xdc) | 時脈約束（10 ns） |
| [`figures/`](figures/) | 方塊圖、RTL Schematic 與模擬波形截圖 |
