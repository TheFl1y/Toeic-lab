-- Fix questions with more than one defensible answer, and Part 2 items whose
-- correct answer was almost always the longest option. Correct answers and their
-- positions are unchanged. Audio of edited Part 2 groups is generated again.
-- Run after batches 1-4. Safe to run more than once.
BEGIN;
UPDATE question_options SET text = 'It starts at nine o''clock and ends just before lunch.', gloss = '九點開始，午餐前結束。' WHERE question_id = 'L201' AND idx = 2;
UPDATE question_options SET text = 'About fifty pages, including the price list.', gloss = '大約五十頁，包含價目表。' WHERE question_id = 'L202' AND idx = 0;
UPDATE question_options SET text = 'It lasts for three days, including the final test.', gloss = '為期三天，包含最後的測驗。' WHERE question_id = 'L203' AND idx = 0;
UPDATE question_options SET text = 'At three in the afternoon instead of ten o''clock.', gloss = '改在下午三點，而不是十點。' WHERE question_id = 'L204' AND idx = 2;
UPDATE question_options SET text = 'Yes, the airport is very busy during the summer holidays.', gloss = '是的，暑假期間機場很忙。' WHERE question_id = 'L205' AND idx = 0;
UPDATE question_options SET text = 'Yes, it''s a new printer with a larger paper tray.', gloss = '是的，這是紙匣比較大的新印表機。' WHERE question_id = 'L207' AND idx = 0;
UPDATE question_options SET text = 'The contract was signed by both companies last week.', gloss = '那份合約上週兩家公司都簽了。' WHERE question_id = 'L209' AND idx = 1;
UPDATE question_options SET text = 'I proposed a new idea at yesterday''s budget meeting.', gloss = '我在昨天的預算會議上提出了新點子。' WHERE question_id = 'L211' AND idx = 0;
UPDATE question_options SET text = 'The figures are on the second page of the handout.', gloss = '數字在講義的第二頁。' WHERE question_id = 'L213' AND idx = 0;
UPDATE question_options SET text = 'The sessions last two hours, with a short break.', gloss = '課程兩小時，中間有短暫休息。' WHERE question_id = 'L215' AND idx = 1;
UPDATE question_options SET text = 'Yes, I had lunch there with a client yesterday.', gloss = '是的，我昨天和客戶在那裡吃午餐。' WHERE question_id = 'L217' AND idx = 2;
UPDATE question_options SET text = 'Yes, the ship is quite large, with over two hundred cabins.', gloss = '是的，那艘船很大，有兩百多間客艙。' WHERE question_id = 'L219' AND idx = 0;
UPDATE question_options SET text = 'The third floor is being renovated until next month.', gloss = '三樓整修到下個月。' WHERE question_id = 'L221' AND idx = 1;
UPDATE question_options SET text = 'The flight was delayed by an hour because of the fog.', gloss = '班機因為起霧延誤了一小時。' WHERE question_id = 'L222' AND idx = 1;
UPDATE question_options SET text = 'The proposal is on your desk, under the blue folder.', gloss = '提案在你桌上，藍色資料夾下面。' WHERE question_id = 'L224' AND idx = 1;
UPDATE question_options SET text = 'The airport is about an hour away from the city center by bus.', gloss = '機場離市中心搭公車約一小時。' WHERE question_id = 'L225' AND idx = 0;
UPDATE question_options SET text = 'I printed the sales report on both sides yesterday.', gloss = '我昨天把銷售報告雙面列印了。' WHERE question_id = 'L227' AND idx = 2;
UPDATE question_options SET text = 'It was renovated last year, along with the main entrance.', gloss = '去年和大門一起整修過了。' WHERE question_id = 'L228' AND idx = 1;
UPDATE question_options SET text = 'About two weeks in August, right after the summer sale ends.', gloss = '八月大約兩週，就在夏季特賣結束後。' WHERE question_id = 'L230' AND idx = 1;
UPDATE question_options SET text = 'About twenty minutes by car if there isn''t much traffic.', gloss = '不塞車的話開車約二十分鐘。' WHERE question_id = 'L231' AND idx = 1;
UPDATE question_options SET text = 'It starts at seven thirty and lasts about two hours.', gloss = '七點半開始，大約兩小時。' WHERE question_id = 'L233' AND idx = 1;
UPDATE question_options SET text = 'Yes, I swim every day before I go to work.', gloss = '是的，我每天上班前都游泳。' WHERE question_id = 'L235' AND idx = 0;
UPDATE question_options SET text = 'The store closes at nine on weekdays and at ten on Saturdays.', gloss = '這家店平日九點關門，週六十點。' WHERE question_id = 'L237' AND idx = 1;
UPDATE question_options SET text = 'The training room seats forty people and has two large screens.', gloss = '訓練教室可坐四十人，還有兩個大螢幕。' WHERE question_id = 'L239' AND idx = 1;
UPDATE question_options SET text = 'The morning train on Thursday was crowded, as usual.', gloss = '週四早上的火車照樣很擠。' WHERE question_id = 'L240' AND idx = 1;
UPDATE question_options SET text = 'The photo was taken on a beach last summer.', gloss = '那張照片是去年夏天在海邊拍的。' WHERE question_id = 'L241' AND idx = 2;
UPDATE question_options SET text = 'I reserved a table for two at the restaurant near the airport.', gloss = '我在機場附近的餐廳訂了兩人桌。' WHERE question_id = 'L242' AND idx = 2;
UPDATE question_options SET text = 'The workshop is on the third floor, next to the elevators.', gloss = '工作坊在三樓，電梯旁邊。' WHERE question_id = 'L245' AND idx = 1;
UPDATE question_options SET text = 'Yes, I''d love to meet you and your family someday.', gloss = '是的，我很想哪天見見你和你的家人。' WHERE question_id = 'L246' AND idx = 0;
UPDATE question_options SET text = 'I delivered the presentation to the board yesterday.', gloss = '我昨天向董事會做了簡報。' WHERE question_id = 'L248' AND idx = 1;
UPDATE question_options SET text = 'I recorded a song with my friends last week.', gloss = '我上週和朋友錄了一首歌。' WHERE question_id = 'L250' AND idx = 0;
UPDATE question_options SET text = 'The gym opens at five thirty in the morning on weekdays.', gloss = '健身房平日早上五點半開門。' WHERE question_id = 'L252' AND idx = 0;
UPDATE question_options SET text = 'The conference starts at two and should end around five.', gloss = '會議兩點開始，大約五點結束。' WHERE question_id = 'L254' AND idx = 2;
UPDATE question_options SET text = 'The outdoor seats were painted green last month.', gloss = '戶外座椅上個月漆成了綠色。' WHERE question_id = 'L255' AND idx = 0;
UPDATE question_options SET text = 'The room has a nice view of the harbor and the bridge.', gloss = '房間可以看到港口和大橋，景色很好。' WHERE question_id = 'L257' AND idx = 1;
UPDATE question_options SET text = 'Yes, the printer is next to the boarding gate.', gloss = '是的，印表機在登機門旁邊。' WHERE question_id = 'L259' AND idx = 2;
UPDATE question_options SET text = 'Online, through a link on our company website.', gloss = '線上，透過我們公司網站上的連結。' WHERE question_id = 'L260' AND idx = 2;
UPDATE question_options SET text = 'The office is on the fifth floor, across from the elevators.', gloss = '辦公室在五樓，電梯對面。' WHERE question_id = 'L261' AND idx = 0;
UPDATE question_options SET text = 'At nine on Saturday morning, if the weather is good.', gloss = '天氣好的話，週六早上九點。' WHERE question_id = 'L262' AND idx = 2;
UPDATE question_options SET text = 'The storage room is larger than it looks.', gloss = '儲藏室比看起來還大。' WHERE question_id = 'L264' AND idx = 0;
UPDATE question_options SET text = 'The ferry ride takes about an hour each way.', gloss = '渡輪單程大約一小時。' WHERE question_id = 'L266' AND idx = 1;
UPDATE question_options SET text = 'The afternoon meeting starts at two in the main conference room.', gloss = '下午的會議兩點在大會議室開始。' WHERE question_id = 'L268' AND idx = 2;
UPDATE question_options SET text = 'Yes, it''s a new printer that we bought in March.', gloss = '是的，這是我們三月買的新印表機。' WHERE question_id = 'L270' AND idx = 0;
UPDATE question_options SET text = 'About fifty thousand dollars, not including the furniture.', gloss = '大約五萬美元，不含家具。' WHERE question_id = 'L272' AND idx = 2;
UPDATE question_options SET text = 'The expenses were quite high because of the hotel.', gloss = '因為住宿的關係，費用相當高。' WHERE question_id = 'L274' AND idx = 2;
UPDATE question_options SET text = 'For about two weeks, starting on Sunday.', gloss = '大約兩週，從星期日開始。' WHERE question_id = 'L276' AND idx = 1;
UPDATE question_options SET text = 'About forty minutes, depending on the traffic.', gloss = '大約四十分鐘，看交通狀況。' WHERE question_id = 'L278' AND idx = 1;
UPDATE question_options SET text = 'I charged it to my credit card yesterday morning.', gloss = '我昨天早上用信用卡付了。' WHERE question_id = 'L281' AND idx = 2;
UPDATE question_options SET text = 'The conference is in Chicago, at a hotel near the airport.', gloss = '研討會在芝加哥一家機場附近的飯店舉行。' WHERE question_id = 'L282' AND idx = 0;
UPDATE question_options SET text = 'The soup is served with bread.', gloss = '湯會附麵包。' WHERE question_id = 'L283' AND idx = 0;
UPDATE question_options SET text = 'Yes, I booked a flight and a hotel room for the afternoon.', gloss = '是的，我訂了下午的班機和飯店房間。' WHERE question_id = 'L285' AND idx = 1;
UPDATE question_options SET text = 'The team has twelve people, including the new interns.', gloss = '團隊有十二個人，包含新來的實習生。' WHERE question_id = 'L287' AND idx = 2;
UPDATE question_options SET text = 'Yes, the software is expensive, but the company paid for it.', gloss = '是的，這套軟體很貴，但是公司付的錢。' WHERE question_id = 'L289' AND idx = 2;
UPDATE question_options SET text = 'The campaign starts next Monday in three major cities.', gloss = '活動下週一在三個主要城市展開。' WHERE question_id = 'L291' AND idx = 0;
UPDATE question_options SET text = 'The soup of the day is tomato with fresh basil.', gloss = '今日例湯是番茄配新鮮羅勒。' WHERE question_id = 'L292' AND idx = 1;
UPDATE question_options SET text = 'The express train is very comfortable, even in second class.', gloss = '特快車很舒適，連二等車廂也是。' WHERE question_id = 'L295' AND idx = 2;
UPDATE question_options SET text = 'Jackets are on sale this week, and so are all of our winter coats.', gloss = '外套本週特價，冬季大衣也都特價。' WHERE question_id = 'L296' AND idx = 2;
UPDATE question_options SET text = 'The clouds were beautiful yesterday, just before sunset.', gloss = '昨天日落前的雲很美。' WHERE question_id = 'L298' AND idx = 2;
UPDATE question_options SET text = 'The client called twice yesterday about the new contract.', gloss = '客戶昨天為了新合約打了兩次電話。' WHERE question_id = 'L299' AND idx = 1;
UPDATE question_options SET text = 'I was away last week too, visiting my grandparents.', gloss = '我上週也不在，去看祖父母。' WHERE question_id = 'L2100' AND idx = 2;
UPDATE question_options SET text = 'Concerts are held every month in the city park.', gloss = '音樂會每個月在市立公園舉行。' WHERE question_id = 'L2101' AND idx = 2;
UPDATE question_options SET text = 'Invoices are usually paid in thirty days, or sixty at the latest.', gloss = '發票通常三十天內付款，最晚六十天。' WHERE question_id = 'L2104' AND idx = 2;
UPDATE question_options SET text = 'Noon is when the cafeteria opens for lunch on weekdays.', gloss = '員工餐廳平日中午開始供應午餐。' WHERE question_id = 'L2105' AND idx = 2;
UPDATE question_options SET text = 'Yesterday was a holiday, so the bank was closed.', gloss = '昨天是假日，所以銀行沒開。' WHERE question_id = 'L2107' AND idx = 2;
UPDATE question_options SET text = 'The museum opens at ten every day except Monday.', gloss = '博物館除了週一，每天十點開門。' WHERE question_id = 'L2108' AND idx = 0;
UPDATE question_options SET text = 'Four people ordered the set menu, and one had the soup.', gloss = '四個人點了套餐，一個人點了湯。' WHERE question_id = 'L2109' AND idx = 2;
UPDATE question_options SET text = 'The hallway was painted light green last spring.', gloss = '走廊去年春天漆成了淺綠色。' WHERE question_id = 'L2112' AND idx = 0;
UPDATE question_options SET text = 'The documentary won an award in Canada last year.', gloss = '那部紀錄片去年在加拿大得了獎。' WHERE question_id = 'L2113' AND idx = 0;
UPDATE question_options SET text = 'Checkout is on the ground floor, right across from the restaurant.', gloss = '退房在一樓，餐廳正對面。' WHERE question_id = 'L2115' AND idx = 0;
UPDATE question_options SET text = 'The checkup takes about an hour, including the blood test.', gloss = '健檢大約一小時，包含抽血。' WHERE question_id = 'L2118' AND idx = 0;
UPDATE question_options SET text = 'The airport is very busy today because of the holiday.', gloss = '因為假日，今天機場很忙。' WHERE question_id = 'L2119' AND idx = 0;
UPDATE question_options SET text = 'The bill includes a ten percent service charge and tax.', gloss = '帳單含一成服務費和稅。' WHERE question_id = 'L2120' AND idx = 0;
UPDATE question_options SET text = 'Books are on the second floor, next to the magazines.', gloss = '書在二樓，雜誌旁邊。' WHERE question_id = 'L2125' AND idx = 2;
UPDATE question_options SET text = 'Tonight''s movie starts at eight, so we have time for dinner.', gloss = '今晚的電影八點開始，所以我們有時間吃晚餐。' WHERE question_id = 'L2127' AND idx = 2;
UPDATE question_options SET text = 'Files are stored on the server and backed up every Friday.', gloss = '檔案存在伺服器上，每週五備份。' WHERE question_id = 'L2128' AND idx = 2;
UPDATE question_options SET text = 'On the third floor, next to the copy room.', gloss = '在三樓，影印室旁邊。' WHERE question_id = 'N2001' AND idx = 1;
UPDATE question_options SET text = 'In the main conference room on the second floor.', gloss = '在二樓的大會議室。' WHERE question_id = 'N2002' AND idx = 2;
UPDATE question_options SET text = 'They were delivered yesterday, along with the new chairs.', gloss = '昨天和新椅子一起送來的。' WHERE question_id = 'N2003' AND idx = 0;
UPDATE question_options SET text = 'At the auto shop on the corner of Pine Street.', gloss = '在松樹街轉角的修車廠。' WHERE question_id = 'N2004' AND idx = 1;
UPDATE question_options SET text = 'Yes, he''s a new client from our Singapore office.', gloss = '是的，他是新加坡辦公室的新客戶。' WHERE question_id = 'N2005' AND idx = 0;
UPDATE question_options SET text = 'It takes about thirty minutes, or forty in heavy traffic.', gloss = '大約三十分鐘，塞車時四十分鐘。' WHERE question_id = 'N2006' AND idx = 2;
UPDATE question_options SET text = 'We need about 500 units by the end of the month.', gloss = '我們月底前需要約 500 件。' WHERE question_id = 'N2010' AND idx = 0;
UPDATE question_options SET text = 'I''m working late tonight to finish the budget.', gloss = '我今晚要加班完成預算。' WHERE question_id = 'N2011' AND idx = 1;
UPDATE question_options SET text = 'It''s on sale this week at all of our stores.', gloss = '本週在我們所有分店特價。' WHERE question_id = 'N2014' AND idx = 1;
UPDATE question_options SET text = 'The account number is 4032, not 4023.', gloss = '帳號是 4032，不是 4023。' WHERE question_id = 'N2016' AND idx = 2;
UPDATE question_options SET text = 'I met the client at the airport yesterday.', gloss = '我昨天在機場和客戶見面。' WHERE question_id = 'N2017' AND idx = 2;
UPDATE question_options SET text = 'I like the afternoon class better than the morning one.', gloss = '比起早上的課，我更喜歡下午的。' WHERE question_id = 'N2019' AND idx = 0;
UPDATE question_options SET text = 'I opened the window because it was warm in here.', gloss = '這裡很熱，所以我開了窗。' WHERE question_id = 'N2021' AND idx = 0;
UPDATE question_options SET text = 'Yes, it copies quickly and quietly.', gloss = '是的，它印得又快又安靜。' WHERE question_id = 'N2023' AND idx = 2;
UPDATE question_options SET text = 'She works in accounting, on the same floor as Mr. Kim.', gloss = '她在會計部，和金先生同一層樓。' WHERE question_id = 'N2025' AND idx = 0;
UPDATE question_options SET text = 'The flight attendant was helpful and very friendly.', gloss = '空服員很幫忙，也很親切。' WHERE question_id = 'N2026' AND idx = 2;
UPDATE question_options SET text = 'I need a new card because mine expired last week.', gloss = '我需要新卡，因為我的上週過期了。' WHERE question_id = 'N2029' AND idx = 1;
UPDATE question_options SET text = 'I''m in the office most days, except on Fridays.', gloss = '除了週五，我大多在辦公室。' WHERE question_id = 'N2030' AND idx = 0;
UPDATE question_options SET text = 'Yes, the printer is by the window.', gloss = '是的，印表機在窗邊。' WHERE question_id = 'N2032' AND idx = 2;
UPDATE question_options SET text = 'Because I already ate at the café across the street.', gloss = '因為我已經在對街的咖啡館吃過了。' WHERE question_id = 'N2034' AND idx = 0;
UPDATE question_options SET text = 'She returned the documents to the records office.', gloss = '她把文件還給檔案室了。' WHERE question_id = 'N2035' AND idx = 1;
UPDATE question_options SET text = 'Yes, it''s a good presentation with a lot of photos.', gloss = '是的，這份簡報很好，有很多照片。' WHERE question_id = 'N2036' AND idx = 0;
UPDATE question_options SET text = 'The prices went up by five percent last year.', gloss = '去年價格漲了百分之五。' WHERE question_id = 'N2038' AND idx = 1;
UPDATE question_options SET text = 'The project line is on extension 4052, not 4025.', gloss = '專案專線是分機 4052，不是 4025。' WHERE question_id = 'N2039' AND idx = 1;
UPDATE question_options SET text = 'It closes at six, but at five on Sundays.', gloss = '六點關門，但週日五點。' WHERE question_id = 'N2040' AND idx = 1;
UPDATE question_options SET text = 'She''s from the Boston office, like Mr. Grant.', gloss = '她和格蘭特先生一樣來自波士頓辦公室。' WHERE question_id = 'N2042' AND idx = 0;
UPDATE question_options SET text = 'Since the new highway opened last year.', gloss = '從去年新公路開通以來。' WHERE question_id = 'N2044' AND idx = 1;
UPDATE question_options SET text = 'I bought it last week at the store next to the bank.', gloss = '我上週在銀行旁邊的店買的。' WHERE question_id = 'N2047' AND idx = 2;
UPDATE question_options SET text = 'It''s a four-star hotel with an outdoor pool.', gloss = '那是有戶外泳池的四星級飯店。' WHERE question_id = 'N2050' AND idx = 0;
UPDATE question_options SET text = 'She''s very qualified, with ten years of experience.', gloss = '她很夠格，有十年經驗。' WHERE question_id = 'N2052' AND idx = 0;
UPDATE question_options SET text = 'I parked on the second level, near the elevator.', gloss = '我停在二樓，靠近電梯。' WHERE question_id = 'N2054' AND idx = 0;
UPDATE question_options SET text = 'The chairperson is giving a speech to everyone.', gloss = '主席正在對所有人演講。' WHERE question_id = 'N2055' AND idx = 2;
UPDATE question_options SET text = 'The board approved it at the last meeting of the year.', gloss = '董事會在今年最後一次會議通過了。' WHERE question_id = 'N2057' AND idx = 0;
UPDATE question_options SET text = 'I left at six because I had a dental appointment.', gloss = '我六點離開，因為約了看牙醫。' WHERE question_id = 'N2059' AND idx = 2;
UPDATE question_options SET text = 'Yes, it''s a busy week for the whole sales team.', gloss = '是的，整個業務團隊這週都很忙。' WHERE question_id = 'N2061' AND idx = 2;
UPDATE question_options SET text = 'It''s a large library with a quiet reading room upstairs.', gloss = '那是一間大圖書館，樓上有安靜的閱覽室。' WHERE question_id = 'N2062' AND idx = 1;
UPDATE question_options SET text = 'Yes, he''s our oldest client in the region.', gloss = '是的，他是我們這一區最老的客戶。' WHERE question_id = 'N2013' AND idx = 0;
UPDATE question_options SET text = 'Yes, I figured the cost was about two thousand dollars.', gloss = '是的，我估計費用大約兩千美元。' WHERE question_id = 'N2060' AND idx = 1;
UPDATE question_options SET text = 'competent', gloss = '能幹的' WHERE question_id = 'V002' AND idx = 1;
UPDATE question_options SET text = 'attract', gloss = '吸引' WHERE question_id = 'V010' AND idx = 0;
UPDATE question_options SET text = 'persuade', gloss = '說服' WHERE question_id = 'V010' AND idx = 1;
UPDATE question_options SET text = 'remain', gloss = '保持' WHERE question_id = 'V010' AND idx = 2;
UPDATE question_options SET text = 'reluctant', gloss = '不情願的' WHERE question_id = 'V012' AND idx = 0;
UPDATE question_options SET text = 'affectionate', gloss = '深情的' WHERE question_id = 'V012' AND idx = 3;
UPDATE question_options SET text = 'responsible', gloss = '負責的' WHERE question_id = 'V053' AND idx = 3;
UPDATE question_options SET text = 'advise', gloss = '建議' WHERE question_id = 'V054' AND idx = 1;
UPDATE question_options SET text = 'inform', gloss = '通知' WHERE question_id = 'V081' AND idx = 2;
UPDATE question_options SET text = 'persuade', gloss = '說服' WHERE question_id = 'V081' AND idx = 3;
UPDATE question_options SET text = 'remind', gloss = '提醒' WHERE question_id = 'V128' AND idx = 0;
UPDATE question_options SET text = 'underestimate', gloss = '低估' WHERE question_id = 'V131' AND idx = 0;
UPDATE question_options SET text = 'undermine', gloss = '暗中破壞' WHERE question_id = 'V131' AND idx = 3;
UPDATE question_options SET text = 'repetitive', gloss = '重複的' WHERE question_id = 'V136' AND idx = 3;
UPDATE question_options SET text = 'imagination', gloss = '想像力' WHERE question_id = 'V138' AND idx = 0;
UPDATE question_options SET text = 'intention', gloss = '意圖' WHERE question_id = 'V138' AND idx = 1;
UPDATE question_options SET text = 'alike', gloss = '相似地' WHERE question_id = 'V139' AND idx = 0;
UPDATE question_options SET text = 'ahead', gloss = '在前面' WHERE question_id = 'V139' AND idx = 1;
UPDATE question_options SET text = 'remind', gloss = '提醒' WHERE question_id = 'V163' AND idx = 1;
UPDATE question_options SET text = 'resign', gloss = '辭職' WHERE question_id = 'V163' AND idx = 3;
UPDATE question_options SET text = 'expect', gloss = '預期' WHERE question_id = 'V193' AND idx = 1;
UPDATE question_options SET text = 'redeem', gloss = '兌換、贖回' WHERE question_id = 'HV001' AND idx = 1;
UPDATE question_options SET text = 'replenish', gloss = '補充' WHERE question_id = 'HV001' AND idx = 2;
UPDATE question_options SET text = 'recruit', gloss = '招募' WHERE question_id = 'HV001' AND idx = 3;
UPDATE question_options SET text = 'capable', gloss = '有能力的' WHERE question_id = 'HV005' AND idx = 2;
UPDATE question_options SET text = 'assemble', gloss = '組裝、集合' WHERE question_id = 'HV007' AND idx = 3;
UPDATE question_options SET text = 'accountable', gloss = '應負責的' WHERE question_id = 'HV009' AND idx = 3;
UPDATE question_options SET text = 'profitably', gloss = '有利潤地' WHERE question_id = 'HV016' AND idx = 0;
UPDATE question_options SET text = 'subscribe', gloss = '訂閱' WHERE question_id = 'HV018' AND idx = 0;
UPDATE question_options SET text = 'requirement', gloss = '要求' WHERE question_id = 'HV021' AND idx = 1;
UPDATE question_options SET text = 'membership', gloss = '會員資格' WHERE question_id = 'HV021' AND idx = 2;
UPDATE question_options SET text = 'confer', gloss = '商議、授予' WHERE question_id = 'HV023' AND idx = 0;
UPDATE question_options SET text = 'anonymous', gloss = '匿名的' WHERE question_id = 'XV001' AND idx = 2;
UPDATE question_options SET text = 'outgoing', gloss = '外向的、即將離任的' WHERE question_id = 'XV002' AND idx = 0;
UPDATE question_options SET text = 'repeat', gloss = '重複' WHERE question_id = 'XV003' AND idx = 0;
UPDATE question_options SET text = 'refuse', gloss = '拒絕' WHERE question_id = 'XV003' AND idx = 3;
UPDATE question_options SET text = 'itinerary', gloss = '行程表' WHERE question_id = 'XV005' AND idx = 1;
UPDATE question_options SET text = 'incentive', gloss = '獎勵' WHERE question_id = 'XV005' AND idx = 2;
UPDATE question_options SET text = 'industry', gloss = '產業' WHERE question_id = 'XV005' AND idx = 3;
UPDATE question_options SET text = 'headline', gloss = '標題' WHERE question_id = 'XV006' AND idx = 0;
UPDATE question_options SET text = 'barrier', gloss = '障礙' WHERE question_id = 'XV006' AND idx = 1;
UPDATE question_options SET text = 'warranty', gloss = '保固' WHERE question_id = 'XV006' AND idx = 2;
UPDATE question_options SET text = 'outlet', gloss = '插座、暢貨中心' WHERE question_id = 'XV013' AND idx = 1;
UPDATE question_options SET text = 'avenue', gloss = '大道' WHERE question_id = 'XV013' AND idx = 2;
UPDATE question_options SET text = 'incentive', gloss = '獎勵' WHERE question_id = 'XV013' AND idx = 3;
UPDATE question_options SET text = 'destination', gloss = '目的地' WHERE question_id = 'XV014' AND idx = 0;
UPDATE question_options SET text = 'payment', gloss = '付款' WHERE question_id = 'XV014' AND idx = 1;
UPDATE question_options SET text = 'license', gloss = '執照' WHERE question_id = 'XV014' AND idx = 2;
UPDATE question_options SET text = 'conclusion', gloss = '結論' WHERE question_id = 'XV016' AND idx = 0;
UPDATE question_options SET text = 'voucher', gloss = '兌換券' WHERE question_id = 'XV017' AND idx = 1;
UPDATE question_options SET text = 'receipt', gloss = '收據' WHERE question_id = 'XV017' AND idx = 3;
UPDATE question_options SET text = 'supervisors', gloss = '主管' WHERE question_id = 'XV018' AND idx = 0;
UPDATE question_options SET text = 'numerous', gloss = '許多的' WHERE question_id = 'LV004' AND idx = 0;
UPDATE question_options SET text = 'vacant', gloss = '空著的' WHERE question_id = 'LV004' AND idx = 2;
UPDATE question_options SET text = 'punctual', gloss = '準時的' WHERE question_id = 'LV004' AND idx = 3;
UPDATE question_options SET text = 'tuition', gloss = '學費' WHERE question_id = 'LV027' AND idx = 3;
UPDATE question_options SET text = 'signature', gloss = '簽名' WHERE question_id = 'TV006' AND idx = 0;
UPDATE question_options SET text = 'recruit', gloss = '招募' WHERE question_id = 'TV009' AND idx = 2;
UPDATE question_options SET text = 'persuade', gloss = '說服' WHERE question_id = 'TV009' AND idx = 3;
UPDATE question_options SET text = 'lobby', gloss = '大廳' WHERE question_id = 'TV010' AND idx = 0;
UPDATE question_options SET text = 'give', gloss = '給' WHERE question_id = 'TV012' AND idx = 0;
UPDATE question_options SET text = 'do', gloss = '做' WHERE question_id = 'TV012' AND idx = 2;
UPDATE question_options SET text = 'punctual', gloss = '準時的' WHERE question_id = 'TV013' AND idx = 1;
UPDATE question_options SET text = 'hesitant', gloss = '猶豫的' WHERE question_id = 'TV013' AND idx = 2;
UPDATE question_options SET text = 'vacant', gloss = '空著的' WHERE question_id = 'TV013' AND idx = 3;
UPDATE question_options SET text = 'commute', gloss = '通勤' WHERE question_id = 'TV014' AND idx = 2;
UPDATE question_options SET text = 'landlord', gloss = '房東' WHERE question_id = 'TV017' AND idx = 1;
UPDATE question_options SET text = 'deadline', gloss = '截止期限' WHERE question_id = 'TV017' AND idx = 2;
UPDATE question_options SET text = 'paycheck', gloss = '薪資' WHERE question_id = 'TV017' AND idx = 3;
UPDATE question_options SET text = 'attract', gloss = '吸引' WHERE question_id = 'TV019' AND idx = 1;
UPDATE question_options SET text = 'machines', gloss = '機器' WHERE question_id = 'TV021' AND idx = 3;
UPDATE question_options SET text = 'salary', gloss = '薪水' WHERE question_id = 'TV030' AND idx = 0;
UPDATE question_options SET text = 'furniture', gloss = '家具' WHERE question_id = 'TV030' AND idx = 1;
UPDATE question_options SET text = 'recipe', gloss = '食譜' WHERE question_id = 'TV030' AND idx = 2;
UPDATE question_options SET text = 'hesitate', gloss = '猶豫' WHERE question_id = 'TV031' AND idx = 0;
UPDATE question_options SET text = 'former', gloss = '從前的' WHERE question_id = 'TV032' AND idx = 0;
UPDATE question_options SET text = 'absent', gloss = '缺席的' WHERE question_id = 'TV032' AND idx = 2;
UPDATE question_options SET text = 'careless', gloss = '粗心的' WHERE question_id = 'TV032' AND idx = 3;
UPDATE question_options SET text = 'hesitant', gloss = '猶豫的' WHERE question_id = 'TV033' AND idx = 1;
UPDATE question_options SET text = 'fluent', gloss = '流利的' WHERE question_id = 'TV033' AND idx = 2;
UPDATE question_options SET text = 'nutritious', gloss = '營養的' WHERE question_id = 'TV033' AND idx = 3;
UPDATE question_options SET text = 'delivery', gloss = '送貨' WHERE question_id = 'TV034' AND idx = 1;
UPDATE question_options SET text = 'departed', gloss = '離開' WHERE question_id = 'N5071' AND idx = 3;
UPDATE question_options SET text = 'automation', gloss = '自動化' WHERE question_id = 'N5081' AND idx = 0;
UPDATE question_options SET text = 'attachment', gloss = '附件' WHERE question_id = 'N5087' AND idx = 0;
UPDATE question_options SET text = 'trust', gloss = '信任' WHERE question_id = 'N5094' AND idx = 0;
UPDATE question_options SET text = 'exhausted', gloss = '耗盡' WHERE question_id = 'K5131' AND idx = 0;
UPDATE question_options SET text = 'politely', gloss = '有禮貌地' WHERE question_id = 'K5176' AND idx = 3;
UPDATE question_options SET text = 'by', gloss = 'look by 不是片語' WHERE question_id = 'P013' AND idx = 1;
UPDATE question_options SET text = 'with', gloss = 'look with 不是片語' WHERE question_id = 'P013' AND idx = 3;
UPDATE question_options SET text = 'from', gloss = 'hand from 不是片語' WHERE question_id = 'P025' AND idx = 1;
UPDATE question_options SET text = 'by', gloss = 'hand by 不是片語' WHERE question_id = 'P025' AND idx = 2;
UPDATE question_options SET text = 'with', gloss = 'take with 不合語意' WHERE question_id = 'P040' AND idx = 3;
UPDATE question_options SET text = 'to', gloss = 'bring to 不合語意' WHERE question_id = 'P046' AND idx = 2;
UPDATE question_options SET text = 'by', gloss = 'by sale 不是片語' WHERE question_id = 'P056' AND idx = 0;
UPDATE question_options SET text = 'over', gloss = 'write over 不合語意' WHERE question_id = 'P070' AND idx = 1;
UPDATE question_options SET text = 'For', gloss = '為了' WHERE question_id = 'P092' AND idx = 0;
UPDATE question_options SET text = 'Of', gloss = '……的' WHERE question_id = 'P092' AND idx = 2;
UPDATE question_options SET text = 'off', gloss = 'speak off 不是片語' WHERE question_id = 'P097' AND idx = 1;
UPDATE question_options SET text = 'in', gloss = 'work in 不合語意' WHERE question_id = 'P100' AND idx = 2;
UPDATE question_options SET text = 'by', gloss = 'work by 不合語意' WHERE question_id = 'P100' AND idx = 3;
UPDATE question_options SET text = 'with', gloss = 'drop with 不是片語' WHERE question_id = 'P102' AND idx = 2;
UPDATE question_options SET text = 'by', gloss = 'check by 不是片語' WHERE question_id = 'P141' AND idx = 3;
UPDATE question_options SET text = 'by', gloss = 'sign by 不合語意' WHERE question_id = 'P147' AND idx = 3;
UPDATE question_options SET text = 'opposed to', gloss = '反對' WHERE question_id = 'HP003' AND idx = 3;
UPDATE question_options SET text = 'list', gloss = '清單' WHERE question_id = 'HP011' AND idx = 3;
UPDATE question_options SET text = 'search', gloss = 'in search of：尋找' WHERE question_id = 'XP001' AND idx = 1;
UPDATE question_options SET text = 'front', gloss = 'in front of：在……前面' WHERE question_id = 'XP001' AND idx = 2;
UPDATE question_options SET text = 'exchange', gloss = '交換' WHERE question_id = 'XP003' AND idx = 3;
UPDATE question_options SET text = 'onto', gloss = '到……之上' WHERE question_id = 'XP011' AND idx = 0;
UPDATE question_options SET text = 'though', gloss = '雖然' WHERE question_id = 'LP010' AND idx = 0;
UPDATE question_options SET text = 'cut up', gloss = '切碎' WHERE question_id = 'TP015' AND idx = 1;
UPDATE question_options SET text = 'occurred', gloss = '發生' WHERE question_id = 'TP020' AND idx = 0;
UPDATE question_options SET text = 'attended', gloss = '參加' WHERE question_id = 'TP020' AND idx = 3;
UPDATE question_options SET text = 'interrupt', gloss = '打斷' WHERE question_id = 'TP025' AND idx = 1;
UPDATE question_options SET text = 'completion', gloss = '完成（名詞）' WHERE question_id = 'G015' AND idx = 0;
UPDATE question_options SET text = 'will be', gloss = '將是' WHERE question_id = 'G017' AND idx = 1;
UPDATE question_options SET text = 'into', gloss = '進入……裡' WHERE question_id = 'G040' AND idx = 0;
UPDATE question_options SET text = 'of', gloss = '……的' WHERE question_id = 'G040' AND idx = 2;
UPDATE question_options SET text = 'from', gloss = '從' WHERE question_id = 'G040' AND idx = 3;
UPDATE question_options SET text = 'they', gloss = '他們（主格）' WHERE question_id = 'G041' AND idx = 1;
UPDATE question_options SET text = 'them', gloss = '他們（受格）' WHERE question_id = 'G041' AND idx = 2;
UPDATE question_options SET text = 'theirs', gloss = '他們的（東西）' WHERE question_id = 'G041' AND idx = 3;
UPDATE question_options SET text = 'what', gloss = '什麼' WHERE question_id = 'G047' AND idx = 0;
UPDATE question_options SET text = 'of', gloss = '……的' WHERE question_id = 'G059' AND idx = 0;
UPDATE question_options SET text = 'among', gloss = '在……之中（三者以上）' WHERE question_id = 'G059' AND idx = 1;
UPDATE question_options SET text = 'into', gloss = '進入……裡' WHERE question_id = 'G059' AND idx = 3;
UPDATE question_options SET text = 'is having', gloss = '正在有' WHERE question_id = 'G093' AND idx = 1;
UPDATE question_options SET text = 'to have', gloss = '去吃（不定詞）' WHERE question_id = 'G117' AND idx = 3;
UPDATE question_options SET text = 'any', gloss = '任何' WHERE question_id = 'G146' AND idx = 2;
UPDATE question_options SET text = 'any', gloss = '任何' WHERE question_id = 'XG018' AND idx = 0;
UPDATE question_options SET text = 'much', gloss = '非常' WHERE question_id = 'CX023' AND idx = 2;
UPDATE question_options SET text = 'nothing', gloss = '沒有事物' WHERE question_id = 'N5064' AND idx = 0;
UPDATE question_options SET text = 'everything', gloss = '所有事物' WHERE question_id = 'N5064' AND idx = 3;
UPDATE question_options SET text = 'departs', gloss = '離開（動詞第三人稱單數）' WHERE question_id = 'N5177' AND idx = 0;
UPDATE question_options SET text = 'unless', gloss = '除非' WHERE question_id = 'M5079' AND idx = 0;
UPDATE question_options SET text = 'about', gloss = '關於' WHERE question_id = 'M5081' AND idx = 2;
UPDATE question_options SET text = 'who', gloss = '誰' WHERE question_id = 'M5083' AND idx = 2;
UPDATE question_options SET text = 'about', gloss = '關於' WHERE question_id = 'K5038' AND idx = 0;
UPDATE question_options SET text = 'notified', gloss = '通知' WHERE question_id = 'M5126' AND idx = 1;
UPDATE question_options SET text = 'notified', gloss = '通知' WHERE question_id = 'M5138' AND idx = 0;
UPDATE question_options SET text = 'informed', gloss = '告知' WHERE question_id = 'M5138' AND idx = 2;
UPDATE questions SET stem = 'Attendance at the safety briefing is ______ for all employees who operate machinery, and anyone who misses it will not be allowed into the production area.' WHERE id = 'HV020';
UPDATE questions SET stem = 'Please ______ your device after installing the update so that the changes can take effect.' WHERE id = 'TV016';
UPDATE questions SET translation = '所有操作機械的員工都必須參加安全簡報，沒有參加的人不得進入生產區。' WHERE id = 'HV020';
UPDATE questions SET translation = '安裝更新後請重新啟動裝置，讓變更生效。' WHERE id = 'TV016';
UPDATE questions SET key_point = 'restart a device = 重新啟動裝置；take effect 生效' WHERE id = 'TV016';
UPDATE questions SET key_point = 'rescind a decision/contract = 撤銷決定／合約' WHERE id = 'HV001';
UPDATE questions SET why = 'complimentary 指「免費提供的」，是飯店業高頻字；complementary 是「互補的」，拼字只差一個字母，是經典陷阱。competent（能幹的）用來形容人，complicated 是複雜的。' WHERE id = 'V002';
UPDATE questions SET why = 'schedule a meeting 指安排會議時間；attract 吸引、persuade 說服、remain 保持，都不能接 a meeting。' WHERE id = 'V010';
UPDATE questions SET why = 'valuable information 指有價值的資訊；available 是「可取得的」，通常放在名詞後面；reluctant（不情願的）和 affectionate（深情的）用來形容人。' WHERE id = 'V012';
UPDATE questions SET why = 'be available in several languages 指備有多種語言版本；affordable 指價格、acceptable 指可接受、responsible 指負責任的，都不能接 in several languages 表示版本。' WHERE id = 'V053';
UPDATE questions SET why = 'address a problem 是正式用語，意為「處理問題」；admire 欣賞、advise 建議、adopt 採用都不合句意。' WHERE id = 'V054';
UPDATE questions SET why = 'recommend that someone do something 是建議句型；remind、inform、persuade 後面都要先接人，不能直接接 that 子句。' WHERE id = 'V081';
UPDATE questions SET why = 'reduce costs 指降低成本；reuse 重複使用、refuse 拒絕都不合句意，remind（提醒）後面要接人。' WHERE id = 'V128';
UPDATE questions SET why = 'undergo a review 指接受考核；underestimate 低估、undermine 暗中破壞、underline 劃底線，都不合句意。' WHERE id = 'V131';
UPDATE questions SET why = 'be comparable in quality 指品質可相比；compatible 是相容的、repetitive 是重複的、comfortable 是舒適的。' WHERE id = 'V136';
UPDATE questions SET why = 'bring identification 指攜帶身分證件；imagination 想像力、intention 意圖、instruction 指示都不是面試要帶的東西。' WHERE id = 'V138';
UPDATE questions SET why = 'also open 指「也」營業；almost 是幾乎、alike 是相似地、ahead 是在前面，都不能放在這裡修飾 open on Sundays。' WHERE id = 'V139';
UPDATE questions SET why = 'review a proposal 指審查提案；revive 復甦、remind 提醒、resign 辭職都不能接 the budget proposal。' WHERE id = 'V163';
UPDATE questions SET why = 'extend hours 指延長營業時間；expect 預期、expend 花費、export 出口都不合句意。' WHERE id = 'V193';
UPDATE questions SET why = 'rescind a decision 是「撤銷決定」；redeem 是兌換或贖回、replenish 是補充、recruit 是招募。同義字 revoke（吊銷執照）、repeal（廢除法律）也常考，差別在搭配的對象。' WHERE id = 'HV001';
UPDATE questions SET why = 'be eligible for 表示「符合……資格」，是政策文件高頻用法；entitled 後接 to 不接 for，capable 後接 of，liable 是「須負責任的」。' WHERE id = 'HV005';
UPDATE questions SET why = 'allocate funds to 是「撥款給」；assemble 是組裝或集合，appoint 是任命人，attribute A to B 是把 A 歸因於 B。' WHERE id = 'HV007';
UPDATE questions SET why = 'feasible 指計畫在條件限制下「做得到」；accountable 是應負責的、eligible 是有資格的，都用來形容人；available 談可取得性，與預算和期限無關。' WHERE id = 'HV009';
UPDATE questions SET why = 'promptly 是「及時、迅速地」，符合通知流程；precisely 精確地、previously 先前、profitably 有利潤地，都不能修飾這裡的 notified。' WHERE id = 'HV016';
UPDATE questions SET why = 'streamline a process 是商務高頻搭配「簡化流程使其更有效率」；subscribe 是訂閱（接 to），shrink 是縮小尺寸，suppress 是壓制。' WHERE id = 'HV018';
UPDATE questions SET why = '句尾說沒參加的人不能進入生產區，所以是 mandatory「強制必須的」；voluntary 與 optional 都是自願可選，customary 是慣例上的，都與句尾矛盾。' WHERE id = 'HV020';
UPDATE questions SET why = 'merger 指兩家公司「合併」成一家；requirement 是要求、membership 是會員資格、franchise 是加盟授權。' WHERE id = 'HV021';
UPDATE questions SET why = 'terminate an agreement/contract 是「終止合約」；expire 是合約自行到期（不及物），complete 是完成，confer 是商議。' WHERE id = 'HV023';
UPDATE questions SET why = 'subject to final approval 表示還沒定案，所以是 provisional（暫定的）；permanent 與 binding 都表示已確定，與尚待核准矛盾；anonymous 是匿名的，和 unanimous（全體一致）只差幾個字母。' WHERE id = 'XV001';
UPDATE questions SET why = 'more than thirty days overdue 是「逾期超過三十天」；outgoing 是外向的或即將離任的，overpaid 是多付、overcharged 是被多收，都不合。' WHERE id = 'XV002';
UPDATE questions SET why = 'reimburse someone for expenses 是「報銷某人的費用」；reward 是獎勵，憑收據給的不是獎勵；repeat 重複、refuse 拒絕都不合句意。' WHERE id = 'XV003';
UPDATE questions SET why = 'inventory 是「庫存」，count/take inventory 是盤點庫存；itinerary 是行程表、incentive 是獎勵、industry 是產業，字首相近但意思不同。' WHERE id = 'XV005';
UPDATE questions SET why = 'wholly owned subsidiary 是「全資子公司」的固定用語；headline 是標題、barrier 是障礙、warranty 是保固。' WHERE id = 'XV006';
UPDATE questions SET why = '查核財務紀錄用 audit（審計）；outlet 是插座或暢貨中心、avenue 是大道、incentive 是獎勵。' WHERE id = 'XV013';
UPDATE questions SET why = 'shipment 指「一批運送的貨物」，a shipment of monitors；destination 是目的地、payment 是付款、license 是執照。' WHERE id = 'XV014';
UPDATE questions SET why = '看醫生的預約用 appointment；reservation 多用於餐廳座位與飯店房間，interview 是面試，conclusion 是結論。' WHERE id = 'XV016';
UPDATE questions SET why = '介紹景點與服務的宣傳冊是 brochure；manual 是操作手冊、voucher 是兌換券、receipt 是收據。' WHERE id = 'XV017';
UPDATE questions SET why = '進入面試階段的應徵者稱 candidates；supervisors 是主管、employees 是現職員工、colleagues 是同事，都不是來應徵的人。' WHERE id = 'XV018';
UPDATE questions SET why = 'signature dish 是「招牌菜」，強調店家代表作；numerous（許多的）後接複數名詞，vacant 是空著的，punctual 是準時的。' WHERE id = 'LV004';
UPDATE questions SET why = '結業後頒發的是 certificate（證書）；tuition 學費、textbook 教科書、semester 學期都不合。' WHERE id = 'LV027';
UPDATE questions SET why = '傳送到手機的六位數是 verification code；signature 是簽名，username 與 profile 也不是每次登入寄送的六位數。' WHERE id = 'TV006';
UPDATE questions SET why = '鼓勵主管「安排」定期會議用 schedule；cancel 是取消（語意相反），recruit 招募和 persuade 說服的受詞都是人。' WHERE id = 'TV009';
UPDATE questions SET why = '從任何裝置存取最新版是 cloud storage（雲端儲存）；lobby 是大廳、printer 是印表機、server room 是實體機房，都不能讓人從任何裝置存取檔案。' WHERE id = 'TV010';
UPDATE questions SET why = 'meet a deadline 是「趕上期限」的固定搭配；give、do、take a deadline 都不是這個意思。' WHERE id = 'TV012';
UPDATE questions SET why = '句中的 billing period（計費週期）對應 monthly plan（月訂方案）；punctual 是準時的、hesitant 是猶豫的、vacant 是空著的，都不能形容方案。' WHERE id = 'TV013';
UPDATE questions SET why = '通過測驗後頒發的是 certificate（證書）；textbook 是教科書、classroom 是教室、commute 是通勤。' WHERE id = 'TV014';
UPDATE questions SET why = 'so that the changes can take effect 說明目的是讓更新生效，所以要 restart（重新啟動）；replace、return、remove 都無法讓更新生效。' WHERE id = 'TV016';
UPDATE questions SET why = '可預訂、按次付清潔費的共享設施是 workspace；landlord 是房東、deadline 是截止期限、paycheck 是薪資。' WHERE id = 'TV017';
UPDATE questions SET why = '透過網站「預約」門診用 book an appointment；keep 是赴約、miss 是錯過，attract 是吸引。' WHERE id = 'TV019';
UPDATE questions SET why = '可線上舉行、與親自拜訪對比的是 meetings；dinners、gifts、machines 都不合對比。' WHERE id = 'TV021';
UPDATE questions SET why = '機場快線的班次延誤是 service delays；salary 薪水、furniture 家具、recipe 食譜都不能和 delays 搭配。' WHERE id = 'TV030';
UPDATE questions SET why = 'collaborate on a project 是「合作進行專案」；compete 是競爭（相反），hesitate 是猶豫，advertise 是打廣告。' WHERE id = 'TV031';
UPDATE questions SET why = '上班族下班後能上的是 evening classes（晚間課程）；former 是從前的、absent 是缺席的、careless 是粗心的。' WHERE id = 'TV032';
UPDATE questions SET why = '為特定住戶劃設的是 designated parking（專用停車位）；hesitant 是猶豫的、fluent 是流利的、nutritious 是營養的。' WHERE id = 'TV033';
UPDATE questions SET why = '取得權限前要完成的是 training（訓練課程）；meeting、delivery、holiday 都不是能「完成」後取得權限的項目。' WHERE id = 'TV034';
UPDATE questions SET why = 'devise a strategy / plan 是「擬定策略」。depart 是離開，deprive 是剝奪，deposit 是存放。' WHERE id = 'N5071';
UPDATE questions SET why = 'have the authority to V 是「有權做某事」。automation 是自動化，authenticity 是真實性，authorship 是作者身分。' WHERE id = 'N5081';
UPDATE questions SET why = '合併已經核准，還差的是主管機關審查後「正式完成」。proposed 早就發生了，rejected 前後矛盾，exhausted 是耗盡。' WHERE id = 'K5131';
UPDATE questions SET why = 'over the past five years 搭配「穩定地」成長最自然；suddenly 不搭配五年的長期間，rarely 是很少，politely 是有禮貌地。' WHERE id = 'K5176';
UPDATE questions SET why = 'look over 指檢查、瀏覽文件；look after 是照顧，look by、look with 不是片語。look for（尋找）也常考，注意區別。' WHERE id = 'P013';
UPDATE questions SET why = 'hand in 指繳交作業或文件；hand up、hand from、hand by 都不是慣用搭配。hand out（分發）也常考，注意區別。' WHERE id = 'P025';
UPDATE questions SET why = 'take over 指接管或收購公司；take off 起飛、take up 開始從事，都不合句意，take with 不能接公司。' WHERE id = 'P040';
UPDATE questions SET why = 'bring about 指導致、造成改變；bring up 提出話題、bring out 推出，都不合句意，bring to 後面要接地點或人。' WHERE id = 'P046';
UPDATE questions SET why = 'on sale 指出售中或特價中；in、at、by 都不能與 sale 組成這個片語。for sale 則是「待售」。' WHERE id = 'P056';
UPDATE questions SET why = 'write down 指寫下記錄；write up 是撰寫正式報告、write off 是註銷，write over 不合句意。' WHERE id = 'P070';
UPDATE questions SET why = 'At the beginning of 指在某段時間之初；On、For、Of 都不能和 the beginning of the year 這樣用。' WHERE id = 'P092';
UPDATE questions SET why = 'speak up 指提高音量說話；speak on 繼續談、speak over 蓋過別人的聲音，都不合句意，speak off 不是片語。' WHERE id = 'P097';
UPDATE questions SET why = 'work out a plan 指制定出計畫；work off 是消除，work in、work by 都不能接 a plan 表示制定。' WHERE id = 'P100';
UPDATE questions SET why = 'drop by 指順道拜訪；drop off 是放下或睡著、drop out 是退出，drop with 不是片語。' WHERE id = 'P102';
UPDATE questions SET why = 'check out 指去看看、試試新事物；check in 辦理入住、check up 檢查，都不合句意，check by 不是片語。' WHERE id = 'P141';
UPDATE questions SET why = 'sign up for 指報名參加；sign out 簽退、sign on 簽約，都不合句意，sign by 也不能接 for the workshop。' WHERE id = 'P147';
UPDATE questions SET why = 'be subject to change 是商務文件固定說法「可能變更」；opposed to 是反對，accustomed to 是習慣，committed to 是致力於，主詞都要是人或組織。' WHERE id = 'HP003';
UPDATE questions SET why = 'on the verge of + V-ing 是固定片語「即將做某事」；border、limit、list 都不能這樣接 V-ing。' WHERE id = 'HP011';
UPDATE questions SET why = 'be in charge of 是「負責」；in search of 是「尋找」，in front of 是「在……前面」，in care of 是「由……轉交」（信件用語）。' WHERE id = 'XP001';
UPDATE questions SET why = 'in accordance with 是正式用語「依照」；in addition 要接 to，in advance 是「事先」，in exchange 要接 for。' WHERE id = 'XP003';
UPDATE questions SET why = 'look into 是「調查」；look after 是照顧，look forward 要接 to，look onto 是「面向」，用在窗戶或房間。' WHERE id = 'XP011';
UPDATE questions SET why = 'throughout the day 是「一整天」；though 是連接詞「雖然」、thorough 是形容詞、thought 是名詞，形近但用法不同。' WHERE id = 'LP010';
UPDATE questions SET why = 'cut down on 是「減少、削減」；cut off 切斷、cut in 插話、cut up 切碎。' WHERE id = 'TP015';
UPDATE questions SET why = 'reach an agreement 是「達成協議」；arrive 和 occur 是不及物動詞，不能直接接受詞；attend 是參加活動。' WHERE id = 'TP020';
UPDATE questions SET why = 'incorporate A into B 是「將 A 納入 B」；include、involve 不接 into，interrupt 是打斷。' WHERE id = 'TP025';
UPDATE questions SET why = 'report 是被完成的，用過去分詞 completed 修飾；completing 表示主動進行，completion 是名詞，completely 是副詞。' WHERE id = 'G015';
UPDATE questions SET why = '與現在事實相反的假設，be 動詞用 were；am、be、will be 都不合假設語氣規則。' WHERE id = 'G017';
UPDATE questions SET why = '在平面上用 on the table；into 表示進入、from 表示來自、of 表示所屬，都不合句意。' WHERE id = 'G040';
UPDATE questions SET why = '空格後是名詞 lunch，要用所有格 their。Everyone 在現代用法中可用 their 表示不分性別；they 是主格、them 是受格、theirs 後面不接名詞。' WHERE id = 'G041';
UPDATE questions SET why = '先行詞 reason 後用 why 引導關係子句；which 後需缺主詞或受詞，whom 用於人，what 前面不能有先行詞。' WHERE id = 'G047';
UPDATE questions SET why = 'under the bed 指在床底下；of 表示所屬，among 用在三者以上，into 表示移動進入，都不合句意。' WHERE id = 'G059';
UPDATE questions SET why = 'team 視為整體單位時用單數動詞 has；is having、having、to have 都不能和 won 組成完成式。' WHERE id = 'G093';
UPDATE questions SET why = 'every day 表示習慣，用現在式；主詞 We 是複數，用 have。has 是第三人稱單數，having 和 to have 不能當主要動詞。' WHERE id = 'G117';
UPDATE questions SET why = '樂器前加 the：play the piano；a、an 不用於「會彈某種樂器」，any 用於疑問或否定句。' WHERE id = 'G146';
UPDATE questions SET why = 'director of operations 是公司中唯一的特定職位，用定冠詞 the；an 要接母音開頭的字，some、any 不用於已知的單一職位。' WHERE id = 'XG018';
UPDATE questions SET why = '三者比較用最高級 the most reliable；more 與 the more 用於兩者比較，much 不能直接修飾原級形容詞 reliable。' WHERE id = 'CX023';
UPDATE questions SET why = 'to back up 的主詞要是人，提醒「所有人」用 everyone。nothing、everything 指事物；anyone 多用於疑問或否定句。' WHERE id = 'N5064';
UPDATE questions SET why = '介系詞 before 後接名詞，用 departure。depart、departs 是動詞，departed 是過去式或過去分詞。' WHERE id = 'N5177';
UPDATE questions SET why = '「是否」用 whether（或 if）。unless 是「除非」；what 後面要缺主詞或受詞；about 是介系詞，後面不接完整子句。' WHERE id = 'M5079';
UPDATE questions SET why = '空格後是完整子句（most customers prefer to shop online），用 that。what 和 which 後面要缺少成分；about 是介系詞。' WHERE id = 'M5081';
UPDATE questions SET why = '後面是完整子句，且語意是「原因」，用 why。what、which、who 後面都要缺少成分。' WHERE id = 'M5083';
UPDATE questions SET why = '空格後是完整子句，當 indicate 的受詞，用 that。about 是介系詞；which、what 後面要缺少成分。' WHERE id = 'K5038';
UPDATE questions SET why = '空格後直接接 that 子句，且子句用原形 reduce，用 suggest。inform、tell、notify 後面要先接人。' WHERE id = 'M5126';
UPDATE questions SET why = '空格後直接接 that 子句，用 recommend。tell、inform、notify 後面要先接人。that 子句中的 bring 是原形動詞。' WHERE id = 'M5138';
UPDATE questions SET why = 'Why 問原因，(C) 說明天氣原因。(A) 講的是座椅顏色、(B) 是地點。' WHERE id = 'L255';
UPDATE questions SET why = 'How did... respond 問反應，回答客戶想再談價格。(A) 用 Yes 回答 How 問句，(B) 重複 proposal/proposed，是同字陷阱。' WHERE id = 'N2013';
UPDATE questions SET why = '說明正在處理。(B) 的 figure 是「估計」，和 figure out（弄清楚）意思不同，是同字陷阱。' WHERE id = 'N2060';
UPDATE question_groups SET stimulus = 'Woman: Excuse me, where is the registration desk for the marketing seminar?
Man: Option A. It''s on the second floor, next to the elevators.
Man: Option B. Yes, I registered yesterday.
Man: Option C. It starts at nine o''clock and ends just before lunch.' WHERE id = 'L2-01';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-01' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: When will the new product catalog be ready?
Woman: Option A. About fifty pages, including the price list.
Woman: Option B. By the end of next week.
Woman: Option C. In the storage room.' WHERE id = 'L2-02';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-02' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Who is in charge of the training program this year?
Man: Option A. It lasts for three days, including the final test.
Man: Option B. In the main conference room.
Man: Option C. Ms. Carter from Human Resources.' WHERE id = 'L2-03';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-03' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Why was the staff meeting postponed?
Woman: Option A. Because the director had to visit a client.
Woman: Option B. In the meeting room upstairs.
Woman: Option C. At three in the afternoon instead of ten o''clock.' WHERE id = 'L2-04';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-04' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: How can I get to the airport from here?
Man: Option A. Yes, the airport is very busy during the summer holidays.
Man: Option B. About forty minutes.
Man: Option C. You can take the express bus outside the lobby.' WHERE id = 'L2-05';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-05' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The printer on the fourth floor isn''t working again.
Man: Option A. Yes, it''s a new printer with a larger paper tray.
Man: Option B. Four copies, please.
Man: Option C. I''ll call the technician right away.' WHERE id = 'L2-07';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-07' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Could you review this contract before I sign it?
Man: Option A. Sure, I''ll look it over this afternoon.
Man: Option B. The contract was signed by both companies last week.
Man: Option C. I signed up for the course.' WHERE id = 'L2-09';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-09' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Haven''t you finished the budget proposal yet?
Man: Option A. I proposed a new idea at yesterday''s budget meeting.
Man: Option B. Not yet, but I''ll complete it by Friday.
Man: Option C. Yes, the budget is very large.' WHERE id = 'L2-11';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-11' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: I thought the sales figures would be higher this quarter.
Man: Option A. The figures are on the second page of the handout.
Man: Option B. Yes, the quarter ends in March.
Man: Option C. So did I, but the market slowed down.' WHERE id = 'L2-13';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-13' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Where can I find the schedule for the training sessions?
Man: Option A. It was posted on the company website.
Man: Option B. The sessions last two hours, with a short break.
Man: Option C. You can find Mr. Lee in his office.' WHERE id = 'L2-15';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-15' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Do you know if the cafeteria is open on weekends?
Man: Option A. The cafeteria serves healthy food.
Man: Option B. I''m not sure, but I can check for you.
Man: Option C. Yes, I had lunch there with a client yesterday.' WHERE id = 'L2-17';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-17' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Has the shipment from Osaka arrived yet?
Man: Option A. Yes, the ship is quite large, with over two hundred cabins.
Man: Option B. In the warehouse on the second floor.
Man: Option C. It was delayed by the storm, so not until Thursday.' WHERE id = 'L2-19';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-19' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The copier on the third floor is out of toner again.
Man: Option A. I''ll order some more this afternoon.
Man: Option B. The third floor is being renovated until next month.
Man: Option C. Yes, the copies look great.' WHERE id = 'L2-21';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-21' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Would you prefer the morning flight or the one in the afternoon?
Woman: Option A. Yes, I prefer flying to driving.
Woman: Option B. The flight was delayed by an hour because of the fog.
Woman: Option C. Whichever gets me there before the meeting.' WHERE id = 'L2-22';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-22' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: I thought the deadline for proposals was this Friday.
Woman: Option A. It was, but they extended it to Monday.
Woman: Option B. The proposal is on your desk, under the blue folder.
Woman: Option C. Yes, the line was very long.' WHERE id = 'L2-24';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-24' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Would you like me to book a taxi to the airport for you?
Man: Option A. The airport is about an hour away from the city center by bus.
Man: Option B. Yes, I took a taxi yesterday.
Man: Option C. That would be great, thanks. My flight leaves at six.' WHERE id = 'L2-25';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-25' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The printer on the third floor isn''t working again.
Man: Option A. I''ll call the repair service right away.
Man: Option B. Yes, the third floor is very quiet.
Man: Option C. I printed the sales report on both sides yesterday.' WHERE id = 'L2-27';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-27' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: How long will the renovation of the lobby take?
Woman: Option A. The lobby is on the ground floor.
Woman: Option B. It was renovated last year, along with the main entrance.
Woman: Option C. About six weeks, if everything goes as planned.' WHERE id = 'L2-28';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-28' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Where can I find the forms for requesting time off?
Woman: Option A. They''re on the company intranet, under Human Resources.
Woman: Option B. About two weeks in August, right after the summer sale ends.
Woman: Option C. Yes, I took time off last month.' WHERE id = 'L2-30';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-30' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Excuse me, does this bus go to the botanical garden?
Man: Option A. The garden closes at six.
Man: Option B. About twenty minutes by car if there isn''t much traffic.
Man: Option C. Yes, it stops right outside the main gate.' WHERE id = 'L2-31';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-31' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Where can I buy tickets for the evening concert?
Man: Option A. At the box office or on the theater''s website.
Man: Option B. It starts at seven thirty and lasts about two hours.
Man: Option C. Yes, the concert was wonderful.' WHERE id = 'L2-33';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-33' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Why is the swimming pool closed this week?
Man: Option A. Yes, I swim every day before I go to work.
Man: Option B. They''re repairing the heating system.
Man: Option C. At seven in the morning.' WHERE id = 'L2-35';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-35' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The jacket I bought yesterday is too small for me.
Man: Option A. Yes, it''s a nice jacket.
Man: Option B. The store closes at nine on weekdays and at ten on Saturdays.
Man: Option C. You can exchange it for a larger size with your receipt.' WHERE id = 'L2-37';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-37' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Has the link for tomorrow''s online training been sent yet?
Man: Option A. It should be in your inbox by this afternoon.
Man: Option B. The training room seats forty people and has two large screens.
Man: Option C. Yes, I trained the new staff yesterday.' WHERE id = 'L2-39';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-39' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Why don''t we move the client call to Thursday morning?
Woman: Option A. The client called twice yesterday.
Woman: Option B. The morning train on Thursday was crowded, as usual.
Woman: Option C. That works for me. I''ll update the calendar.' WHERE id = 'L2-40';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-40' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The new app keeps crashing whenever I try to upload a photo.
Man: Option A. Yes, the app is very popular.
Man: Option B. Have you tried restarting your phone?
Man: Option C. The photo was taken on a beach last summer.' WHERE id = 'L2-41';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-41' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Who should I contact about changing my flight reservation?
Woman: Option A. The airline''s customer service team can help you.
Woman: Option B. Your flight leaves at six.
Woman: Option C. I reserved a table for two at the restaurant near the airport.' WHERE id = 'L2-42';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-42' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: I thought the workshop was supposed to start at nine.
Man: Option A. So did I, but the speaker''s train was delayed.
Man: Option B. The workshop is on the third floor, next to the elevators.
Man: Option C. Yes, I worked until nine.' WHERE id = 'L2-45';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-45' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Would you prefer to meet in person or by video call?
Woman: Option A. Yes, I''d love to meet you and your family someday.
Woman: Option B. The meeting room is booked.
Woman: Option C. A video call is fine, since I''ll be traveling.' WHERE id = 'L2-46';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-46' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: The delivery was supposed to arrive yesterday, wasn''t it?
Woman: Option A. Yes, but the driver couldn''t find our building.
Woman: Option B. I delivered the presentation to the board yesterday.
Woman: Option C. The building is on Main Street.' WHERE id = 'L2-48';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-48' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Could you send me the recording of this morning''s meeting?
Woman: Option A. I recorded a song with my friends last week.
Woman: Option B. Sure, I''ll share the link after lunch.
Woman: Option C. The meeting starts at ten.' WHERE id = 'L2-50';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-50' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: I''m thinking of canceling my gym membership.
Woman: Option A. The gym opens at five thirty in the morning on weekdays.
Woman: Option B. I joined last January.
Woman: Option C. Is it because the classes are always full?' WHERE id = 'L2-52';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-52' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Haven''t the new chairs for the conference room arrived yet?
Woman: Option A. Not yet. The supplier said Friday at the latest.
Woman: Option B. Yes, the chairs are very comfortable.
Woman: Option C. The conference starts at two and should end around five.' WHERE id = 'L2-54';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-54' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Why was the outdoor concert moved indoors?
Man: Option A. The outdoor seats were painted green last month.
Man: Option B. At the community hall.
Man: Option C. Heavy rain was forecast for the evening.' WHERE id = 'L2-55';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-55' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The hotel room doesn''t have enough outlets for all my devices.
Man: Option A. I can bring you a power strip right away.
Man: Option B. The room has a nice view of the harbor and the bridge.
Man: Option C. Check-out is at eleven.' WHERE id = 'L2-57';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-57' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Should I print the boarding pass or is the mobile version enough?
Man: Option A. The flight boards at gate twelve.
Man: Option B. The mobile version is fine at this airport.
Man: Option C. Yes, the printer is next to the boarding gate.' WHERE id = 'L2-59';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-59' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Who is leading the webinar on data privacy next week?
Woman: Option A. Dr. Nguyen from the legal department.
Woman: Option B. It lasts about ninety minutes.
Woman: Option C. Online, through a link on our company website.' WHERE id = 'L2-60';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-60' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: I can''t seem to connect to the office Wi-Fi today.
Man: Option A. The office is on the fifth floor, across from the elevators.
Man: Option B. Yes, I connected yesterday.
Man: Option C. The network team is restarting the router now.' WHERE id = 'L2-61';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-61' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: How many people have signed up for the beach cleanup so far?
Woman: Option A. Near the main pier.
Woman: Option B. Around eighty, and more are expected.
Woman: Option C. At nine on Saturday morning, if the weather is good.' WHERE id = 'L2-62';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-62' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Where did you put the keys to the storage room?
Woman: Option A. The storage room is larger than it looks.
Woman: Option B. I put them there yesterday.
Woman: Option C. They''re hanging by the front desk.' WHERE id = 'L2-64';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-64' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: What time should we leave to catch the nine o''clock ferry?
Woman: Option A. No later than eight fifteen, to be safe.
Woman: Option B. The ferry ride takes about an hour each way.
Woman: Option C. From the harbor terminal.' WHERE id = 'L2-66';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-66' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Why don''t you take the afternoon off? You look exhausted.
Woman: Option A. Yes, I took it yesterday.
Woman: Option B. Thanks, I think I will. I didn''t sleep well.
Woman: Option C. The afternoon meeting starts at two in the main conference room.' WHERE id = 'L2-68';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-68' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: The printer is out of paper again.
Woman: Option A. Yes, it''s a new printer that we bought in March.
Woman: Option B. Four copies, please.
Woman: Option C. I''ll get a new pack from the supply closet.' WHERE id = 'L2-70';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-70' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Who approved the budget for the office renovation?
Woman: Option A. The finance director signed off on it last week.
Woman: Option B. The renovation starts in July.
Woman: Option C. About fifty thousand dollars, not including the furniture.' WHERE id = 'L2-72';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-72' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Where should I submit the expense report?
Woman: Option A. In the report last month.
Woman: Option B. Upload it to the finance portal by Friday.
Woman: Option C. The expenses were quite high because of the hotel.' WHERE id = 'L2-74';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-74' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: How often should I water these plants while you''re away?
Woman: Option A. The plants are by the window.
Woman: Option B. For about two weeks, starting on Sunday.
Woman: Option C. Twice a week should be enough.' WHERE id = 'L2-76';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-76' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: What time does the last bus to the suburbs leave?
Woman: Option A. At eleven thirty from the main terminal.
Woman: Option B. About forty minutes, depending on the traffic.
Woman: Option C. From platform two.' WHERE id = 'L2-78';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-78' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Do you mind if I charge my phone here for a few minutes?
Man: Option A. Go ahead. There''s an outlet by the counter.
Man: Option B. Yes, the phone is new.
Man: Option C. I charged it to my credit card yesterday morning.' WHERE id = 'L2-81';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-81' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: When is the deadline for submitting proposals for the conference?
Woman: Option A. The conference is in Chicago, at a hotel near the airport.
Woman: Option B. About two hundred proposals.
Woman: Option C. All proposals must be in by March fifteenth.' WHERE id = 'L2-82';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-82' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The soup could use a little more salt, don''t you think?
Man: Option A. The soup is served with bread.
Man: Option B. You''re right. I''ll add some.
Man: Option C. Yes, the soup is hot.' WHERE id = 'L2-83';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-83' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: I''m afraid the meeting room is double-booked this afternoon.
Man: Option A. The meeting starts at three.
Man: Option B. Yes, I booked a flight and a hotel room for the afternoon.
Man: Option C. Let''s use the small room on the second floor instead.' WHERE id = 'L2-85';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-85' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Should we order lunch for the whole team or eat out?
Man: Option A. Let''s order in. The client arrives at one.
Man: Option B. Yes, lunch was delicious.
Man: Option C. The team has twelve people, including the new interns.' WHERE id = 'L2-87';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-87' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The new software is much easier to use than the old one, isn''t it?
Man: Option A. I used it yesterday.
Man: Option B. It really is. Training took only an hour.
Man: Option C. Yes, the software is expensive, but the company paid for it.' WHERE id = 'L2-89';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-89' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Who approved the revised budget for the marketing campaign?
Woman: Option A. The campaign starts next Monday in three major cities.
Woman: Option B. It came back signed from Ms. Ortiz''s office.
Woman: Option C. The budget was revised twice.' WHERE id = 'L2-91';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-91' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The soup could use a little more flavor, don''t you think?
Man: Option A. I''ll bring some pepper right away.
Man: Option B. The soup of the day is tomato with fresh basil.
Man: Option C. We open at eleven on Sundays.' WHERE id = 'L2-92';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-92' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Which platform does the express train to Busan leave from?
Woman: Option A. It leaves every hour.
Woman: Option B. Platform six, but boarding hasn''t started yet.
Woman: Option C. The express train is very comfortable, even in second class.' WHERE id = 'L2-95';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-95' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Do you have this jacket in a medium?
Man: Option A. The medium is our best seller.
Man: Option B. Let me check the stockroom; the rack only has larges.
Man: Option C. Jackets are on sale this week, and so are all of our winter coats.' WHERE id = 'L2-96';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-96' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: It looks like those clouds are moving in fast.
Man: Option A. I moved here last year.
Man: Option B. We''d better bring the patio furniture inside.
Man: Option C. The clouds were beautiful yesterday, just before sunset.' WHERE id = 'L2-98';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-98' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Would you mind if we pushed the client call to Thursday?
Woman: Option A. Thursday''s calendar is already packed, I''m afraid.
Woman: Option B. The client called twice yesterday about the new contract.
Woman: Option C. I don''t mind working late.' WHERE id = 'L2-99';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-99' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Could you water my plants while I''m away next week?
Man: Option A. The plants need sunlight.
Man: Option B. Sure, just leave the key with the doorman.
Man: Option C. I was away last week too, visiting my grandparents.' WHERE id = 'L2-100';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-100' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: How was the concert last night?
Woman: Option A. The tickets were quite expensive.
Woman: Option B. The second half was worth every minute.
Woman: Option C. Concerts are held every month in the city park.' WHERE id = 'L2-101';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-101' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Did you send the invoice to the accounting department?
Man: Option A. The department is on the third floor.
Man: Option B. I sent it this morning, along with the receipts.
Man: Option C. Invoices are usually paid in thirty days, or sixty at the latest.' WHERE id = 'L2-104';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-104' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: My phone battery drains by noon every day.
Woman: Option A. The phone was released last year.
Woman: Option B. Have you checked which apps run in the background?
Woman: Option C. Noon is when the cafeteria opens for lunch on weekdays.' WHERE id = 'L2-105';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-105' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: I''ve had a sore throat since yesterday.
Woman: Option A. The clinic is next to the pharmacy.
Woman: Option B. Warm tea with honey usually helps me.
Woman: Option C. Yesterday was a holiday, so the bank was closed.' WHERE id = 'L2-107';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-107' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Is there a direct bus from here to the museum?
Man: Option A. The museum opens at ten every day except Monday.
Man: Option B. You''ll need to transfer at Central Station.
Man: Option C. Buses are faster than trains here.' WHERE id = 'L2-108';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-108' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Can we get a table for four near the window?
Woman: Option A. The window was cleaned this morning.
Woman: Option B. Window tables are taken, but the terrace has space.
Woman: Option C. Four people ordered the set menu, and one had the soup.' WHERE id = 'L2-109';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-109' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The hallway light has been flickering all evening.
Man: Option A. The hallway was painted light green last spring.
Man: Option B. I''ll call the electrician in the morning.
Man: Option C. Evenings are getting longer.' WHERE id = 'L2-112';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-112' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Would you rather see the comedy or the documentary?
Woman: Option A. The documentary won an award in Canada last year.
Woman: Option B. Comedy, if there are still seats.
Woman: Option C. Movies start at seven.' WHERE id = 'L2-113';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-113' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Could I have a late checkout tomorrow?
Woman: Option A. Checkout is on the ground floor, right across from the restaurant.
Woman: Option B. Let me see if your room is booked for tomorrow night.
Woman: Option C. Tomorrow''s forecast is sunny.' WHERE id = 'L2-115';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-115' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: How often should I come in for a checkup?
Man: Option A. The checkup takes about an hour, including the blood test.
Man: Option B. At your age, once a year should be enough.
Man: Option C. I come here by bus.' WHERE id = 'L2-118';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-118' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Does this train stop at the airport?
Woman: Option A. The airport is very busy today because of the holiday.
Woman: Option B. No, you''ll want the next one on platform two.
Woman: Option C. Trains run until midnight.' WHERE id = 'L2-119';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-119' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Could we have the bill, please? We''re in a bit of a hurry.
Man: Option A. The bill includes a ten percent service charge and tax.
Man: Option B. Of course, I''ll bring the card reader over.
Man: Option C. Hurry, the kitchen is closing.' WHERE id = 'L2-120';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-120' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Would you like to join the neighborhood book club?
Woman: Option A. The neighborhood is quiet.
Woman: Option B. I''d love to; when does it meet?
Woman: Option C. Books are on the second floor, next to the magazines.' WHERE id = 'L2-125';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-125' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: The forecast says snow starting tonight.
Woman: Option A. Snow is my favorite season.
Woman: Option B. Then we should leave an hour earlier tomorrow.
Woman: Option C. Tonight''s movie starts at eight, so we have time for dinner.' WHERE id = 'L2-127';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-127' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Can you show me how to share this file with the team?
Man: Option A. The team meets on Fridays.
Man: Option B. Click the arrow icon and add their email addresses.
Man: Option C. Files are stored on the server and backed up every Friday.' WHERE id = 'L2-128';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'L2-128' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: When will the new printer be installed?
Man: Option A. The technician is coming this afternoon.
Man: Option B. On the third floor, next to the copy room.
Man: Option C. It prints in color.' WHERE id = 'N2-001';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-001' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Who''s going to lead the training session tomorrow?
Woman: Option A. It''s been postponed until next week.
Woman: Option B. Yes, I''m going.
Woman: Option C. In the main conference room on the second floor.' WHERE id = 'N2-002';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-002' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Where should I put these boxes?
Man: Option A. They were delivered yesterday, along with the new chairs.
Man: Option B. Ask Mr. Grant, he''s in charge of storage.
Man: Option C. About twenty of them.' WHERE id = 'N2-003';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-003' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: How much will the repairs cost?
Woman: Option A. About two days.
Woman: Option B. At the auto shop on the corner of Pine Street.
Woman: Option C. We''re still waiting for an estimate.' WHERE id = 'N2-004';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-004' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Did you send the contract to the client?
Man: Option A. Yes, he''s a new client from our Singapore office.
Man: Option B. I''m waiting for the manager''s signature.
Man: Option C. It''s a two-year contract.' WHERE id = 'N2-005';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-005' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: What time does the shuttle leave for the airport?
Woman: Option A. Yes, I''ll take a taxi.
Woman: Option B. There''s a schedule posted at the front desk.
Woman: Option C. It takes about thirty minutes, or forty in heavy traffic.' WHERE id = 'N2-006';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-006' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Which supplier offered the lowest price?
Woman: Option A. We need about 500 units by the end of the month.
Woman: Option B. I haven''t compared the quotes yet.
Woman: Option C. The price includes shipping.' WHERE id = 'N2-010';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-010' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Why isn''t the projector working?
Man: Option A. Let me check if it''s plugged in.
Man: Option B. I''m working late tonight to finish the budget.
Man: Option C. It was a great presentation.' WHERE id = 'N2-011';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-011' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Do you have this jacket in a larger size?
Woman: Option A. Yes, it''s very large.
Woman: Option B. It''s on sale this week at all of our stores.
Woman: Option C. Let me check the stockroom.' WHERE id = 'N2-014';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-014' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: I can''t find the file for the Anderson account.
Woman: Option A. It might be in the shared folder.
Woman: Option B. I filed it under tax.
Woman: Option C. The account number is 4032, not 4023.' WHERE id = 'N2-016';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-016' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: The client meeting has been moved to Thursday.
Man: Option A. Then I''ll need to reschedule my flight.
Man: Option B. It''s a large meeting room.
Man: Option C. I met the client at the airport yesterday.' WHERE id = 'N2-017';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-017' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: It looks like it''s going to rain this afternoon.
Man: Option A. I like the afternoon class better than the morning one.
Man: Option B. Then we should move the picnic indoors.
Man: Option C. It rained a lot last spring.' WHERE id = 'N2-019';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-019' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: I heard the company is opening a branch in Toronto.
Man: Option A. I opened the window because it was warm in here.
Man: Option B. Toronto is in Canada.
Man: Option C. Yes, it was announced in the newsletter.' WHERE id = 'N2-021';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-021' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Didn''t you order more paper for the copier?
Man: Option A. Two hundred pages.
Man: Option B. It should arrive tomorrow.
Man: Option C. Yes, it copies quickly and quietly.' WHERE id = 'N2-023';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-023' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Hasn''t Ms. Lopez worked here longer than anyone else?
Man: Option A. She works in accounting, on the same floor as Mr. Kim.
Man: Option B. Actually, Mr. Kim has been here even longer.
Man: Option C. For eight hours a day.' WHERE id = 'N2-025';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-025' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Wasn''t your flight supposed to land at noon?
Woman: Option A. It was delayed because of the fog.
Woman: Option B. I''ll have lunch at noon.
Woman: Option C. The flight attendant was helpful and very friendly.' WHERE id = 'N2-026';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-026' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: This store accepts credit cards, doesn''t it?
Man: Option A. Only for purchases over twenty dollars.
Man: Option B. I need a new card because mine expired last week.
Man: Option C. It closes at nine.' WHERE id = 'N2-029';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-029' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Should we meet in your office or in the conference room?
Woman: Option A. I''m in the office most days, except on Fridays.
Woman: Option B. The conference room has a projector.
Woman: Option C. Yes, let''s meet.' WHERE id = 'N2-030';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-030' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Do you want me to print the handouts or send them by e-mail?
Woman: Option A. I''ll hand them out.
Woman: Option B. Either is fine with me.
Woman: Option C. Yes, the printer is by the window.' WHERE id = 'N2-032';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-032' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Why don''t we order lunch for the team today?
Woman: Option A. Because I already ate at the café across the street.
Woman: Option B. At twelve thirty.
Woman: Option C. Good idea, everyone''s been working hard.' WHERE id = 'N2-034';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-034' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: How about postponing the meeting until Ms. Ross returns?
Man: Option A. That makes sense, she has the figures.
Man: Option B. She returned the documents to the records office.
Man: Option C. About an hour.' WHERE id = 'N2-035';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-035' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Would you mind reviewing my presentation before Friday?
Woman: Option A. Yes, it''s a good presentation with a lot of photos.
Woman: Option B. I''d be happy to, just send it over.
Woman: Option C. I reviewed it last year.' WHERE id = 'N2-036';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-036' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Can you send me the updated price list?
Woman: Option A. It''s a long list.
Woman: Option B. The prices went up by five percent last year.
Woman: Option C. I''ll e-mail it to you this afternoon.' WHERE id = 'N2-038';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-038' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Would it be possible to get an extension on the deadline?
Man: Option A. It''s a very long extension cord.
Man: Option B. The project line is on extension 4052, not 4025.
Man: Option C. You''ll need to ask the project manager.' WHERE id = 'N2-039';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-039' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Where''s the nearest office supply store?
Woman: Option A. There''s one across from the bank.
Woman: Option B. It closes at six, but at five on Sundays.
Woman: Option C. I need some pens.' WHERE id = 'N2-040';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-040' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: When does the new manager start?
Woman: Option A. She''s from the Boston office, like Mr. Grant.
Woman: Option B. In the main building.
Woman: Option C. At the beginning of next month.' WHERE id = 'N2-042';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-042' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: How long does it take to get to the convention center?
Woman: Option A. About fifteen minutes by taxi.
Woman: Option B. Since the new highway opened last year.
Woman: Option C. It''s very long.' WHERE id = 'N2-044';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-044' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Which of these laptops would you recommend?
Man: Option A. Yes, I''d recommend it.
Man: Option B. The silver one has a longer battery life.
Man: Option C. I bought it last week at the store next to the bank.' WHERE id = 'N2-047';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-047' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: How do I get to the hotel from the train station?
Woman: Option A. It''s a four-star hotel with an outdoor pool.
Woman: Option B. About ten minutes ago.
Woman: Option C. You can take the number 5 bus.' WHERE id = 'N2-050';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-050' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Is the new hire starting on Monday or Tuesday?
Woman: Option A. She''s very qualified, with ten years of experience.
Woman: Option B. Her start date hasn''t been confirmed.
Woman: Option C. Yes, she started.' WHERE id = 'N2-052';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-052' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Where can I get my parking ticket validated?
Woman: Option A. I parked on the second level, near the elevator.
Woman: Option B. Just show it to the receptionist.
Woman: Option C. The ticket was ten dollars.' WHERE id = 'N2-054';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-054' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: I don''t think we have enough chairs for everyone.
Man: Option A. The chairs are new.
Man: Option B. We could borrow some from the training room.
Man: Option C. The chairperson is giving a speech to everyone.' WHERE id = 'N2-055';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-055' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: You''ll be able to attend the board meeting, won''t you?
Man: Option A. The board approved it at the last meeting of the year.
Man: Option B. It''s in the boardroom.
Man: Option C. I''ll be back from Tokyo just in time.' WHERE id = 'N2-057';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-057' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Please remember to lock the door when you leave.
Man: Option A. The lock is new.
Man: Option B. I''ll be the last one here tonight anyway.
Man: Option C. I left at six because I had a dental appointment.' WHERE id = 'N2-059';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-059' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: Aren''t you supposed to be on vacation this week?
Man: Option A. My trip got pushed back to next month.
Man: Option B. I like vacations.
Man: Option C. Yes, it''s a busy week for the whole sales team.' WHERE id = 'N2-061';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-061' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: The library will be closed for renovations next week.
Woman: Option A. I''d better return these books today, then.
Woman: Option B. It''s a large library with a quiet reading room upstairs.
Woman: Option C. I renovated my kitchen.' WHERE id = 'N2-062';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-062' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Woman: How did the client respond to our proposal?
Man: Option A. Yes, he''s our oldest client in the region.
Man: Option B. We proposed it last week.
Man: Option C. She wants to discuss the pricing further.' WHERE id = 'N2-013';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-013' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
UPDATE question_groups SET stimulus = 'Man: Has anyone figured out why the website is so slow?
Woman: Option A. It''s a new website.
Woman: Option B. Yes, I figured the cost was about two thousand dollars.
Woman: Option C. The IT team is looking into it now.' WHERE id = 'N2-060';
UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, file_name = replace(file_name, '.mp3', '') || '-v2.mp3' WHERE group_id = 'N2-060' AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';
COMMIT;
