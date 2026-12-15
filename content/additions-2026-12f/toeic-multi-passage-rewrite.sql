-- Rewrite 20 short double/triple passage sets in Part 7 (R7-28 to R7-47, 100 questions).
-- Ids are kept, but passages, questions and answers are new.
-- Run after batches 1-5, together with the matching bank.json. Safe to run more than once.
BEGIN;
UPDATE question_groups SET stimulus = '[Advertisement]
Harbor Hotel — Stay Longer, Save More

This autumn, spend a little more time by the sea. Guests who book three or more consecutive nights between September 15 and November 30 will receive twenty percent off the standard room rate. The offer does not apply to the nights of October 9 through October 11, when the city hosts its annual Lantern Festival.

Every stay includes a buffet breakfast and the use of our bicycles. Sea-view rooms have private balconies, and the heated rooftop pool is open daily until 10 P.M. Guests who reserve directly through our Web site, rather than through a travel agency, may also check out as late as 2 P.M. at no charge.

Reception is staffed until 11 P.M. Guests arriving after that time should call ahead to receive a door code. Parking is available beneath the building for $15 per night; because there are only twenty spaces, we suggest reserving one when you book.

[E-mail]
To: reservations@harborhotel.example
From: Daniel Kim
Date: October 2
Subject: Upcoming visit

Dear Reservations Team,

My wife and I stayed with you two years ago and still talk about the view from our balcony. We would like to return this month for four nights, arriving on October 12 and leaving on October 16. I tried to reserve a sea-view double room on your Web site this morning, but the page froze before I could enter my payment details. Could you tell me whether the booking went through? If it did not, I would be grateful if you could complete it for me and still honor the benefits offered to online customers, since the problem was not on my side.

We will be driving down after work, and I do not expect to reach the hotel until around 11:30 P.M. Please let me know what we should do when we get there. We will also need a place to leave the car for the whole stay.

Finally, we are celebrating our tenth anniversary on October 14. If there is a restaurant nearby that you would recommend for the occasion, I would love to hear about it.

Best regards,
Daniel Kim' WHERE id = 'R7-28';
UPDATE questions SET topic = 'Part 7・主旨', stem = 'What is one purpose of the e-mail?', translation = '問：這封電子郵件的目的之一是什麼？答：確認訂房狀態。', why = 'Mr. Kim 訂到一半網頁當掉，所以問 whether the booking went through（訂房有沒有成功）。他對上次住宿很滿意，也還沒有確認的訂房可以更改。', key_point = 'whether the booking went through = the status of a reservation', answer = 0, level = 4 WHERE id = 'R795';
UPDATE question_options SET text = 'To check the status of a reservation', gloss = '確認訂房狀態' WHERE question_id = 'R795' AND idx = 0;
UPDATE question_options SET text = 'To request a refund for a canceled trip', gloss = '要求退還取消行程的費用' WHERE question_id = 'R795' AND idx = 1;
UPDATE question_options SET text = 'To complain about a previous stay', gloss = '抱怨上次住宿' WHERE question_id = 'R795' AND idx = 2;
UPDATE question_options SET text = 'To change the dates of a confirmed booking', gloss = '更改已確認訂房的日期' WHERE question_id = 'R795' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What is suggested about Mr. Kim''s stay?', translation = '問：關於金先生的住宿，可以推知什麼？答：符合優惠價格。', why = '廣告說 9/15–11/30 連住三晚以上打八折，只排除 10/9–10/11。信中是 10/12–10/16 四晚，所以符合。他兩年前住過，也是自己上網訂。', key_point = 'twenty percent off = a reduced rate', answer = 3, level = 5 WHERE id = 'R796';
UPDATE question_options SET text = 'It will be his first visit to the hotel.', gloss = '這是他第一次住這家飯店。' WHERE question_id = 'R796' AND idx = 0;
UPDATE question_options SET text = 'It was booked by a travel agency.', gloss = '是由旅行社預訂的。' WHERE question_id = 'R796' AND idx = 1;
UPDATE question_options SET text = 'It overlaps with a local festival.', gloss = '與當地節慶重疊。' WHERE question_id = 'R796' AND idx = 2;
UPDATE question_options SET text = 'It qualifies for a reduced rate.', gloss = '符合優惠價格。' WHERE question_id = 'R796' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'What will Mr. Kim most likely be asked to do?', translation = '問：金先生最可能被要求做什麼？答：抵達前先打電話。', why = '信中說大約 11:30 P.M. 才到，廣告說櫃檯到 11 P.M.，之後抵達的客人要 call ahead 取得門鎖密碼。', key_point = 'call ahead = telephone before arriving', answer = 0, level = 5 WHERE id = 'R797';
UPDATE question_options SET text = 'Telephone before he arrives', gloss = '抵達前先打電話' WHERE question_id = 'R797' AND idx = 0;
UPDATE question_options SET text = 'Pick up a key at a restaurant', gloss = '到餐廳拿鑰匙' WHERE question_id = 'R797' AND idx = 1;
UPDATE question_options SET text = 'Reach the hotel before 10 P.M.', gloss = '晚上十點前抵達飯店' WHERE question_id = 'R797' AND idx = 2;
UPDATE question_options SET text = 'Pay for an additional night', gloss = '多付一晚費用' WHERE question_id = 'R797' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇計算', stem = 'How much will Mr. Kim probably pay for parking?', translation = '問：金先生大概要付多少停車費？答：60 美元。', why = '廣告說停車每晚 15 美元；信中住四晚，而且整段住宿都要停車，15 × 4 = 60。', key_point = '雙篇計算：單價在一篇，天數在另一篇', answer = 2, level = 4 WHERE id = 'R798';
UPDATE question_options SET text = '$15', gloss = '15 美元' WHERE question_id = 'R798' AND idx = 0;
UPDATE question_options SET text = '$45', gloss = '45 美元' WHERE question_id = 'R798' AND idx = 1;
UPDATE question_options SET text = '$60', gloss = '60 美元' WHERE question_id = 'R798' AND idx = 2;
UPDATE question_options SET text = '$75', gloss = '75 美元' WHERE question_id = 'R798' AND idx = 3;
UPDATE questions SET topic = 'Part 7・字彙', stem = 'In the e-mail, the word "honor" in paragraph 1 is closest in meaning to', translation = '問：電子郵件第一段的 honor 意思最接近哪個字？答：給予、兌現。', why = 'honor the benefits 是「兌現、給予（承諾過的）優惠」，所以選 grant。respect 是 honor 的另一個常見意思，放在這裡不通。', key_point = 'honor the benefits = grant the benefits', answer = 3, level = 4 WHERE id = 'R799';
UPDATE question_options SET text = 'respect', gloss = '尊敬' WHERE question_id = 'R799' AND idx = 0;
UPDATE question_options SET text = 'celebrate', gloss = '慶祝' WHERE question_id = 'R799' AND idx = 1;
UPDATE question_options SET text = 'reward', gloss = '獎勵' WHERE question_id = 'R799' AND idx = 2;
UPDATE question_options SET text = 'grant', gloss = '給予、兌現' WHERE question_id = 'R799' AND idx = 3;
UPDATE question_groups SET stimulus = '[Job Advertisement]
Customer Service Representative — Brightway Travel

Brightway Travel is expanding its support team in Taipei and is looking for two full-time customer service representatives to begin on June 3. Representatives answer questions from travelers by telephone and online chat, change or cancel bookings, and work with airlines and hotels to solve problems.

Requirements:
• At least two years of experience in a customer service role
• Fluent English and Mandarin; a third language is an advantage
• Willingness to work one weekend shift per month

Experience in the travel industry is welcome but not necessary, as all new staff complete a three-week paid training course. After six months, employees may apply to work from home up to two days a week.

To apply, send a résumé and a cover letter to Helen Wu at careers@brightway.example by May 10. Shortlisted candidates will be invited to a video interview during the week of May 13, followed by a short writing test at our office.

[E-mail]
To: Helen Wu
From: Marco Silva
Date: May 8
Subject: Customer Service Representative

Dear Ms. Wu,

I am writing to apply for the position advertised on your Web site. My résumé is attached.

For the past three years I have worked at the front desk of the Riverside Hotel, where I assist around eighty guests a day. Last spring I was asked to rewrite the hotel''s replies to common guest complaints, and the new versions are now used at all five of our locations. I believe this experience would be useful when helping your customers by chat.

I grew up speaking Portuguese, studied in London, and have lived in Taipei for six years, so I am comfortable using Mandarin at work. I have not worked for a travel agency before, but I deal with airlines almost every week on behalf of guests whose flights have been delayed.

I should mention that my current contract requires thirty days'' notice. If I were offered the job by May 20, I could start no earlier than June 20. I hope that a short delay would not be a problem.

Thank you for your time. I look forward to hearing from you.

Sincerely,
Marco Silva' WHERE id = 'R7-29';
UPDATE questions SET topic = 'Part 7・細節', stem = 'What is indicated about new employees at Brightway Travel?', translation = '問：關於 Brightway Travel 的新員工，文中提到什麼？答：受訓期間有薪水。', why = '廣告說新人都要上 three-week paid training course。週末班是每月一次，在家工作要滿六個月才能申請，旅遊業經驗不是必要。', key_point = 'paid training course = paid while being trained', answer = 3, level = 3 WHERE id = 'R7100';
UPDATE question_options SET text = 'They may work from home immediately.', gloss = '可以立刻在家工作。' WHERE question_id = 'R7100' AND idx = 0;
UPDATE question_options SET text = 'They need a background in the travel business.', gloss = '需要旅遊業背景。' WHERE question_id = 'R7100' AND idx = 1;
UPDATE question_options SET text = 'They must work every weekend.', gloss = '每個週末都要上班。' WHERE question_id = 'R7100' AND idx = 2;
UPDATE question_options SET text = 'They are paid while being trained.', gloss = '受訓期間有薪水。' WHERE question_id = 'R7100' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'Which qualification listed as an advantage does Mr. Silva have?', translation = '問：Silva 先生具備哪一項「加分」條件？答：他會說另一種語言。', why = '廣告的 advantage 是 a third language。信中說他從小說葡萄牙語，加上英語和中文，就是第三種語言。', key_point = 'a third language = an additional language', answer = 2, level = 5 WHERE id = 'R7101';
UPDATE question_options SET text = 'He has lived in several countries.', gloss = '他住過好幾個國家。' WHERE question_id = 'R7101' AND idx = 0;
UPDATE question_options SET text = 'He has trained customer service staff.', gloss = '他訓練過客服人員。' WHERE question_id = 'R7101' AND idx = 1;
UPDATE question_options SET text = 'He speaks an additional language.', gloss = '他會說另一種語言。' WHERE question_id = 'R7101' AND idx = 2;
UPDATE question_options SET text = 'He has managed a travel agency.', gloss = '他管理過旅行社。' WHERE question_id = 'R7101' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What might be a problem with Mr. Silva''s application?', translation = '問：Silva 先生的應徵可能有什麼問題？答：他能到職的時間。', why = '廣告要 6 月 3 日到職，他最早 6 月 20 日才能開始。他有三年經驗，這封信本身就是求職信，而且在 5 月 10 日截止前寄出。', key_point = '雙篇對照：比對兩篇的日期', answer = 0, level = 5 WHERE id = 'R7102';
UPDATE question_options SET text = 'His availability', gloss = '他能到職的時間' WHERE question_id = 'R7102' AND idx = 0;
UPDATE question_options SET text = 'His late application', gloss = '他太晚應徵' WHERE question_id = 'R7102' AND idx = 1;
UPDATE question_options SET text = 'His lack of experience', gloss = '他缺乏經驗' WHERE question_id = 'R7102' AND idx = 2;
UPDATE question_options SET text = 'His missing cover letter', gloss = '他沒有附求職信' WHERE question_id = 'R7102' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'What is suggested about the Riverside Hotel?', translation = '問：關於 Riverside Hotel，可以推知什麼？答：有不只一個據點。', why = '信中說他寫的回覆 are now used at all five of our locations，表示飯店有五個據點。', key_point = 'all five of our locations = more than one location', answer = 0, level = 4 WHERE id = 'R7103';
UPDATE question_options SET text = 'It has more than one location.', gloss = '有不只一個據點。' WHERE question_id = 'R7103' AND idx = 0;
UPDATE question_options SET text = 'It is closing in the spring.', gloss = '春天要結束營業。' WHERE question_id = 'R7103' AND idx = 1;
UPDATE question_options SET text = 'It is owned by an airline.', gloss = '由航空公司擁有。' WHERE question_id = 'R7103' AND idx = 2;
UPDATE question_options SET text = 'It recently hired Ms. Wu.', gloss = '最近雇用了吳女士。' WHERE question_id = 'R7103' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What will shortlisted candidates do after the video interview?', translation = '問：入選的應徵者在視訊面試後要做什麼？答：參加寫作測驗。', why = '廣告最後一句：video interview... followed by a short writing test at our office。求職信是應徵時就要交的。', key_point = 'A, followed by B：先 A 後 B', answer = 3, level = 3 WHERE id = 'R7104';
UPDATE question_options SET text = 'Submit a cover letter', gloss = '繳交求職信' WHERE question_id = 'R7104' AND idx = 0;
UPDATE question_options SET text = 'Meet the airline partners', gloss = '與航空公司夥伴見面' WHERE question_id = 'R7104' AND idx = 1;
UPDATE question_options SET text = 'Attend a training course', gloss = '參加訓練課程' WHERE question_id = 'R7104' AND idx = 2;
UPDATE question_options SET text = 'Take a writing test', gloss = '參加寫作測驗' WHERE question_id = 'R7104' AND idx = 3;
UPDATE question_groups SET stimulus = '[Web Page]
Green Leaf Books — Shipping Information

Orders placed before 1 P.M. on a business day leave our warehouse the same afternoon. Orders placed later, or on weekends, are sent on the next business day.

Standard delivery (3–5 business days): $4, or free on orders over $50
Express delivery (next business day after dispatch): $12
Store pickup (Maple Avenue branch only): free; held for seven days

Gift wrapping is available for $3 per item. Please note that wrapped items cannot be sent by express delivery, as they are prepared by hand at a separate location.

If an item arrives damaged, send us a photograph within fourteen days and we will mail a replacement at no cost. Unwanted books may be returned within thirty days, but the customer is responsible for return postage.

[E-mail]
To: orders@greenleafbooks.example
From: Olivia Grant
Date: Wednesday, March 6
Subject: Order 58213

Hello,

Late last night I ordered three items from your Web site: the cookbook Simple Suppers ($28), a children''s atlas ($19), and a wall calendar ($9). I chose express delivery and gift wrapping for the atlas, and your system accepted both. However, I have just read your shipping page more carefully, and I see that this combination should not be possible.

The atlas is a present for my nephew, whose birthday party is this Saturday, so receiving it in time matters more to me than the wrapping. Please remove the wrapping and send everything by express. I can easily wrap it myself.

One more question. The last time I ordered from you, in January, a novel arrived with a torn cover. I decided to keep it because I was leaving on a trip and had no time to contact you. Is it too late to ask for another copy? I still have the photograph I took that day.

Thank you for your help. Apart from that one book, I have always been pleased with your service.

