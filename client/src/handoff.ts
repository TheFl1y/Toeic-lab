// Handoff export: builds a self-contained Markdown brief the user can
// download and upload to another AI assistant (e.g. the Claude app) so it
// can rebuild or continue this TOEIC trainer. Two flavours: a light brief
// (spec + progress snapshot + sample items) that uploads easily from a
// phone, and a full brief that also embeds the entire question bank as
// JSON. Audio/photo binaries are not embedded; the brief documents how
// they were produced so they can be regenerated.

import {
  CATEGORY_LABELS,
  LISTENING_QUESTIONS,
  PART5_QUESTIONS,
  QUESTIONS,
  READING_QUESTIONS,
  questionGroups,
  type Category,
  type Question,
} from "./bank";
import { SCENE_LABELS, WORD_FAMILIES, sceneOf } from "./bank";
import { difficultyOf, type Estimate } from "./adaptive";

export interface HandoffProgress {
  stats: {
    questionId: string;
    seen: number;
    correct: number;
    wrong: number;
    favorite: boolean;
    inWrongBook: boolean;
    lastCorrect: boolean | null;
    updatedAt: string;
  }[];
  sessions: {
    id: number;
    mode: string;
    category: string;
    total: number;
    correct: number;
    durationSec: number;
    createdAt: string;
  }[];
  events: {
    questionId: string;
    correct: boolean;
    mode: string;
    responseMs: number | null;
    difficultyB100: number | null;
    answerChanges: number | null;
    audioPlays: number | null;
    createdAt: string;
  }[];
  cards: {
    id: number;
    cardKey: string;
    questionId: string;
    kind: string;
    front: string;
    back: string;
    example: string;
    ease: number;
    intervalDays: number;
    reps: number;
    lapses: number;
    dueAt: string;
    createdAt: string;
  }[];
}

/** Paste-ready first message for the receiving assistant. */
export const CLAUDE_PROMPT =
  "這是我正在用的多益（TOEIC）智能練習程式的交接檔案。請先完整讀完這份檔案，" +
  "然後用繁體中文回覆我：(1) 你理解的產品規格與我最重要的偏好；" +
  "(2) 你打算怎麼重建或接手這個程式（技術選型與步驟）；" +
  "(3) 有哪些資訊不足、需要我補充。確認完之後，再等我指示下一步，不要直接開始寫程式。" +
  "注意：題目是原創仿真題、不是 ETS 真題；之後我叫你改東西時，新題目或新題型直接合併進原本的練習流程，不要每次都新增按鈕或入口。";

const FENCE = "```";

function serializeQuestion(q: Question) {
  const d = difficultyOf(q);
  return {
    id: q.id,
    category: q.category,
    part: q.part ?? 5,
    topic: q.topic,
    scene: sceneOf(q),
    level: d.level,
    difficultyB: Math.round(d.b * 100) / 100,
    ...(q.groupId ? { groupId: q.groupId, groupLabel: q.groupLabel } : {}),
    ...(q.stimulusTitle ? { stimulusTitle: q.stimulusTitle } : {}),
    ...(q.stimulus ? { stimulus: q.stimulus } : {}),
    ...(q.graphicTitle ? { graphicTitle: q.graphicTitle } : {}),
    ...(q.graphic ? { graphic: q.graphic } : {}),
    stem: q.stem,
    options: q.options,
    glosses: q.glosses,
    answer: q.answer,
    translation: q.translation,
    why: q.why,
    keyPoint: q.keyPoint,
    ...(q.blankIndex ? { blankIndex: q.blankIndex } : {}),
    ...(q.category === "listening" && q.groupId
      ? { audioFile: `${q.groupId}.mp3` }
      : {}),
    ...(q.part === 1 && q.groupId ? { imageFile: `${q.groupId}.jpg` } : {}),
  };
}

function countBy<T extends string>(items: T[]): [T, number][] {
  const map = new Map<T, number>();
  for (const item of items) map.set(item, (map.get(item) ?? 0) + 1);
  return [...map.entries()].sort((a, b) => b[1] - a[1]);
}

