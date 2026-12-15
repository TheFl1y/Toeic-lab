# 2026-12 第六批：重寫 Part 7 雙篇、三篇閱讀 20 組（100 題）

- `toeic-multi-passage-rewrite.sql`：在資料庫上執行一次（Muse、Turso 都要），要先執行前五批。重複執行不會有問題。
- **要和新版 `bank.json` 一起上線**，否則兩邊的文章和答案會不同。
- 範圍是 R7-28 到 R7-47（題目 R795–R7194）。題組與題目編號、主題和情境不變，但文章、題目和答案都是新的，所以這 100 題以前的作答紀錄對應的是舊題目。

| 項目 | 原本 | 現在 |
|---|---:|---:|
| 每組總字數 | 87–約 150 | 320–407 |
| 答案位置 A/B/C/D | — | 各 25 題 |

每組至少兩題要對照兩篇以上的文章才能作答。

## 修改方式

編輯 `double1.txt`、`double2.txt`、`triple1.txt`、`triple2.txt` 後執行下列指令。每題第一個選項（`=`）是正解，順序由程式排列：金額、時刻、日期和 [1]–[4] 由小到大，其他平均分配。

```sh
python3 content/additions-2026-12f/build.py   # 更新 bank.json 並產生 SQL
python3 scripts/build_knowledge.py
python3 scripts/check_bank.py                 # 檢查題庫
```