Olivia Grant' WHERE id = 'R7-30';
UPDATE questions SET topic = 'Part 7・主旨', stem = 'Why did Ms. Grant write the e-mail?', translation = '問：Grant 女士為什麼寫這封信？答：修改訂單。', why = '她請對方 remove the wrapping and send everything by express，是修改訂單內容，不是取消。', key_point = 'remove the wrapping = modify an order', answer = 2, level = 4 WHERE id = 'R7105';
UPDATE question_options SET text = 'To report a late delivery', gloss = '反映送貨延遲' WHERE question_id = 'R7105' AND idx = 0;
UPDATE question_options SET text = 'To ask about a job opening', gloss = '詢問職缺' WHERE question_id = 'R7105' AND idx = 1;
UPDATE question_options SET text = 'To modify an order', gloss = '修改訂單' WHERE question_id = 'R7105' AND idx = 2;
UPDATE question_options SET text = 'To cancel an order', gloss = '取消訂單' WHERE question_id = 'R7105' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'When will Ms. Grant''s order most likely leave the warehouse?', translation = '問：Grant 女士的訂單最可能何時出庫？答：星期三。', why = '信是星期三寫的，她是 late last night（星期二深夜）下單，已過下午 1 點，所以隔一個工作天，也就是星期三出庫。', key_point = '雙篇對照：下單時間＋出貨規則', answer = 0, level = 5 WHERE id = 'R7106';
UPDATE question_options SET text = 'On Wednesday', gloss = '星期三' WHERE question_id = 'R7106' AND idx = 0;
UPDATE question_options SET text = 'On Friday', gloss = '星期五' WHERE question_id = 'R7106' AND idx = 1;
UPDATE question_options SET text = 'On Saturday', gloss = '星期六' WHERE question_id = 'R7106' AND idx = 2;
UPDATE question_options SET text = 'On Tuesday', gloss = '星期二' WHERE question_id = 'R7106' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What will Ms. Grant probably be told about the novel?', translation = '問：關於那本小說，Grant 女士大概會得到什麼回覆？答：已經超過期限。', why = '網頁規定書本損壞要在 fourteen days 內寄照片。她是一月收到、三月才問，早就超過 14 天；照片她已經有了。', key_point = 'within fourteen days = a time limit', answer = 3, level = 5 WHERE id = 'R7107';
UPDATE question_options SET text = 'She must visit the Maple Avenue branch.', gloss = '她必須到 Maple Avenue 分店。' WHERE question_id = 'R7107' AND idx = 0;
UPDATE question_options SET text = 'She needs to take a photograph.', gloss = '她需要拍照。' WHERE question_id = 'R7107' AND idx = 1;
UPDATE question_options SET text = 'A replacement is on its way.', gloss = '替換的書正在寄送。' WHERE question_id = 'R7107' AND idx = 2;
UPDATE question_options SET text = 'The time limit has passed.', gloss = '已經超過期限。' WHERE question_id = 'R7107' AND idx = 3;
UPDATE questions SET topic = 'Part 7・NOT 題', stem = 'What is NOT mentioned as a service offered by Green Leaf Books?', translation = '問：哪一項不是文中提到的 Green Leaf Books 服務？答：當日送到家。', why = '最快的 express 是出貨後的下一個工作天送達。same afternoon 指的是「出庫」，不是送到家。', key_point = 'NOT 題：same afternoon 說的是出庫，不是送達', answer = 2, level = 4 WHERE id = 'R7108';
UPDATE question_options SET text = 'Wrapping of presents', gloss = '禮物包裝' WHERE question_id = 'R7108' AND idx = 0;
UPDATE question_options SET text = 'Replacement of damaged items', gloss = '更換損壞商品' WHERE question_id = 'R7108' AND idx = 1;
UPDATE question_options SET text = 'Same-day home delivery', gloss = '當日送到家' WHERE question_id = 'R7108' AND idx = 2;
UPDATE question_options SET text = 'Pickup at a store', gloss = '門市取貨' WHERE question_id = 'R7108' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What does Ms. Grant say about the atlas?', translation = '問：Grant 女士說地圖集怎麼樣？答：是送給親戚的禮物。', why = 'a present for my nephew 就是送給親戚的禮物。封面破掉的是一月買的小說。', key_point = 'a present for my nephew = a gift for a relative', answer = 3, level = 3 WHERE id = 'R7109';
UPDATE question_options SET text = 'It has a torn cover.', gloss = '封面破了。' WHERE question_id = 'R7109' AND idx = 0;
UPDATE question_options SET text = 'It was cheaper in January.', gloss = '一月時比較便宜。' WHERE question_id = 'R7109' AND idx = 1;
UPDATE question_options SET text = 'It should be returned.', gloss = '應該退還。' WHERE question_id = 'R7109' AND idx = 2;
UPDATE question_options SET text = 'It is a gift for a relative.', gloss = '是送給親戚的禮物。' WHERE question_id = 'R7109' AND idx = 3;
UPDATE question_groups SET stimulus = '[Brochure]
Lakeside Community College — Evening and Weekend Courses, Fall Term
September 9 to November 30

Spanish for Beginners — Mondays, 6:30–8:30 P.M. — $180
Digital Photography — Tuesdays, 7:00–9:00 P.M. — $210
Accounting Basics — Wednesdays, 6:30–8:30 P.M. — $195
Business Writing — Thursdays, 7:00–9:00 P.M. — $165
Business Writing (online) — Saturdays, 9:00–11:00 A.M. — $150

Register by August 25 to receive ten percent off one course. Residents of Lakeside pay no registration fee; all others are charged $20 per term, regardless of the number of courses taken.

Textbooks are not included in the prices above. Photography students must bring their own camera, although the college has a small number that may be borrowed for the length of the course. Classes with fewer than eight students may be canceled, in which case fees will be returned in full.

[E-mail]
To: evening@lakesidecollege.example
From: Priya Nair
Date: August 21
Subject: Fall courses

Hello,

I am interested in two of your courses, and I have a few questions before I register.

My manager has suggested that I improve my written reports, so I would like to take Business Writing. Unfortunately, I work late every Thursday, so I would have to join the other group. Will the instructor still read and comment on my assignments, or is that group based only on recorded lectures? My company will cover the cost as long as I receive personal feedback, so I need to be sure.

The second course is for pleasure. I have wanted to learn photography for years, but I sold my camera last winter. Could you tell me whether any of the college''s cameras are still available? If they have all been taken, I will wait until the spring term rather than buy a new one.

I moved to the neighboring town of Westbrook in June, so I understand that I will have to pay the additional fee. I plan to register by the end of this week and would appreciate a reply before then.

Many thanks,
Priya Nair' WHERE id = 'R7-31';
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'On which day would Ms. Nair attend her writing course?', translation = '問：Nair 女士會在星期幾上寫作課？答：星期六。', why = '她星期四要加班，只能 join the other group。課程表上另一班 Business Writing 是星期六的線上課。', key_point = 'the other group：回到課程表找同名的另一班', answer = 0, level = 5 WHERE id = 'R7110';
UPDATE question_options SET text = 'Saturday', gloss = '星期六' WHERE question_id = 'R7110' AND idx = 0;
UPDATE question_options SET text = 'Wednesday', gloss = '星期三' WHERE question_id = 'R7110' AND idx = 1;
UPDATE question_options SET text = 'Tuesday', gloss = '星期二' WHERE question_id = 'R7110' AND idx = 2;
UPDATE question_options SET text = 'Thursday', gloss = '星期四' WHERE question_id = 'R7110' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What is true about Ms. Nair?', translation = '問：關於 Nair 女士，何者正確？答：她會被收報名費。', why = '她住在鄰鎮 Westbrook，不是 Lakeside 居民，所以要付 20 美元報名費。信是 8 月 21 日寫的，還沒過 8 月 25 日的優惠期限。', key_point = 'the additional fee = a registration fee', answer = 2, level = 5 WHERE id = 'R7111';
UPDATE question_options SET text = 'She has missed the date for a discount.', gloss = '她錯過了優惠日期。' WHERE question_id = 'R7111' AND idx = 0;
UPDATE question_options SET text = 'She is a resident of Lakeside.', gloss = '她是 Lakeside 居民。' WHERE question_id = 'R7111' AND idx = 1;
UPDATE question_options SET text = 'She will be charged a registration fee.', gloss = '她會被收報名費。' WHERE question_id = 'R7111' AND idx = 2;
UPDATE question_options SET text = 'She has already bought a new camera.', gloss = '她已經買了新相機。' WHERE question_id = 'R7111' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What does Ms. Nair''s employer require?', translation = '問：Nair 女士的雇主要求什麼？答：講師給予評語。', why = 'My company will cover the cost as long as I receive personal feedback，公司付費的條件是有講師個別回饋。', key_point = 'personal feedback = comments from an instructor', answer = 3, level = 4 WHERE id = 'R7112';
UPDATE question_options SET text = 'A copy of the textbook', gloss = '一本課本' WHERE question_id = 'R7112' AND idx = 0;
UPDATE question_options SET text = 'Attendance in person', gloss = '親自到場上課' WHERE question_id = 'R7112' AND idx = 1;
UPDATE question_options SET text = 'A certificate of completion', gloss = '結業證書' WHERE question_id = 'R7112' AND idx = 2;
UPDATE question_options SET text = 'Comments from an instructor', gloss = '講師給予評語' WHERE question_id = 'R7112' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'What will Ms. Nair do if no camera can be borrowed?', translation = '問：如果借不到相機，Nair 女士會怎麼做？答：延後上課。', why = 'I will wait until the spring term rather than buy a new one，也就是延到春季班。', key_point = 'wait until the spring term = postpone taking the course', answer = 2, level = 4 WHERE id = 'R7113';
UPDATE question_options SET text = 'Take Spanish instead', gloss = '改上西班牙文' WHERE question_id = 'R7113' AND idx = 0;
UPDATE question_options SET text = 'Ask her company to pay for one', gloss = '請公司出錢買' WHERE question_id = 'R7113' AND idx = 1;
UPDATE question_options SET text = 'Postpone taking the course', gloss = '延後上課' WHERE question_id = 'R7113' AND idx = 2;
UPDATE question_options SET text = 'Buy a used camera', gloss = '買二手相機' WHERE question_id = 'R7113' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'According to the brochure, what may happen if a class is too small?', translation = '問：根據簡章，班級人數太少會怎樣？答：學生可以拿回費用。', why = '少於八人的課可能取消，fees will be returned in full（全額退費）。', key_point = 'fees will be returned in full = get their money back', answer = 1, level = 3 WHERE id = 'R7114';
UPDATE question_options SET text = 'The price of the course will increase.', gloss = '課程價格會提高。' WHERE question_id = 'R7114' AND idx = 0;
UPDATE question_options SET text = 'Students will get their money back.', gloss = '學生可以拿回費用。' WHERE question_id = 'R7114' AND idx = 1;
UPDATE question_options SET text = 'The class will be moved online.', gloss = '課程改為線上。' WHERE question_id = 'R7114' AND idx = 2;
UPDATE question_options SET text = 'The class will be combined with another.', gloss = '會與另一班合併。' WHERE question_id = 'R7114' AND idx = 3;
UPDATE question_groups SET stimulus = '[Notice]
Riverside Dental Clinic — Changes from April 1

To shorten waiting times, we are changing the way we schedule visits. From April 1, all routine checkups and cleanings must be booked in advance, either on our Web site or by calling 555-0173. Walk-in patients will be seen only for urgent problems such as severe pain or a broken tooth.

We will also open on Saturdays from 9 A.M. to 1 P.M. Saturday visits are limited to cleanings and to patients under sixteen. Our weekday hours, 8:30 A.M. to 6 P.M., will not change.

New patients are asked to arrive fifteen minutes early to complete a health form, or to download it from our Web site and bring it with them. If you need to change an appointment, please let us know at least twenty-four hours beforehand. Otherwise, a charge of $30 will be added to your next bill.

Dr. Alan Pierce will retire on March 29 after twenty-six years at the clinic. His patients will be cared for by Dr. Susan Cho, who joined us in January.

[E-mail]
To: info@riversidedental.example
From: Tom Becker
Date: Monday, April 8, 4:40 P.M.
Subject: Appointment tomorrow

Hello,

I have an appointment for a filling at 10 A.M. tomorrow, but my office has just called an urgent meeting for the whole morning. I am sorry for the short notice. Would it be possible to move the appointment to later in the week? Any time after 3 P.M. on Thursday or Friday would suit me. I would have preferred a Saturday, but I understand from your notice that this kind of treatment is not offered then.

This will be my first visit since Dr. Pierce left. He looked after my teeth for more than ten years, and I would like to be sure that his notes have been passed on to the new dentist, particularly the information about my allergy to one type of pain medicine.

I would also like to make an appointment for my daughter, Emma, who is nine. She has never been to your clinic. She has school on weekdays, so a weekend would be best. Could you tell me the earliest date available?

Thank you,
Tom Becker' WHERE id = 'R7-32';
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What will most likely happen as a result of Mr. Becker''s request?', translation = '問：Becker 先生的請求最可能造成什麼結果？答：他必須付一筆費用。', why = '公告規定改約要提前 24 小時，否則加收 30 美元。他在前一天下午 4:40 才改隔天早上 10 點的預約，不到 24 小時。', key_point = 'a charge of $30 = a fee', answer = 0, level = 5 WHERE id = 'R7115';
UPDATE question_options SET text = 'He will have to pay a fee.', gloss = '他必須付一筆費用。' WHERE question_id = 'R7115' AND idx = 0;
UPDATE question_options SET text = 'He will be seen on Saturday.', gloss = '他會在星期六看診。' WHERE question_id = 'R7115' AND idx = 1;
UPDATE question_options SET text = 'He will be sent to another clinic.', gloss = '他會被轉到別家診所。' WHERE question_id = 'R7115' AND idx = 2;
UPDATE question_options SET text = 'He will receive a discount.', gloss = '他會得到折扣。' WHERE question_id = 'R7115' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'Who will most likely treat Mr. Becker?', translation = '問：誰最可能為 Becker 先生看診？答：卓醫師。', why = '信中說他原本由 Dr. Pierce 看診，公告說 Dr. Pierce 退休後，病人由 Dr. Susan Cho 接手。', key_point = 'be cared for by = be treated by', answer = 3, level = 5 WHERE id = 'R7116';
UPDATE question_options SET text = 'A visiting specialist', gloss = '外來的專科醫師' WHERE question_id = 'R7116' AND idx = 0;
UPDATE question_options SET text = 'A children''s dentist', gloss = '兒童牙醫' WHERE question_id = 'R7116' AND idx = 1;
UPDATE question_options SET text = 'Dr. Pierce', gloss = 'Pierce 醫師' WHERE question_id = 'R7116' AND idx = 2;
UPDATE question_options SET text = 'Dr. Cho', gloss = '卓醫師' WHERE question_id = 'R7116' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'What is indicated about Emma''s appointment?', translation = '問：關於 Emma 的預約，可以知道什麼？答：可以安排在週末。', why = '公告說星期六開放給 16 歲以下的病人，Emma 九歲。她是新病人，仍要填健康表格。', key_point = 'patients under sixteen：對照 Emma, who is nine', answer = 0, level = 5 WHERE id = 'R7117';
UPDATE question_options SET text = 'It can be arranged for a weekend.', gloss = '可以安排在週末。' WHERE question_id = 'R7117' AND idx = 0;
UPDATE question_options SET text = 'It will be her second visit to the clinic.', gloss = '這是她第二次到這家診所。' WHERE question_id = 'R7117' AND idx = 1;
UPDATE question_options SET text = 'It does not require any forms.', gloss = '不需要填任何表格。' WHERE question_id = 'R7117' AND idx = 2;
UPDATE question_options SET text = 'It must take place after 3 P.M.', gloss = '必須在下午三點後。' WHERE question_id = 'R7117' AND idx = 3;
UPDATE questions SET topic = 'Part 7・字彙', stem = 'In the e-mail, the phrase "passed on" in paragraph 2 is closest in meaning to', translation = '問：電子郵件第二段的 passed on 意思最接近哪個字？答：交給。', why = 'notes have been passed on to the new dentist 是「病歷已轉交給新醫師」，等於 given to。', key_point = 'passed on to the new dentist = given to the new dentist', answer = 2, level = 4 WHERE id = 'R7118';
UPDATE question_options SET text = 'ignored', gloss = '忽略' WHERE question_id = 'R7118' AND idx = 0;
UPDATE question_options SET text = 'rejected', gloss = '拒絕' WHERE question_id = 'R7118' AND idx = 1;
UPDATE question_options SET text = 'given', gloss = '交給' WHERE question_id = 'R7118' AND idx = 2;
UPDATE question_options SET text = 'approved', gloss = '核准' WHERE question_id = 'R7118' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'According to the notice, who can be seen without an appointment?', translation = '問：根據公告，誰不用預約就能看診？答：劇烈疼痛的人。', why = 'Walk-in patients will be seen only for urgent problems such as severe pain。', key_point = 'severe pain = serious pain', answer = 1, level = 3 WHERE id = 'R7119';
UPDATE question_options SET text = 'A person who needs a checkup', gloss = '需要定期檢查的人' WHERE question_id = 'R7119' AND idx = 0;
UPDATE question_options SET text = 'A person in serious pain', gloss = '劇烈疼痛的人' WHERE question_id = 'R7119' AND idx = 1;
UPDATE question_options SET text = 'A person who needs a cleaning', gloss = '需要洗牙的人' WHERE question_id = 'R7119' AND idx = 2;
UPDATE question_options SET text = 'A person visiting for the first time', gloss = '第一次來的人' WHERE question_id = 'R7119' AND idx = 3;
UPDATE question_groups SET stimulus = '[Memo]
To: All staff
From: Grace Lin, Facilities Manager
Date: May 6
Subject: Move to the fifth floor

As you know, our lease on the second floor ends this month. The move to our new space on the fifth floor will take place on Friday, May 17, beginning at 1 P.M. The office will close at noon that day, and everyone should plan to work from home in the afternoon.

