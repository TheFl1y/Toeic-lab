# 2026-12 第七批：新增 Part 5 單字題 120 題

- `toeic-vocab-120-questions.sql`：在資料庫上執行一次（Muse、Turso 都要），要先執行前六批，並和新版 `bank.json` 一起上線。重複執行不會有問題。
- 編號 W5001–W5120，沒有更動任何舊題目。
- 每題考一個單字題還沒考過的字（commitment、simultaneously 在片語或文法題出現過）。
- 名詞 45、動詞 38、形容詞 24、副詞 13；3 級 15 題、4 級 38 題、5 級 67 題。題幹 14–22 字，四個選項詞性相同。

## 修改方式

編輯 `nouns.txt`、`verbs.txt`、`modifiers.txt` 後執行：

```sh
python3 content/additions-2026-12g/build.py   # 更新 bank.json 並產生 SQL
python3 scripts/build_knowledge.py
python3 scripts/check_bank.py                 # 檢查題庫
```
