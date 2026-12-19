# 第九批：依考點分組的 Part 5 新題（191 題）

| 檔案 | 題號 | 題數 | 內容 |
| --- | --- | --- | --- |
| phrases.txt | Z1001–Z1060 | 60 | 題庫沒考過的多益常見片語（as of、contingent on、in compliance with、fill in for…） |
| confusables.txt | Z2001–Z2069 | 69 | 易混淆字，每組約兩題（affect/effect、rise/raise、despite/although、by/until…） |
| vocab.txt | Z3001–Z3040 | 40 | 題庫沒當選項考過的單字（commence、stringent、procure、tariff…） |
| grammar.txt | Z4001–Z4022 | 22 | 倒裝、假設語氣、that 子句原形、關係詞、分詞構句、完成式等 |

題幹多為 15–20 字，等級 3–5，正解位置打散。易混淆字組定義在
`content/knowledge/confusables.txt`，`scripts/build_knowledge.py` 會把新舊題目歸到各組（`c:` 開頭）。

    PYTHONUTF8=1 python content/additions-2026-12i/build.py
    PYTHONUTF8=1 python scripts/build_knowledge.py
    python scripts/check_bank.py

線上資料庫：在 12e、12f、12g、12h 之後執行 `toeic-part5-concepts.sql`（可重複執行）。