Before you leave on Thursday, May 16, please do the following:
• Pack your personal belongings in the boxes provided and write your name and new desk number on each one.
• Empty your drawers. The movers will not carry desks that contain anything.
• Unplug your computer, but leave it on your desk. The IT team will move all computers themselves.

Desk numbers will be posted in the break room on Wednesday. The sales and design teams will sit on the east side, next to the new meeting rooms. The large printer will be out of service from Friday noon until Monday afternoon, so please print anything you need for Monday morning in advance.

[Text-Message Chain]
Thursday, May 16

Kevin Yang (3:12 P.M.): Grace, I''m still with a client in Hsinchu, and I won''t be back at the office today. I haven''t packed anything yet.
Grace Lin (3:14 P.M.): That could be a problem. The movers start right after lunch tomorrow.
Kevin Yang (3:15 P.M.): I can come in early tomorrow. It shouldn''t take me more than an hour.
Grace Lin (3:17 P.M.): That works. There are still a few boxes by the elevator. Do you know where you''ll be sitting?
Kevin Yang (3:18 P.M.): No, I''ve been traveling since Tuesday, so I haven''t seen the list.
Grace Lin (3:20 P.M.): You''re at 5-27, next to Mei from design. Please write that on everything.
Kevin Yang (3:21 P.M.): Got it. One more thing. I''m presenting our prices to the Orion people at 9 on Monday, and they like paper copies.
Grace Lin (3:23 P.M.): Then you''d better take care of that tomorrow morning as well.
Kevin Yang (3:24 P.M.): Will do. I owe you a coffee.' WHERE id = 'R7-33';
UPDATE questions SET topic = 'Part 7・細節', stem = 'Why is the company moving its office?', translation = '問：公司為什麼要搬辦公室？答：租約即將到期。', why = 'our lease on the second floor ends this month，租約到期。', key_point = 'lease = a rental agreement', answer = 2, level = 3 WHERE id = 'R7120';
UPDATE question_options SET text = 'The building is being repaired.', gloss = '大樓正在整修。' WHERE question_id = 'R7120' AND idx = 0;
UPDATE question_options SET text = 'The staff has doubled in size.', gloss = '員工人數增加一倍。' WHERE question_id = 'R7120' AND idx = 1;
UPDATE question_options SET text = 'A rental agreement is ending.', gloss = '租約即將到期。' WHERE question_id = 'R7120' AND idx = 2;
UPDATE question_options SET text = 'A client requested more space.', gloss = '客戶要求更大空間。' WHERE question_id = 'R7120' AND idx = 3;
UPDATE questions SET topic = 'Part 7・NOT 題', stem = 'What are employees NOT asked to do before the move?', translation = '問：備忘錄沒有要求員工在搬家前做什麼？答：把電腦搬上樓。', why = '電腦只要拔線並留在桌上，IT team will move all computers themselves。', key_point = 'unplug = disconnect', answer = 3, level = 4 WHERE id = 'R7121';
UPDATE question_options SET text = 'Remove items from their drawers', gloss = '清空抽屜' WHERE question_id = 'R7121' AND idx = 0;
UPDATE question_options SET text = 'Label their boxes', gloss = '在箱子上標示' WHERE question_id = 'R7121' AND idx = 1;
UPDATE question_options SET text = 'Disconnect their computers', gloss = '拔掉電腦線' WHERE question_id = 'R7121' AND idx = 2;
UPDATE question_options SET text = 'Carry their computers upstairs', gloss = '把電腦搬上樓' WHERE question_id = 'R7121' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What is suggested about Mr. Yang?', translation = '問：關於楊先生，可以推知什麼？答：他會在搬家當天打包。', why = '備忘錄說要在星期四下班前打包，他在外地回不來，說 I can come in early tomorrow，也就是星期五搬家當天早上。', key_point = 'come in early tomorrow：對照 Friday, May 17', answer = 1, level = 5 WHERE id = 'R7122';
UPDATE question_options SET text = 'He will move his desk by himself.', gloss = '他會自己搬桌子。' WHERE question_id = 'R7122' AND idx = 0;
UPDATE question_options SET text = 'He will pack on the day of the move.', gloss = '他會在搬家當天打包。' WHERE question_id = 'R7122' AND idx = 1;
UPDATE question_options SET text = 'He works in the facilities department.', gloss = '他在設施部門工作。' WHERE question_id = 'R7122' AND idx = 2;
UPDATE question_options SET text = 'He has already seen his desk number.', gloss = '他已經看過座位號碼。' WHERE question_id = 'R7122' AND idx = 3;
UPDATE questions SET topic = 'Part 7・言外之意', stem = 'At 3:23 P.M., what does Ms. Lin mean when she writes, "Then you''d better take care of that tomorrow morning as well"?', translation = '問：林女士下午 3:23 寫這句話是什麼意思？答：楊先生應該提早列印文件。', why = '他星期一早上 9 點簡報要紙本，而備忘錄說大印表機從星期五中午停用到星期一下午，所以要在星期五早上先印好。', key_point = '意圖題：把對話和另一篇的資訊（印表機停用）接起來', answer = 0, level = 5 WHERE id = 'R7123';
UPDATE question_options SET text = 'Mr. Yang should print his documents early.', gloss = '楊先生應該提早列印文件。' WHERE question_id = 'R7123' AND idx = 0;
UPDATE question_options SET text = 'Mr. Yang should reschedule his meeting.', gloss = '楊先生應該改會議時間。' WHERE question_id = 'R7123' AND idx = 1;
UPDATE question_options SET text = 'Mr. Yang should visit the client again.', gloss = '楊先生應該再拜訪客戶。' WHERE question_id = 'R7123' AND idx = 2;
UPDATE question_options SET text = 'Mr. Yang should reserve a meeting room.', gloss = '楊先生應該預約會議室。' WHERE question_id = 'R7123' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'In which department does Mr. Yang most likely work?', translation = '問：楊先生最可能在哪個部門工作？答：業務。', why = '備忘錄說 sales and design teams 坐在東側；楊先生坐在設計部 Mei 旁邊，又負責拜訪客戶和報價，所以最可能是業務。', key_point = '雙篇推論：座位＋工作內容', answer = 0, level = 4 WHERE id = 'R7124';
UPDATE question_options SET text = 'Sales', gloss = '業務' WHERE question_id = 'R7124' AND idx = 0;
UPDATE question_options SET text = 'Facilities', gloss = '設施' WHERE question_id = 'R7124' AND idx = 1;
UPDATE question_options SET text = 'Information technology', gloss = '資訊科技' WHERE question_id = 'R7124' AND idx = 2;
UPDATE question_options SET text = 'Human resources', gloss = '人力資源' WHERE question_id = 'R7124' AND idx = 3;
UPDATE question_groups SET stimulus = '[Advertisement]
Riverfront Film Festival
July 12–14, Riverside Park

Bring a blanket and enjoy three evenings of films under the stars. All screenings begin at 8:30 P.M., and the gates open at 7:00.

Friday, July 12: The Last Lighthouse (drama, 118 minutes)
Saturday, July 13: Paper Moons (animation, 94 minutes) — followed by a conversation with director Ana Torres
Sunday, July 14: Northbound (documentary, 102 minutes)

Tickets are $12 per evening, or $30 for all three. Children under ten enter free with an adult. Tickets may be bought online or, if any remain, at the gate. In case of rain, the film will be shown at the same time in the Civic Hall on Bridge Street, where seating is limited to the first four hundred ticket holders to arrive.

Food trucks will be parked near the south gate. Glass bottles, tents, and pets are not permitted in the park during the festival.

[Text-Message Chain]
Friday, July 12

Sam Reed (2:05 P.M.): Are we still on for a film this weekend? I can''t do tonight because I have a late shift, but tomorrow or Sunday is fine.
Lily Chen (2:08 P.M.): Tomorrow, please! I wrote about Ana Torres in my final year at university, so I can''t miss that one.
Sam Reed (2:09 P.M.): Great. I''ll buy two tickets online now.
Lily Chen (2:11 P.M.): Could you get one more for my cousin? She''s visiting from Denver. And her son is coming too, but he''s only six.
Sam Reed (2:12 P.M.): So we won''t need one for him. Have you seen the forecast, though? They''re saying heavy rain from six o''clock tomorrow until midnight.
Lily Chen (2:14 P.M.): Then let''s not leave it until eight. I don''t want to end up standing outside.
Sam Reed (2:15 P.M.): Good point. How about getting there at seven?
Lily Chen (2:16 P.M.): Perfect. Can you drive? The bus doesn''t stop on Bridge Street after six.
Sam Reed (2:18 P.M.): Sure. I''ll pick you all up at 6:40.
Lily Chen (2:19 P.M.): Thanks. Dinner afterward is on me.' WHERE id = 'R7-34';
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'What film will the group most likely see?', translation = '問：這群人最可能看哪部電影？答：《Paper Moons》。', why = '他們決定明天（7 月 13 日星期六）去，Lily 又想見導演 Ana Torres，廣告上那晚播的是 Paper Moons。', key_point = 'tomorrow：對照簡訊日期，是 Saturday, July 13', answer = 3, level = 4 WHERE id = 'R7125';
UPDATE question_options SET text = 'Northbound', gloss = '《Northbound》' WHERE question_id = 'R7125' AND idx = 0;
UPDATE question_options SET text = 'A film about Denver', gloss = '一部關於丹佛的電影' WHERE question_id = 'R7125' AND idx = 1;
UPDATE question_options SET text = 'The Last Lighthouse', gloss = '《The Last Lighthouse》' WHERE question_id = 'R7125' AND idx = 2;
UPDATE question_options SET text = 'Paper Moons', gloss = '《Paper Moons》' WHERE question_id = 'R7125' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇計算', stem = 'How much will Mr. Reed pay for the tickets?', translation = '問：Reed 先生會付多少票錢？答：36 美元。', why = '原本買兩張，再加表姊一張，共三張；六歲的小孩未滿十歲免費。12 × 3 = 36。30 美元是一個人看三晚的套票。', key_point = 'enter free = do not need a ticket', answer = 2, level = 5 WHERE id = 'R7126';
UPDATE question_options SET text = '$24', gloss = '24 美元' WHERE question_id = 'R7126' AND idx = 0;
UPDATE question_options SET text = '$30', gloss = '30 美元' WHERE question_id = 'R7126' AND idx = 1;
UPDATE question_options SET text = '$36', gloss = '36 美元' WHERE question_id = 'R7126' AND idx = 2;
UPDATE question_options SET text = '$48', gloss = '48 美元' WHERE question_id = 'R7126' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'Why does Ms. Chen want to arrive early?', translation = '問：陳女士為什麼想早點到？答：座位數量有限。', why = '預報下雨，電影會改到 Civic Hall，只有前四百名持票者有座位，所以她怕 end up standing outside。導演座談是在電影之後。', key_point = '雙篇推論：下雨 → 改在室內 → 座位有限', answer = 1, level = 5 WHERE id = 'R7127';
UPDATE question_options SET text = 'The food trucks will close at eight.', gloss = '餐車八點收攤。' WHERE question_id = 'R7127' AND idx = 0;
UPDATE question_options SET text = 'The number of seats is limited.', gloss = '座位數量有限。' WHERE question_id = 'R7127' AND idx = 1;
UPDATE question_options SET text = 'The director will speak before the film.', gloss = '導演會在電影前演講。' WHERE question_id = 'R7127' AND idx = 2;
UPDATE question_options SET text = 'The tickets have not been paid for.', gloss = '票還沒付款。' WHERE question_id = 'R7127' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'Where will the group most likely watch the film?', translation = '問：這群人最可能在哪裡看電影？答：在市民會堂。', why = '廣告說下雨時改在 Civic Hall on Bridge Street 放映，Lily 也提到公車不停 Bridge Street，表示他們知道要去那裡。', key_point = 'in case of rain：回廣告找下雨時的地點', answer = 2, level = 4 WHERE id = 'R7128';
UPDATE question_options SET text = 'In Riverside Park', gloss = '在河濱公園' WHERE question_id = 'R7128' AND idx = 0;
UPDATE question_options SET text = 'At a university', gloss = '在大學' WHERE question_id = 'R7128' AND idx = 1;
UPDATE question_options SET text = 'In the Civic Hall', gloss = '在市民會堂' WHERE question_id = 'R7128' AND idx = 2;
UPDATE question_options SET text = 'At Mr. Reed''s home', gloss = '在 Reed 先生家' WHERE question_id = 'R7128' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'According to the advertisement, what is not allowed in the park during the festival?', translation = '問：根據廣告，影展期間公園裡不允許什麼？答：動物。', why = 'pets are not permitted。毯子是鼓勵攜帶的，小孩可免費入場，相機沒有提到。', key_point = 'pets = animals', answer = 1, level = 3 WHERE id = 'R7129';
UPDATE question_options SET text = 'Cameras', gloss = '相機' WHERE question_id = 'R7129' AND idx = 0;
UPDATE question_options SET text = 'Animals', gloss = '動物' WHERE question_id = 'R7129' AND idx = 1;
UPDATE question_options SET text = 'Blankets', gloss = '毯子' WHERE question_id = 'R7129' AND idx = 2;
UPDATE question_options SET text = 'Children', gloss = '兒童' WHERE question_id = 'R7129' AND idx = 3;
UPDATE question_groups SET stimulus = '[Quotation]
Pacific Office Supply
Quotation No. 4471, prepared for Solaris Design
Valid until August 31

Item / Quantity / Unit price / Total
Ergonomic desk chair, gray / 20 / $95 / $1,900
Adjustable standing desk / 8 / $310 / $2,480
Desk lamp / 20 / $22 / $440
Delivery / — / — / $120
Total: $4,940

Notes
• Orders of 25 or more units of the same item receive ten percent off that item.
• Delivery is free on orders over $5,000.
• Assembly of desks is available for $25 each. Chairs arrive fully assembled.
• Goods are shipped within ten business days of receiving a signed order form and a thirty percent deposit. The balance is due within thirty days of delivery.

[E-mail]
To: Peter Lang, Pacific Office Supply
From: Nadia Rossi, Solaris Design
Date: August 26
Subject: Quotation 4471

Dear Mr. Lang,

Thank you for sending the quotation so quickly. I shared it with our director this morning, and she is happy with the quality of the samples you brought us last week. Before we sign, however, we would like to make a few changes.

First, we have decided to hire five more designers in the autumn, so please raise the number of chairs to twenty-five. The number of lamps can stay the same. Second, two of our teams will share standing desks, so six will be enough. We would like your staff to put these together for us, as we do not have the right tools.

We also have a question about timing. Our new studio will not be ready until September 20. If we return the signed form this week, could you hold the goods at your warehouse until then? We are prepared to pay the deposit immediately, but we would prefer not to pay for storage.

Please send a revised quotation when you have a moment. I will be out of the office on Friday, so if you have any questions that day, please contact my colleague, Ivan Petrov.

