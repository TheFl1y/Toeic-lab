# 2026-12 第八批：句子插入題重寫、選項長度調整

- `toeic-option-length-fixes.sql`：在資料庫上執行一次，要先執行前七批。重複執行不會有問題。
- 聽力逐字稿沒有改，音檔不用重做。

| 項目 | 題數 | 內容 |
|---|---:|---|
| Part 6 句子插入 | 51 | 選項全部重寫，錯誤選項和主題有關但與前後文矛盾；空格不再獨立成段。10 題調整了答案位置 |
| Part 6 R6-07 | 3 | 原本一篇有三題句子插入，其中兩題改成單字與文法題，另一題修正句首大小寫 |
| Part 3、4、7 | 208 | 加長錯誤選項；正解內容與位置不變 |

「正解最長」的比例：句子插入 94% → 10%（四個選項長度相差不到兩成），Part 3 53% → 22%，Part 4 51% → 22%，Part 7 39% → 26%（隨機約 25%）。

## 修改方式

編輯 `sentences.txt`、`lengths.txt` 後執行：

```sh
python3 content/additions-2026-12h/build.py   # 更新 bank.json 並產生 SQL
python3 scripts/build_knowledge.py
python3 scripts/check_bank.py                 # 檢查題庫
```
