# 數位電路與系統

觀看**數位電路與系統** OCW，並實作 2021 年的 Lab 題目。以 SystemVerilog 撰寫 RTL 設計與 testbench，並使用 **Vivado** 完成模擬、合成、Implementation 與時序分析。每個 Lab 資料夾內都有獨立的 README，說明設計、驗證方式與執行方法。

> Lab 題目（含方塊圖）與 `PATTERN.sv` 測資取自 [krz-max/Digital-Circuits-and-Systems](https://github.com/krz-max/Digital-Circuits-and-Systems)，非本人撰寫。
> 部分 Lab 的 `PATTERN.sv` 未公開，這些 Lab 改用自己撰寫的 testbench 驗證（如 Lab 01 的 `tb_Comb.sv`）。

本 repo 會隨課程進度持續更新。

## Lab 列表

| Lab | 主題 | 重點 |
|---|---|---|
| [Lab 01](Lab_01/) | 組合邏輯 | 位元運算、加法與比較排序；自寫 golden model 窮舉驗證全部 65,536 種輸入 |
| [Lab 02](Lab_02/) | 循序邏輯 | 可設定目標值的計時器（MUX、DFF、Counter、Comparator）；處理 reset 後誤觸發 |

## 環境需求

- 開發與模擬使用 **Vivado**（Vivado Simulator），各 Lab 的波形截圖皆來自 Vivado。
- 程式只使用標準 SystemVerilog 語法，其他支援 SystemVerilog 的模擬器（如 VCS、Xcelium、Questa / ModelSim、[EDA Playground](https://www.edaplayground.com/)）應該也能執行。
- 每個 Lab 資料夾彼此獨立，將該資料夾內的所有 `.sv` 一起編譯即可。

## 作者

- 張茲逸｜中興大學 電機工程研究所