Best regards,
Nadia Rossi' WHERE id = 'R7-35';
UPDATE questions SET topic = 'Part 7・主旨', stem = 'What is the main purpose of the e-mail?', translation = '問：這封電子郵件的主要目的是什麼？答：要求更新後的報價。', why = '信中列出修改數量，最後說 Please send a revised quotation。樣品他們很滿意，也沒有取消。', key_point = 'a revised quotation = an updated price list', answer = 3, level = 4 WHERE id = 'R7130';
UPDATE question_options SET text = 'To accept an offer without changes', gloss = '原封不動接受報價' WHERE question_id = 'R7130' AND idx = 0;
UPDATE question_options SET text = 'To complain about product samples', gloss = '抱怨產品樣品' WHERE question_id = 'R7130' AND idx = 1;
UPDATE question_options SET text = 'To cancel an order for furniture', gloss = '取消家具訂單' WHERE question_id = 'R7130' AND idx = 2;
UPDATE question_options SET text = 'To request an updated price list', gloss = '要求更新後的報價' WHERE question_id = 'R7130' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What is true about the chairs Ms. Rossi wants to order?', translation = '問：關於 Rossi 女士要訂的椅子，何者正確？答：單價會變低。', why = '椅子改為 25 張，達到報價單上「同品項 25 件以上打九折」的條件。椅子本來就是組裝好才送來。', key_point = 'ten percent off that item = cost less per unit', answer = 2, level = 5 WHERE id = 'R7131';
UPDATE question_options SET text = 'They will be a different color.', gloss = '會是不同顏色。' WHERE question_id = 'R7131' AND idx = 0;
UPDATE question_options SET text = 'They must be assembled at her office.', gloss = '必須在她的辦公室組裝。' WHERE question_id = 'R7131' AND idx = 1;
UPDATE question_options SET text = 'They will cost less per unit.', gloss = '單價會變低。' WHERE question_id = 'R7131' AND idx = 2;
UPDATE question_options SET text = 'They will be shipped before the desks.', gloss = '會比桌子先出貨。' WHERE question_id = 'R7131' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇計算', stem = 'How much will Solaris Design pay for desk assembly?', translation = '問：Solaris Design 要付多少桌子組裝費？答：150 美元。', why = '信中把升降桌減為六張，並請對方組裝；報價單說每張桌子組裝 25 美元，25 × 6 = 150。200 是原本八張的金額。', key_point = 'put these together = assemble these', answer = 1, level = 5 WHERE id = 'R7132';
UPDATE question_options SET text = '$25', gloss = '25 美元' WHERE question_id = 'R7132' AND idx = 0;
UPDATE question_options SET text = '$150', gloss = '150 美元' WHERE question_id = 'R7132' AND idx = 1;
UPDATE question_options SET text = '$200', gloss = '200 美元' WHERE question_id = 'R7132' AND idx = 2;
UPDATE question_options SET text = '$625', gloss = '625 美元' WHERE question_id = 'R7132' AND idx = 3;
UPDATE questions SET topic = 'Part 7・字彙', stem = 'In the e-mail, the word "hold" in paragraph 3 is closest in meaning to', translation = '問：電子郵件第三段的 hold 意思最接近哪個字？答：保存、留著。', why = 'hold the goods at your warehouse until then 是「把貨先留在你們倉庫」，所以選 keep。', key_point = 'hold the goods = keep the goods', answer = 0, level = 4 WHERE id = 'R7133';
UPDATE question_options SET text = 'keep', gloss = '保存、留著' WHERE question_id = 'R7133' AND idx = 0;
UPDATE question_options SET text = 'conduct', gloss = '舉行' WHERE question_id = 'R7133' AND idx = 1;
UPDATE question_options SET text = 'delay', gloss = '延誤' WHERE question_id = 'R7133' AND idx = 2;
UPDATE question_options SET text = 'carry', gloss = '搬運' WHERE question_id = 'R7133' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'What is suggested about Solaris Design?', translation = '問：關於 Solaris Design，可以推知什麼？答：打算增加員工。', why = 'we have decided to hire five more designers in the autumn，秋天要再請五位設計師。', key_point = 'hire five more designers = increase its staff', answer = 1, level = 4 WHERE id = 'R7134';
UPDATE question_options SET text = 'It has its own warehouse.', gloss = '有自己的倉庫。' WHERE question_id = 'R7134' AND idx = 0;
UPDATE question_options SET text = 'It plans to increase its staff.', gloss = '打算增加員工。' WHERE question_id = 'R7134' AND idx = 1;
UPDATE question_options SET text = 'It recently changed its director.', gloss = '最近換了主管。' WHERE question_id = 'R7134' AND idx = 2;
UPDATE question_options SET text = 'It is closing its office on Friday.', gloss = '星期五關閉辦公室。' WHERE question_id = 'R7134' AND idx = 3;
UPDATE question_groups SET stimulus = '[Notice]
Volunteers Needed — Greenfield Animal Shelter

The shelter currently cares for more than ninety dogs and cats, and we could not do so without our volunteers. We are now looking for people to help in the following areas:

Dog walking: weekday mornings, 7:00–9:00
Cat care and cleaning: any day, 10:00 A.M.–1:00 P.M.
Adoption events: the first Saturday of each month, 11:00 A.M.–4:00 P.M.
Driving: as needed, mostly in the evening; a valid license is required

Volunteers must be at least sixteen and must give at least four hours a month for six months. Those under eighteen need written permission from a parent. Everyone attends a two-hour introduction, held on the second Sunday of every month, before starting work. Boots and gloves are provided.

To apply, please write to Martha Jones, volunteer coordinator, at help@greenfieldshelter.example, and tell us which area interests you and why.

[E-mail]
To: Martha Jones
From: Jason Wu
Date: February 20
Subject: Volunteering

Dear Ms. Jones,

I saw your notice at the public library and would like to help at the shelter. I am seventeen and in my last year at Greenfield High School. I hope to study animal science at university, so this would be valuable experience for me. — [1] —

I would most like to walk the dogs, as we had two large ones at home when I was younger. — [2] — However, my classes begin at 7:45, so I am not free at the time listed in your notice. I could help with the cats on Sundays instead. — [3] — I passed my driving test last month, but my parents would rather I did not drive at night yet. On Saturdays I work at my uncle''s store.

My mother has agreed to sign any forms you need. I can attend the next introduction in March, and I am happy to stay until the middle of September, when I expect to leave for university. — [4] —

Thank you for considering my application.

Yours sincerely,
Jason Wu' WHERE id = 'R7-36';
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'In which area will Jason most likely volunteer?', translation = '問：Jason 最可能在哪個項目當志工？答：照顧貓。', why = '遛狗是平日早上 7–9 點，和他的課衝突；開車多在晚上，父母不同意；領養活動在星期六，他要打工。照顧貓是 any day，所以星期日可以。', key_point = 'any day：對照 on Sundays', answer = 0, level = 5 WHERE id = 'R7135';
UPDATE question_options SET text = 'Cat care', gloss = '照顧貓' WHERE question_id = 'R7135' AND idx = 0;
UPDATE question_options SET text = 'Dog walking', gloss = '遛狗' WHERE question_id = 'R7135' AND idx = 1;
UPDATE question_options SET text = 'Driving', gloss = '開車' WHERE question_id = 'R7135' AND idx = 2;
UPDATE question_options SET text = 'Adoption events', gloss = '領養活動' WHERE question_id = 'R7135' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What will Jason need to provide?', translation = '問：Jason 需要提供什麼？答：母親簽名的文件。', why = '他 17 歲，公告規定未滿 18 歲要 written permission from a parent。靴子和手套由收容所提供。', key_point = 'written permission from a parent = a document signed by his mother', answer = 2, level = 5 WHERE id = 'R7136';
UPDATE question_options SET text = 'His own boots and gloves', gloss = '自己的靴子和手套' WHERE question_id = 'R7136' AND idx = 0;
UPDATE question_options SET text = 'A letter from his school', gloss = '學校的信' WHERE question_id = 'R7136' AND idx = 1;
UPDATE question_options SET text = 'A document signed by his mother', gloss = '母親簽名的文件' WHERE question_id = 'R7136' AND idx = 2;
UPDATE question_options SET text = 'A copy of his driver''s license', gloss = '駕照影本' WHERE question_id = 'R7136' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'When will Jason probably attend the introduction?', translation = '問：Jason 大概什麼時候參加說明會？答：三月的某個星期日。', why = '他說可以參加三月的說明會；公告說明會在每月第二個星期日。', key_point = 'the second Sunday of every month：對照 in March', answer = 3, level = 4 WHERE id = 'R7137';
UPDATE question_options SET text = 'On a weekday in September', gloss = '九月的某個平日' WHERE question_id = 'R7137' AND idx = 0;
UPDATE question_options SET text = 'On a Sunday in February', gloss = '二月的某個星期日' WHERE question_id = 'R7137' AND idx = 1;
UPDATE question_options SET text = 'On a Saturday in March', gloss = '三月的某個星期六' WHERE question_id = 'R7137' AND idx = 2;
UPDATE question_options SET text = 'On a Sunday in March', gloss = '三月的某個星期日' WHERE question_id = 'R7137' AND idx = 3;
UPDATE questions SET topic = 'Part 7・句子插入', stem = 'In which of the positions marked [1], [2], [3], and [4] does the following sentence best belong? "I am used to their energy and enjoy being outdoors with them."', translation = '問：下面這句話最適合放在哪個位置？答：位置 2。', why = 'their 和 them 指的是前一句的 two large ones（兩隻大狗），而且和 walk the dogs 的戶外活動相符，所以接在 [2]。', key_point = '句子插入：找 their / them 指的是誰', answer = 1, level = 5 WHERE id = 'R7138';
UPDATE question_options SET text = '[1]', gloss = '位置 1' WHERE question_id = 'R7138' AND idx = 0;
UPDATE question_options SET text = '[2]', gloss = '位置 2' WHERE question_id = 'R7138' AND idx = 1;
UPDATE question_options SET text = '[3]', gloss = '位置 3' WHERE question_id = 'R7138' AND idx = 2;
UPDATE question_options SET text = '[4]', gloss = '位置 4' WHERE question_id = 'R7138' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What is indicated about the shelter''s volunteers?', translation = '問：關於收容所的志工，文中提到什麼？答：至少要幫忙半年。', why = 'must give at least four hours a month for six months。年齡限制是 16 歲以上，靴子和手套由收容所提供。', key_point = 'for six months = for half a year', answer = 2, level = 3 WHERE id = 'R7139';
UPDATE question_options SET text = 'They work only at the weekend.', gloss = '只在週末工作。' WHERE question_id = 'R7139' AND idx = 0;
UPDATE question_options SET text = 'They must buy their own equipment.', gloss = '必須自備裝備。' WHERE question_id = 'R7139' AND idx = 1;
UPDATE question_options SET text = 'They must help for at least half a year.', gloss = '至少要幫忙半年。' WHERE question_id = 'R7139' AND idx = 2;
UPDATE question_options SET text = 'They must be eighteen years old or older.', gloss = '必須年滿 18 歲。' WHERE question_id = 'R7139' AND idx = 3;
UPDATE question_groups SET stimulus = '[Web Page]
FitTrack 5.0 — What''s New

We have rebuilt FitTrack from the ground up. Here are the main changes in version 5.0, released on March 1.

• Automatic recording: The app now recognizes walking, running, and cycling, so you no longer have to press Start.
• Sleep reports: See how long and how well you sleep. A compatible watch is required.
• Family plan: Up to five people can share one subscription for $12 a month. Individual plans remain $6 a month.
• Larger text: Choose one of three text sizes under Settings.

Because of the new design, version 5.0 does not work on phones made before 2019. Owners of older phones may continue to use version 4.8, which will receive security updates until the end of the year but no new features.

Found a problem? Tell us at support@fittrack.example. Customers whose reports help us fix a fault receive one month free.

[Online Review]
FitTrack 5.0 — ★★★☆☆
Posted by Rosa Delgado on March 18

I have used FitTrack almost every day for four years, and I was excited about this update. Much of it is excellent. I often forget to press the button before a run, so I love that I no longer need to. The bigger letters are also a relief for my tired eyes. My husband and our two daughters have joined me on the new plan, and it costs us half of what four separate subscriptions would.

So why only three stars? After I installed the update, my running history from before this year disappeared. I wrote to the support team, and they answered within a day. It turned out that the fault affected anyone who had changed their e-mail address, as I did last December. They restored my records within a week and thanked me for helping them find the cause.

I was impressed by their honesty, but four years of records are precious to me, and I should not have had to worry about losing them. If the next few months pass without trouble, I will gladly come back and give the app a higher rating.' WHERE id = 'R7-37';
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'Which new feature does Ms. Delgado NOT mention?', translation = '問：Delgado 女士沒有提到哪項新功能？答：睡眠報告。', why = '她提到不用再按按鈕（自動記錄）、bigger letters（大字）、和先生與兩個女兒共用方案（家庭方案），沒有提到睡眠。', key_point = 'bigger letters = larger text', answer = 1, level = 5 WHERE id = 'R7140';
UPDATE question_options SET text = 'Larger text', gloss = '較大的文字' WHERE question_id = 'R7140' AND idx = 0;
UPDATE question_options SET text = 'Sleep reports', gloss = '睡眠報告' WHERE question_id = 'R7140' AND idx = 1;
UPDATE question_options SET text = 'Automatic recording', gloss = '自動記錄' WHERE question_id = 'R7140' AND idx = 2;
UPDATE question_options SET text = 'The family plan', gloss = '家庭方案' WHERE question_id = 'R7140' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What will Ms. Delgado most likely receive?', translation = '問：Delgado 女士最可能得到什麼？答：一個月免費服務。', why = '網頁說回報問題並協助修正的客戶可免費一個月；評論說客服 thanked me for helping them find the cause。', key_point = 'one month free = a month of free service', answer = 0, level = 5 WHERE id = 'R7141';
UPDATE question_options SET text = 'A month of free service', gloss = '一個月免費服務' WHERE question_id = 'R7141' AND idx = 0;
UPDATE question_options SET text = 'A replacement telephone', gloss = '更換的手機' WHERE question_id = 'R7141' AND idx = 1;
UPDATE question_options SET text = 'A discount on a family plan', gloss = '家庭方案折扣' WHERE question_id = 'R7141' AND idx = 2;
UPDATE question_options SET text = 'A compatible watch', gloss = '相容的手錶' WHERE question_id = 'R7141' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What caused the problem Ms. Delgado experienced?', translation = '問：Delgado 女士遇到的問題是什麼造成的？答：她更改了聯絡資料。', why = 'the fault affected anyone who had changed their e-mail address，她去年十二月改過電子郵件地址。', key_point = 'changed their e-mail address = a change to contact information', answer = 3, level = 4 WHERE id = 'R7142';
UPDATE question_options SET text = 'The number of people sharing her plan', gloss = '共用方案的人數' WHERE question_id = 'R7142' AND idx = 0;
UPDATE question_options SET text = 'The age of her phone', gloss = '她的手機太舊' WHERE question_id = 'R7142' AND idx = 1;
UPDATE question_options SET text = 'A mistake in her payment', gloss = '她付款出錯' WHERE question_id = 'R7142' AND idx = 2;
UPDATE question_options SET text = 'A change to her contact information', gloss = '她更改了聯絡資料' WHERE question_id = 'R7142' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What is suggested about Ms. Delgado''s phone?', translation = '問：關於 Delgado 女士的手機，可以推知什麼？答：是 2019 年或之後製造的。', why = '她已經安裝 5.0 版，而 5.0 不能在 2019 年以前製造的手機上使用，所以她的手機是 2019 年或之後的。', key_point = 'does not work on phones made before 2019：反推手機年份', answer = 0, level = 4 WHERE id = 'R7143';
UPDATE question_options SET text = 'It was made in 2019 or later.', gloss = '是 2019 年或之後製造的。' WHERE question_id = 'R7143' AND idx = 0;
UPDATE question_options SET text = 'It was bought last December.', gloss = '是去年十二月買的。' WHERE question_id = 'R7143' AND idx = 1;
UPDATE question_options SET text = 'It is shared with her husband.', gloss = '和先生共用。' WHERE question_id = 'R7143' AND idx = 2;
UPDATE question_options SET text = 'It cannot run the latest version.', gloss = '無法執行最新版本。' WHERE question_id = 'R7143' AND idx = 3;
UPDATE questions SET topic = 'Part 7・字彙', stem = 'In the review, the word "pass" in paragraph 3 is closest in meaning to', translation = '問：評論第三段的 pass 意思最接近哪個字？答：（時間）過去。', why = 'If the next few months pass without trouble 是「如果接下來幾個月平安過去」，pass 指時間經過。', key_point = 'months pass = months go by', answer = 3, level = 4 WHERE id = 'R7144';
UPDATE question_options SET text = 'approve', gloss = '核准' WHERE question_id = 'R7144' AND idx = 0;
UPDATE question_options SET text = 'succeed', gloss = '成功' WHERE question_id = 'R7144' AND idx = 1;
UPDATE question_options SET text = 'hand over', gloss = '交出' WHERE question_id = 'R7144' AND idx = 2;
UPDATE question_options SET text = 'go by', gloss = '（時間）過去' WHERE question_id = 'R7144' AND idx = 3;
UPDATE question_groups SET stimulus = '[Menu]
Casa Verde — Set Dinner Menus

Garden Menu ($32): tomato soup, grilled vegetables with rice, lemon cake
Coast Menu ($45): shrimp salad, baked sea bass, vanilla ice cream
Classic Menu ($40): onion soup, roast chicken with potatoes, apple tart (contains nuts)

Set menus are served from Tuesday to Thursday. Every guest at the table may choose a different menu.

Groups of eight or more must order at least two days in advance and pay a deposit of $10 per person, which will be taken off the final bill. Our private room seats up to fourteen and is free of charge for groups that spend over $400 on food. For smaller amounts, the charge is $50.

Please tell us about any allergies when you book. Our kitchen can replace most ingredients if we know in time. We are closed on Mondays and on the last Sunday of every month.

[E-mail]
To: bookings@casaverde.example
From: Hiro Tanaka
Date: Monday, May 13
Subject: Dinner for ten

Hello,

I would like to book dinner for ten people on Thursday, May 16, at 7 P.M. We are saying goodbye to a colleague who is returning to Brazil after six years with our firm, so we would like to use your private room, if it is free that evening.

Two of my colleagues do not eat meat or fish, so they will have the Garden Menu. The other eight, including me, would like the Classic Menu. One of them is allergic to nuts, however. Could the kitchen prepare a different dessert for her? She says that a little fruit would be fine.