function fmtDate(d: Date): string {
  return d.toLocaleString("zh-TW", { hour12: false });
}

export function buildHandoffMarkdown(opts: {
  progress: HandoffProgress | undefined;
  estimate: Estimate;
  includeBank: boolean;
  now?: Date;
}): string {
  const now = opts.now ?? new Date();
  const progress: HandoffProgress = opts.progress ?? {
    stats: [],
    sessions: [],
    events: [],
    cards: [],
  };
  const est = opts.estimate;

  const listeningGroups = questionGroups(LISTENING_QUESTIONS).length;
  const readingGroups = questionGroups(READING_QUESTIONS).length;
  const totalSeen = progress.stats.reduce((n, s) => n + s.seen, 0);
  const totalCorrect = progress.stats.reduce((n, s) => n + s.correct, 0);
  const practiced = progress.stats.filter((s) => s.seen > 0).length;
  const wrongCount = progress.stats.filter((s) => s.inWrongBook).length;
  const favCount = progress.stats.filter((s) => s.favorite).length;
  const dueCards = progress.cards.filter(
    (c) => new Date(c.dueAt).getTime() <= now.getTime(),
  ).length;
  const accuracy =
    totalSeen > 0 ? Math.round((totalCorrect / totalSeen) * 100) : null;

  const partCounts = countBy(QUESTIONS.map((q) => `Part ${q.part ?? 5}`)).sort(
    (a, b) => a[0].localeCompare(b[0]),
  );
  const categoryCounts = (
    Object.keys(CATEGORY_LABELS) as Category[]
  ).map(
    (c) =>
      `| ${CATEGORY_LABELS[c]}（${c}） | ${QUESTIONS.filter((q) => q.category === c).length} |`,
  );
  const sceneCounts = countBy(QUESTIONS.map((q) => sceneOf(q))).map(
    ([scene, n]) => `| ${SCENE_LABELS[scene]}（${scene}） | ${n} |`,
  );
  const levelCounts = countBy(
    QUESTIONS.map((q) => `Lv${difficultyOf(q).level}`),
  ).sort((a, b) => a[0].localeCompare(b[0]));

  const sampleParts = [1, 2, 3, 4, 5, 6, 7]
    .map((part) => QUESTIONS.find((q) => (q.part ?? 5) === part))
    .filter((q): q is Question => q !== undefined)
    .map(serializeQuestion);

  const lines: string[] = [
    `# 多益智能練習程式 — 交接檔案${opts.includeBank ? "（完整版：含全部題庫）" : "（說明版）"}`,
    "",
    `產生時間：${fmtDate(now)}（使用者裝置時間）`,
    `題庫總數：${QUESTIONS.length} 題（Part 5 ${PART5_QUESTIONS.length} 題、聽力 ${LISTENING_QUESTIONS.length} 題／${listeningGroups} 組、閱讀 ${READING_QUESTIONS.length} 題／${readingGroups} 組）`,
    "",
    "這份檔案是把一個正在使用的多益（TOEIC Listening & Reading）智能練習程式，",
    "交接給另一個 AI 助手（例如手機上的 Claude App）重建或繼續開發用的完整說明。",
    "內容包含產品規格、使用者偏好、智能出題與預估分數邏輯、資料模型、",
    opts.includeBank
      ? "使用者目前的學習進度快照，以及全部題庫的 JSON。"
      : "使用者目前的學習進度快照與題目格式範例（完整題庫在「完整版」交接檔裡）。",
    "",
    "## 給接收方 AI 的開場提示詞（使用者會貼上這段）",
    "",
    `> ${CLAUDE_PROMPT}`,
    "",
    "## 使用方式（給使用者）",
    "",
    "1. 在原程式首頁最下方「交給 Claude」區塊取得這份檔案：手機會開啟分享選單，可「儲存到檔案」或直接傳給 Claude App（說明版檔案小、好上傳；完整版含全部 1500 題題庫）。",
    "2. 打開手機上的 Claude App，開一個新對話。",
    "3. 用附件功能上傳這份 .md 檔案。",
    "4. 貼上上面那段開場提示詞送出，先讓 Claude 回報它理解的規格，再指示下一步。",
    "5. 如果 Claude 說檔案太大，先上傳說明版；需要它真正重建題庫時再補完整版。",
    "",
    "## 產品定位",
    "",
    "- 繁體中文介面（zh-TW），手機優先，單一使用者個人練習工具。",
    "- 題目全部是比照正式多益難度與題型的**原創高仿真題，不是 ETS 真題**（真題有版權，不能整套複製），介面上要標明這一點。",
    "- 核心價值：依答題表現動態調整難度的智能出題、首頁預估多益成績、每題完整詳解、單字／片語／文法複習卡（間隔重複）。",
    "",
    "## 使用者偏好（非常重要，違反會被糾正）",
    "",
    "1. **不要每次修改就新增一個功能按鈕或入口。** 新題型、新情境、新難度一律合併進原本的練習流程與題庫（智能推薦、單字／片語／文法、聽力、閱讀、總模擬考），介面保持精簡。過去曾因此移除「高分挑戰」「生活情境練習」兩個獨立入口。",
    "2. 題組（Part 3/4/6/7）要**整組題目一起顯示、答案一起送出**；Part 2/5 單題答完立即看詳解。",
    "3. 題組類數量以「**組**」計算與顯示，不要用題數（聽力可選 5/10/15/20 組，閱讀 2/4/6/10 組）。",
    "4. 智能推薦要優先出沒做過的題、分散考點與情境，避免一直做到類似題；商務情境在一組最多約占三分之一，其餘分散旅遊、餐飲、購物、交通、健康、天氣、日常、娛樂、社區、教育、科技。",
    "5. 答題太久的反應**不要給提示、不要調整下一題**，只在背後與結算後反應（預估分打折、系統觀察報告、複習建議、之後出題比例）。",
    "6. 單字複習要列**單字家族**：原型、變形（詞性＋中文）、相關單字、常見搭配；詳解和複習卡都要有。",
    "7. Part 1/2 不顯示選項文字，所以音檔必須依序唸「Option A/B/C（/D）」並停頓區隔，否則聽不出選項邊界。",
    "8. 閱讀文章長度要接近正式多益（Part 6 約 156–204 字、Part 7 約 183–337 字，含干擾資訊），不要縮短版。",
    "9. 詳解要完整：正確答案為什麼對、每個選項的意思與為什麼錯、中文翻譯、考點。",
    "",
    "## 功能規格",
    "",
    "### 首頁",
    "- 預估多益成績卡：總分、預估區間、等級（約 CEFR）、聽力／閱讀分項分、趨勢、各分類能力與弱點考點、答題速度與熟練度分析、連續練習天數與今日題數。",
    "- 開始練習設定：模式（練習／模擬考計時）、題池（智能推薦、單字、片語、文法、聽力、閱讀、錯題本、收藏題）、題數或組數、是否啟用智能難度、難度策略（自動／鞏固基礎／挑戰進階）。",
    "- 總模擬考 50 題、40 分鐘，涵蓋 Part 1–7，比照正式多益比例縮放：聽力 25 題（P1×2、P2×5、P3×9、P4×9）＋閱讀 25 題（P5×9、P6×4、P7×12，P7 以整組湊滿 12 題）。",
    "- 入口：複習卡（到期數）、錯題本、收藏題、題庫瀏覽（搜尋＋依分類／難度／情境篩選，題組顯示組數）。",
    "- 重置學習進度（需二次確認）。",
    "",
    "### 作答",
    "- Part 5 單題；Part 1 照片＋音檔（4 選項）；Part 2 音檔問答（3 選項，不顯示選項文字）；Part 3/4 對話／短文音檔＋整組題目（部分題組附圖表，要結合聽到的內容作答）；Part 6 文章填空（含句子插入題）；Part 7 單篇／雙篇／三篇、簡訊串、線上聊天、跨篇對照與計算題。",
    "- 背後默默記錄每題用時、改答案次數、聽力重播次數，作答中不顯示、不提示。",
    "- 練習模式單題或整組送出後立即看詳解；模擬考模式全部做完才結算。",
    "",
    "### 詳解與複習卡",
    "- 詳解：正解、逐選項中文意思與排除理由、題幹／文章翻譯、考點說明、聽力逐字稿、單字家族框（詞形變化題加同字根選項對照）。",
    "- 可把單字／片語／文法重點加入複習卡；卡片以 SM-2-lite 間隔重複排程，三級評分：忘記（10 分鐘後再來、ease −0.2）、模糊（間隔 ×1.2、ease −0.05）、記得（1 天→3 天→間隔 ×ease，ease +0.05，上限 180 天）。",
    "- 答錯自動進錯題本，答對自動移出；收藏題可手動加入／移除。",
    "",
    "### 結算與系統觀察",
    "- 成績、正確率、用時、逐題回顧（含詳解與加卡）。",
    "- 「系統觀察」報告：依每題用時對照題型預算分類（快又對／節奏正常／慢但對／快而錯／慢又錯）、疲勞偵測（後半段變慢或正確率下降）、慢但對的考點建議加複習卡。",
    "",
    "## 智能系統規格",
    "",
    "### 題目難度",
    "- 每題有難度參數 b（logit 尺度，約 −2.2～2.2）與 Lv1–Lv5（入門／基礎／中等／進階／挑戰）。",
    "- 有標註等級的題（Lv4/Lv5 擴充題、聽力閱讀題）以等級換算 b；原始 Part 5 題庫經校準視為基礎到中等（句幹短、選項常可由詞性排除），其餘依考點、答案長度、選項相似度（同字根陷阱）、句幹長度推估，再加確定性雜湊抖動。",
    "- 校準原則：舊題難度不可灌水，否則預估分會虛高（曾由 900 修正為約 805）。Lv4–Lv5 保留給長句幹、同詞性陷阱選項的高仿真題。",
    "",
    "### 能力估計與預估分數",
    "- 1PL IRT：以懲罰最大概似估計能力 theta；答對難題權重高於答對易題。",
    "- 近期答題權重較高：45 天半衰期指數衰減（下限 0.25）；模擬考答題權重 ×1.15。",
    "- 分類能力在資料少時向整體能力收縮，再以權重合成：聽力 25%、單字 17.5%、片語 15%、文法 17.5%、閱讀 25%。聽力分由聽力能力決定，閱讀分由單字＋片語＋文法＋閱讀決定，各 5–495 分。",
    "- theta 經 logistic 曲線映射為多益分數（theta 0≈545、1≈750、2≈885）；答題速度調整加在閱讀分上，範圍 −28～+5 分：以節奏中位數（用時／預算）為主，慢但對比例與快而錯比例再扣分（計時作答未滿 15 題時不調整）。",
    "- 預估區間依 theta 標準誤與有效樣本數決定；Lv4–Lv5 答題不足時區間保持寬、信心標示較低。",
    "",
    "### 智能選題（智能推薦）",
    "- 目標難度約落在預期答對率 62% 的位置，難度策略可上下偏移（鞏固／挑戰）。",
    "- 候選題評分（高分優先）主要項：沒做過的題 +2.4（最優先）；做過的題依次數扣分；近期冷卻（1 天內 −1.6、3 天內 −0.9、7 天內 −0.45）；錯題本到期才回來（≥2 天 +2.6、≥7 天再 +0.5）；剛答對的題 7 天內不重出；超過 21 天未做給保留檢測加分。",
    "- 輕量調整項：難度接近目標、分類比例趨向「弱點加權的期望配比」、弱考點小幅加分（封頂，避免磁吸）、同組內同考點／同答案文字遞減扣分（分散）、情境分散且商務占比達約 1/3 後強力扣分。",
    "- 從高分候選中以 softmax 抽樣而非永遠取最高分，避免每組都是同一批題。",
    "- 聽力／閱讀題組整組選取，組別以「最少做過、最早做過」優先排序，情境分散排序。",
    "",
    "### 答題速度分析（背後智能，不打擾作答）",
    "- 每題時間預算（秒）：Part 1=25、Part 2=22、Part 3/4=38、Part 6=45、Part 7=65、Part 5=15＋等級×3（長句幹再 +3～5）。",
    "- 分類：答對且 ≤0.75 倍預算＝快又對；答對且 >1.6 倍＝慢但對（懂但不熟）；答錯且 <0.55 倍＝快而錯（猜測／粗心／陷阱）；答錯且 >1.6 倍＝慢又錯（觀念缺口）。",
    "- 反應方式（都在作答後）：慢但對使預估分打折、區間變寬，並建議加複習卡、之後同類題比例微增；快而錯之後用新題確認是粗心還是真不懂；結算頁出系統觀察報告；首頁顯示速度熟練度檔案。**不提示、不換下一題。**",
    "- 另外追蹤改答案行為（改了之後正確率 vs 沒改）與聽力重播行為、疲勞（後半段速度／正確率變化）。",
    "",
    "## 題庫統計（產生當下）",
    "",
    "| 分類 | 題數 |",
    "| --- | ---: |",
    ...categoryCounts,
    "",
    `Part 分布：${partCounts.map(([p, n]) => `${p} ${n} 題`).join("、")}。`,
    `難度分布：${levelCounts.map(([l, n]) => `${l} ${n} 題`).join("、")}。`,
    "",
    "| 情境 | 題數 |",
    "| --- | ---: |",
    ...sceneCounts,
    "",
    "題型重點（依近年多益趨勢，2018 改制後格式未再大改，重點在整合型題目與現代溝通情境）：",
    "三人對話、圖表整合（看圖表＋聽內容）、言外之意、間接回答（Part 2）、簡訊與線上聊天、",
    "Part 6 句子插入、Part 7 雙篇／三篇跨篇對照與計算、句子插入位置題；",
    "Part 5 趨勢情境含混合辦公、視訊會議、雲端／資安、電商、訂閱制、永續、電動車、健康 App、線上學習。",
    "",
    "## 資料模型與 API",
    "",
    "原程式為 React + TypeScript 前端、型別化 server actions、SQLite 資料庫。重建時可用任何等價技術，",
    "但資料結構與行為請比照以下規格，學習進度快照才能直接匯入。",
    "",
    "### 資料表",
    "題庫本身也存在資料庫（程式啟動時透過 API 讀取，不再讀資料檔案）：",
    "- `question_groups`：id（如 L3-09、R7-11）、part、category、title、stimulus（聽力逐字稿／閱讀文章）、stimulus_title、graphic、graphic_title（Part 3/4 圖表）、scene、sort_order。",
    "- `questions`：id、group_id、category、topic、stem、answer、translation、why（詳解）、key_point、part、group_label、blank_index、level（可為 null，原始 Part 5 題由模型推估難度）、scene、sort_order。",
    "- `question_options`：question_id、idx、text、gloss（選項中文意思）。",
    "- `word_families`／`word_family_entries`：原型、詞性、中文，及變形／相關字／搭配條目。",
    "- `media_assets`：id（audio:L2-01／image:P1-01）、group_id、kind、file_name、blob_key、content_type、byte_size、source_url（照片來源）、speakers_json（講者與語音設定）、speed、gap_ms、first_gap_ms、status（pending/ready/failed）。音檔與照片位元組存在 blob 儲存，資料表只存 blob_key 與重建設定。",
    "- `bank_meta`：題庫種子版本等鍵值。",
    "學習進度資料表：",
    "- `question_stats`：question_id（主鍵）、seen、correct、wrong、favorite、in_wrong_book、last_correct、updated_at。",
    "- `sessions`：id、mode（practice/exam）、category、total、correct、duration_sec、created_at。",
    "- `answer_events`：id、question_id、correct、mode、response_ms、difficulty_b100（b×100）、answer_changes、audio_plays、created_at。每答一題一列，是能力與速度模型的輸入。",
    "- `review_cards`：id、card_key（唯一，防重複加卡）、question_id、kind（vocab/phrase/grammar）、front、back、example、ease、interval_days、reps、lapses、due_at、created_at、updated_at。",
    "",
    "### API（actions）",
    "- `getQuestionBank()` → { groups, questions（含 options/glosses）, families, media（狀態與已產生媒體的 URL） }，程式啟動時讀取整個題庫。",
    "- `getMedia({ groupIds })` → 回傳該題組音檔／照片 URL；尚未產生的會依資料庫逐字稿與語音設定即時合成（照片依 source_url 抓取）、存入 blob 儲存後回傳。",
    "- `seedMedia({ limit })` → 批次產生尚未就緒的媒體（啟動時背景執行，可重複呼叫）。",
    "- `getProgress()` → { stats, sessions（最近 60 筆）, events（最近 1200 筆，舊到新）, cards }。",
    "- `recordSession({ mode, category, durationSec, results: [{ questionId, correct, responseMs, difficultyB100, answerChanges, audioPlays }] })` → 更新 stats、寫入 events 與 session、答錯進錯題本／答對移出。",
    "- `toggleFavorite({ questionId, favorite })`、`clearWrongBook()`。",
    "- `addCards({ cards: [{ cardKey, questionId, kind, front, back, example }] })` → 已存在的 card_key 跳過，保留原排程。",
    "- `gradeCard({ id, grade: 0|1|2 })` → SM-2-lite 重新排程（規則見上）。",
    "- `deleteCard({ id })`、`resetProgress()`（清除全部進度、錯題本、收藏、複習卡；不動題庫資料表）。",
    "",
    "## 學習進度快照（產生當下）",
    "",
    `- 累計作答 ${totalSeen} 題，答對 ${totalCorrect} 題${accuracy !== null ? `（正確率 ${accuracy}%）` : ""}，做過 ${practiced} 題。`,
    `- 錯題本 ${wrongCount} 題、收藏 ${favCount} 題、複習卡 ${progress.cards.length} 張（到期 ${dueCards} 張）、練習紀錄 ${progress.sessions.length} 組。`,
    est.score !== null
      ? `- 預估多益成績 ${est.score} 分（區間 ${est.rangeLow}–${est.rangeHigh}，聽力 ${est.listening}／閱讀 ${est.reading}，${est.levelLabel}・約 CEFR ${est.cefr}，信心：${est.confidence}，速度調整 ${est.speedAdj >= 0 ? "+" : ""}${Math.round(est.speedAdj)} 分）。`
      : "- 尚無足夠作答資料產生預估成績。",
    ...(est.weakTopics.length > 0
      ? [
          `- 目前弱點考點：${est.weakTopics
            .slice(0, 5)
            .map((t) => `${CATEGORY_LABELS[t.category]}・${t.topic}`)
            .join("、")}。`,
        ]
      : []),
    ...(est.pace.n > 0
      ? [
          `- 答題速度檔案：已分析 ${est.pace.n} 題計時作答，熟練度 ${est.pace.fluency ?? "—"}%、慢但對 ${Math.round(est.pace.slowCorrectShare * 100)}%、快而錯 ${Math.round(est.pace.fastWrongShare * 100)}%。`,
        ]
      : []),
    "",
    "完整快照 JSON（stats／sessions／events／cards，欄位與上面資料表對應，時間為 ISO 8601 UTC）：",
    "",
    FENCE + "json",
    JSON.stringify(progress),
    FENCE,
    "",
    "## 題庫格式",
    "",
    "每題欄位：`id`（如 V001、HV001、L3-09 題組內題目、R7-11 等）、`category`（vocab/phrase/grammar/listening/reading）、",
    "`part`（1–7）、`topic`（考點）、`scene`（情境）、`level`（Lv1–5）、`difficultyB`、",
    "`groupId`/`groupLabel`（題組歸屬）、`stimulusTitle`/`stimulus`（閱讀文章或聽力逐字稿）、",
    "`graphicTitle`/`graphic`（Part 3/4 圖表，作答前顯示）、`stem`（題幹）、`options`（選項文字）、",
    "`glosses`（每個選項的中文意思，供逐選項詳解）、`answer`（正解索引 0 起）、`translation`（中文翻譯）、",
    "`why`（詳解）、`keyPoint`（考點重點）、`blankIndex`（Part 6 空格編號）、",
    "`audioFile`/`imageFile`（音檔／照片檔名，見下節）。",
    "注意：選項順序已做過確定性輪轉讓正解分散在 A–D，`answer` 與詳解中的選項字母都以此順序為準，不要再洗牌。",
    "",
  ];

  if (opts.includeBank) {
    lines.push(
      `### 全部題庫 JSON（${QUESTIONS.length} 題）`,
      "",
      FENCE + "json",
      JSON.stringify(QUESTIONS.map(serializeQuestion)),
      FENCE,
      "",
    );
  } else {
    lines.push(
      "### 題目範例（各 Part 一題；完整 1500 題在完整版交接檔）",
      "",
      FENCE + "json",
      JSON.stringify(sampleParts, null, 2),
      FENCE,
      "",
    );
  }

  lines.push(
    "## 音檔與照片（存在資料庫的 blob 儲存，不在此檔案內）",
    "",
    "- 聽力音檔共 186 段 mp3（64 kbps mono），檔名即題組編號：`P1-01.mp3`…`P1-07.mp3`、`L2-01.mp3`…、`L3-01.mp3`…、`L4-01.mp3`…，每組一段，題庫 JSON 的 `audioFile` 欄位有對應。原程式不把 mp3 放在檔案裡：`media_assets` 資料表存逐字稿對應的講者／語音／語速／停頓設定，第一次需要時由後端合成、存入 blob 儲存並記錄 blob_key，之後直接讀取。",
    "- 合成方式：以 TTS 依逐字稿（`stimulus`）合成，美式／英式／澳式／愛爾蘭口音混用（每組講者的語音 ID 存在 `media_assets.speakers_json`），語速 105%。",
    "- Part 1：依序唸四個敘述，每個前面加「Option A/B/C/D」，段與段之間留 0.7 秒靜音。",
    "- Part 2：先唸問題，停頓 0.6 秒，再依序唸「Option A …」「Option B …」「Option C …」，段間留 0.85 秒靜音，務必讓選項邊界清楚。",
    "- Part 3/4：對話以不同聲音區分說話者（含三人對話），短文單人朗讀。",
    "- Part 1 照片 7 張（`P1-01.jpg`…`P1-07.jpg`：辦公室用筆電、倉庫堆箱、火車月台、廚師切菜、腳踏車維修、會議圖表、花園澆水），是網路搜尋的真實照片；原程式把來源網址存在 `media_assets.source_url`，第一次需要時抓取並存入 blob 儲存。重建時請另找可合法使用的照片，內容需與四個敘述選項相符。",
    "",
    "## 單字家族資料",
    "",
    `人工整理的單字家族字典共 ${WORD_FAMILIES.length} 條，含片語動詞家族。詳解依題目考點字查表顯示（查不到時退回顯示本題選項對照，不硬湊變形），複習卡把家族文字嵌入卡背，舊卡翻面時動態補上。`,
    "每條格式：`{ base, basePos, baseGloss, forms: [{word,pos,gloss}], related: [...], collocations: [...] }`，與資料庫 word_families／word_family_entries 對應。",
    "",
    FENCE + "json",
    JSON.stringify(WORD_FAMILIES),
    FENCE,
    "",
    "## 建議重建步驟（給接收方 AI）",
    "",
    "1. 先回報理解的規格與偏好，確認後再動工（見開場提示詞）。",
    "2. 建立題庫資料層：把題庫 JSON（完整版）匯入資料庫表格（question_groups／questions／question_options／word_families／media_assets），程式啟動時透過 API 讀取；驗證總數 1500、聽力 186 組、閱讀 81 組、Part 5 804 題。",
    "3. 實作資料表與 API，匯入學習進度快照，確認首頁預估分與本檔案快照一致（容許小幅誤差）。",
    "4. 實作作答流程：單題即時詳解、題組整組顯示送出、總模擬考 50 題組成與計時。",
    "5. 實作智能層：難度、IRT 能力與預估分、智能選題評分、速度分類與系統觀察。",
    "6. 音檔依 media_assets 的逐字稿／語音設定合成後存入 blob 儲存（或等效檔案儲存），照片依 source_url 抓取存入；逐組檢查 Part 2 選項停頓是否清楚。",
    "7. 驗收：智能推薦連做兩組不重複近期題、情境分散；錯題本／收藏／複習卡排程正確；手機寬度無橫向捲動。",
    "",
    "## 已知限制與注意事項",
    "",
    "- 題目為原創仿真題，非 ETS 真題；難度校準是依使用者回饋調整的估計，預估分僅供練習參考。",
    "- 本檔案的學習進度是產生當下的快照；之後在原程式的作答不會同步過來，需要最新進度就重新匯出。",
    "- 音檔與照片二進位檔不在本檔案內（見上節：依資料庫設定重建後存入 blob 儲存）。",
    "- 使用者以繁體中文溝通，所有介面與回覆請用繁體中文。",
    "",
  );

  return lines.join("\n");
}

