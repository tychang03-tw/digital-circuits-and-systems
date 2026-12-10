# Lab 04 — 有限狀態機（FSM）

每個 cycle 輸入 1 bit 的 `in_data`，電路依此在 8 個狀態之間轉移，進入 S_7 時輸出 `out` = 1。`in_state_reset` 可在任何時候把狀態拉回 S_0。

## 設計

狀態轉移表：

| 目前狀態 | `in_data` = 0 | `in_data` = 1 |
|---|---|---|
| S_0 | S_2 | S_1 |
| S_1 | S_4 | S_1 |
| S_2 | S_3 | S_4 |
| S_3 | S_6 | S_5 |
| S_4 | S_5 | S_4 |
| S_5 | S_7 | S_5 |
| S_6 | S_6 | S_7 |
| S_7 | S_7 | S_7 |

- **`in_state_reset` = 1** 時，不論目前狀態，下一個狀態都回到 S_0（同步 reset）；`rst_n` 則是非同步 reset。
- **`out` 用暫存器輸出**：先用下一個狀態算出 `out`，再和狀態在同一個 clock 邊緣一起存進暫存器。這樣 `out` 和 `out_cur_state` 會在同一個 cycle 對齊，而且輸出不會有組合邏輯產生的突波（glitch）。
- `case` 有寫 `default`，避免產生 Latch。

程式：[`Seq.sv`](Seq.sv)

<p align="center">
  <img src="figures/Lab04_state_diagram.jpg" width="700" alt="Seq 的狀態圖">
  <br>
  State Diagram
</p>

## 驗證

用測資 `PATTERN.sv` 隨機產生 1000 筆輸入（每 10 筆觸發一次 `in_state_reset`），每個 cycle 檢查 `out_cur_state` 與 `out` 是否正確。結果全部正確。

<p align="center">
  <img src="figures/waveform.jpg" width="800" alt="Seq 的模擬波形">
  <br>
  reset 後狀態為 S_0；輸入 0、0、0、1 依序經過 S_2 → S_3 → S_6 → S_7，進入 S_7 後 <code>out</code> 拉高並維持；<code>in_state_reset</code> 拉高後回到 S_0
</p>

## 實作結果

Vivado Implementation 後的結果（時脈約束 5 ns，即 200 MHz）：

| 項目 | 結果 |
|---|---|
| LUT | 5 |
| FF | 4（狀態 3 bit、`out` 1 bit） |
| Latch | 0 |
| IOB | 8（clk、rst_n、in_data、in_state_reset、3-bit out_cur_state、out） |
| WNS（setup） | 4.197 ns |
| WHS（hold） | 0.213 ns |

時序全部符合，沒有失敗的路徑。

## 執行方式

- 編譯 `Seq.sv`、`PATTERN.sv`、`TESTBENCH.sv`，top module 為 `TESTBENCH`。
- 全部通過時會印出 `You have passed all patterns!`。
- 跑 Implementation 時加入約束檔 `seq.xdc`（時脈週期 5 ns）。

## 檔案列表

| 檔案 | 說明 |
|---|---|
| [`Seq.sv`](Seq.sv) | FSM 電路設計 |
| [`TESTBENCH.sv`](TESTBENCH.sv) | 連接 `Seq` 與 `PATTERN` 的 top module |
| [`PATTERN.sv`](PATTERN.sv) | 隨機測資與答案檢查 |
| [`seq.xdc`](seq.xdc) | 時脈約束（5 ns） |
| [`figures/`](figures/) | 狀態圖與模擬波形截圖 |