I can stop by tomorrow afternoon to pay the deposit, or I can do it by bank transfer if you send me the details.

Finally, we would like to bring our own cake, with a message written on it. Is that allowed, and would there be a charge for plates? If it is a problem, please do not worry. We can cut it at the office on Friday morning instead, before our colleague leaves for the airport.

Thank you very much,
Hiro Tanaka' WHERE id = 'R7-38';
UPDATE questions SET topic = 'Part 7・主旨', stem = 'What is the occasion for the dinner?', translation = '問：這頓晚餐是為了什麼？答：同事要離開公司。', why = 'We are saying goodbye to a colleague who is returning to Brazil，是歡送會。', key_point = 'saying goodbye to a colleague = a coworker is leaving', answer = 1, level = 3 WHERE id = 'R7145';
UPDATE question_options SET text = 'A client is visiting from overseas.', gloss = '有海外客戶來訪。' WHERE question_id = 'R7145' AND idx = 0;
UPDATE question_options SET text = 'A coworker is leaving the company.', gloss = '同事要離開公司。' WHERE question_id = 'R7145' AND idx = 1;
UPDATE question_options SET text = 'A company is opening an office in Brazil.', gloss = '公司要在巴西開辦公室。' WHERE question_id = 'R7145' AND idx = 2;
UPDATE question_options SET text = 'A colleague is celebrating a birthday.', gloss = '同事慶生。' WHERE question_id = 'R7145' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇計算', stem = 'How much will Mr. Tanaka most likely be charged for the private room?', translation = '問：田中先生使用包廂最可能要付多少錢？答：50 美元。', why = '兩份 Garden（32 × 2 = 64）加八份 Classic（40 × 8 = 320）共 384 美元，沒有超過 400，所以要付 50 美元包廂費。', key_point = '雙篇計算：先算總額，再看門檻', answer = 2, level = 5 WHERE id = 'R7146';
UPDATE question_options SET text = '$0', gloss = '0 美元' WHERE question_id = 'R7146' AND idx = 0;
UPDATE question_options SET text = '$10', gloss = '10 美元' WHERE question_id = 'R7146' AND idx = 1;
UPDATE question_options SET text = '$50', gloss = '50 美元' WHERE question_id = 'R7146' AND idx = 2;
UPDATE question_options SET text = '$100', gloss = '100 美元' WHERE question_id = 'R7146' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'What part of the meal will have to be changed for one guest?', translation = '問：有一位客人的哪道餐點必須更換？答：蘋果塔。', why = '對堅果過敏的客人點 Classic Menu，菜單上寫這套的 apple tart contains nuts。', key_point = 'a different dessert：對照 apple tart (contains nuts)', answer = 2, level = 5 WHERE id = 'R7147';
UPDATE question_options SET text = 'The roast chicken', gloss = '烤雞' WHERE question_id = 'R7147' AND idx = 0;
UPDATE question_options SET text = 'The onion soup', gloss = '洋蔥湯' WHERE question_id = 'R7147' AND idx = 1;
UPDATE question_options SET text = 'The apple tart', gloss = '蘋果塔' WHERE question_id = 'R7147' AND idx = 2;
UPDATE question_options SET text = 'The lemon cake', gloss = '檸檬蛋糕' WHERE question_id = 'R7147' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What is true about Mr. Tanaka''s request?', translation = '問：關於田中先生的要求，何者正確？答：提出的時間夠早。', why = '八人以上要提前兩天訂，他星期一寫信訂星期四，提前三天。包廂可坐十四人；他們只點兩種套餐。', key_point = 'at least two days in advance = early enough', answer = 1, level = 4 WHERE id = 'R7148';
UPDATE question_options SET text = 'It is for too many people for the private room.', gloss = '人數超過包廂容量。' WHERE question_id = 'R7148' AND idx = 0;
UPDATE question_options SET text = 'It was made early enough.', gloss = '提出的時間夠早。' WHERE question_id = 'R7148' AND idx = 1;
UPDATE question_options SET text = 'It includes all three of the set menus.', gloss = '包含全部三種套餐。' WHERE question_id = 'R7148' AND idx = 2;
UPDATE question_options SET text = 'It is for a day when the restaurant is closed.', gloss = '是餐廳公休日。' WHERE question_id = 'R7148' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'What will Mr. Tanaka do if he cannot bring a cake to the restaurant?', translation = '問：如果不能帶蛋糕去餐廳，田中先生會怎麼做？答：在公司切蛋糕。', why = 'We can cut it at the office on Friday morning instead。要水果的是對堅果過敏的同事。', key_point = 'cut it at the office = serve it at his workplace', answer = 3, level = 4 WHERE id = 'R7149';
UPDATE question_options SET text = 'Choose another restaurant', gloss = '換一家餐廳' WHERE question_id = 'R7149' AND idx = 0;
UPDATE question_options SET text = 'Order one from the menu', gloss = '從菜單點一個' WHERE question_id = 'R7149' AND idx = 1;
UPDATE question_options SET text = 'Ask for some fruit instead', gloss = '改要水果' WHERE question_id = 'R7149' AND idx = 2;
UPDATE question_options SET text = 'Serve it at his workplace', gloss = '在公司切蛋糕' WHERE question_id = 'R7149' AND idx = 3;
UPDATE question_groups SET stimulus = '[Agenda]
Quarterly Sales Meeting
Tuesday, October 8 — Conference Room B

9:00 Welcome and third-quarter results — Laura Finch, Sales Director
9:30 New customer database: demonstration — Omar Aziz, IT
10:15 Break
10:30 Regional reports (ten minutes each) — South: Julia Santos; North: Ken Mori; East: David Ross
11:00 Plans for the spring trade fair — Julia Santos
11:45 Questions and closing remarks — Laura Finch

Please send your slides to Amy Park by 5 P.M. on Monday so that they can be loaded onto the meeting-room computer. Lunch will be provided in the staff restaurant for those who reply to Amy by Friday, October 4.

Staff who cannot attend in person may join by video. The link will be sent on Tuesday morning. A recording will also be available for one month, so colleagues who are on leave that week will be able to watch it when they return.

[Text-Message Chain]
Tuesday, October 8

Julia Santos (7:48 A.M.): Laura, bad news. All trains from the south are stopped because of the storm. The earliest I can be there is 11:15.
Laura Finch (7:50 A.M.): Oh no. Are you somewhere with a good connection? You could do your regional report by video.
Julia Santos (7:52 A.M.): I''m in the station café. It''s noisy, but it should be fine for ten minutes. The trade fair talk is different. I really want to pass around the booth samples.
Laura Finch (7:54 A.M.): Agreed. We could start that at 11:15 instead of 11.
Julia Santos (7:55 A.M.): I''d still have to unpack everything and set it up.
Laura Finch (7:57 A.M.): OK, then let''s change the order. We''ll have the regional reports right after my opening and move Omar''s part to 11. You''d go last, at 11:45, and I''ll skip the closing remarks.
Julia Santos (7:59 A.M.): That would be perfect. Amy already has both of my files, so nothing needs to be sent again.
Laura Finch (8:00 A.M.): Good. I''ll let everyone know. Travel safely.' WHERE id = 'R7-39';
UPDATE questions SET topic = 'Part 7・細節', stem = 'Why will Ms. Santos be late?', translation = '問：Santos 女士為什麼會遲到？答：壞天氣讓火車停駛。', why = 'All trains from the south are stopped because of the storm。', key_point = 'storm = bad weather', answer = 2, level = 3 WHERE id = 'R7150';
UPDATE question_options SET text = 'She missed the train she usually takes.', gloss = '她錯過平常搭的火車。' WHERE question_id = 'R7150' AND idx = 0;
UPDATE question_options SET text = 'She is meeting a customer in a café.', gloss = '她在咖啡館見客戶。' WHERE question_id = 'R7150' AND idx = 1;
UPDATE question_options SET text = 'Bad weather has stopped the trains.', gloss = '壞天氣讓火車停駛。' WHERE question_id = 'R7150' AND idx = 2;
UPDATE question_options SET text = 'Her presentation is not ready yet.', gloss = '她的簡報還沒準備好。' WHERE question_id = 'R7150' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇推論', stem = 'What will most likely begin at 9:30?', translation = '問：9:30 最可能開始進行什麼？答：各區報告。', why = '議程上 9:30 原本是 Omar 的示範，但 Laura 把他移到 11 點，並把各區報告放在 right after my opening，也就是 9:30。', key_point = 'right after my opening：對照議程的 9:00–9:30', answer = 0, level = 5 WHERE id = 'R7151';
UPDATE question_options SET text = 'The regional reports', gloss = '各區報告' WHERE question_id = 'R7151' AND idx = 0;
UPDATE question_options SET text = 'The trade fair presentation', gloss = '商展簡報' WHERE question_id = 'R7151' AND idx = 1;
UPDATE question_options SET text = 'The closing remarks', gloss = '閉幕致詞' WHERE question_id = 'R7151' AND idx = 2;
UPDATE question_options SET text = 'The database demonstration', gloss = '資料庫示範' WHERE question_id = 'R7151' AND idx = 3;
UPDATE questions SET topic = 'Part 7・雙篇對照', stem = 'What is suggested about Ms. Santos?', translation = '問：關於 Santos 女士，可以推知什麼？答：她在會議前就交了投影片。', why = '議程要求星期一下午 5 點前把投影片寄給 Amy；她說 Amy already has both of my files。南區報告她會用視訊做。', key_point = 'Amy already has both of my files = she submitted her slides', answer = 2, level = 5 WHERE id = 'R7152';
UPDATE question_options SET text = 'She has asked Mr. Mori to speak for her.', gloss = '她請 Mori 先生代為報告。' WHERE question_id = 'R7152' AND idx = 0;
UPDATE question_options SET text = 'She will not give a report about the South.', gloss = '她不會做南區報告。' WHERE question_id = 'R7152' AND idx = 1;
UPDATE question_options SET text = 'She submitted her slides before the meeting.', gloss = '她在會議前就交了投影片。' WHERE question_id = 'R7152' AND idx = 2;
UPDATE question_options SET text = 'She will leave before the meeting has ended.', gloss = '她會在會議結束前離開。' WHERE question_id = 'R7152' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'Why does Ms. Santos want to give the trade fair talk in person?', translation = '問：Santos 女士為什麼想親自做商展報告？答：她有東西要給大家看。', why = 'I really want to pass around the booth samples（傳閱攤位樣品），所以要到現場。', key_point = 'pass around the booth samples = show items to the group', answer = 3, level = 4 WHERE id = 'R7153';
UPDATE question_options SET text = 'She needs to speak with Mr. Aziz.', gloss = '她需要和 Aziz 先生談話。' WHERE question_id = 'R7153' AND idx = 0;
UPDATE question_options SET text = 'She wants to have lunch with the staff.', gloss = '她想和同事吃午餐。' WHERE question_id = 'R7153' AND idx = 1;
UPDATE question_options SET text = 'She has a poor video connection.', gloss = '她的視訊連線不好。' WHERE question_id = 'R7153' AND idx = 2;
UPDATE question_options SET text = 'She has items to show the group.', gloss = '她有東西要給大家看。' WHERE question_id = 'R7153' AND idx = 3;
UPDATE questions SET topic = 'Part 7・言外之意', stem = 'At 7:55 A.M., what does Ms. Santos imply when she writes, "I''d still have to unpack everything and set it up"?', translation = '問：Santos 女士上午 7:55 寫這句話，暗示什麼？答：她需要更多時間。', why = 'Laura 提議 11:15 開始，但她 11:15 才到，還要拆箱布置，表示時間不夠。所以 Laura 接著改變順序，讓她最後講。', key_point = '意圖題：看下一句對方怎麼回應', answer = 1, level = 5 WHERE id = 'R7154';
UPDATE question_options SET text = 'She would like someone to help her.', gloss = '她希望有人幫忙。' WHERE question_id = 'R7154' AND idx = 0;
UPDATE question_options SET text = 'She would need more time.', gloss = '她需要更多時間。' WHERE question_id = 'R7154' AND idx = 1;
UPDATE question_options SET text = 'She would rather give the talk by video.', gloss = '她寧可用視訊報告。' WHERE question_id = 'R7154' AND idx = 2;
UPDATE question_options SET text = 'She has forgotten to bring the samples.', gloss = '她忘了帶樣品。' WHERE question_id = 'R7154' AND idx = 3;
UPDATE question_groups SET stimulus = '[Notice]
Northern Star Airlines — Notice to Passengers
December 4

Because of work on the main runway at Westfield Airport, several flights will be rescheduled between December 9 and December 13. Passengers whose departure time changes by two hours or more may move to another Northern Star flight within seven days at no cost, or request a full refund. Passengers whose flights are delayed overnight will be given a hotel room and breakfast.

New departure times from Westfield:
NS204 to Oakridge: 8:15 A.M. (was 7:45 A.M.)
NS318 to Lakewood: 4:40 P.M. (was 1:30 P.M.)
NS522 to Port Ellis: no change

[Booking Confirmation]
Passenger: Elena Petrova
Booking reference: K7Q2MD
December 10 — NS318, Westfield to Lakewood, Seat 14C
December 12 — NS319, Lakewood to Westfield, Seat 9A
Fare type: Saver (changes: $60 per flight; no refunds)
Baggage: one checked bag included
Total paid: $248

Please arrive at the airport at least ninety minutes before departure. Checked bags will not be accepted later than forty-five minutes before departure.

[Text-Message Chain]
December 5

Elena Petrova (10:02 A.M.): Marcus, did you see the notice from the airline? My flight on the tenth has been moved. I won''t land in Lakewood until almost six.
Marcus Hale (10:05 A.M.): But the dinner with the Fenway clients starts at half past five!
Elena Petrova (10:06 A.M.): I know. There''s a flight at 9:20 that morning with a few seats left. I''m going to switch to that one.
Marcus Hale (10:08 A.M.): Isn''t your ticket the cheap kind? They''ll make you pay.
Elena Petrova (10:09 A.M.): Not this time. Read the first paragraph of the notice.
Marcus Hale (10:11 A.M.): Ah, I see. In that case, could you come by our office before dinner? We could go over the contract one last time.
Elena Petrova (10:12 A.M.): Good idea. I''ll need an hour to drop my bag at the hotel, but I could be there by one.
Marcus Hale (10:13 A.M.): Great. I''ll order some sandwiches.' WHERE id = 'R7-40';
UPDATE questions SET topic = 'Part 7・細節', stem = 'Why were the flight times changed?', translation = '問：航班時間為什麼更改？答：機場正在整修。', why = 'Because of work on the main runway，因為主跑道施工。', key_point = 'work on the main runway = repairs at an airport', answer = 0, level = 3 WHERE id = 'R7155';
UPDATE question_options SET text = 'An airport is being repaired.', gloss = '機場正在整修。' WHERE question_id = 'R7155' AND idx = 0;
UPDATE question_options SET text = 'Bad weather is expected.', gloss = '預期會有壞天氣。' WHERE question_id = 'R7155' AND idx = 1;
UPDATE question_options SET text = 'The airline has too few aircraft.', gloss = '航空公司飛機不足。' WHERE question_id = 'R7155' AND idx = 2;
UPDATE question_options SET text = 'More passengers than usual are traveling.', gloss = '旅客比平常多。' WHERE question_id = 'R7155' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'Why does Ms. Petrova believe she can change her flight for free?', translation = '問：Petrova 女士為什麼認為可以免費改班機？答：她的起飛時間延後超過兩小時。', why = '她的票是 Saver，一般改票要 60 美元。但 NS318 從 1:30 改到 4:40，延後三小時多，符合公告「改變兩小時以上可免費改」。', key_point = '三篇整合：票種規定＋公告例外＋新舊時間', answer = 3, level = 5 WHERE id = 'R7156';
UPDATE question_options SET text = 'She has not yet paid for her booking.', gloss = '她還沒付款。' WHERE question_id = 'R7156' AND idx = 0;
UPDATE question_options SET text = 'She bought a more expensive type of ticket.', gloss = '她買了比較貴的票種。' WHERE question_id = 'R7156' AND idx = 1;
UPDATE question_options SET text = 'She will have to stay overnight at a hotel.', gloss = '她必須在飯店過夜。' WHERE question_id = 'R7156' AND idx = 2;
UPDATE question_options SET text = 'Her departure was delayed by over two hours.', gloss = '她的起飛時間延後超過兩小時。' WHERE question_id = 'R7156' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What is suggested about flight NS204?', translation = '問：關於 NS204 班機，可以推知什麼？答：依公告，這班的旅客不能要求退款。', why = 'NS204 只從 7:45 改到 8:15，延後 30 分鐘，沒有達到「兩小時以上」的退款條件。', key_point = 'by two hours or more：逐一比對新舊時間', answer = 1, level = 5 WHERE id = 'R7157';
UPDATE question_options SET text = 'It will leave from a different airport on those days.', gloss = '那幾天會改從另一個機場起飛。' WHERE question_id = 'R7157' AND idx = 0;
UPDATE question_options SET text = 'Its passengers cannot request a refund under the notice.', gloss = '依公告，這班的旅客不能要求退款。' WHERE question_id = 'R7157' AND idx = 1;
UPDATE question_options SET text = 'It has been canceled until the runway work is finished.', gloss = '在跑道完工前停飛。' WHERE question_id = 'R7157' AND idx = 2;
UPDATE question_options SET text = 'It will be delayed longer than the flight to Lakewood.', gloss = '延誤比飛 Lakewood 的班機更久。' WHERE question_id = 'R7157' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇對照', stem = 'What will Ms. Petrova most likely do before dinner on December 10?', translation = '問：Petrova 女士 12 月 10 日晚餐前最可能做什麼？答：檢查合約。', why = 'Marcus 請她晚餐前到辦公室 go over the contract one last time，她答應一點到。', key_point = 'go over the contract = review an agreement', answer = 0, level = 4 WHERE id = 'R7158';
UPDATE question_options SET text = 'Review an agreement', gloss = '檢查合約' WHERE question_id = 'R7158' AND idx = 0;
UPDATE question_options SET text = 'Visit the airline''s office', gloss = '拜訪航空公司辦公室' WHERE question_id = 'R7158' AND idx = 1;
UPDATE question_options SET text = 'Change her return flight', gloss = '更改回程班機' WHERE question_id = 'R7158' AND idx = 2;
UPDATE question_options SET text = 'Meet the Fenway clients for lunch', gloss = '和 Fenway 客戶吃午餐' WHERE question_id = 'R7158' AND idx = 3;
UPDATE questions SET topic = 'Part 7・字彙', stem = 'In the text-message chain, the word "drop" at 10:12 A.M. is closest in meaning to', translation = '問：簡訊中 10:12 的 drop 意思最接近哪個字？答：留下、放置。', why = 'drop my bag at the hotel 是「把行李放在飯店」，所以選 leave。', key_point = 'drop my bag at the hotel = leave my bag at the hotel', answer = 2, level = 4 WHERE id = 'R7159';
UPDATE question_options SET text = 'cancel', gloss = '取消' WHERE question_id = 'R7159' AND idx = 0;
UPDATE question_options SET text = 'lower', gloss = '降低' WHERE question_id = 'R7159' AND idx = 1;
UPDATE question_options SET text = 'leave', gloss = '留下、放置' WHERE question_id = 'R7159' AND idx = 2;
UPDATE question_options SET text = 'lose', gloss = '遺失' WHERE question_id = 'R7159' AND idx = 3;
UPDATE question_groups SET stimulus = '[Job Advertisement]
Bloom Media — Marketing Assistant

