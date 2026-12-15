# 2026-12 第五批：答案品質修正 208 題

- `toeic-answer-quality-fixes.sql`：在資料庫上執行一次（Muse、Turso 都要），要先執行前四批。重複執行不會有問題。
- **要和新版 `bank.json` 一起上線**：Part 2 的音檔依資料庫的逐字稿產生，只更新其中一邊，聽到的選項會和畫面不同。
- 正解內容、答案位置和題目編號都不變，作答紀錄可保留。

| 項目 | 題數 | 內容 |
|---|---:|---|
| Part 2 | 113 | 加長一個錯誤選項，「正解最長」從 89% 降到 31%（隨機約 33%）；同時換掉其實也能當回應的選項 |
| Part 5 | 95 | 換掉放進空格也說得通的錯誤選項，並改寫解析；HV020、TV016 另外改了題幹 |

改過的 113 段聽力會重新產生音檔。免費額度每天約 10–12 組，用完時當天改用瀏覽器語音。

## 修改方式

編輯 `part2.txt`、`ambiguous.txt`、`text.txt`、`why.txt` 後執行：

```sh
python3 content/additions-2026-12e/build.py   # 更新 bank.json 並產生 SQL
python3 scripts/build_knowledge.py
python3 scripts/check_bank.py                 # 檢查題庫
```
