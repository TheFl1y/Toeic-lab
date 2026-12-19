# toeic-practice

多益（TOEIC Listening & Reading）練習程式：2,752 題原創仿真題，附完整中文詳解。

> 本題庫為原創高擬真模擬題，不是 ETS 正式考題，也與 ETS 無關聯。

## 題庫組成

| 部分 | 題數 | 說明 |
| --- | ---: | --- |
| Part 1 照片描述 | 30 | 照片 + 錄音選項 |
| Part 2 應答問題 | 193 | 含間接回應，選項逐一朗讀並停頓區隔 |
| Part 3 對話 | 231（77 組） | 含三人對話、圖表整合、言外之意 |
| Part 4 獨白 | 204（68 組） | 公告、廣告、語音訊息等 |
| Part 5 單字／片語／文法 | 1,481 | Lv1–Lv5，含長句幹、同詞性干擾選項與近年趨勢情境 |
| Part 6 短文填空 | 224（56 組） | 每組含句子插入題 |
| Part 7 閱讀測驗 | 389（98 組） | 單篇／雙篇／三篇、簡訊與線上聊天、跨篇對照計算 |

合計聽力 658 題（368 組）、閱讀 613 題（154 組）、Part 5 共 1,481 題，總計 2,752 題，另有 2,002 個單字的課程。
修改題庫後請執行 `python3 scripts/check_bank.py` 檢查。
情境涵蓋商務辦公與生活面向：旅遊住宿、餐飲、購物、交通、健康、天氣、日常生活、娛樂、社區、教育、科技。

## 部署

這個分支跑在 Cloudflare Pages（免費）＋ Turso 資料庫上，設定步驟見 [docs/DEPLOY.md](docs/DEPLOY.md)。

## 在自己的電腦上使用

不需要 Cloudflare 或 Turso，只要 Node.js 20 以上：

```powershell
npm install
npm run package:local
```

完成後點兩下 `release/TOEIC-Lab-local/Start-TOEIC-Lab.cmd`。學習紀錄存在該資料夾的 `data/toeic-lab.db`，
重新打包不會動到它。聽力音檔由 `scripts/build_audio.py` 用開源語音模型 Kokoro（Apache 2.0）在本機合成，放在 `client/public/audio/`；沒有音檔的題組才用瀏覽器語音。本機版有 2,609 題，少了 23 題 Part 1，因為它們的照片網址只存在線上資料庫。
程式在 `local/`：`server.ts` 共用 `server/core` 的動作，`sqlite.ts` 以本機 SQLite 檔取代 Turso。

## 功能

- 今日任務：設定目標分數、考試日期與每天的時間，首頁只有一顆「開始今日題組」，系統自動排好到期複習、弱點新題與陷阱特訓；每組先保留聽力與閱讀名額，14 天內出現過的題組排到後面
- 作答分級：每題依對錯、作答時間（與自己平常速度比較）、改答案方向、重播次數與「猜的」標記，評為 穩／不熟／猜的／錯
- 每題記憶排程：錯或猜的隔天再出；不熟 1–4 天後再確認（優先換同考點新題）；第一次就穩的直接算掌握；曾錯過的要在不同天穩穩答對兩次才算掌握
- 乾淨的計時：切出畫面或閒置不計入作答時間
- 弱點與陷阱：考點穩定度（猶豫算一半、猜對不算）、詞性／形近字等陷阱偵測與自動特訓
- 每組題數依專注時間（疲勞點）自動調整；本週沒進步的類別下週自動多排
- 錯因自動判斷：觀念不懂／單字不熟／被陷阱騙／看錯題意／粗心／時間不夠，並安排對應練習；結果頁可一鍵修正，系統依修正學習
- 作答前點不懂的單字只做標記、不顯示意思（練習從上下文猜字）；答完才顯示中文，沒猜對的存進「我的生字」並排進複習，之後也會在其他題目再出現。模擬考交卷後再一起看
- 依考試日期切換策略（累積期、鞏固期、衝刺期、考前調整），依目標分數優先排「每分鐘最能加分」的類別
- 隔幾天回來先暖身；每日量與實際狀況差太多時建議調整；複習卡與題目互相連動；「猜的」準確度分析
- 每題附「為什麼出這題」；結果頁說明接下來的安排；沒答穩的題目自動加入複習卡
- 模擬考 50 題／40 分鐘、完整模擬考 200 題／120 分鐘
- 詳解：中文解析、關鍵字、單字家族；可標記「這題有問題」，標記的題目不再排進練習
- 複習卡（SM-2-lite 間隔重複）、錯題本、收藏、題庫瀏覽
- 詳細數據頁：預估分數區間、掌握進度、模擬考趨勢、週比較、弱點考點、陷阱、速度與改答案分析、時段表現

## 專案結構

```text
client/
  index.html
  public/bank.json     # 題庫靜態檔（由 drizzle/0005 產生：bun scripts/build-bank.ts）
  src/
    App.tsx            # 主畫面與練習流程
    adaptive.ts        # 能力模型、個人速度基準、作答分級、預估分
    mastery.ts         # 每題記憶排程、考點掌握、陷阱、錯因、考試階段、今日題組
    api.ts             # 型別化 API client（POST /api/<動作>）
    bank.ts            # 題庫型別與載入
    theme.css
functions/
  api/[action].ts      # Cloudflare Pages Function：API 入口、GET /api/health
  media/[[path]].ts    # 已產生的聽力音檔
server/core/
  actions.ts           # 所有動作（SQL 直接透過 Turso HTTP API）
  sql.ts               # Turso HTTP 用戶端（只用 fetch，不需驅動程式）
  media.ts             # Workers AI（Deepgram Aura）產生聽力音檔
  schema.ts            # 首次連線時補上缺少的欄位與資料表
  router.ts            # 驗證參數、密碼檢查、錯誤處理
drizzle/               # SQL migrations（0005 題庫種子；0006 作答訊號與設定；0007 錯因、查字、卡片連動）
docs/DEPLOY.md         # 部署步驟
docs/SPEC.md           # 產品與邏輯規格
wrangler.toml          # Cloudflare Pages 設定
vite.config.ts
```

## 執行環境說明

網頁是 React + Tailwind CSS v4（Vite 打包），API 是 Cloudflare Pages Functions，
資料存在 Turso（libSQL／SQLite）。原本在 Muse 上執行的版本保留在 `smart-engine-ui-cleanup` 分支。

## 資料與隱私

此 repo 只包含程式、題庫種子資料與規格，**不包含任何個人學習紀錄**：
沒有作答事件、進度快照、錯題本或複習卡資料（`app.db` 未納入，
`.gitignore` 亦排除資料庫與建置產物）。題庫（題目、題組、選項、詳解、
單字家族、媒體設定）以種子資料形式放在 migration 0005，程式啟動時
以靜態檔 `client/public/bank.json` 提供；學習進度在使用者自己的 Turso 資料庫累積。

## 素材來源

- 聽力音檔：不以 mp3 檔案存在 repo。逐字稿與講者／語音／語速／停頓設定
  存在資料庫（`question_groups`＋`media_assets`），第一次開到該組時
  以 Workers AI（Deepgram Aura）產生並存入資料庫的 `media_blobs`；
  免費額度用完時改用瀏覽器內建語音朗讀逐字稿。
  Part 1／2 選項不印出文字，音檔逐段唸「Option A/B/C(/D)」並以停頓區隔。
- Part 1 照片：來源網址存在 `media_assets.source_url`，網頁直接從原網址載入；
  來源連結亦記錄於 `docs/SPEC.md`。