Bloom Media helps small food and drink companies reach new customers online. We are looking for a marketing assistant to join our team of fourteen in Taichung.

The successful applicant will write posts for our clients'' social media pages, prepare monthly reports on the results, and help to organize two large tasting events each year. The job involves regular travel to clients'' farms and factories, so a driver''s license is essential. Skill in photography would be a plus.

Applicants should have a degree in marketing, communications, or a related field, and at least one year of work experience. Please send a résumé and two samples of your writing to jobs@bloommedia.example by September 15.

[Résumé]
Nina Torres

Education
Bachelor''s degree in Communications, Hillview University

Experience
Content writer, Daily Table food magazine (two years)
• Wrote a weekly column about local restaurants
• Took the photographs for more than sixty articles
Part-time guide, Hillview Art Museum (one year, while studying)

Skills
English and Spanish (fluent), Mandarin (intermediate), photo editing, driver''s license

Other
Organized the university''s annual food fair in her final year (3,000 visitors)

[E-mail]
To: Nina Torres
From: Paul Reyes, Bloom Media
Date: September 20
Subject: Your application

Dear Ms. Torres,

Thank you for applying to Bloom Media. Your articles made the whole office hungry, and we were also impressed by the pictures that went with them.

We would like to invite you to an interview on Tuesday, September 26, at 2 P.M. It will last about an hour, and you will meet me and our director, Sophie Lang. Please come prepared to talk for ten minutes about a food or drink company whose advertising you admire. There is no need to make slides.

As you may know, most of our clients communicate in Mandarin. Nobody expects perfection, but part of the interview will be held in that language so that we can decide what kind of support you might need.

Our building is being painted, so the front door is locked. Please use the side entrance on Park Lane and take the stairs to the third floor. If the time does not suit you, let me know by Friday and we will find another.

Best regards,
Paul Reyes' WHERE id = 'R7-41';
UPDATE questions SET topic = 'Part 7・細節', stem = 'What is NOT mentioned as a duty of the marketing assistant?', translation = '問：哪一項不是文中提到的行銷助理職務？答：設計包裝。', why = '廣告列出的是寫社群貼文、每月報告、協辦試吃活動，沒有包裝設計。', key_point = 'write posts for our clients'' social media pages = write for the Internet', answer = 0, level = 4 WHERE id = 'R7160';
UPDATE question_options SET text = 'Designing packages', gloss = '設計包裝' WHERE question_id = 'R7160' AND idx = 0;
UPDATE question_options SET text = 'Preparing regular reports', gloss = '準備定期報告' WHERE question_id = 'R7160' AND idx = 1;
UPDATE question_options SET text = 'Writing for the Internet', gloss = '為網路撰文' WHERE question_id = 'R7160' AND idx = 2;
UPDATE question_options SET text = 'Helping to arrange events', gloss = '協助安排活動' WHERE question_id = 'R7160' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇對照', stem = 'What additional skill mentioned in the advertisement does Ms. Torres have?', translation = '問：Torres 女士具備廣告提到的哪一項加分能力？答：攝影。', why = '廣告說 Skill in photography would be a plus；履歷寫她為六十多篇文章拍照。西班牙語和導覽雖然在履歷上，但廣告沒有提到。', key_point = 'skill in photography = taking photographs', answer = 1, level = 5 WHERE id = 'R7161';
UPDATE question_options SET text = 'Speaking Spanish', gloss = '說西班牙語' WHERE question_id = 'R7161' AND idx = 0;
UPDATE question_options SET text = 'Taking photographs', gloss = '攝影' WHERE question_id = 'R7161' AND idx = 1;
UPDATE question_options SET text = 'Guiding tours', gloss = '導覽' WHERE question_id = 'R7161' AND idx = 2;
UPDATE question_options SET text = 'Driving a truck', gloss = '開卡車' WHERE question_id = 'R7161' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What did Ms. Torres most likely send with her résumé?', translation = '問：Torres 女士隨履歷最可能附上什麼？答：雜誌文章。', why = '廣告要求 two samples of your writing，她的工作是在 Daily Table 雜誌寫文章，信中又說 Your articles made the whole office hungry。', key_point = 'samples of your writing = articles from a magazine', answer = 2, level = 5 WHERE id = 'R7162';
UPDATE question_options SET text = 'A letter from a museum', gloss = '博物館的信' WHERE question_id = 'R7162' AND idx = 0;
UPDATE question_options SET text = 'A video of a food fair', gloss = '美食展影片' WHERE question_id = 'R7162' AND idx = 1;
UPDATE question_options SET text = 'Articles from a magazine', gloss = '雜誌文章' WHERE question_id = 'R7162' AND idx = 2;
UPDATE question_options SET text = 'Slides about a company', gloss = '介紹公司的投影片' WHERE question_id = 'R7162' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What part of the interview might be difficult for Ms. Torres?', translation = '問：面試的哪個部分對 Torres 女士可能比較難？答：用中文交談。', why = '信中說部分面試會用中文，而履歷上她的 Mandarin 是 intermediate（中級），不像英語和西班牙語那麼流利。', key_point = 'intermediate：對照 fluent，程度較低', answer = 3, level = 5 WHERE id = 'R7163';
UPDATE question_options SET text = 'Showing her driver''s license', gloss = '出示駕照' WHERE question_id = 'R7163' AND idx = 0;
UPDATE question_options SET text = 'Discussing an advertisement', gloss = '討論廣告' WHERE question_id = 'R7163' AND idx = 1;
UPDATE question_options SET text = 'Answering questions about food', gloss = '回答食物相關問題' WHERE question_id = 'R7163' AND idx = 2;
UPDATE question_options SET text = 'Speaking in Mandarin', gloss = '用中文交談' WHERE question_id = 'R7163' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What is Ms. Torres told about the building?', translation = '問：Torres 女士得知大樓的什麼事？答：她不該走正門。', why = 'the front door is locked. Please use the side entrance，要走側門並走樓梯。', key_point = 'the front door = the main entrance', answer = 2, level = 3 WHERE id = 'R7164';
UPDATE question_options SET text = 'She should take the elevator.', gloss = '她應該搭電梯。' WHERE question_id = 'R7164' AND idx = 0;
UPDATE question_options SET text = 'It is closed on Fridays.', gloss = '星期五不開放。' WHERE question_id = 'R7164' AND idx = 1;
UPDATE question_options SET text = 'She should not use the main entrance.', gloss = '她不該走正門。' WHERE question_id = 'R7164' AND idx = 2;
UPDATE question_options SET text = 'It has recently been sold.', gloss = '最近被賣掉了。' WHERE question_id = 'R7164' AND idx = 3;
UPDATE question_groups SET stimulus = '[Advertisement]
TechStore Anniversary Sale
November 18–24, in stores and online

• Laptops: twenty percent off all models
• Wireless headphones: buy one, get a second pair at half price
• Tablets: $50 off, plus a free cover
• Smart watches: free strap with every purchase

Sale prices cannot be combined with student discounts or gift coupons. Online orders over $100 are delivered free; for smaller orders, delivery is $8. Items bought during the sale may be exchanged within thirty days, but refunds are available only for unopened products. Members of the TechStore Club also receive a one-year extension of the maker''s warranty on anything they buy this week.

[Order Confirmation]
Order number: 90417
Customer: Alex Morgan (TechStore Club member since 2021)
Order date: November 20

2 × SoundPeak wireless headphones (black): $120.00
1 × Tablet cover, 10-inch (gray): $18.00
Delivery: free
Total: $138.00

Expected delivery: November 23
You can change or cancel your order until it is packed. You will receive a message when this happens.

[Online Chat]
November 25

Alex: Hi, my order number is 90417. My headphones arrived on time, and they sound great. But one pair was meant for my sister, and she already has the same ones. Can I send that pair back for my money?
Support (Dana): Hello, Alex. Has the box been opened?
Alex: Yes, I''m afraid so. I checked that both pairs were working before I wrapped them.
Support (Dana): I see. Then I can''t offer what you asked for, but you have another option. Would your sister like a different product of the same value?
Alex: Maybe. She did say she needed a speaker for her kitchen.
Support (Dana): We have several at that price. I can e-mail you a link with the choices. Just return the headphones to any of our stores, or use the label I''ll attach.
Alex: That would be great. How long do I have?
Support (Dana): Thirty days from the day you placed the order.
Alex: Perfect. One more thing. The cover is slightly too small for my tablet. It''s still sealed, though.
Support (Dana): In that case, you can choose either a refund or a larger one.' WHERE id = 'R7-42';
UPDATE questions SET topic = 'Part 7・三篇計算', stem = 'What is the regular price of one pair of SoundPeak headphones?', translation = '問：一副 SoundPeak 耳機的原價是多少？答：80 美元。', why = '廣告說第二副半價，訂單上兩副共 120 美元。一副原價加半價等於 1.5 倍，120 ÷ 1.5 = 80。', key_point = '三篇計算：buy one, get a second at half price → 總價 ÷ 1.5', answer = 1, level = 5 WHERE id = 'R7165';
UPDATE question_options SET text = '$60', gloss = '60 美元' WHERE question_id = 'R7165' AND idx = 0;
UPDATE question_options SET text = '$80', gloss = '80 美元' WHERE question_id = 'R7165' AND idx = 1;
UPDATE question_options SET text = '$100', gloss = '100 美元' WHERE question_id = 'R7165' AND idx = 2;
UPDATE question_options SET text = '$120', gloss = '120 美元' WHERE question_id = 'R7165' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What is suggested about Mr. Morgan''s headphones?', translation = '問：關於 Morgan 先生的耳機，可以推知什麼？答：保固會比一般更長。', why = '廣告說會員在活動期間購買，保固延長一年；訂單上寫他是 TechStore Club member，11 月 20 日下單，也在活動期間。', key_point = 'a one-year extension of the maker''s warranty = a longer warranty', answer = 0, level = 5 WHERE id = 'R7166';
UPDATE question_options SET text = 'Their warranty will last longer than usual.', gloss = '保固會比一般更長。' WHERE question_id = 'R7166' AND idx = 0;
UPDATE question_options SET text = 'They were bought at a TechStore branch.', gloss = '是在 TechStore 分店買的。' WHERE question_id = 'R7166' AND idx = 1;
UPDATE question_options SET text = 'They were delivered later than expected.', gloss = '比預期晚送達。' WHERE question_id = 'R7166' AND idx = 2;
UPDATE question_options SET text = 'They are a different color from his order.', gloss = '顏色與訂單不同。' WHERE question_id = 'R7166' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'Why is Mr. Morgan unable to get a refund for the headphones?', translation = '問：Morgan 先生為什麼不能退耳機的錢？答：他打開了包裝。', why = '廣告說 refunds are available only for unopened products，他在對話中承認盒子開過了。', key_point = 'unopened products：開封後只能換貨', answer = 3, level = 4 WHERE id = 'R7167';
UPDATE question_options SET text = 'He lost his receipt.', gloss = '他弄丟收據。' WHERE question_id = 'R7167' AND idx = 0;
UPDATE question_options SET text = 'He waited more than thirty days.', gloss = '他等了超過三十天。' WHERE question_id = 'R7167' AND idx = 1;
UPDATE question_options SET text = 'He used a gift coupon.', gloss = '他用了禮券。' WHERE question_id = 'R7167' AND idx = 2;
UPDATE question_options SET text = 'He opened the package.', gloss = '他打開了包裝。' WHERE question_id = 'R7167' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What will Dana send to Mr. Morgan?', translation = '問：Dana 會寄什麼給 Morgan 先生？答：產品清單。', why = 'I can e-mail you a link with the choices，也就是同價位產品的選項清單。', key_point = 'a link with the choices = a list of products', answer = 1, level = 4 WHERE id = 'R7168';
UPDATE question_options SET text = 'A new pair of headphones', gloss = '一副新耳機' WHERE question_id = 'R7168' AND idx = 0;
UPDATE question_options SET text = 'A list of products', gloss = '產品清單' WHERE question_id = 'R7168' AND idx = 1;
UPDATE question_options SET text = 'A coupon for his sister', gloss = '給他姊妹的優惠券' WHERE question_id = 'R7168' AND idx = 2;
UPDATE question_options SET text = 'A map of store locations', gloss = '分店位置圖' WHERE question_id = 'R7168' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What is true about the tablet cover?', translation = '問：關於平板保護套，何者正確？答：Morgan 先生可以退費。', why = '保護套還沒拆封（still sealed），符合未拆封可退費的規定，Dana 也說可以選 refund。訂單上是他花 18 美元買的，不是贈品。', key_point = 'still sealed = unopened', answer = 0, level = 5 WHERE id = 'R7169';
UPDATE question_options SET text = 'Mr. Morgan can get his money back for it.', gloss = 'Morgan 先生可以退費。' WHERE question_id = 'R7169' AND idx = 0;
UPDATE question_options SET text = 'It was damaged while being delivered.', gloss = '運送時損壞。' WHERE question_id = 'R7169' AND idx = 1;
UPDATE question_options SET text = 'It must be exchanged before November 24.', gloss = '必須在 11 月 24 日前換貨。' WHERE question_id = 'R7169' AND idx = 2;
UPDATE question_options SET text = 'It was a free gift with a tablet he bought.', gloss = '是買平板的贈品。' WHERE question_id = 'R7169' AND idx = 3;
UPDATE question_groups SET stimulus = '[Notice]
Westside Library — Summer Program

The library will hold free workshops for adults and children throughout July. Places are limited, so please sign up at the front desk or on our Web site. Registration opens on June 15 for holders of a Westside Library card and on June 22 for everyone else.

Each person may register for up to two workshops. If a workshop is full, you can add your name to the waiting list, and we will call you if a place becomes free. Children under eight must be accompanied by an adult.

