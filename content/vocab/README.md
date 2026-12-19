# 單字庫原始檔

- `core*.txt`：每行一個字，格式為 `word | KK | 詞性 | 中文 | 變形 | 片語 | 例句 | 例句中文`；`## 情境` 開頭的行是情境標題。
- `extra*.txt`：替已有的字補充變形與片語，格式為 `word | 補充變形 | 補充片語`。
- `relations.txt`：同義詞與反義詞，格式為 `word | 同義詞, 同義詞 | 反義詞, 反義詞`，自行撰寫；細節見檔案開頭。
- `glossary.txt`：課程以外的字的中文，只用來在答題後顯示意思，不會排進課程；格式見檔案開頭。
- 建置：`python3 scripts/build_vocab.py` 產生 `client/public/vocab.json`。檔案依自然順序讀取（core2 在 core10 之前），新增檔案只會在後面增加課程，不會改動既有課程編號。

## 選字來源

`core9.txt`–`core12.txt` 的選字參考 TOEIC Service List 1.2（Browne, C. & Culligan, B., 2013, www.newgeneralservicelist.com，CC BY-SA 4.0），並排除國中程度的簡單字與已收錄的字。解釋、片語與例句皆為自行撰寫。
