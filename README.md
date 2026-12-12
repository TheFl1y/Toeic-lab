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

- 智能推薦：依能力估計（Lv1–Lv5 動態難度）、弱點類別、情境分散（商務題約占三分之一上限）、未做題優先與錯題冷卻選題
- 自訂練習：依類別、難度、情境、題組數挑選；題組整組顯示、整組送出
- 總模擬考：50 題／40 分鐘，涵蓋 Part 1–7，比例依正式考試縮放
- 詳解：每題附中文解析、關鍵字與單字家族（原型、變形、詞性、相關字、常見搭配）
- 複習卡：單字／片語／文法卡片，SM-2-lite 間隔重複排程
- 答題節奏分析：記錄每題作答時間、改答案與重播次數，練習後給系統觀察報告（不中途提示、不更換下一題）
- 預估分數：依近期表現、題目難度與作答速度估計，並顯示區間
- 錯題本、收藏、題庫瀏覽（可依情境／難度篩選）

## 專案結構

```text
client/
  index.html
  build.mjs            # 由 Muse Space SDK 驅動的 client 打包
  src/
    App.tsx            # 主畫面與練習流程
    adaptive.ts        # 能力模型、選題、節奏分析、預估分
    handoff.ts         # 交接檔產生（規格 + 題庫匯出）
    api.ts             # 型別化 RPC client
    theme.css
    bank.ts            # 題庫型別與載入（啟動時透過 API 從資料庫讀取）
server/
  src/
    actions.ts         # getQuestionBank / getMedia / seedMedia / 進度與複習卡 actions
    privileged.ts      # 主機端媒體產生（TTS 合成音檔、抓取照片）
    schema.ts          # Drizzle schema（題庫、媒體、作答紀錄、錯題、複習卡）
drizzle/               # SQL migrations（0005 含題庫種子資料，不含個人學習紀錄）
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