The second-floor reading room will be closed throughout the month while new lights are installed.

[Schedule]
July Workshops (all begin at 2 P.M.)

Saturday, July 6 — Make Your Own Comic Book (ages 8–14) — Room 1 — 20 places
Saturday, July 13 — Growing Herbs at Home (adults) — Garden — 15 places
Saturday, July 20 — Family Story Time with Music (all ages) — Room 1 — 30 places
Saturday, July 27 — Repair Your Own Clothes (adults) — Room 3 — 12 places

Materials are provided for all workshops except July 27. For that session, please bring one item that you would like to fix.

[E-mail]
To: programs@westsidelibrary.example
From: Karen Olsen
Date: June 17
Subject: Summer workshops

Hello,

I registered online this morning for the herb workshop and for the family story time, which I will attend with my son, Ben. He is six. Both registrations were accepted, and I received a confirmation for each.

However, I have since learned that my sister''s wedding will be held on the afternoon of July 13, so I need to give up my place that day. I hope that someone on your waiting list will enjoy it. I would like to take the clothing workshop instead. Your Web site says that it is already full. Could you please add me to the list for it? My mobile number is 555-0148, and I can come even if you call at the last minute.

I would also like to offer some help. I play the guitar and used to teach music at an elementary school. If the person leading the story time would like someone to play along, I would be delighted to do so.

Thank you for organizing these events. Ben has been talking about them all week.

Best wishes,
Karen Olsen' WHERE id = 'R7-43';
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What is suggested about Ms. Olsen?', translation = '問：關於 Olsen 女士，可以推知什麼？答：她有 Westside 圖書館借閱證。', why = '她 6 月 17 日就報名成功，而沒有借閱證的人要到 6 月 22 日才能報名，所以她一定有借閱證。教音樂是 used to，過去的事。', key_point = '三篇推論：報名日期對照資格', answer = 2, level = 5 WHERE id = 'R7170';
UPDATE question_options SET text = 'She registered at the front desk.', gloss = '她在櫃檯報名。' WHERE question_id = 'R7170' AND idx = 0;
UPDATE question_options SET text = 'She works at an elementary school.', gloss = '她在小學工作。' WHERE question_id = 'R7170' AND idx = 1;
UPDATE question_options SET text = 'She has a Westside Library card.', gloss = '她有 Westside 圖書館借閱證。' WHERE question_id = 'R7170' AND idx = 2;
UPDATE question_options SET text = 'She has attended a workshop before.', gloss = '她以前參加過工作坊。' WHERE question_id = 'R7170' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇對照', stem = 'Which workshop does Ms. Olsen want to cancel?', translation = '問：Olsen 女士想取消哪個工作坊？答：在家種香草。', why = '妹妹婚禮在 7 月 13 日，課程表上那天是 Growing Herbs at Home。', key_point = 'give up my place = cancel', answer = 3, level = 5 WHERE id = 'R7171';
UPDATE question_options SET text = 'Repair Your Own Clothes', gloss = '自己補衣服' WHERE question_id = 'R7171' AND idx = 0;
UPDATE question_options SET text = 'Make Your Own Comic Book', gloss = '自製漫畫書' WHERE question_id = 'R7171' AND idx = 1;
UPDATE question_options SET text = 'Family Story Time with Music', gloss = '音樂親子故事' WHERE question_id = 'R7171' AND idx = 2;
UPDATE question_options SET text = 'Growing Herbs at Home', gloss = '在家種香草' WHERE question_id = 'R7171' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇對照', stem = 'What will Ms. Olsen need to do if she attends the July 27 workshop?', translation = '問：如果參加 7 月 27 日的工作坊，Olsen 女士需要做什麼？答：帶一件衣物。', why = '課程表說 7 月 27 日要 bring one item that you would like to fix，而這堂是補衣服，所以要帶一件衣物。', key_point = 'one item that you would like to fix = a piece of clothing', answer = 1, level = 5 WHERE id = 'R7172';
UPDATE question_options SET text = 'Come with her son', gloss = '和兒子一起來' WHERE question_id = 'R7172' AND idx = 0;
UPDATE question_options SET text = 'Bring a piece of clothing', gloss = '帶一件衣物' WHERE question_id = 'R7172' AND idx = 1;
UPDATE question_options SET text = 'Pay for her materials', gloss = '付材料費' WHERE question_id = 'R7172' AND idx = 2;
UPDATE question_options SET text = 'Arrive before 2 P.M.', gloss = '下午兩點前到' WHERE question_id = 'R7172' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'Why must Ms. Olsen be present at the story time?', translation = '問：Olsen 女士為什麼必須陪同參加故事時間？答：她兒子年紀太小，不能單獨參加。', why = '公告說 Children under eight must be accompanied by an adult，Ben 六歲。', key_point = 'be accompanied by an adult = cannot go alone', answer = 2, level = 4 WHERE id = 'R7173';
UPDATE question_options SET text = 'She is in charge of the instruments.', gloss = '她負責樂器。' WHERE question_id = 'R7173' AND idx = 0;
UPDATE question_options SET text = 'Her son cannot read yet.', gloss = '她兒子還不識字。' WHERE question_id = 'R7173' AND idx = 1;
UPDATE question_options SET text = 'Her son is too young to go alone.', gloss = '她兒子年紀太小，不能單獨參加。' WHERE question_id = 'R7173' AND idx = 2;
UPDATE question_options SET text = 'She is leading the session.', gloss = '她負責帶領活動。' WHERE question_id = 'R7173' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What does Ms. Olsen offer to do?', translation = '問：Olsen 女士主動提議做什麼？答：演奏音樂。', why = '她會彈吉他，說 If the person leading the story time would like someone to play along, I would be delighted。', key_point = 'play along = perform music', answer = 0, level = 4 WHERE id = 'R7174';
UPDATE question_options SET text = 'Perform music', gloss = '演奏音樂' WHERE question_id = 'R7174' AND idx = 0;
UPDATE question_options SET text = 'Call people on a list', gloss = '打電話給名單上的人' WHERE question_id = 'R7174' AND idx = 1;
UPDATE question_options SET text = 'Teach a sewing class', gloss = '教縫紉課' WHERE question_id = 'R7174' AND idx = 2;
UPDATE question_options SET text = 'Install some lights', gloss = '安裝燈具' WHERE question_id = 'R7174' AND idx = 3;
UPDATE question_groups SET stimulus = '[Company Policy]
Delvin Engineering — Travel Policy (revised January)

1. Trips must be approved by a department manager at least two weeks before departure.
2. Employees should travel in economy class. Business class may be booked for flights of more than eight hours.
3. The company will pay for hotels up to $150 per night. In Tokyo, London, and New York, the limit is $220.
4. Meals are covered up to $60 per day. Receipts are required for any single expense over $25.
5. Expense forms must be submitted to the finance office within ten days of returning. Late forms will be paid the following month.

Exceptions to these rules must be approved in writing by the finance director, Martin Cole.

[Request Form]
Name: Aisha Rahman
Department: Product Design
Destination: Tokyo, Japan
Purpose: Meetings with Kitamura Motors; visit to its testing center
Departure: March 11     Return: March 15
Flight: economy class, 3 hours 30 minutes, $410
Hotel: Hotel Sakura Garden, 4 nights at $240 per night
Date submitted: February 20
Manager''s approval: Robert Vance, February 21

[E-mail]
To: Aisha Rahman
From: Martin Cole
Date: February 23
Subject: Your trip in March

Dear Aisha,

Robert has passed your travel request on to me because one item needs my signature. I understand that Kitamura Motors recommended the hotel and that it is a five-minute walk from its testing center. Since you will have to be there by seven every morning, I agree that staying nearby makes sense, and it will save the cost of taxis. I am therefore happy to approve the rate for this trip.

Please note that breakfast is included in the room price, so it should not appear on your expense form. I would also remind you to collect receipts for any larger purchases. Last month, several claims had to be returned because receipts were missing.

The finance office will be closed from March 25 to March 27 while we change to a new accounting system. Please do not leave your form until the last moment. If it reaches us by March 22, you will be paid at the end of that month.

I hope the meetings go well.

Regards,
Martin Cole
Finance Director' WHERE id = 'R7-44';
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'Why did the request need Mr. Cole''s approval?', translation = '問：這份申請為什麼需要 Cole 先生核准？答：飯店費用超過上限。', why = '規定東京的飯店上限是每晚 220 美元，申請單上是 240 美元，超出部分要財務主管書面核准。申請在出發前兩週以上送出，主管也已核准。', key_point = '三篇整合：規定上限＋申請金額＋核准信', answer = 3, level = 5 WHERE id = 'R7175';
UPDATE question_options SET text = 'The trip was not approved by a manager.', gloss = '出差沒有經過主管核准。' WHERE question_id = 'R7175' AND idx = 0;
UPDATE question_options SET text = 'The request was submitted too late.', gloss = '申請太晚送出。' WHERE question_id = 'R7175' AND idx = 1;
UPDATE question_options SET text = 'The flight is longer than eight hours.', gloss = '飛行超過八小時。' WHERE question_id = 'R7175' AND idx = 2;
UPDATE question_options SET text = 'The hotel costs more than the limit.', gloss = '飯店費用超過上限。' WHERE question_id = 'R7175' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇計算', stem = 'By how much per night was Ms. Rahman''s hotel budget exceeded?', translation = '問：Rahman 女士的飯店每晚超出預算多少？答：20 美元。', why = '東京的上限是 220，不是一般的 150。240 − 220 = 20。選 90 是用錯上限。', key_point = '先確認適用哪一條規定，再計算', answer = 0, level = 5 WHERE id = 'R7176';
UPDATE question_options SET text = '$20', gloss = '20 美元' WHERE question_id = 'R7176' AND idx = 0;
UPDATE question_options SET text = '$60', gloss = '60 美元' WHERE question_id = 'R7176' AND idx = 1;
UPDATE question_options SET text = '$70', gloss = '70 美元' WHERE question_id = 'R7176' AND idx = 2;
UPDATE question_options SET text = '$90', gloss = '90 美元' WHERE question_id = 'R7176' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What reason does Mr. Cole give for allowing the request?', translation = '問：Cole 先生允許這項申請的理由是什麼？答：飯店位置方便。', why = '飯店離測試中心走路五分鐘，又可省計程車費，所以 staying nearby makes sense。', key_point = 'a five-minute walk from = in a convenient location', answer = 1, level = 4 WHERE id = 'R7177';
UPDATE question_options SET text = 'The client will pay part of the bill.', gloss = '客戶會付部分費用。' WHERE question_id = 'R7177' AND idx = 0;
UPDATE question_options SET text = 'The hotel is in a convenient location.', gloss = '飯店位置方便。' WHERE question_id = 'R7177' AND idx = 1;
UPDATE question_options SET text = 'No other rooms are available.', gloss = '沒有其他房間。' WHERE question_id = 'R7177' AND idx = 2;
UPDATE question_options SET text = 'The hotel offers a company discount.', gloss = '飯店提供公司折扣。' WHERE question_id = 'R7177' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What should Ms. Rahman NOT include on her expense form?', translation = '問：Rahman 女士不該在報帳單上列出什麼？答：飯店早餐。', why = '信中說 breakfast is included in the room price, so it should not appear on your expense form。晚餐 30 美元在每日 60 美元內，附收據即可。', key_point = 'should not appear on your expense form = should not be included', answer = 0, level = 5 WHERE id = 'R7178';
UPDATE question_options SET text = 'Breakfast at the hotel', gloss = '飯店早餐' WHERE question_id = 'R7178' AND idx = 0;
UPDATE question_options SET text = 'Her flight to Tokyo', gloss = '飛東京的機票' WHERE question_id = 'R7178' AND idx = 1;
UPDATE question_options SET text = 'Her hotel room', gloss = '飯店房間' WHERE question_id = 'R7178' AND idx = 2;
UPDATE question_options SET text = 'A dinner costing $30', gloss = '30 美元的晚餐' WHERE question_id = 'R7178' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'What is suggested about the finance office?', translation = '問：關於財務部門，可以推知什麼？答：最近退回一些報帳。', why = 'Last month, several claims had to be returned because receipts were missing。三月關閉是為了換會計系統，不是搬家。', key_point = 'claims had to be returned = claims were rejected', answer = 3, level = 4 WHERE id = 'R7179';
UPDATE question_options SET text = 'It is moving to a new building.', gloss = '要搬到新大樓。' WHERE question_id = 'R7179' AND idx = 0;
UPDATE question_options SET text = 'It pays employees every two weeks.', gloss = '每兩週付款給員工。' WHERE question_id = 'R7179' AND idx = 1;
UPDATE question_options SET text = 'It will hire a new director in March.', gloss = '三月會聘新主管。' WHERE question_id = 'R7179' AND idx = 2;
UPDATE question_options SET text = 'It recently rejected some claims.', gloss = '最近退回一些報帳。' WHERE question_id = 'R7179' AND idx = 3;
UPDATE question_groups SET stimulus = '[Notice]
PowerFit Gym — Important Information for Members

PowerFit''s downtown branch will close for improvements from May 1 to May 31. The changing rooms will be rebuilt, and a second studio will be added so that we can offer more classes.

During this time, members of the downtown branch may use our riverside branch at no extra cost. The riverside branch is open from 6 A.M. to 10 P.M. and has a swimming pool, but it offers fewer evening classes. Members who prefer to pause their membership may do so without a fee by writing to us before April 25.

When we reopen on June 1, our prices will change as shown on the new price list. Members who pay for a full year before that date will keep the current price.

[Price List]
PowerFit Gym — Monthly Prices from June 1

Basic (gym only, weekdays before 4 P.M.): $30 (now $28)
Standard (gym at all times): $48 (now $42)
Plus (gym and all classes): $65 (now $58)
Family (two adults and up to three children, gym and all classes): $120 (now $110)

Pay for twelve months in advance and receive one month free.
Towel service: $5 per month. Lockers: $8 per month.

[E-mail]
To: members@powerfit.example
From: David Osei
Date: April 22
Subject: My membership

Hello,

I have been a member of the downtown branch for almost three years. I work near the gym and usually come to the yoga and cycling classes after I leave the office at six. I have looked at the timetable for the riverside branch, and there is nothing after five except swimming. It would also take me forty minutes to get there, so I would like to stop my membership for the month of May and start again when you reopen.

I would also like to pay for a whole year now. Could you confirm that I would be charged the present price, and that the free month applies as well? I have rented a locker since January, and I would like to keep it.

Finally, my wife is thinking of joining. She only wants to use the gym, but she works from home and can come at any time of the day. If she joined in June, which type of membership would be the cheapest for her? We do not have children, so I do not think the family plan would suit us.

