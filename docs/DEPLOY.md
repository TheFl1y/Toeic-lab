# 部署到 Cloudflare Pages（免費）＋ Turso 資料庫

網站和 API 放在 Cloudflare Pages（免費方案），資料存在 Turso。
程式推到 GitHub 後，Cloudflare 會自動重新部署。

## 費用

全部使用免費額度：

- Cloudflare Pages：網站與 API，每天 10 萬次請求
- Turso：資料庫
- Workers AI：產生聽力音檔，每天約可產生 10–12 組。音檔只在第一次開到那一組時產生，之後重複使用。額度用完時，當天改用瀏覽器內建語音朗讀逐字稿，隔天自動恢復

## 1. 確認 Turso 資料庫

資料庫裡需要有題庫和進度資料表（`question_groups`、`media_assets`、`question_stats`、`answer_events`、`review_cards`、`sessions`）。

- 如果資料是從 Muse 匯出後匯入的，通常已經有了。
- 如果是空的資料庫，請在 Turso 的網頁後台（Database → Edit Data → SQL Console），
  或用 `turso db shell toeic-lab < 檔案`，依序執行：
  `drizzle/0002_quiz_progress_tables.sql`、`0003_review_cards_and_answer_events.sql`、
  `0004_answer_events_hesitation_signals.sql`、`0005_question_bank_tables_and_seed.sql`。
- 0006、0007 新增的欄位和資料表，網站第一次連線時會自動補上，不用手動執行。

接著建立一組讀寫用的 Token：Turso 後台 → 你的資料庫 → **Create Token**（權限選 Read & Write）。
這組 Token 等同資料庫密碼，**不要貼在聊天、GitHub 或任何公開的地方**。

## 2. 在 Cloudflare 建立 Pages 專案

1. 到 https://dash.cloudflare.com 註冊或登入（免費方案即可）。
2. 左側選 **Workers & Pages** → **Create** → **Pages** → **Connect to Git**。
3. 授權 GitHub，選擇 `TheFl1y/Toeic-lab`。
4. 設定：
   - Production branch：`cloudflare-turso`（之後合併進 main 的話改成 `main`）
   - Framework preset：None
   - Build command：`npm run build`
   - Build output directory：`dist`
5. 按 **Save and Deploy**。第一次部署會因為還沒設定資料庫而無法讀資料，這是正常的。

## 3. 設定資料庫連線

Pages 專案 → **Settings** → **Variables and Secrets** → **Add**，兩個都選 **Secret** 類型：

| 名稱 | 值 |
|---|---|
| `TURSO_DATABASE_URL` | `libsql://toeic-lab-thefl1y.aws-ap-northeast-1.turso.io` |
| `TURSO_AUTH_TOKEN` | 步驟 1 建立的 Token |
| `APP_PASSWORD`（建議） | 自己訂一組密碼。設定後，每台裝置第一次打開網站要輸入一次 |

語音服務（Workers AI）已寫在 `wrangler.toml`，不用另外設定。
如果 Settings → Bindings 裡沒有出現 `AI`，手動新增一個 Workers AI binding，名稱填 `AI`。

設定完到 **Deployments** → 最新一筆 → **Retry deployment**，讓設定生效。

## 4. 檢查

打開 `https://你的專案名稱.pages.dev/api/health`，應該看到：

```json
{ "database": true, "speech": true, "missingTables": [], "questionGroups": 267, "ok": true, ... }
```

- `database: false`：步驟 3 的兩個變數沒設定好
- `missingTables` 有內容：步驟 1 的 SQL 還沒匯入
- `error` 出現 401：Token 錯誤或過期，重新建立一組
- `speech: false`：Workers AI binding 沒設定，聽力會改用瀏覽器語音

`ok: true` 之後，打開 `https://你的專案名稱.pages.dev` 就能使用。

## 本機開發（選用）

```sh
npm install
npx wrangler pages dev -- npx vite   # 需要在 .dev.vars 放 TURSO_DATABASE_URL、TURSO_AUTH_TOKEN
```

## 程式結構

- `client/`：網頁（React + Vite），題庫是靜態檔 `client/public/bank.json`
- `functions/api/[action].ts`：API（Cloudflare Pages Functions），`POST /api/<動作>`
- `functions/media/[[path]].ts`：已產生的音檔
- `server/core/`：動作實作（直接用 SQL 透過 Turso HTTP API 讀寫）、語音產生、資料表升級
- `scripts/build-bank.ts`：題庫 SQL 改了之後，用 `bun scripts/build-bank.ts` 重新產生 `bank.json`

## 已知限制

- 只有一個使用者：所有人共用同一份進度。沒設 `APP_PASSWORD` 的話，知道網址的人都能使用、甚至清除你的進度，
  所以建議一定要設密碼，也不要公開分享網址。
- Part 1 照片直接從原始網站載入，少數網站會擋外部載入，這時會顯示文字說明。
- 免費方案每次請求的運算時間很短，所以作答紀錄只回傳最近約 12,000 題（約一年的練習量）。
