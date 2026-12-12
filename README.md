# toeic-practice

多益（TOEIC Listening & Reading）練習程式：1,500 題原創仿真題，附完整中文詳解。

> 本題庫為原創高擬真模擬題，不是 ETS 正式考題，也與 ETS 無關聯。

## 題庫組成

| 部分 | 題數 | 說明 |
| --- | ---: | --- |
| Part 1 照片描述 | 7 | 照片 + 錄音選項 |
| Part 2 應答問題 | 89 | 含間接回應，選項逐一朗讀並停頓區隔 |
| Part 3 對話 | 144（48 組） | 含三人對話、圖表整合、言外之意 |
| Part 4 獨白 | 126（42 組） | 公告、廣告、語音訊息等 |
| Part 5 單字／片語／文法 | 804 | Lv1–Lv5，含長句幹、同詞性干擾選項與近年趨勢情境 |
| Part 6 短文填空 | 136（34 組） | 每組含句子插入題 |
| Part 7 閱讀測驗 | 194（47 組） | 單篇／雙篇／三篇、簡訊與線上聊天、跨篇對照計算 |

合計聽力 366 題（186 組）、閱讀 330 題（81 組）、Part 5 共 804 題，總計 1,500 題。
情境涵蓋商務辦公與生活面向：旅遊住宿、餐飲、購物、交通、健康、天氣、日常生活、娛樂、社區、教育、科技。

## 功能

- 今日任務：設定目標分數、考試日期與每天的時間，首頁只有一顆「開始今日題組」，系統自動排好到期複習、弱點新題與陷阱特訓
- 作答分級：每題依對錯、作答時間（與自己平常速度比較）、改答案方向、重播次數與「猜的」標記，評為 穩／不熟／猜的／錯
- 每題記憶排程：錯或猜的隔天再出；不熟 1–4 天後再確認（優先換同考點新題）；第一次就穩的直接算掌握；曾錯過的要在不同天穩穩答對兩次才算掌握
- 乾淨的計時：切出畫面或閒置不計入作答時間
- 弱點與陷阱：考點穩定度（猶豫算一半、猜對不算）、詞性／形近字等陷阱偵測與自動特訓
- 每組題數依專注時間（疲勞點）自動調整；本週沒進步的類別下週自動多排
- 每題附「為什麼出這題」；結果頁說明接下來的安排；沒答穩的題目自動加入複習卡
- 模擬考 50 題／40 分鐘、完整模擬考 200 題／120 分鐘
- 詳解：中文解析、關鍵字、單字家族；可標記「這題有問題」，標記的題目不再排進練習
- 複習卡（SM-2-lite 間隔重複）、錯題本、收藏、題庫瀏覽
- 詳細數據頁：預估分數區間、掌握進度、模擬考趨勢、週比較、弱點考點、陷阱、速度與改答案分析、時段表現

## 專案結構

```text
client/
  index.html
  build.mjs            # 由 Muse Space SDK 驅動的 client 打包
  src/
    App.tsx            # 主畫面與練習流程
    adaptive.ts        # 能力模型、個人速度基準、作答分級、預估分
    mastery.ts         # 每題記憶排程、考點掌握、陷阱、疲勞、今日題組
    api.ts             # 型別化 RPC client
    theme.css
    bank.ts            # 題庫型別與載入（啟動時透過 API 從資料庫讀取）
server/
  src/
    actions.ts         # getQuestionBank / getMedia / seedMedia / 進度與複習卡 actions
    privileged.ts      # 主機端媒體產生（TTS 合成音檔、抓取照片）
    schema.ts          # Drizzle schema（題庫、媒體、作答紀錄、錯題、複習卡）
drizzle/               # SQL migrations（0005 含題庫種子資料；0006 新增作答訊號與設定表）
docs/SPEC.md           # 產品與邏輯規格
space.json             # Muse web artifact 設定
```

## 執行環境說明

本程式原本是 Muse 平台的 TypeScript web artifact：client 為 React + Tailwind CSS v4，
server actions 透過 `@hatch/space-sdk` 提供型別化 RPC 與 SQLite（Drizzle）儲存。
`@hatch/space-sdk` 由 Muse runtime 提供，不在公開 npm 上，因此 `package.json`
未列入該相依；要在其他環境執行，需自行提供等效的 actions runtime
（`defineAction`、資料庫與 query invalidation）或將 `server/src/actions.ts`
改寫為一般後端 API。題庫、選題邏輯與 UI 本身不依賴特定平台。

其餘相依（React、TanStack Query、Drizzle ORM、Zod、Recharts、lucide-react）
皆為公開 npm 套件，版本見 `package.json`。

## 資料與隱私

此 repo 只包含程式、題庫種子資料與規格，**不包含任何個人學習紀錄**：
沒有作答事件、進度快照、錯題本或複習卡資料（`app.db` 未納入，
`.gitignore` 亦排除資料庫與建置產物）。題庫（題目、題組、選項、詳解、
單字家族、媒體設定）以種子資料形式放在 migration 0005，程式啟動時
從資料庫讀取；學習進度在執行時由使用者自己的資料庫累積。

## 素材來源

- 聽力音檔：不以 mp3 檔案存在 repo。逐字稿與講者／語音／語速／停頓設定
  存在資料庫（`question_groups`＋`media_assets`），後端第一次需要時
  以語音合成產生並存入 blob 儲存（美式／英式／澳式／愛爾蘭口音）。
  Part 1／2 選項不印出文字，音檔逐段唸「Option A/B/C(/D)」並以停頓區隔。
- Part 1 照片：來源網址存在 `media_assets.source_url`，第一次需要時
  抓取並存入 blob 儲存；來源連結亦記錄於 `docs/SPEC.md`。