Thank you,
David Osei' WHERE id = 'R7-45';
UPDATE questions SET topic = 'Part 7・細節', stem = 'What will be added to the downtown branch?', translation = '問：市中心分店會增加什麼？答：上課用的教室。', why = 'a second studio will be added so that we can offer more classes。游泳池在 riverside 分店。', key_point = 'a second studio = another room for classes', answer = 1, level = 3 WHERE id = 'R7180';
UPDATE question_options SET text = 'A swimming pool', gloss = '游泳池' WHERE question_id = 'R7180' AND idx = 0;
UPDATE question_options SET text = 'A room for classes', gloss = '上課用的教室' WHERE question_id = 'R7180' AND idx = 1;
UPDATE question_options SET text = 'A shop for members', gloss = '會員商店' WHERE question_id = 'R7180' AND idx = 2;
UPDATE question_options SET text = 'A parking area', gloss = '停車場' WHERE question_id = 'R7180' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What type of membership does Mr. Osei most likely have?', translation = '問：Osei 先生最可能是哪種會員？答：Plus 方案。', why = '他下班後上瑜伽和飛輪課，價目表中只有 Plus 和 Family 包含 all classes，而他說家庭方案不適合他們，所以是 Plus。', key_point = 'gym and all classes：對照他上的課', answer = 2, level = 5 WHERE id = 'R7181';
UPDATE question_options SET text = 'Family', gloss = 'Family 方案' WHERE question_id = 'R7181' AND idx = 0;
UPDATE question_options SET text = 'Standard', gloss = 'Standard 方案' WHERE question_id = 'R7181' AND idx = 1;
UPDATE question_options SET text = 'Plus', gloss = 'Plus 方案' WHERE question_id = 'R7181' AND idx = 2;
UPDATE question_options SET text = 'Basic', gloss = 'Basic 方案' WHERE question_id = 'R7181' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What is true about Mr. Osei''s request to stop his membership in May?', translation = '問：關於 Osei 先生五月暫停會籍的請求，何者正確？答：提出的時間來得及。', why = '公告說 4 月 25 日以前來信可免費暫停，他 4 月 22 日寫信，所以來得及也不用付費。', key_point = 'before April 25：對照信件日期', answer = 3, level = 5 WHERE id = 'R7182';
UPDATE question_options SET text = 'It cannot be accepted.', gloss = '無法接受。' WHERE question_id = 'R7182' AND idx = 0;
UPDATE question_options SET text = 'It will cost him a fee.', gloss = '他要付手續費。' WHERE question_id = 'R7182' AND idx = 1;
UPDATE question_options SET text = 'It must be made in person.', gloss = '必須親自辦理。' WHERE question_id = 'R7182' AND idx = 2;
UPDATE question_options SET text = 'It was made in time.', gloss = '提出的時間來得及。' WHERE question_id = 'R7182' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇對照', stem = 'What would Mr. Osei''s wife probably pay each month if she chose the cheapest suitable plan?', translation = '問：如果選最便宜又適合的方案，Osei 先生的太太每月大概付多少？答：30 美元。', why = '她只用健身房，又在家工作、白天都能去，所以 Basic（平日下午 4 點前）就夠。她六月才加入，要看新價格 30 美元，不是現在的 28 美元。', key_point = '三篇對照：需求 → 方案 → 生效日期的價格', answer = 1, level = 5 WHERE id = 'R7183';
UPDATE question_options SET text = '$28', gloss = '28 美元' WHERE question_id = 'R7183' AND idx = 0;
UPDATE question_options SET text = '$30', gloss = '30 美元' WHERE question_id = 'R7183' AND idx = 1;
UPDATE question_options SET text = '$48', gloss = '48 美元' WHERE question_id = 'R7183' AND idx = 2;
UPDATE question_options SET text = '$65', gloss = '65 美元' WHERE question_id = 'R7183' AND idx = 3;
UPDATE questions SET topic = 'Part 7・推論', stem = 'Why does Mr. Osei not want to use the riverside branch?', translation = '問：Osei 先生為什麼不想去 riverside 分店？答：他有空的時間沒有適合的課。', why = '他六點下班後才有空，而那裡 there is nothing after five except swimming，而且路程要四十分鐘。分店開到晚上十點，也不另外收費。', key_point = 'nothing after five except swimming = no suitable classes', answer = 1, level = 4 WHERE id = 'R7184';
UPDATE question_options SET text = 'It closes before he finishes work.', gloss = '在他下班前就關門。' WHERE question_id = 'R7184' AND idx = 0;
UPDATE question_options SET text = 'It has no suitable classes when he is free.', gloss = '他有空的時間沒有適合的課。' WHERE question_id = 'R7184' AND idx = 1;
UPDATE question_options SET text = 'It does not have any lockers.', gloss = '沒有置物櫃。' WHERE question_id = 'R7184' AND idx = 2;
UPDATE question_options SET text = 'It charges more than the downtown branch.', gloss = '收費比市中心分店高。' WHERE question_id = 'R7184' AND idx = 3;
UPDATE question_groups SET stimulus = '[Announcement]
Future Leaders Scholarship

The Marlow Foundation will award ten scholarships of $5,000 each to university students who have made a difference in their communities. Applicants must be in their second or third year of study and have an average grade of at least 3.2.

Applications must include:
• a personal statement of no more than 500 words
• an official record of grades
• two letters of recommendation, at least one of them from a professor

The deadline is March 31. Twenty finalists will be invited to an interview in the week of May 6, and the winners will be announced on May 20. Students who have won the award before may not apply again.

[Cover Letter]
March 24

Dear Members of the Committee,

I am a second-year student of environmental science at Kingsley University, and I would like to apply for the Future Leaders Scholarship.

Two years ago, I noticed how much food was thrown away each evening by the cafés near my campus. With three friends, I started a project called Second Serving. We now collect unsold meals from eleven cafés and take them to a shelter for homeless people. Last year we delivered more than nine thousand meals.

If I receive the award, I plan to spend part of it on a small refrigerated van, as we currently make our deliveries by bicycle.

My statement and grades are enclosed. My professor, Dr. Helen Marsh, and the manager of the shelter, Mr. Luis Ortega, have kindly agreed to write on my behalf and will send their letters directly to you.

Yours faithfully,
Grace Adeyemi

[E-mail]
To: Grace Adeyemi
From: Simon Clarke, Marlow Foundation
Date: April 12
Subject: Your application

Dear Ms. Adeyemi,

Thank you for your application. The committee was moved by your description of Second Serving, and I am pleased to tell you that you are one of our finalists.

We have received everything we need except the letter from Dr. Marsh. Mr. Ortega''s reached us on March 29. As you have met all of the other requirements, we are willing to wait, but we must have it by April 26. Could you please remind her?

Your interview will take place at our office on May 8 at 11 A.M. Three members of the committee will ask you about your project and your plans. You are welcome to bring photographs. We will pay for your train ticket, so please keep your receipt.

Kind regards,
Simon Clarke' WHERE id = 'R7-46';
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What is suggested about Ms. Adeyemi''s grades?', translation = '問：關於 Adeyemi 女士的成績，可以推知什麼？答：平均在 3.2 以上。', why = '公告要求平均至少 3.2；信中說除了一封推薦信，她 met all of the other requirements，所以成績符合標準。', key_point = 'at least 3.2 = 3.2 or higher', answer = 2, level = 5 WHERE id = 'R7185';
UPDATE question_options SET text = 'They have improved since last year.', gloss = '比去年進步。' WHERE question_id = 'R7185' AND idx = 0;
UPDATE question_options SET text = 'They have not been received yet.', gloss = '還沒收到。' WHERE question_id = 'R7185' AND idx = 1;
UPDATE question_options SET text = 'Her average is 3.2 or higher.', gloss = '平均在 3.2 以上。' WHERE question_id = 'R7185' AND idx = 2;
UPDATE question_options SET text = 'They were sent by Mr. Ortega.', gloss = '由 Ortega 先生寄出。' WHERE question_id = 'R7185' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇整合', stem = 'Why is Dr. Marsh''s letter necessary?', translation = '問：Marsh 博士的推薦信為什麼必要？答：至少一封推薦信要來自教授。', why = '公告要求兩封推薦信，at least one of them from a professor。Ortega 先生是收容所主管，不是教授；他的信 3 月 29 日就到了，沒有逾期。', key_point = '三篇整合：公告的條件＋信中的推薦人身分＋缺少的文件', answer = 0, level = 5 WHERE id = 'R7186';
UPDATE question_options SET text = 'One recommendation must be from a professor.', gloss = '至少一封推薦信要來自教授。' WHERE question_id = 'R7186' AND idx = 0;
UPDATE question_options SET text = 'She has to confirm the number of meals delivered.', gloss = '她必須確認送餐數量。' WHERE question_id = 'R7186' AND idx = 1;
UPDATE question_options SET text = 'She is a member of the Marlow Foundation.', gloss = '她是 Marlow 基金會成員。' WHERE question_id = 'R7186' AND idx = 2;
UPDATE question_options SET text = 'Mr. Ortega''s letter arrived after the deadline.', gloss = 'Ortega 先生的信逾期。' WHERE question_id = 'R7186' AND idx = 3;
UPDATE questions SET topic = 'Part 7・細節', stem = 'What does Ms. Adeyemi plan to buy?', translation = '問：Adeyemi 女士打算買什麼？答：車輛。', why = 'I plan to spend part of it on a small refrigerated van（小型冷藏車）。腳踏車是目前的送餐方式。', key_point = 'a small refrigerated van = a vehicle', answer = 2, level = 4 WHERE id = 'R7187';
UPDATE question_options SET text = 'A bicycle', gloss = '腳踏車' WHERE question_id = 'R7187' AND idx = 0;
UPDATE question_options SET text = 'A camera', gloss = '相機' WHERE question_id = 'R7187' AND idx = 1;
UPDATE question_options SET text = 'A vehicle', gloss = '車輛' WHERE question_id = 'R7187' AND idx = 2;
UPDATE question_options SET text = 'Some meals', gloss = '一些餐點' WHERE question_id = 'R7187' AND idx = 3;
UPDATE questions SET topic = 'Part 7・字彙', stem = 'In the e-mail, the word "moved" in paragraph 1 is closest in meaning to', translation = '問：電子郵件第一段的 moved 意思最接近哪個字？答：感動。', why = 'The committee was moved by your description 是「委員會被你的描述感動」，所以選 touched。', key_point = 'moved by your description = touched by your description', answer = 0, level = 4 WHERE id = 'R7188';
UPDATE question_options SET text = 'touched', gloss = '感動' WHERE question_id = 'R7188' AND idx = 0;
UPDATE question_options SET text = 'changed', gloss = '改變' WHERE question_id = 'R7188' AND idx = 1;
UPDATE question_options SET text = 'relocated', gloss = '搬遷' WHERE question_id = 'R7188' AND idx = 2;
UPDATE question_options SET text = 'carried', gloss = '搬運' WHERE question_id = 'R7188' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'When will Ms. Adeyemi learn whether she has won?', translation = '問：Adeyemi 女士什麼時候會知道是否得獎？答：5 月 20 日。', why = '5 月 8 日是面試，得獎名單依公告在 5 月 20 日公布。4 月 26 日是補推薦信的期限。', key_point = '三篇日期很多，先確認每個日期代表什麼', answer = 3, level = 5 WHERE id = 'R7189';
UPDATE question_options SET text = 'On April 26', gloss = '4 月 26 日' WHERE question_id = 'R7189' AND idx = 0;
UPDATE question_options SET text = 'On May 6', gloss = '5 月 6 日' WHERE question_id = 'R7189' AND idx = 1;
UPDATE question_options SET text = 'On May 8', gloss = '5 月 8 日' WHERE question_id = 'R7189' AND idx = 2;
UPDATE question_options SET text = 'On May 20', gloss = '5 月 20 日' WHERE question_id = 'R7189' AND idx = 3;
UPDATE question_groups SET stimulus = '[Notice]
Metro Transit — Changes to Route 8
June 3 to June 21

Because of repairs to Harbor Bridge, Route 8 buses will not cross the river during this period. Buses from the north will end at Market Square, and the stops at Harbor Bridge, City Aquarium, and South Pier will not be served.

Passengers traveling to the south side may take the free shuttle boat from the Market Square dock. It leaves every twenty minutes from 7 A.M. to 8 P.M. and takes ten minutes to reach South Pier. Bicycles are not allowed on the boat.

Monthly passes for June will be sold at half price. Passengers who have already bought one can ask for the difference at any ticket office.

[Timetable]
Route 8 — Temporary Morning Timetable (Monday to Friday)

Hill Road: 7:10, 7:40, 8:10, 8:40
University: 7:25, 7:55, 8:25, 8:55
City Library: 7:35, 8:05, 8:35, 9:05
Market Square: 7:50, 8:20, 8:50, 9:20

On weekends, buses run once an hour from 8:10 A.M.

[Text-Message Chain]
Wednesday, June 5

Ryan Cole (6:58 P.M.): Emma, are you still starting at the aquarium tomorrow? How are you getting there with the bridge closed?
Emma Price (7:01 P.M.): I was going to drive, but there''s nowhere to park. I''ll catch the 8:10 from Hill Road and then take the boat.
Ryan Cole (7:03 P.M.): When do they want you there?
Emma Price (7:04 P.M.): At nine fifteen, for a tour with the other new guides. It''s only a five-minute walk from South Pier.
Ryan Cole (7:06 P.M.): The boat can be crowded in the morning. I had to wait for the second one today. I''d get the bus before that if I were you.
Emma Price (7:08 P.M.): Really? Then I will. I don''t want to be late on my first day.
Ryan Cole (7:09 P.M.): By the way, did you buy a pass for this month?
Emma Price (7:10 P.M.): Yes, last Friday, before I heard about any of this. I paid the full $60.
Ryan Cole (7:12 P.M.): Then stop by a ticket office. You''ll be glad you did.' WHERE id = 'R7-47';
UPDATE questions SET topic = 'Part 7・細節', stem = 'What is indicated about the shuttle boat?', translation = '問：關於接駁船，文中提到什麼？答：可以免費搭乘。', why = 'free shuttle boat，免費。Bicycles are not allowed，營運時間是早上 7 點到晚上 8 點。', key_point = 'free = without paying', answer = 3, level = 3 WHERE id = 'R7190';
UPDATE question_options SET text = 'It runs all night.', gloss = '整晚行駛。' WHERE question_id = 'R7190' AND idx = 0;
UPDATE question_options SET text = 'It carries bicycles.', gloss = '可以載腳踏車。' WHERE question_id = 'R7190' AND idx = 1;
UPDATE question_options SET text = 'It stops at City Library.', gloss = '停靠市立圖書館。' WHERE question_id = 'R7190' AND idx = 2;
UPDATE question_options SET text = 'It can be used without paying.', gloss = '可以免費搭乘。' WHERE question_id = 'R7190' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇對照', stem = 'What time will Ms. Price most likely get on the bus?', translation = '問：Price 女士最可能幾點上公車？答：上午 7:40。', why = '她原本要搭 Hill Road 8:10 的班次，Ryan 建議搭前一班（the bus before that），她說 Then I will。時刻表上前一班是 7:40。', key_point = 'the bus before that：回時刻表找前一班', answer = 1, level = 5 WHERE id = 'R7191';
UPDATE question_options SET text = '7:10 A.M.', gloss = '上午 7:10' WHERE question_id = 'R7191' AND idx = 0;
UPDATE question_options SET text = '7:40 A.M.', gloss = '上午 7:40' WHERE question_id = 'R7191' AND idx = 1;
UPDATE question_options SET text = '8:10 A.M.', gloss = '上午 8:10' WHERE question_id = 'R7191' AND idx = 2;
UPDATE question_options SET text = '8:40 A.M.', gloss = '上午 8:40' WHERE question_id = 'R7191' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'When will Ms. Price most likely arrive at Market Square?', translation = '問：Price 女士最可能幾點到 Market Square？答：上午 8:20。', why = '7:40 從 Hill Road 出發的班次，在時刻表上 8:20 到 Market Square。8:50 是她原本那班的抵達時間。', key_point = '時刻表：同一班車看同一欄', answer = 1, level = 5 WHERE id = 'R7192';
UPDATE question_options SET text = 'At 7:50 A.M.', gloss = '上午 7:50' WHERE question_id = 'R7192' AND idx = 0;
UPDATE question_options SET text = 'At 8:20 A.M.', gloss = '上午 8:20' WHERE question_id = 'R7192' AND idx = 1;
UPDATE question_options SET text = 'At 8:50 A.M.', gloss = '上午 8:50' WHERE question_id = 'R7192' AND idx = 2;
UPDATE question_options SET text = 'At 9:20 A.M.', gloss = '上午 9:20' WHERE question_id = 'R7192' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇計算', stem = 'How much money can Ms. Price most likely get back?', translation = '問：Price 女士最可能拿回多少錢？答：30 美元。', why = '公告說六月月票半價，已購買的人可以退差額；她付了全額 60 美元，一半是 30 美元。', key_point = 'ask for the difference = get part of the money back', answer = 1, level = 5 WHERE id = 'R7193';
UPDATE question_options SET text = '$15', gloss = '15 美元' WHERE question_id = 'R7193' AND idx = 0;
UPDATE question_options SET text = '$30', gloss = '30 美元' WHERE question_id = 'R7193' AND idx = 1;
UPDATE question_options SET text = '$45', gloss = '45 美元' WHERE question_id = 'R7193' AND idx = 2;
UPDATE question_options SET text = '$60', gloss = '60 美元' WHERE question_id = 'R7193' AND idx = 3;
UPDATE questions SET topic = 'Part 7・三篇推論', stem = 'What is suggested about Ms. Price?', translation = '問：關於 Price 女士，可以推知什麼？答：她要開始新工作。', why = 'a tour with the other new guides 和 on my first day，表示她明天第一天到水族館當導覽員。', key_point = 'my first day = starting a new job', answer = 1, level = 4 WHERE id = 'R7194';
UPDATE question_options SET text = 'She sold her car last Friday.', gloss = '她上星期五賣了車。' WHERE question_id = 'R7194' AND idx = 0;
UPDATE question_options SET text = 'She is starting a new job.', gloss = '她要開始新工作。' WHERE question_id = 'R7194' AND idx = 1;
UPDATE question_options SET text = 'She lives near South Pier.', gloss = '她住在 South Pier 附近。' WHERE question_id = 'R7194' AND idx = 2;
UPDATE question_options SET text = 'She works for Metro Transit.', gloss = '她在 Metro Transit 工作。' WHERE question_id = 'R7194' AND idx = 3;
COMMIT;
