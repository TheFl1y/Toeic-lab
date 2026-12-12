# 產品與邏輯規格

## 定位

TOEIC Listening & Reading 練習程式（繁體中文介面）。所有題目皆為原創仿真題，
依正式考試的題型、難度與資訊密度設計，不複製 ETS 試題。

## 題庫

- 總計 1,500 題：Part 5 共 804 題；聽力 366 題／186 組
  （Part 1×7、Part 2×89、Part 3×144、Part 4×126）；
  閱讀 330 題／81 組（Part 6×136、Part 7×194）。
- 近年趨勢題型：三人對話、圖表整合、言外之意、間接回應、
  簡訊與線上聊天、Part 6 句子插入、Part 7 雙篇／三篇跨篇對照與計算，
  以及混合辦公、視訊會議、雲端與資安、電商、訂閱制、永續、電動車、
  健康 App、線上學習等現代情境。
- 每題標記情境（商務、旅遊住宿、餐飲、購物、交通、健康、天氣、
  日常生活、娛樂、社區、教育、科技），選題時分散情境，
  商務題約占一組的三分之一上限。
- 難度 Lv1–Lv5：Lv4–Lv5 為長句幹、同詞性干擾選項的進階題；
  基礎題校準為 Lv1–Lv3。
- 閱讀文章長度接近正式考試：Part 6 約 156–204 字，
  Part 7 約 183–337 字（含干擾資訊）。
- 題組以「組」為單位顯示與選題，整組一起作答、一起送出；
  Part 2／5 單題作答後立即顯示詳解。

## 選題與能力模型（client/src/adaptive.ts）

- 智能推薦優先未做過的題目，近期做過的冷卻，錯題約一週後才少量回流。
- 難度依能力估計在範圍內抽樣，弱點類別僅輕微加權，
  避免反覆出現同類型題目；主題與正確答案位置分散。
- 預估分數依近期表現、題目難度與作答速度計算，
  樣本不足或高難度題答題量不足時區間較寬。

## 答題節奏分析

- 記錄每題作答時間、改答案次數、聽力重播次數（answer_events）。
- 依各 Part 時間預算分類：快而對、慢但對、快而錯、慢而錯，
  並偵測後段疲勞。
- 作答當下不提示、不更換下一題；練習結束後顯示系統觀察報告。
  慢但對的題目會折減預估分並建議加入複習卡；
  快而錯以新題驗證是粗心還是真有弱點。

## 詳解與複習卡

- 每題詳解含中文解析與關鍵字；單字家族字典
  （資料庫 word_families／word_family_entries，303 筆）提供原型、
  變形與詞性、中文意思、相關字與常見搭配，詳解與複習卡皆顯示。
- 複習卡分單字／片語／文法三類，SM-2-lite 間隔重複：
  忘記 10 分鐘後重學、模糊短步前進、記得依 1 天→3 天→間隔×ease 排程。

## 模擬考

50 題／40 分鐘，涵蓋 Part 1–7，依正式 200 題比例縮放：
聽力 25 題（P1×2、P2×5、P3×9、P4×9）、
閱讀 25 題（P5×9、P6×4、P7×12），優先挑未做過的題組湊滿題數。

## 資料模型（server/src/schema.ts）

題庫本身存在資料庫，程式啟動時透過 API 讀取，不讀資料檔案；
種子資料在 `drizzle/0005_question_bank_tables_and_seed.sql`：

- `question_groups`：題組（267 組，逐字稿／文章、圖表、情境）
- `questions`：題目（1,500 題，含詳解、翻譯、考點、難度、情境）
- `question_options`：選項與中文意思（5,911 列）
- `word_families`／`word_family_entries`：單字家族（303 筆）
- `media_assets`：音檔／照片的 blob_key 與重建設定（193 列）
- `bank_meta`：題庫種子版本

學習進度資料表：

- `question_stats`：每題作答次數、對錯、收藏、錯題本狀態
- `sessions`：每次練習／模擬考的模式、類別、題數、答對數、耗時
- `answer_events`：逐題作答事件（對錯、作答時間、難度、改答案與重播次數）
- `review_cards`：複習卡內容與 SM-2-lite 排程欄位

Actions（server/src/actions.ts）：`getQuestionBank`（啟動時讀取整個題庫）、
`getMedia`／`seedMedia`（產生並儲存音檔／照片）、`getProgress`、
`recordSession`、`toggleFavorite`、`clearWrongBook`、`addCards`、
`gradeCard`、`deleteCard`、`resetProgress`（只清學習進度，不動題庫）。

本 repo 含題庫種子資料（migration 0005 的 INSERT），但不含任何個人
學習紀錄：學習進度資料表只有 schema，沒有實際資料。

## 素材（資料庫 blob 儲存，不以檔案形式存在 repo）

- 聽力音檔 186 段：位元組存在 blob 儲存（`bank/audio/<題組>.mp3`），
  `media_assets` 記錄講者與語音 ID（美式／英式／澳式／愛爾蘭口音）、
  語速 105、停頓設定。尚未產生時，後端（server/src/privileged.ts）
  依題組逐字稿即時合成並存入 blob 儲存，之後直接讀取；
  Part 1／2 選項不印文字，逐段錄製「Option A/B/C(/D)」
  並以 0.6–0.85 秒靜音拼接區隔；Part 3 多講者腳本合成；
  Part 4 單人朗讀。語音服務限流時保留 pending 並稍後重試。
- Part 1 照片 7 張：來源網址存在 `media_assets.source_url`，
  第一次需要時抓取並存入 blob 儲存（`bank/image/<題組>.jpg`）。來源：
  - P1-01: https://res.halfphoto.com/t/1763419350350132/woman_working_on_laptop_in_office.jpg
  - P1-02: https://3plcowboy.com/wp-content/uploads/2026/08/1787001054053_Hands-stacking-labeled-boxes-in-warehouse.jpeg
  - P1-03: https://trainlaw.com/wp-content/uploads/2024/08/People-using-trains-and-departure-and-arrival-images.jpg
  - P1-04: https://www.revolutionordering.com/wp-content/uploads/2025/06/labor-work.jpg
  - P1-05: https://images.squarespace-cdn.com/content/v1/662e86e083805a07e9910aeb/45c57bbb-09f2-4fcd-b3ae-57a61560b2c2/DSC04311.jpg
  - P1-06: https://lktest.cn/upload/20250221165803.jpg
  - P1-07: https://i.pinimg.com/originals/fc/c6/8e/fcc68e276f41f2c4198f4029ca87c039.jpg