export type HandoffDelivery =
  | "shared" // native share sheet completed (save to Files / send to an app)
  | "cancelled" // user dismissed the share sheet
  | "downloaded" // classic anchor download triggered (desktop browsers)
  | "copied" // downloads blocked here; full text put on the clipboard
  | "failed"; // everything blocked; caller shows the text for manual copy

/**
 * Hands the generated file to the user. This page runs inside the Muse
 * app's sandboxed frame, where a programmatic `<a download>` click is
 * silently blocked on phones — the user sees nothing happen. So prefer the
 * native share sheet (save to Files, or send straight to the Claude app),
 * fall back to a real download on desktop, and on touch devices without
 * file sharing copy the full text instead of pretending a download worked.
 */
export async function deliverHandoffFile(
  filename: string,
  content: string,
): Promise<HandoffDelivery> {
  const file = new File([content], filename, {
    type: "text/markdown;charset=utf-8",
  });
  if (
    typeof navigator.share === "function" &&
    typeof navigator.canShare === "function" &&
    navigator.canShare({ files: [file] })
  ) {
    try {
      await navigator.share({ files: [file], title: filename });
      return "shared";
    } catch (err) {
      if (err instanceof DOMException && err.name === "AbortError") {
        return "cancelled";
      }
      // Share sheet unavailable/blocked in this frame: fall through.
    }
  }
  const isTouch =
    typeof window.matchMedia === "function" &&
    window.matchMedia("(pointer: coarse)").matches;
  if (isTouch) {
    // A blob download would be swallowed silently here; the clipboard at
    // least lets the user paste the brief straight into the Claude app.
    try {
      await navigator.clipboard.writeText(content);
      return "copied";
    } catch {
      return "failed";
    }
  }
  const blob = new Blob([content], { type: "text/markdown;charset=utf-8" });
  const url = URL.createObjectURL(blob);
  const a = document.createElement("a");
  a.href = url;
  a.download = filename;
  document.body.appendChild(a);
  a.click();
  a.remove();
  window.setTimeout(() => URL.revokeObjectURL(url), 4000);
  return "downloaded";
}

export function handoffFilename(includeBank: boolean, now = new Date()): string {
  const pad = (n: number) => String(n).padStart(2, "0");
  const stamp = `${now.getFullYear()}${pad(now.getMonth() + 1)}${pad(now.getDate())}`;
  return `多益程式交接檔案-${includeBank ? "完整版含題庫" : "說明版"}-${stamp}.md`;
}
