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

## 作答分級與每題排程（client/src/adaptive.ts、client/src/mastery.ts）

- 每次作答評為四級：
  - 穩：答對、用時在個人基準內、沒有從錯改對、改答案少於 2 次
  - 不熟：答對，但超過個人基準 1.5 倍、從錯改對、改 2 次以上、練習時重播 2 次以上，或快到不合理（Part 5–7 少於 2.5 秒）
  - 猜的：使用者按了「猜的」（答對也當作沒學會）
  - 錯：答錯
- 個人速度基準：每個 Part 最近 80 題答對（非猜）的「用時／預設預算」中位數，
  至少 10 題才啟用，限制在預設的 0.6–1.3 倍（不讓慢速被正常化）。
- 計時只算有效時間：頁面隱藏或超過閒置門檻（Part 7 180 秒、Part 3/4/6 120 秒、其他 75 秒，
  有輸入、捲動或音檔播放都算活動）的時間不計入。另記錄第一次點選的時間。
- 每題排程（重播全部作答事件得出）：
  - 錯／猜的：1 天後；詳解看不到 4 秒就跳過：6 小時後
  - 不熟：1–4 天後
  - 穩：第一次就穩直接算掌握（45 天後抽查）；之前錯過的需要兩次「隔 12 小時以上」的穩
  - 同一天內重做答對不計入（避免只是記得答案）
  - 以同考點新題代替到期舊題時，該次結果也計入原題
- 錯題本 = 曾經錯或猜、且尚未掌握。
- 考點掌握：Beta 後驗（穩 1、不熟 0.5 成功＋0.25 失敗、猜／錯 1 失敗，60 天半衰期）；
  做 8 題以上且 ≥0.85 視為畢業、新題少排；做 5 題以上且 <0.6 為弱點。
- 陷阱：依選錯的選項分類（詞性／詞形、形近字、介系詞／連接詞、時態／語態、語意），
  30 天內錯 3 次以上且最近 14 天仍有錯時，題組自動加入 4 題特訓。
- 疲勞：每組後 1/3 比前 1/2 正確率掉 15% 以上或用時比例增加 0.35 以上視為疲勞；
  有 2 組以上時，每組題數設為疲勞點（10–30 題），一直穩定則往上加。
- 能力估計（1PL IRT）改用作答品質：穩算答對、不熟算 0.7 對、猜／錯算答錯。

## 今日題組

- 每日題數 = 每日分鐘 × 60 ÷ 45 秒；每組題數依疲勞點。
- 一組的組成：到期複習（最多約 40%，看過兩次以上的 Part 5 題換同考點新題）→
  陷阱特訓 → 已掌握題抽查（約 10%）→ 新題（依弱點調整的類別比例，本週沒進步的類別 ×1.15）。
- 每題附出題原因；標記「有問題」的題目不會排入。

## 詳解與複習卡

- 答錯、猜的與不熟的題目，交卷時自動加入複習卡（可在詳解中移除）。
- 每題詳解含中文解析與關鍵字；單字家族字典
  （資料庫 word_families／word_family_entries，303 筆）提供原型、
  變形與詞性、中文意思、相關字與常見搭配，詳解與複習卡皆顯示。
- 複習卡分單字／片語／文法三類，SM-2-lite 間隔重複：
  忘記 10 分鐘後重學、模糊短步前進、記得依 1 天→3 天→間隔×ease 排程。

## 模擬考

- 50 題／40 分鐘：聽力 25 題（P1×2、P2×5、P3×9、P4×9）、閱讀 25 題（P5×9、P6×4、P7×12），每段音檔最多播 2 次。
- 200 題／120 分鐘：聽力 100 題（P1×6、P2×25、P3×39、P4×30）、閱讀 100 題（P5×30、P6×16、P7×54），每段音檔只播 1 次。
- 優先挑未做過的題組；模擬考中不顯示出題原因與「猜的」按鈕；只有模擬考顯示換算分數。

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

- `question_stats`：每題作答次數、對錯、收藏、錯題本狀態、是否標記有問題
- `sessions`：每次練習／模擬考的模式、類別、題數、答對數、耗時
- `answer_events`：逐題作答事件（對錯、有效作答時間、第一次點選時間、第一次是否選對、選了哪個選項、猜的、看詳解時間、分級、代替的原題、難度、改答案與重播次數）
- `settings`：目標分數、考試日期、每日分鐘、引導是否完成
- `review_cards`：複習卡內容與 SM-2-lite 排程欄位

Actions（server/src/actions.ts）：`getQuestionBank`（啟動時讀取整個題庫）、
`getMedia`／`seedMedia`（產生並儲存音檔／照片）、`getProgress`、
`recordSession`、`toggleFavorite`、`toggleFlag`、`saveSettings`、`clearWrongBook`、`addCards`、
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
