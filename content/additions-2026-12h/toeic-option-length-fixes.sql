-- Part 6 sentence-insertion items rewritten with real context clues; wrong options in
-- Parts 3, 4 and 7 lengthened so the answer no longer stands out by length.
-- Run after batches 1-7. Safe to run more than once. No audio changes.
BEGIN;
UPDATE question_options SET text = 'nearly', gloss = '幾乎' WHERE question_id = 'R626' AND idx = 0;
UPDATE question_options SET text = 'rarely', gloss = '很少' WHERE question_id = 'R626' AND idx = 1;
UPDATE question_options SET text = 'recently', gloss = '最近' WHERE question_id = 'R626' AND idx = 2;
UPDATE question_options SET text = 'shortly', gloss = '不久後' WHERE question_id = 'R626' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：We have ______ added several new services, including early-morning yoga classes.', translation = '我們最近新增了多項服務，包括清晨瑜伽課。', why = 'have added 是現在完成式，表示剛完成的事，搭配 recently（最近）。shortly 指「不久後」，要配未來式；nearly 是「幾乎」、rarely 是「很少」，都和後面列出的新服務不合。', key_point = 'have recently + p.p. = 最近已經…；shortly 配未來式', topic = 'Part 6・單字', answer = 2 WHERE id = 'R626';
UPDATE question_options SET text = 'For instance,', gloss = '舉例來說，' WHERE question_id = 'R627' AND idx = 0;
UPDATE question_options SET text = 'In addition,', gloss = '此外，' WHERE question_id = 'R627' AND idx = 1;
UPDATE question_options SET text = 'However,', gloss = '然而，' WHERE question_id = 'R627' AND idx = 2;
UPDATE question_options SET text = 'Therefore,', gloss = '因此，' WHERE question_id = 'R627' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：______ we value your membership and hope to see you continue your fitness journey with us.', translation = '此外，我們珍惜您的會員身分，希望能繼續陪伴您的健身之路。', why = '前句提供聯絡方式，本句補充表達重視會員，是遞進關係用 In addition；However 轉折、Therefore 因果、For instance 舉例都不合。', key_point = '補充資訊 → In addition', topic = 'Part 6・連接詞', answer = 1 WHERE id = 'R627';
UPDATE question_options SET text = 'continue', gloss = '繼續（原形）' WHERE question_id = 'R628' AND idx = 0;
UPDATE question_options SET text = 'continues', gloss = '繼續（第三人稱單數）' WHERE question_id = 'R628' AND idx = 1;
UPDATE question_options SET text = 'continued', gloss = '繼續（過去式／過去分詞）' WHERE question_id = 'R628' AND idx = 2;
UPDATE question_options SET text = 'continuation', gloss = '繼續（名詞）' WHERE question_id = 'R628' AND idx = 3;
UPDATE questions SET stem = '空格 (4)：We hope to see you ______ your fitness journey with us.', translation = '我們希望看到您和我們一起繼續健身之路。', why = 'see 是感官動詞，句型是 see + 人 + 原形動詞，所以用 continue。continues 是現在式動詞，不能放在受詞後；continued 表被動，後面不能再接受詞 your fitness journey；continuation 是名詞。', key_point = 'see + 人 + 原形動詞 = 看到某人做某事', topic = 'Part 6・文法', answer = 0 WHERE id = 'R628';
UPDATE question_options SET text = 'We believe these improvements will be worth the wait.', gloss = '我們相信這些改善值得等待。' WHERE question_id = 'R608' AND idx = 0;
UPDATE question_options SET text = 'They will remain open to the public during that time.', gloss = '那段期間它們會繼續對外開放。' WHERE question_id = 'R608' AND idx = 1;
UPDATE question_options SET text = 'However, the computer area will not be part of the project.', gloss = '不過，電腦區不在這次工程範圍內。' WHERE question_id = 'R608' AND idx = 2;
UPDATE question_options SET text = 'Please reserve them at the counter before August 1.', gloss = '請在 8 月 1 日前到櫃檯預約。' WHERE question_id = 'R608' AND idx = 3;
UPDATE questions SET stem = '空格 (4)：哪一句最適合放在此處？', translation = '我們相信這些改善值得等待。', why = '前兩句先為不便致歉，再介紹整修後的新設施，接著用 these improvements 統稱這些設施。新設施還沒完工，不能「繼續開放」或在 8 月 1 日前預約；前句明說有新的電腦區，所以也不能說不包含電腦區。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 0 WHERE id = 'R608';
UPDATE question_options SET text = 'To take advantage of this offer, visit our website today.', gloss = '想享有這項優惠，請今天就上我們的網站。' WHERE question_id = 'R616' AND idx = 0;
UPDATE question_options SET text = 'This fee will be charged again at the end of the week.', gloss = '這筆費用會在週末再收一次。' WHERE question_id = 'R616' AND idx = 1;
UPDATE question_options SET text = 'As a result, the offer is open only to long-term members.', gloss = '因此，這項優惠只提供給長期會員。' WHERE question_id = 'R616' AND idx = 2;
UPDATE question_options SET text = 'These rooms must be booked through our community manager.', gloss = '這些房間必須向社群經理預約。' WHERE question_id = 'R616' AND idx = 3;
UPDATE questions SET stem = '空格 (4)：哪一句最適合放在此處？', translation = '想享有這項優惠，請今天就上我們的網站。', why = 'this offer 指前句的「第一週免費」。前句沒有提到費用，This fee 沒有對象；優惠是給新加入的人，不是長期會員；前句也沒有提到房間。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 0 WHERE id = 'R616';
UPDATE question_options SET text = 'If you have questions about these changes, please call me directly.', gloss = '若您對這些變更有疑問，請直接打電話給我。' WHERE question_id = 'R624' AND idx = 0;
UPDATE question_options SET text = 'Because of this increase, smaller orders will no longer be accepted.', gloss = '由於這次調漲，我們不再接受小量訂單。' WHERE question_id = 'R624' AND idx = 1;
UPDATE question_options SET text = 'Since fuel prices have fallen, we expect to lower our rates again.', gloss = '由於油價下跌，我們預計會再調降費率。' WHERE question_id = 'R624' AND idx = 2;
UPDATE question_options SET text = 'Customers who collect their own orders will pay the same surcharge.', gloss = '自行取貨的客戶要付同樣的附加費。' WHERE question_id = 'R624' AND idx = 3;
UPDATE questions SET stem = '空格 (4)：哪一句最適合放在此處？', translation = '若您對這些變更有疑問，請直接打電話給我。', why = 'these changes 指信中說明的附加費與最低訂購量。最低訂購量是降低，所以小量訂單更容易；信中說油價上漲；自行取貨的客戶不用付附加費。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 0 WHERE id = 'R624';
UPDATE question_options SET text = 'This discount applies only to members who join for the first time.', gloss = '這項折扣只適用於第一次加入的會員。' WHERE question_id = 'R625' AND idx = 0;
UPDATE question_options SET text = 'Once the renovation ends, the discount will be offered again.', gloss = '整修結束後會再次提供這項折扣。' WHERE question_id = 'R625' AND idx = 1;
UPDATE question_options SET text = 'Your membership will then expire two weeks earlier than usual.', gloss = '您的會籍屆時會比平常早兩週到期。' WHERE question_id = 'R625' AND idx = 2;
UPDATE question_options SET text = 'After that date, the regular annual fee of $480 will apply.', gloss = '該日期之後適用一般年費 480 美元。' WHERE question_id = 'R625' AND idx = 3;
UPDATE questions SET stem = '空格 (1)：哪一句最適合放在此處？', translation = '該日期之後適用一般年費 480 美元。', why = 'that date 指前句的 3 月 15 日，優惠期限過後恢復原價。折扣是給續約的會員，不是新會員；前文沒有提到整修；提早續約也不會讓會籍提早到期。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 3 WHERE id = 'R625';
UPDATE question_options SET text = 'This rule does not apply to families with young children.', gloss = '這項規定不適用於有幼兒的家庭。' WHERE question_id = 'R635' AND idx = 0;
UPDATE question_options SET text = 'In addition, lifeguards will be on duty during all opening hours.', gloss = '此外，開放時間內都有救生員值勤。' WHERE question_id = 'R635' AND idx = 1;
UPDATE question_options SET text = 'Therefore, they may swim alone in the shallow children''s area.', gloss = '因此，他們可以獨自在兒童淺水區游泳。' WHERE question_id = 'R635' AND idx = 2;
UPDATE question_options SET text = 'Otherwise, the pool will be closed to adults on weekday mornings.', gloss = '否則，泳池平日上午不開放給成人。' WHERE question_id = 'R635' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '此外，開放時間內都有救生員值勤。', why = '前句以安全為由要求兒童由成人陪同，In addition 再補充一項安全措施。這項規定正是針對有幼兒的家庭；兒童必須有人陪同，不能獨自游泳；成人不能入場和前句沒有因果關係。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R635';
UPDATE question_options SET text = 'These will no longer be needed once you begin working from home.', gloss = '開始在家工作後就不再需要這些。' WHERE question_id = 'R643' AND idx = 0;
UPDATE question_options SET text = 'If you lack either of these, contact the IT team before you begin.', gloss = '若缺少其中一項，請在開始前聯絡資訊團隊。' WHERE question_id = 'R643' AND idx = 1;
UPDATE question_options SET text = 'Both of them must be returned to the office at three p.m. each day.', gloss = '兩者每天下午三點都必須歸還辦公室。' WHERE question_id = 'R643' AND idx = 2;
UPDATE question_options SET text = 'Neither of them may be used outside core hours without permission.', gloss = '未經允許，核心時段以外兩者都不能使用。' WHERE question_id = 'R643' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '若缺少其中一項，請在開始前聯絡資訊團隊。', why = 'either of these 指前句的電腦與網路連線。前句說在家工作需要它們，所以不會「不再需要」；網路連線無法歸還；前段說核心時段以外可以自行安排工作，不需要許可。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R643';
UPDATE question_options SET text = 'After that date, customers must use the previous version instead.', gloss = '該日期之後，客戶必須改用舊版。' WHERE question_id = 'R647' AND idx = 0;
UPDATE question_options SET text = 'You can download it from your app store in just a few minutes.', gloss = '您只要幾分鐘就能從應用程式商店下載。' WHERE question_id = 'R647' AND idx = 1;
UPDATE question_options SET text = 'It will be released once the home screen has been redesigned.', gloss = '等主畫面重新設計後就會推出。' WHERE question_id = 'R647' AND idx = 2;
UPDATE question_options SET text = 'However, it does not allow customers to pay bills or check balances.', gloss = '不過，它不能讓客戶繳帳單或查餘額。' WHERE question_id = 'R647' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '您只要幾分鐘就能從應用程式商店下載。', why = 'it 指前句已經推出的新版本，接著說明如何取得。前句沒有提到日期，That date 沒有對象；新版已經可以使用，不是「將會推出」；首段說新版更方便查餘額和繳帳單。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R647';
UPDATE question_options SET text = 'Because of this, guests must bring their own towels from home.', gloss = '因此，客人必須從家裡帶毛巾。' WHERE question_id = 'R650' AND idx = 0;
UPDATE question_options SET text = 'These vegetables are flown in from overseas several times a week.', gloss = '這些蔬菜每週數次從國外空運。' WHERE question_id = 'R650' AND idx = 1;
UPDATE question_options SET text = 'Efforts like these reduced our waste by forty percent last year.', gloss = '這些努力讓我們去年的廢棄物減少了四成。' WHERE question_id = 'R650' AND idx = 2;
UPDATE question_options SET text = 'For this reason, bicycles can be rented for a small fee at the café.', gloss = '因此，可以在咖啡廳付少許費用租腳踏車。' WHERE question_id = 'R650' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '這些努力讓我們去年的廢棄物減少了四成。', why = 'Efforts like these 統稱前面提到的重複使用毛巾、補水站等環保做法。飯店有提供毛巾；蔬菜來自五十公里內的農場，不是國外；腳踏車是免費的。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R650';
UPDATE question_options SET text = 'This fee covers the cost of the prepaid label and packaging.', gloss = '這筆費用包含預付標籤與包裝的成本。' WHERE question_id = 'R654' AND idx = 0;
UPDATE question_options SET text = 'You will then have thirty days to choose a payment method.', gloss = '之後您有三十天可以選擇付款方式。' WHERE question_id = 'R654' AND idx = 1;
UPDATE question_options SET text = 'Please keep the tracking number until your refund appears.', gloss = '在收到退款前，請保留追蹤號碼。' WHERE question_id = 'R654' AND idx = 2;
UPDATE question_options SET text = 'Until then, the order cannot be selected in your account.', gloss = '在那之前，您無法在帳戶中選取訂單。' WHERE question_id = 'R654' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '在收到退款前，請保留追蹤號碼。', why = '前句說明收到商品後幾天內退款，接著提醒在退款入帳前保留寄件追蹤號碼。前文沒有提到收費；退款會退回原付款方式，不用再選；退貨的第一步就是在帳戶選取訂單。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R654';
UPDATE question_options SET text = 'If so, you may submit your assignments up to three days late.', gloss = '若是如此，您可以晚三天交作業。' WHERE question_id = 'R659' AND idx = 0;
UPDATE question_options SET text = 'You can take a free trial lesson before you decide to enroll.', gloss = '您可以先上一堂免費試聽課，再決定是否報名。' WHERE question_id = 'R659' AND idx = 1;
UPDATE question_options SET text = 'In that case, your certificate will arrive by mail in March.', gloss = '那樣的話，您的證書會在三月寄到。' WHERE question_id = 'R659' AND idx = 2;
UPDATE question_options SET text = 'All of our live sessions are held at our downtown classrooms.', gloss = '我們所有的直播課都在市中心教室上課。' WHERE question_id = 'R659' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '您可以先上一堂免費試聽課，再決定是否報名。', why = '前句問「不確定線上學習適不適合你？」，提供免費試聽正好回應這個疑慮。遲交作業和證書都是報名之後的事；課程是線上課，不在教室上課。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R659';
UPDATE question_options SET text = 'Therefore, please download it again before each visit to us.', gloss = '因此，每次看診前請重新下載。' WHERE question_id = 'R663' AND idx = 0;
UPDATE question_options SET text = 'For example, you can request prescription refills at any time.', gloss = '例如，您可以隨時申請續領處方藥。' WHERE question_id = 'R663' AND idx = 1;
UPDATE question_options SET text = 'However, it cannot show the times when doctors are available.', gloss = '不過，它無法顯示醫師的可預約時段。' WHERE question_id = 'R663' AND idx = 2;
UPDATE question_options SET text = 'Otherwise, you will not receive a reminder before your visit.', gloss = '否則，您在看診前不會收到提醒。' WHERE question_id = 'R663' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '例如，您可以隨時申請續領處方藥。', why = '前句說應用程式不只能預約，For example 舉出另一項功能。重新下載和前句沒有因果關係；首段說系統會顯示醫師的可預約時段，也會寄送提醒。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R663';
UPDATE question_options SET text = 'These items must be placed in your checked bags at the counter.', gloss = '這些物品必須在櫃檯放進託運行李。' WHERE question_id = 'R666' AND idx = 0;
UPDATE question_options SET text = 'This is why carry-on bags are no longer allowed on our flights.', gloss = '這就是我們的航班不再允許手提行李的原因。' WHERE question_id = 'R666' AND idx = 1;
UPDATE question_options SET text = 'It is also wise to pack a change of clothes in case this happens.', gloss = '最好也帶一套換洗衣物，以防發生這種情況。' WHERE question_id = 'R666' AND idx = 2;
UPDATE question_options SET text = 'If they are, you will be charged the higher fee at the airport.', gloss = '如果是這樣，您在機場要付較高的費用。' WHERE question_id = 'R666' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '最好也帶一套換洗衣物，以防發生這種情況。', why = 'this 指前句的「託運行李可能延誤」，also 表示除了筆電與藥品，再建議帶換洗衣物。前句要求把這些物品放手提行李，不是託運；手提行李仍然可以帶；較高費用是加購行李，不是行李延誤。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R666';
UPDATE question_options SET text = 'However, they must pay for their own training in advance.', gloss = '不過，他們必須事先自付訓練費用。' WHERE question_id = 'R671' AND idx = 0;
UPDATE question_options SET text = 'University students, for example, may receive course credit.', gloss = '例如，大學生可以獲得課程學分。' WHERE question_id = 'R671' AND idx = 1;
UPDATE question_options SET text = 'As a result, the center is no longer accepting applications.', gloss = '因此，中心不再接受申請。' WHERE question_id = 'R671' AND idx = 2;
UPDATE question_options SET text = 'Children under six, for instance, may join the programs too.', gloss = '例如，六歲以下的兒童也可以參加課程。' WHERE question_id = 'R671' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '例如，大學生可以獲得課程學分。', why = '前句說志工也能得到好處，for example 舉出大學生可得學分。前段說訓練免費；下一段請有興趣的人申請，所以仍在招募；兒童參加課程不是志工得到的好處，而且對象是六到十二歲。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R671';
UPDATE question_options SET text = 'Monthly subscribers will not be affected by the increase.', gloss = '月繳訂閱戶不受漲價影響。' WHERE question_id = 'R674' AND idx = 0;
UPDATE question_options SET text = 'The price of both plans has risen every year since then.', gloss = '從那時起，兩種方案每年都漲價。' WHERE question_id = 'R674' AND idx = 1;
UPDATE question_options SET text = 'Students can save even more with a school e-mail address.', gloss = '學生使用學校信箱可以省更多。' WHERE question_id = 'R674' AND idx = 2;
UPDATE question_options SET text = 'In other words, paying monthly is the cheaper of the two options.', gloss = '換句話說，月繳是兩者中較便宜的。' WHERE question_id = 'R674' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '學生使用學校信箱可以省更多。', why = '前句說年繳可省兩成，even more 接著說學生可以省更多。漲價的正是月繳方案；這是三年來第一次調整價格；年繳比較便宜，不是月繳。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R674';
UPDATE question_options SET text = 'It has therefore been postponed until the end of next month.', gloss = '因此，訓練延到下個月底。' WHERE question_id = 'R679' AND idx = 0;
UPDATE question_options SET text = 'Managers will receive a weekly list of those who have not.', gloss = '主管每週會收到尚未完成者的名單。' WHERE question_id = 'R679' AND idx = 1;
UPDATE question_options SET text = 'These employees will be asked to share their passwords with IT.', gloss = '這些員工會被要求把密碼告訴資訊部。' WHERE question_id = 'R679' AND idx = 2;
UPDATE question_options SET text = 'None of them will have access to public Wi-Fi in the meantime.', gloss = '在這段期間，他們都不能使用公共 Wi-Fi。' WHERE question_id = 'R679' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '主管每週會收到尚未完成者的名單。', why = 'those who have not 後面省略 finished the training，對應前句的 who has finished。訓練必須在本月底前完成，沒有延期；資訊部不會要求提供密碼；完成訓練的人沒有理由被限制使用 Wi-Fi。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R679';
UPDATE question_options SET text = 'They have not yet been installed near the elevators, however.', gloss = '不過，它們還沒有安裝在電梯附近。' WHERE question_id = 'R683' AND idx = 0;
UPDATE question_options SET text = 'If one stops working during the day, report it through the app.', gloss = '若有充電樁在白天故障，請透過應用程式回報。' WHERE question_id = 'R683' AND idx = 1;
UPDATE question_options SET text = 'For this reason, drivers may leave their vehicles there all day.', gloss = '因此，駕駛可以把車停在那裡一整天。' WHERE question_id = 'R683' AND idx = 2;
UPDATE question_options SET text = 'Payment for them can be made only at the elevators upstairs.', gloss = '只能在樓上電梯旁付費。' WHERE question_id = 'R683' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '若有充電樁在白天故障，請透過應用程式回報。', why = 'one 指前句的 charging point：工作人員早上檢查，白天故障就請駕駛回報。首段說充電樁已安裝在電梯附近；充電超過四小時要收費，是為了避免久停；付費是用應用程式或一樓的繳費機。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R683';
UPDATE question_options SET text = 'This mode allows groups to speak freely on the third floor.', gloss = '這個模式讓小組可以在三樓自由交談。' WHERE question_id = 'R686' AND idx = 0;
UPDATE question_options SET text = 'Reservations for these seats open two weeks in advance online.', gloss = '這些座位可在兩週前上網預約。' WHERE question_id = 'R686' AND idx = 1;
UPDATE question_options SET text = 'Food and drinks are not allowed, except water in closed bottles.', gloss = '除了有蓋瓶裝水，禁止攜帶飲食。' WHERE question_id = 'R686' AND idx = 2;
UPDATE question_options SET text = 'If they do not, the seat will be reserved for another three hours.', gloss = '如果沒有，座位會再保留三小時。' WHERE question_id = 'R686' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '除了有蓋瓶裝水，禁止攜帶飲食。', why = '前句列出自習區的規定（保持安靜、手機靜音），接著補充飲食規定。靜音是要求安靜，不是讓人交談；個人座位不需要預約；they do not 找不到可以對應的動作。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R686';
UPDATE question_options SET text = 'These classes are limited to groups of twenty or more people.', gloss = '這些課程限二十人以上的團體。' WHERE question_id = 'R691' AND idx = 0;
UPDATE question_options SET text = 'Sessions can be booked through the app or at the front desk.', gloss = '可透過應用程式或在櫃檯預約時段。' WHERE question_id = 'R691' AND idx = 1;
UPDATE question_options SET text = 'As a result, members must now pay to join the yoga classes.', gloss = '因此，會員現在要付費才能上瑜伽課。' WHERE question_id = 'R691' AND idx = 2;
UPDATE question_options SET text = 'However, trainers do not work with only one member at a time.', gloss = '不過，教練不會只帶一位會員。' WHERE question_id = 'R691' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '可透過應用程式或在櫃檯預約時段。', why = '前句介紹個人訓練，接著說明如何預約。one-on-one 是一對一，所以「二十人以上」和「不會只帶一位」都矛盾；瑜伽課包含在會籍內，不用另外付費。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R691';
UPDATE question_options SET text = 'It is no longer served, as the season ended several weeks ago.', gloss = '它已不再供應，因為季節在幾週前結束了。' WHERE question_id = 'R695' AND idx = 0;
UPDATE question_options SET text = 'This month it features dishes made with fresh local vegetables.', gloss = '本月主打以當地新鮮蔬菜製作的料理。' WHERE question_id = 'R695' AND idx = 1;
UPDATE question_options SET text = 'They must be cancelled at least three hours before you arrive.', gloss = '必須在您抵達前至少三小時取消。' WHERE question_id = 'R695' AND idx = 2;
UPDATE question_options SET text = 'Your guests have already ordered from it for Saturday evening.', gloss = '您的客人已經點好週六晚上的餐點。' WHERE question_id = 'R695' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '本月主打以當地新鮮蔬菜製作的料理。', why = 'it 指前句推薦的 seasonal menu，接著介紹菜色。已經不供應就不會推薦；They 沒有對應的複數名詞；如果客人已經點好餐，就不需要再推薦菜單。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R695';
UPDATE question_options SET text = 'That person will not be allowed to take part in any decisions.', gloss = '那個人不能參與任何決定。' WHERE question_id = 'R698' AND idx = 0;
UPDATE question_options SET text = 'For this reason, lunch will not be offered to those who attend.', gloss = '因此，不會為出席者提供午餐。' WHERE question_id = 'R698' AND idx = 1;
UPDATE question_options SET text = 'Managers who are traveling may join the meeting by video instead.', gloss = '出差的主管也可以改用視訊參加會議。' WHERE question_id = 'R698' AND idx = 2;
UPDATE question_options SET text = 'Otherwise, the budget report will be discussed before the meeting.', gloss = '否則，會在開會前討論預算報告。' WHERE question_id = 'R698' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '出差的主管也可以改用視訊參加會議。', why = '前句說無法出席時可以派代表，這句用 instead 提出另一個做法：視訊參加。代表必須能代替部門做決定；前文說會提供午餐；預算報告是會前先閱讀，和能否出席沒有關係。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R698';
UPDATE question_options SET text = 'For this reason, members may bring as many guests as they like.', gloss = '因此，會員想帶多少客人都可以。' WHERE question_id = 'R6102' AND idx = 0;
UPDATE question_options SET text = 'After that, the exhibition will no longer be open to the public.', gloss = '在那之後，展覽不再對外開放。' WHERE question_id = 'R6102' AND idx = 1;
UPDATE question_options SET text = 'We therefore recommend that you sign up as early as possible.', gloss = '因此，我們建議您盡早報名。' WHERE question_id = 'R6102' AND idx = 2;
UPDATE question_options SET text = 'There is no need to register, as seats are always available.', gloss = '不需要報名，因為隨時都有座位。' WHERE question_id = 'R6102' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '因此，我們建議您盡早報名。', why = '前句說名額只有兩百人，therefore 帶出結論：盡早報名。會員只能帶一位客人；展覽週六起對外開放；前文要求上網報名。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6102';
UPDATE question_options SET text = 'They will be washed and returned to residents every Tuesday.', gloss = '它們會洗好，每週二送還住戶。' WHERE question_id = 'R6106' AND idx = 0;
UPDATE question_options SET text = 'Until then, residents may continue to use the new machines.', gloss = '在那之前，住戶可以繼續使用新機器。' WHERE question_id = 'R6106' AND idx = 1;
UPDATE question_options SET text = 'After that, anything that has not been claimed will be donated.', gloss = '之後，沒有領回的物品會捐出去。' WHERE question_id = 'R6106' AND idx = 2;
UPDATE question_options SET text = 'This fee must be paid before the renovation begins in August.', gloss = '這筆費用必須在八月整修開始前付清。' WHERE question_id = 'R6106' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '之後，沒有領回的物品會捐出去。', why = 'After that 指前句的「保管一個月」之後。遺留物品是放在管理室保管，不是清洗送還；新機器要等整修後才有；前句沒有提到費用。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6106';
UPDATE question_options SET text = 'The furniture should therefore arrive no earlier than October.', gloss = '因此，家具最早應在十月送達。' WHERE question_id = 'R6110' AND idx = 0;
UPDATE question_options SET text = 'Your proposal will be compared with others before that date.', gloss = '您的提案會在該日期前與其他提案比較。' WHERE question_id = 'R6110' AND idx = 1;
UPDATE question_options SET text = 'Once you do, our facilities team will contact you with details.', gloss = '您確認後，我們的設施團隊會聯絡您說明細節。' WHERE question_id = 'R6110' AND idx = 2;
UPDATE question_options SET text = 'Until then, they will be working at the desks you have sent.', gloss = '在那之前，他們會使用您已送來的桌子。' WHERE question_id = 'R6110' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '您確認後，我們的設施團隊會聯絡您說明細節。', why = 'Once you do 的 do 代替前句的 confirm。家具要在九月一日前送達，不是十月；對方已經被選為供應商，不用再比較；家具還沒有送來，員工無法使用。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6110';
UPDATE question_options SET text = 'Even so, your files can be opened on only one device at a time.', gloss = '即使如此，您的檔案一次只能在一台裝置開啟。' WHERE question_id = 'R6115' AND idx = 0;
UPDATE question_options SET text = 'That way, you never have to worry about losing important files.', gloss = '這樣一來，您永遠不必擔心遺失重要檔案。' WHERE question_id = 'R6115' AND idx = 1;
UPDATE question_options SET text = 'For this reason, deleted files cannot be recovered by our staff.', gloss = '因此，我們的人員無法救回刪除的檔案。' WHERE question_id = 'R6115' AND idx = 2;
UPDATE question_options SET text = 'Unlike the basic plan, it includes no storage free of charge.', gloss = '和基本方案不同，它不包含免費空間。' WHERE question_id = 'R6115' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '這樣一來，您永遠不必擔心遺失重要檔案。', why = 'That way 指前句的「每幾分鐘自動存一份」，結果就是不怕遺失檔案。首段說檔案可在所有裝置使用；常常備份不會是「無法救回」的原因；前句談的是備份功能，不是和基本方案比較。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R6115';
UPDATE question_options SET text = 'However, we are unable to accept money from local businesses.', gloss = '不過，我們無法接受當地企業捐款。' WHERE question_id = 'R6118' AND idx = 0;
UPDATE question_options SET text = 'They should be placed on the shelves next to the canned vegetables.', gloss = '請把它們放在蔬菜罐頭旁的架上。' WHERE question_id = 'R6118' AND idx = 1;
UPDATE question_options SET text = 'Local supermarkets have agreed to match these gifts this month.', gloss = '當地超市同意本月捐出同樣金額。' WHERE question_id = 'R6118' AND idx = 2;
UPDATE question_options SET text = 'As a result, fresh food is no longer needed at the food bank.', gloss = '因此，食物銀行不再需要生鮮食品。' WHERE question_id = 'R6118' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '當地超市同意本月捐出同樣金額。', why = 'these gifts 指前句的 financial contributions（捐款），match 是「捐出相同金額」。首段請當地企業捐助；捐款不能放在架上；捐款正是用來買生鮮食品。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6118';
UPDATE question_options SET text = 'These periods will be reimbursed at up to thirty dollars per month.', gloss = '這些時段每月最多補助三十美元。' WHERE question_id = 'R6122' AND idx = 0;
UPDATE question_options SET text = 'Otherwise, gym memberships will be paid for by the managers.', gloss = '否則，健身房會費由主管支付。' WHERE question_id = 'R6122' AND idx = 1;
UPDATE question_options SET text = 'Even a short walk can help employees return to work refreshed.', gloss = '即使短暫散步，也能讓員工恢復精神再工作。' WHERE question_id = 'R6122' AND idx = 2;
UPDATE question_options SET text = 'Breaks should therefore be avoided until the project is done.', gloss = '因此，專案完成前應避免休息。' WHERE question_id = 'R6122' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '即使短暫散步，也能讓員工恢復精神再工作。', why = '前句要主管確保員工定時休息，接著說明休息的好處。每月三十美元補助的是健身房會費，由公司支付；前句鼓勵休息，不是避免休息。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6122';
UPDATE question_options SET text = 'This means that a policy must be bought at least a week early.', gloss = '這表示必須至少提早一週購買保單。' WHERE question_id = 'R6126' AND idx = 0;
UPDATE question_options SET text = 'They can also be filed by phone, but only before you buy a plan.', gloss = '也可以用電話申請，但只能在購買方案之前。' WHERE question_id = 'R6126' AND idx = 1;
UPDATE question_options SET text = 'You will receive a message as soon as yours has been approved.', gloss = '您的申請一核准，就會收到訊息。' WHERE question_id = 'R6126' AND idx = 2;
UPDATE question_options SET text = 'For this reason, we do not cover baggage that has been lost.', gloss = '因此，我們不理賠遺失的行李。' WHERE question_id = 'R6126' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '您的申請一核准，就會收到訊息。', why = 'yours 代替 your claim（您的理賠申請），接著說明核准後會通知。五個工作天是處理理賠的時間，和提早買保單無關；買保險之前不可能申請理賠；首段說有理賠遺失行李。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6126';
UPDATE question_options SET text = 'If yours is late, simply include a short note explaining the delay.', gloss = '若您遲交，只要附上簡短說明即可。' WHERE question_id = 'R6131' AND idx = 0;
UPDATE question_options SET text = 'We therefore advise you to submit everything well in advance.', gloss = '因此，我們建議您提早交齊所有資料。' WHERE question_id = 'R6131' AND idx = 1;
UPDATE question_options SET text = 'They will be reviewed by the committee at the end of April.', gloss = '委員會會在四月底審查它們。' WHERE question_id = 'R6131' AND idx = 2;
UPDATE question_options SET text = 'This means that students may still apply after the ceremony.', gloss = '這表示學生在典禮後仍可申請。' WHERE question_id = 'R6131' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '因此，我們建議您提早交齊所有資料。', why = '前句說逾期不受理，therefore 帶出建議：提早交件。逾期的申請不會被考慮，所以附上說明、之後審查、典禮後再申請都和前句矛盾。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R6131';
UPDATE question_options SET text = 'This fee is added to your bill when the groceries are delivered.', gloss = '這筆費用會在送貨時加入帳單。' WHERE question_id = 'R6134' AND idx = 0;
UPDATE question_options SET text = 'To earn them, you must pick up the groceries at the store yourself.', gloss = '要獲得點數，您必須親自到店取貨。' WHERE question_id = 'R6134' AND idx = 1;
UPDATE question_options SET text = 'These points can be used toward groceries in any of our stores.', gloss = '這些點數可在我們任何一家門市折抵購物。' WHERE question_id = 'R6134' AND idx = 2;
UPDATE question_options SET text = 'However, members may not place delivery orders until next month.', gloss = '不過，會員要到下個月才能訂外送。' WHERE question_id = 'R6134' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '這些點數可在我們任何一家門市折抵購物。', why = 'These points 指前句的雙倍點數，接著說明用途。前句沒有提到費用；點數是外送訂單才有，不是自取；本月就有外送優惠，所以會員現在就能訂。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6134';
UPDATE question_options SET text = 'It will therefore be sold to other gardeners at the end of the season.', gloss = '因此，它會在季末賣給其他園友。' WHERE question_id = 'R6139' AND idx = 0;
UPDATE question_options SET text = 'However, vegetables may not be taken out of the garden for any reason.', gloss = '不過，蔬菜無論如何都不能帶出菜園。' WHERE question_id = 'R6139' AND idx = 1;
UPDATE question_options SET text = 'Last year, these donations helped feed more than two hundred families.', gloss = '去年，這些捐贈幫助兩百多個家庭獲得食物。' WHERE question_id = 'R6139' AND idx = 2;
UPDATE question_options SET text = 'The food bank has asked gardeners to stop bringing it fresh vegetables.', gloss = '食物銀行請園友不要再送新鮮蔬菜。' WHERE question_id = 'R6139' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '去年，這些捐贈幫助兩百多個家庭獲得食物。', why = 'these donations 指前句捐給食物銀行的收成，接著說明成果。收成是捐贈，不是出售；要捐給食物銀行就必須帶出菜園；食物銀行也沒有停止接受捐贈。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6139';
UPDATE question_options SET text = 'For example, each employee will be given two spaces in the garage.', gloss = '例如，每位員工會分到兩個車位。' WHERE question_id = 'R6143' AND idx = 0;
UPDATE question_options SET text = 'We therefore encourage staff to use public transportation instead.', gloss = '因此，我們鼓勵員工改搭大眾運輸。' WHERE question_id = 'R6143' AND idx = 1;
UPDATE question_options SET text = 'As a result, the move has been completed earlier than expected.', gloss = '因此，搬遷比預期更早完成。' WHERE question_id = 'R6143' AND idx = 2;
UPDATE question_options SET text = 'Otherwise, staff would have to leave their cars at the old office.', gloss = '否則，員工就得把車停在舊辦公室。' WHERE question_id = 'R6143' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '因此，我們鼓勵員工改搭大眾運輸。', why = '前句說車位有限，therefore 帶出建議：改搭大眾運輸。每人兩個車位和車位有限矛盾；搬遷在六月二日，還沒完成；Otherwise 的意思是「若車位不是有限的」，那就更不需要把車停在舊址。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R6143';
UPDATE question_options SET text = 'They are reserved for the family that runs the guesthouse.', gloss = '它們只供經營民宿的家人使用。' WHERE question_id = 'R6147' AND idx = 0;
UPDATE question_options SET text = 'Only guests who have checked out may make use of them.', gloss = '只有已經退房的客人可以使用。' WHERE question_id = 'R6147' AND idx = 1;
UPDATE question_options SET text = 'Similarly, breakfast is served there until 9:30 each day.', gloss = '同樣地，每天在那裡供應早餐到九點半。' WHERE question_id = 'R6147' AND idx = 2;
UPDATE question_options SET text = 'However, please keep your voices low there after 10 p.m.', gloss = '不過，晚上十點後在那裡請放低音量。' WHERE question_id = 'R6147' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '不過，晚上十點後在那裡請放低音量。', why = 'there 指花園與露台：所有客人都能使用，However 再提醒一項限制。只給家人或已退房的客人使用，都和「所有客人」矛盾；早餐是在餐廳供應，不在花園。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 3 WHERE id = 'R6147';
UPDATE question_options SET text = 'For that reason, this version no longer works without Internet.', gloss = '因此，這個版本沒有網路就無法使用。' WHERE question_id = 'R6151' AND idx = 0;
UPDATE question_options SET text = 'As a result, the update will not be available until next year.', gloss = '因此，這次更新要到明年才會推出。' WHERE question_id = 'R6151' AND idx = 1;
UPDATE question_options SET text = 'This update fixes the problem, so alerts now appear instantly.', gloss = '這次更新修正了問題，現在通知會立即出現。' WHERE question_id = 'R6151' AND idx = 2;
UPDATE question_options SET text = 'They were pleased that their alerts had appeared so quickly.', gloss = '他們很高興通知出現得這麼快。' WHERE question_id = 'R6151' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '這次更新修正了問題，現在通知會立即出現。', why = 'the problem 指前句的通知延遲，接著說已經修正。新版新增離線模式，所以沒有網路也能用；更新已經可以下載；使用者回報的是通知太慢，不是很快。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6151';
UPDATE question_options SET text = 'Our doctors will then cancel your appointment for the next day.', gloss = '我們的醫師接著會取消您隔天的預約。' WHERE question_id = 'R6155' AND idx = 0;
UPDATE question_options SET text = 'The staff there need one business day to fill each request.', gloss = '那裡的人員需要一個工作天處理每份申請。' WHERE question_id = 'R6155' AND idx = 1;
UPDATE question_options SET text = 'The pharmacy, however, is not able to refill any prescriptions.', gloss = '不過，藥局無法續領任何處方藥。' WHERE question_id = 'R6155' AND idx = 2;
UPDATE question_options SET text = 'You should therefore request them from our front desk instead.', gloss = '因此，您應改向我們的櫃檯申請。' WHERE question_id = 'R6155' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '那裡的人員需要一個工作天處理每份申請。', why = 'there 指前句的藥局，接著說明處理時間。續領處方和取消預約無關；前句就是請病人找藥局續領，所以藥局可以辦理，也不用改找診所櫃檯。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R6155';
UPDATE question_options SET text = 'For this reason, the sale will be open only to non-members.', gloss = '因此，特賣只開放給非會員。' WHERE question_id = 'R6159' AND idx = 0;
UPDATE question_options SET text = 'It ended last month, but the discounts are still available.', gloss = '它上個月結束了，但折扣仍然有效。' WHERE question_id = 'R6159' AND idx = 1;
UPDATE question_options SET text = 'Your current store will be closed to members until that day.', gloss = '您目前的門市在那天之前不對會員開放。' WHERE question_id = 'R6159' AND idx = 2;
UPDATE question_options SET text = 'Watch your inbox next week for an invitation to this event.', gloss = '請留意下週的信箱，會有這場活動的邀請。' WHERE question_id = 'R6159' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '請留意下週的信箱，會有這場活動的邀請。', why = 'this event 指前句的開幕特賣，接著說明會員如何收到邀請。會員可以提早入場，所以不會只開放給非會員；新店這個秋天才開幕，特賣還沒結束；目前的門市會繼續營業。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 3 WHERE id = 'R6159';
UPDATE question_options SET text = 'Neither of these, however, will be considered by the selection panel.', gloss = '不過，評審小組不會考慮這兩項。' WHERE question_id = 'R6163' AND idx = 0;
UPDATE question_options SET text = 'These two documents should be uploaded along with your essay.', gloss = '這兩份文件應和短文一起上傳。' WHERE question_id = 'R6163' AND idx = 1;
UPDATE question_options SET text = 'Finalists will also be interviewed by a panel of local artists.', gloss = '入圍者還會由當地藝術家小組面試。' WHERE question_id = 'R6163' AND idx = 2;
UPDATE question_options SET text = 'For this reason, every applicant will receive the scholarship.', gloss = '因此，每位申請者都會得到獎學金。' WHERE question_id = 'R6163' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '入圍者還會由當地藝術家小組面試。', why = '前句說明評選標準，also 補充評選的另一個步驟。標準就是會被考慮的項目；藝術表現與經濟需求不是文件；有評選就不會人人得獎。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'R6163';
UPDATE question_options SET text = 'They are not accepted on Saturdays, when we are very busy.', gloss = '週六很忙，我們不接受訂位。' WHERE question_id = 'R6167' AND idx = 0;
UPDATE question_options SET text = 'Guests without one may have to wait thirty minutes or more.', gloss = '沒有訂位的客人可能要等三十分鐘以上。' WHERE question_id = 'R6167' AND idx = 1;
UPDATE question_options SET text = 'This is because the restaurant is usually empty on those days.', gloss = '這是因為餐廳那幾天通常沒什麼人。' WHERE question_id = 'R6167' AND idx = 2;
UPDATE question_options SET text = 'On weekdays, for example, every table must be booked in advance.', gloss = '例如，平日每張桌子都必須事先預訂。' WHERE question_id = 'R6167' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '沒有訂位的客人可能要等三十分鐘以上。', why = 'one 代替 a reservation，說明週末建議訂位的原因。前句建議週末訂位，所以週六不會不接受；人少就不需要訂位；for example 應舉週末的例子，不是平日。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R6167';
UPDATE question_options SET text = 'Until then, cyclists may ride along it as usual at any time.', gloss = '在那之前，騎士可以隨時照常通行。' WHERE question_id = 'R6171' AND idx = 0;
UPDATE question_options SET text = 'Since it has already reopened, the detour is no longer needed.', gloss = '由於已重新開放，不再需要改道。' WHERE question_id = 'R6171' AND idx = 1;
UPDATE question_options SET text = 'The work will therefore begin after the path has been reopened.', gloss = '因此，工程會在車道重新開放後開始。' WHERE question_id = 'R6171' AND idx = 2;
UPDATE question_options SET text = 'We will post updates on the city website if this date changes.', gloss = '若日期有變，我們會在市府網站公告。' WHERE question_id = 'R6171' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '若日期有變，我們會在市府網站公告。', why = 'this date 指前句預計重新開放的時間。車道封閉期間不能照常通行；三週後才開放，所以還需要改道；工程是在開放之前進行。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 3 WHERE id = 'R6171';
UPDATE question_options SET text = 'However, they are not permitted to attend any rehearsals.', gloss = '不過，他們不能參加任何排練。' WHERE question_id = 'R6175' AND idx = 0;
UPDATE question_options SET text = 'There they can see how a production comes together on stage.', gloss = '他們可以在那裡看到一齣戲如何在舞台上成形。' WHERE question_id = 'R6175' AND idx = 1;
UPDATE question_options SET text = 'In other words, they must perform in at least one production.', gloss = '換句話說，他們必須至少演出一齣戲。' WHERE question_id = 'R6175' AND idx = 2;
UPDATE question_options SET text = 'Without them, guests may exchange their tickets free of charge.', gloss = '沒有它們，客人可以免費換票。' WHERE question_id = 'R6175' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '他們可以在那裡看到一齣戲如何在舞台上成形。', why = 'There 指前句的公開排練，they 指季票持有人，接著說明可以看到什麼。季票持有人受邀參加排練，所以不會被禁止；受邀觀看不等於要上台；免費換票和排練邀請無關。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'R6175';
UPDATE question_options SET text = 'It will not stop at the Carver Street lot during this period.', gloss = '這段期間它不會停靠卡佛街停車場。' WHERE question_id = 'N6002' AND idx = 0;
UPDATE question_options SET text = 'Passengers must buy a ticket from the driver before boarding.', gloss = '乘客上車前必須向司機買票。' WHERE question_id = 'N6002' AND idx = 1;
UPDATE question_options SET text = 'The ride takes about five minutes, even in heavy traffic.', gloss = '即使塞車，車程也只要約五分鐘。' WHERE question_id = 'N6002' AND idx = 2;
UPDATE question_options SET text = 'This service will begin once the north lot has been reopened.', gloss = '北側停車場重新開放後才會開始這項服務。' WHERE question_id = 'N6002' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '即使塞車，車程也只要約五分鐘。', why = 'The ride 指前句的接駁車，接著說明車程。接駁車就是往返卡佛街停車場；它是免費的，不用買票；接駁是在北側停車場關閉期間提供，不是重新開放後。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'N6002';
UPDATE question_options SET text = 'These items will also be delayed by approximately three weeks.', gloss = '這些商品也會延遲大約三週。' WHERE question_id = 'N6006' AND idx = 0;
UPDATE question_options SET text = 'We will ship them as soon as the lamp is back in our warehouse.', gloss = '檯燈一到貨，我們就會寄出它們。' WHERE question_id = 'N6006' AND idx = 1;
UPDATE question_options SET text = 'Unfortunately, both of them are out of stock at the moment.', gloss = '很遺憾，兩者目前都缺貨。' WHERE question_id = 'N6006' AND idx = 2;
UPDATE question_options SET text = 'You should receive them within the next three to five days.', gloss = '您應該會在三到五天內收到。' WHERE question_id = 'N6006' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '您應該會在三到五天內收到。', why = 'them 指前句今天早上已寄出的毛巾與踏墊。既然已經寄出，就不會延遲三週、不用等檯燈到貨，也不是缺貨。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 3 WHERE id = 'N6006';
UPDATE question_options SET text = 'He will continue to do so until he leaves our company in March.', gloss = '他會繼續這樣做，直到三月離開本公司。' WHERE question_id = 'N6011' AND idx = 0;
UPDATE question_options SET text = 'These agencies will be managed by Altavista Media from now on.', gloss = '這些代理商今後由 Altavista Media 管理。' WHERE question_id = 'N6011' AND idx = 1;
UPDATE question_options SET text = 'In this role, he will work closely with me and the sales team.', gloss = '擔任這個職務時，他會與我和業務團隊密切合作。' WHERE question_id = 'N6011' AND idx = 2;
UPDATE question_options SET text = 'Since then, he has doubled the revenue of our department twice.', gloss = '從那時起，他兩度讓本部門營收倍增。' WHERE question_id = 'N6011' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '擔任這個職務時，他會與我和業務團隊密切合作。', why = 'In this role 指前句描述的行銷總監職務。他三月是到職，不是離職；與代理商的關係由他負責；他還沒到職，不可能已經讓本部門營收成長。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'N6011';
UPDATE question_options SET text = 'Unfortunately, no events are planned after that.', gloss = '可惜之後沒有安排任何活動。' WHERE question_id = 'N6015' AND idx = 0;
UPDATE question_options SET text = 'The fun does not end when the challenge is over.', gloss = '挑戰結束後，樂趣還在繼續。' WHERE question_id = 'N6015' AND idx = 1;
UPDATE question_options SET text = 'The challenge will begin a week after this date.', gloss = '挑戰會在這個日期一週後開始。' WHERE question_id = 'N6015' AND idx = 2;
UPDATE question_options SET text = 'Only library staff are allowed to attend events.', gloss = '只有圖書館員工可以參加活動。' WHERE question_id = 'N6015' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '挑戰結束後，樂趣還在繼續。', why = '挑戰到 8 月 15 日結束，後句說 8 月 22 日還有慶祝活動，所以「樂趣還沒結束」最連貫。「之後沒有活動」「只限員工」都和後句矛盾；挑戰從 6 月 15 日開始，前句也沒有日期可指。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'N6015';
UPDATE question_options SET text = 'We recommend that you save your work before that time.', gloss = '我們建議您在那之前先存檔。' WHERE question_id = 'N6019' AND idx = 0;
UPDATE question_options SET text = 'You can continue to use the software while this happens.', gloss = '這段期間您可以繼續使用軟體。' WHERE question_id = 'N6019' AND idx = 1;
UPDATE question_options SET text = 'The new features will be removed as soon as it is over.', gloss = '一結束就會移除新功能。' WHERE question_id = 'N6019' AND idx = 2;
UPDATE question_options SET text = 'During these hours, your files can be shared as usual.', gloss = '這幾個小時您可以照常分享檔案。' WHERE question_id = 'N6019' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '我們建議您在那之前先存檔。', why = '前句說十月一日早上軟體會停用兩小時，所以建議事先存檔，that time 指停用時間。停用期間不能繼續使用，也不能分享檔案；更新是為了加入新功能，不會移除。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 0 WHERE id = 'N6019';
UPDATE question_options SET text = 'Rooms cannot be held for guests who arrive in the afternoon.', gloss = '無法為下午抵達的客人保留房間。' WHERE question_id = 'N6022' AND idx = 0;
UPDATE question_options SET text = 'You can reach our front desk at any hour by phone or e-mail.', gloss = '您可以隨時用電話或電子郵件聯絡櫃檯。' WHERE question_id = 'N6022' AND idx = 1;
UPDATE question_options SET text = 'Guests who arrive before that time will not be given a room.', gloss = '在那之前抵達的客人不會有房間。' WHERE question_id = 'N6022' AND idx = 2;
UPDATE question_options SET text = 'Your reservation has therefore been moved to a later date.', gloss = '因此，您的訂房已改到較晚的日期。' WHERE question_id = 'N6022' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '您可以隨時用電話或電子郵件聯絡櫃檯。', why = '前句請晚到的客人通知飯店，接著說明聯絡方式。下午三點就能入住，所以下午或十點前抵達都有房間；這封信是確認原訂日期，沒有改期。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'N6022';
UPDATE question_options SET text = 'None of these tasks will be performed by the new supervisor.', gloss = '新主管不會負責這些工作。' WHERE question_id = 'N6026' AND idx = 0;
UPDATE question_options SET text = 'These procedures apply only to staff on the morning shift.', gloss = '這些程序只適用於早班員工。' WHERE question_id = 'N6026' AND idx = 1;
UPDATE question_options SET text = 'The supervisor will also train new members of the team.', gloss = '主管也要訓練團隊的新成員。' WHERE question_id = 'N6026' AND idx = 2;
UPDATE question_options SET text = 'As a result, the position does not involve managing others.', gloss = '因此，這個職位不需要管理他人。' WHERE question_id = 'N6026' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '主管也要訓練團隊的新成員。', why = '前句列出主管的職責，also 再補充一項。列出的工作正是由新主管負責；這個職位是晚班；首段說要帶領約二十人的團隊。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'N6026';
UPDATE question_options SET text = 'She has never cooked food from either of these regions.', gloss = '她從來沒有做過這兩個地區的料理。' WHERE question_id = 'N6030' AND idx = 0;
UPDATE question_options SET text = 'However, she plans to serve only Italian dishes there.', gloss = '不過，她打算在那裡只供應義大利菜。' WHERE question_id = 'N6030' AND idx = 1;
UPDATE question_options SET text = 'Many of the recipes were passed down by her grandmother.', gloss = '許多食譜是祖母傳給她的。' WHERE question_id = 'N6030' AND idx = 2;
UPDATE question_options SET text = 'The restaurant has been one of the city''s favorites since 2019.', gloss = '這家餐廳從 2019 年起就是本市的人氣餐廳。' WHERE question_id = 'N6030' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '許多食譜是祖母傳給她的。', why = '前句引述她想做從小吃到大的料理，接著說食譜來自祖母。她從小就吃這些料理，新餐廳主打北非與中東菜，不是義大利菜；2019 年起受歡迎的是 Olive & Thyme，不是即將開幕的新餐廳。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'N6030';
UPDATE question_options SET text = 'They can still be handed in at the Finance office after July.', gloss = '七月以後仍可交到財務部。' WHERE question_id = 'N6033' AND idx = 0;
UPDATE question_options SET text = 'The system will remain closed to employees until next year.', gloss = '系統到明年才會開放給員工。' WHERE question_id = 'N6033' AND idx = 1;
UPDATE question_options SET text = 'Any that arrive after that date will be returned to the sender.', gloss = '在那之後送到的都會退回給寄件人。' WHERE question_id = 'N6033' AND idx = 2;
UPDATE question_options SET text = 'For this reason, receipts no longer need to be kept or scanned.', gloss = '因此，收據不再需要保留或掃描。' WHERE question_id = 'N6033' AND idx = 3;
UPDATE questions SET stem = '空格 (1)：哪一句最適合放在此處？', translation = '在那之後送到的都會退回給寄件人。', why = 'Any 指前句的 paper forms，that date 指七月一日。不再接受紙本，就不能再交到財務部；系統七月一日起就要使用；下一段說收據要掃描或拍照上傳。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'N6033';
UPDATE question_options SET text = 'Please use the new number if you need to reach us by phone.', gloss = '若要打電話給我們，請使用新號碼。' WHERE question_id = 'N6038' AND idx = 0;
UPDATE question_options SET text = 'You will not need to update our contact details in your phone.', gloss = '您不需要更新手機裡我們的聯絡資料。' WHERE question_id = 'N6038' AND idx = 1;
UPDATE question_options SET text = 'We will let you know as soon as the new number is available.', gloss = '新號碼一確定，我們就會通知您。' WHERE question_id = 'N6038' AND idx = 2;
UPDATE question_options SET text = 'Evening hours, however, will no longer be offered to patients.', gloss = '不過，我們不再提供夜間看診。' WHERE question_id = 'N6038' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '您不需要更新手機裡我們的聯絡資料。', why = '前句說電話、信箱與看診時間都不變，所以不用更新聯絡資料。電話沒有換，就沒有「新號碼」；看診時間不變，也不會取消夜間看診。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 1 WHERE id = 'N6038';
UPDATE question_options SET text = 'We understand how uncomfortable this must have been.', gloss = '我們了解這一定讓您很不舒服。' WHERE question_id = 'N6043' AND idx = 0;
UPDATE question_options SET text = 'We are pleased that your room met your expectations.', gloss = '我們很高興房間符合您的期待。' WHERE question_id = 'N6043' AND idx = 1;
UPDATE question_options SET text = 'Unfortunately, the unit cannot be repaired until May.', gloss = '很遺憾，這台冷氣要到五月才能修好。' WHERE question_id = 'N6043' AND idx = 2;
UPDATE question_options SET text = 'Please tell us which floor your room was located on.', gloss = '請告訴我們您的房間在哪一樓。' WHERE question_id = 'N6043' AND idx = 3;
UPDATE questions SET stem = '空格 (3)：哪一句最適合放在此處？', translation = '我們了解這一定讓您很不舒服。', why = 'this 指住宿期間冷氣故障，先表達理解，再接著提出補償。客人是來抱怨的，不會「符合期待」；前段說冷氣已經修好；信中已經知道是 412 號房。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 0 WHERE id = 'N6043';
UPDATE question_options SET text = 'She will be the last of the speakers to appear this spring.', gloss = '她會是今年春天最後一位講者。' WHERE question_id = 'N6046' AND idx = 0;
UPDATE question_options SET text = 'The lecture is open only to employees of her own company.', gloss = '講座只開放給她公司的員工。' WHERE question_id = 'N6046' AND idx = 1;
UPDATE question_options SET text = 'She will also share advice for first-time business owners.', gloss = '她也會分享給初次創業者的建議。' WHERE question_id = 'N6046' AND idx = 2;
UPDATE question_options SET text = 'In her talk, she will explain why she never started a business.', gloss = '她會在演講中說明自己為什麼從未創業。' WHERE question_id = 'N6046' AND idx = 3;
UPDATE questions SET stem = '空格 (2)：哪一句最適合放在此處？', translation = '她也會分享給初次創業者的建議。', why = '前句說明演講內容，also 再補充一項。系列講座由她開場，不是最後一位；講座開放給大眾；她是 StyleLoop 的創辦人，不是從未創業。', key_point = '句子插入：看代名詞、轉折詞與前後句是否銜接', topic = 'Part 6・句子插入', answer = 2 WHERE id = 'N6046';
UPDATE question_options SET text = 'Some of the new employees cannot attend on Monday.', gloss = '有些新員工週一無法參加。' WHERE question_id = 'L308' AND idx = 2;
UPDATE question_options SET text = 'The name badges cost more than the company expected.', gloss = '名牌的費用比公司預期的高。' WHERE question_id = 'L308' AND idx = 3;
UPDATE question_options SET text = 'He does not like the food in the dining room.', gloss = '他不喜歡餐廳的食物。' WHERE question_id = 'L332' AND idx = 1;
UPDATE question_options SET text = 'He would rather eat with a client on the train.', gloss = '他比較想和客戶在火車上吃。' WHERE question_id = 'L332' AND idx = 3;
UPDATE question_options SET text = 'A new schedule for the local school', gloss = '當地學校的新時間表' WHERE question_id = 'L337' AND idx = 0;
UPDATE question_options SET text = 'Moving the whole team to a new building', gloss = '把整個團隊搬到新大樓' WHERE question_id = 'L337' AND idx = 2;
UPDATE question_options SET text = 'Buy a new computer for his office', gloss = '為辦公室買一台新電腦' WHERE question_id = 'L345' AND idx = 0;
UPDATE question_options SET text = 'Cancel the meeting until next week', gloss = '把會議取消，下週再開' WHERE question_id = 'L345' AND idx = 1;
UPDATE question_options SET text = 'Pay for two extra hours in the room', gloss = '多付兩小時的房費' WHERE question_id = 'L348' AND idx = 1;
UPDATE question_options SET text = 'Change her flight to the next day', gloss = '把班機改到隔天' WHERE question_id = 'L348' AND idx = 2;
UPDATE question_options SET text = 'The marketing budget for next year', gloss = '明年的行銷預算' WHERE question_id = 'L349' AND idx = 0;
UPDATE question_options SET text = 'Hiring photographers for an event', gloss = '為活動聘請攝影師' WHERE question_id = 'L349' AND idx = 1;
UPDATE question_options SET text = 'Meet the marketing team for lunch', gloss = '和行銷團隊吃午餐' WHERE question_id = 'L351' AND idx = 0;
UPDATE question_options SET text = 'Take new photos of all the products', gloss = '為所有產品拍新照片' WHERE question_id = 'L351' AND idx = 2;
UPDATE question_options SET text = 'A small table by the window', gloss = '靠窗的小桌' WHERE question_id = 'L352' AND idx = 1;
UPDATE question_options SET text = 'A large table on the terrace', gloss = '露台上的大桌' WHERE question_id = 'L352' AND idx = 2;
UPDATE question_options SET text = 'She lives in an apartment close to the airport.', gloss = '她住在機場附近的公寓。' WHERE question_id = 'L355' AND idx = 0;
UPDATE question_options SET text = 'She will miss the appointment because of her flight.', gloss = '她會因為班機錯過預約。' WHERE question_id = 'L355' AND idx = 3;
UPDATE question_options SET text = 'Tuesday morning at nine', gloss = '週二早上九點' WHERE question_id = 'L357' AND idx = 0;
UPDATE question_options SET text = 'Thursday morning at ten', gloss = '週四早上十點' WHERE question_id = 'L357' AND idx = 1;
UPDATE question_options SET text = 'He must retake the whole course.', gloss = '他必須重修整門課。' WHERE question_id = 'L359' AND idx = 0;
UPDATE question_options SET text = 'He must pay extra for each one.', gloss = '每錯過一堂都要額外付費。' WHERE question_id = 'L359' AND idx = 3;
UPDATE question_options SET text = 'Attend every live class on time', gloss = '每堂直播課都準時出席' WHERE question_id = 'L360' AND idx = 1;
UPDATE question_options SET text = 'Pass a final interview in Spanish', gloss = '通過西班牙語期末口試' WHERE question_id = 'L360' AND idx = 2;
UPDATE question_options SET text = 'She wants to change to a different train line.', gloss = '她想改搭另一條火車路線。' WHERE question_id = 'L363' AND idx = 2;
UPDATE question_options SET text = 'She is tired of waiting on the platform.', gloss = '她不想再在月台上等了。' WHERE question_id = 'L363' AND idx = 3;
UPDATE question_options SET text = 'A presentation for a client', gloss = '給客戶的簡報' WHERE question_id = 'L364' AND idx = 1;
UPDATE question_options SET text = 'A colleague''s retirement party', gloss = '同事的退休派對' WHERE question_id = 'L364' AND idx = 3;
UPDATE question_options SET text = 'Give the new designer a tour of the office', gloss = '帶新設計師參觀辦公室' WHERE question_id = 'L365' AND idx = 0;
UPDATE question_options SET text = 'Meet some clients in the conference room', gloss = '在會議室和客戶見面' WHERE question_id = 'L365' AND idx = 2;
UPDATE question_options SET text = 'His Internet at home is very slow.', gloss = '他家的網路很慢。' WHERE question_id = 'L368' AND idx = 1;
UPDATE question_options SET text = 'He has no television in his home.', gloss = '他家裡沒有電視。' WHERE question_id = 'L368' AND idx = 3;
UPDATE question_options SET text = 'Teach a gardening class to children', gloss = '教兒童園藝課' WHERE question_id = 'L371' AND idx = 0;
UPDATE question_options SET text = 'Build a new shed for the tools', gloss = '為工具蓋一間新棚子' WHERE question_id = 'L371' AND idx = 3;
UPDATE question_options SET text = 'His own tools from home', gloss = '家裡的工具' WHERE question_id = 'L372' AND idx = 1;
UPDATE question_options SET text = 'Seeds and soil for the beds', gloss = '花圃用的種子和土' WHERE question_id = 'L372' AND idx = 2;
UPDATE question_options SET text = 'The design of a new line of products', gloss = '新產品線的設計' WHERE question_id = 'L373' AND idx = 0;
UPDATE question_options SET text = 'The construction of a new warehouse', gloss = '新倉庫的興建' WHERE question_id = 'L373' AND idx = 1;
UPDATE question_options SET text = 'The packages are too heavy to carry.', gloss = '包裹太重，搬不動。' WHERE question_id = 'L374' AND idx = 0;
UPDATE question_options SET text = 'The website is down several times a week.', gloss = '網站每週當機好幾次。' WHERE question_id = 'L374' AND idx = 1;
UPDATE question_options SET text = 'Raise delivery fees for customers in the city', gloss = '調漲市區客戶的運費' WHERE question_id = 'L375' AND idx = 0;
UPDATE question_options SET text = 'Stop all city deliveries for the next two months', gloss = '未來兩個月停止市區配送' WHERE question_id = 'L375' AND idx = 3;
UPDATE question_options SET text = 'An unusually high water bill', gloss = '異常高的水費帳單' WHERE question_id = 'L382' AND idx = 0;
UPDATE question_options SET text = 'The price of cleaning services', gloss = '清潔服務的價格' WHERE question_id = 'L382' AND idx = 1;
UPDATE question_options SET text = 'Next week, after the holiday', gloss = '下週假期過後' WHERE question_id = 'L383' AND idx = 0;
UPDATE question_options SET text = 'Friday morning between nine and ten', gloss = '週五早上九點到十點之間' WHERE question_id = 'L383' AND idx = 2;
UPDATE question_options SET text = 'Turn off all the water in the building', gloss = '關掉整棟樓的水' WHERE question_id = 'L384' AND idx = 1;
UPDATE question_options SET text = 'Leave the apartment for the day', gloss = '當天離開公寓' WHERE question_id = 'L384' AND idx = 2;
UPDATE question_options SET text = 'Book flights for the whole team', gloss = '幫全團隊訂機票' WHERE question_id = 'L387' AND idx = 0;
UPDATE question_options SET text = 'Attend a trade show in another city', gloss = '到別的城市參加商展' WHERE question_id = 'L387' AND idx = 2;
UPDATE question_options SET text = 'They live in a house near the museum.', gloss = '他們住在博物館附近。' WHERE question_id = 'L390' AND idx = 0;
UPDATE question_options SET text = 'They work in an office at the museum.', gloss = '他們在博物館的辦公室工作。' WHERE question_id = 'L390' AND idx = 1;
UPDATE question_options SET text = 'The gym closes at nine on weekdays.', gloss = '健身房平日九點關門。' WHERE question_id = 'L392' AND idx = 1;
UPDATE question_options SET text = 'His bus to the city leaves at nine.', gloss = '他去市區的公車九點開。' WHERE question_id = 'L392' AND idx = 2;
UPDATE question_options SET text = 'To close the factory for a short time', gloss = '短期關閉工廠' WHERE question_id = 'L394' AND idx = 0;
UPDATE question_options SET text = 'To cancel the order and find a new supplier', gloss = '取消訂單，另找供應商' WHERE question_id = 'L394' AND idx = 1;
UPDATE question_options SET text = 'Call the supplier again about the delay', gloss = '再打電話向供應商詢問延誤' WHERE question_id = 'L396' AND idx = 1;
UPDATE question_options SET text = 'Visit the factory with the manager', gloss = '和經理一起參觀工廠' WHERE question_id = 'L396' AND idx = 3;
UPDATE question_options SET text = 'Borrow some books', gloss = '借幾本書' WHERE question_id = 'L397' AND idx = 0;
UPDATE question_options SET text = 'Join an evening class', gloss = '參加晚間課程' WHERE question_id = 'L397' AND idx = 1;
UPDATE question_options SET text = 'The shoes she received are the wrong size.', gloss = '她收到的鞋子尺寸不對。' WHERE question_id = 'L3100' AND idx = 1;
UPDATE question_options SET text = 'The website is not accepting her credit card.', gloss = '網站不接受她的信用卡。' WHERE question_id = 'L3100' AND idx = 3;
UPDATE question_options SET text = 'No one was home to sign for the delivery.', gloss = '送貨時沒有人在家簽收。' WHERE question_id = 'L3101' AND idx = 0;
UPDATE question_options SET text = 'The shoes were damaged in the warehouse.', gloss = '鞋子在倉庫裡損壞了。' WHERE question_id = 'L3101' AND idx = 1;
UPDATE question_options SET text = 'The picnic should be canceled this weekend.', gloss = '這週末的野餐應該取消。' WHERE question_id = 'L3103' AND idx = 2;
UPDATE question_options SET text = 'The hall is large enough for every guest.', gloss = '會館夠大，容納得下所有客人。' WHERE question_id = 'L3103' AND idx = 3;
UPDATE question_options SET text = 'It is too expensive for their budget.', gloss = '對他們的預算來說太貴了。' WHERE question_id = 'L3104' AND idx = 2;
UPDATE question_options SET text = 'It has no kitchen for preparing food.', gloss = '沒有可以準備食物的廚房。' WHERE question_id = 'L3104' AND idx = 3;
UPDATE question_options SET text = 'Fly to Singapore for a job interview', gloss = '飛到新加坡參加面試' WHERE question_id = 'L3108' AND idx = 1;
UPDATE question_options SET text = 'Reserve a room for the candidate to visit', gloss = '為應徵者的來訪預訂會議室' WHERE question_id = 'L3108' AND idx = 3;
UPDATE question_options SET text = 'The delivery was more than an hour late.', gloss = '外送晚了一個多小時。' WHERE question_id = 'L3110' AND idx = 0;
UPDATE question_options SET text = 'The price on the receipt was too high.', gloss = '收據上的價格太高。' WHERE question_id = 'L3110' AND idx = 1;
UPDATE question_options SET text = 'Send a new sandwich free of charge tonight', gloss = '今晚免費補送一份新三明治' WHERE question_id = 'L3111' AND idx = 0;
UPDATE question_options SET text = 'Offer a free dessert with the next order', gloss = '下次訂餐送免費甜點' WHERE question_id = 'L3111' AND idx = 3;
UPDATE question_options SET text = 'Hiring two more accountants', gloss = '再聘兩位會計' WHERE question_id = 'L3112' AND idx = 1;
UPDATE question_options SET text = 'Ordering new office equipment', gloss = '訂購新的辦公設備' WHERE question_id = 'L3112' AND idx = 3;
UPDATE question_options SET text = 'Turn off the old system tonight', gloss = '今晚關閉舊系統' WHERE question_id = 'L3114' AND idx = 0;
UPDATE question_options SET text = 'Train the whole team by himself', gloss = '自己訓練整個團隊' WHERE question_id = 'L3114' AND idx = 3;
UPDATE question_options SET text = 'It is unavailable on those days.', gloss = '那幾天沒有車。' WHERE question_id = 'L3116' AND idx = 1;
UPDATE question_options SET text = 'It uses too much fuel in the city.', gloss = '在市區太耗油。' WHERE question_id = 'L3116' AND idx = 2;
UPDATE question_options SET text = 'Order lunch for everyone at the meeting', gloss = '幫與會的所有人訂午餐' WHERE question_id = 'L3120' AND idx = 1;
UPDATE question_options SET text = 'Move the presentation to another day', gloss = '把簡報改到另一天' WHERE question_id = 'L3120' AND idx = 3;
UPDATE question_options SET text = 'Donate food to a local school', gloss = '捐食物給當地學校' WHERE question_id = 'L3121' AND idx = 0;
UPDATE question_options SET text = 'Work part-time at a grocery store', gloss = '在雜貨店兼差' WHERE question_id = 'L3121' AND idx = 1;
UPDATE question_options SET text = 'A signed copy of her contract', gloss = '簽好的合約副本' WHERE question_id = 'L3126' AND idx = 0;
UPDATE question_options SET text = 'A list of questions for the team', gloss = '要問團隊的問題清單' WHERE question_id = 'L3126' AND idx = 1;
UPDATE question_options SET text = 'Pay the driver for the delivery in cash', gloss = '用現金付運費給司機' WHERE question_id = 'L3129' AND idx = 1;
UPDATE question_options SET text = 'Take photos of the room for the store', gloss = '幫店家拍房間的照片' WHERE question_id = 'L3129' AND idx = 2;
UPDATE question_options SET text = 'How to register for a course', gloss = '如何報名課程' WHERE question_id = 'L3130' AND idx = 0;
UPDATE question_options SET text = 'The rules of an essay contest', gloss = '作文比賽的規則' WHERE question_id = 'L3130' AND idx = 1;
UPDATE question_options SET text = 'Checkout was too slow for most users.', gloss = '對多數使用者來說結帳太慢。' WHERE question_id = 'L3133' AND idx = 0;
UPDATE question_options SET text = 'Prices were too high for students.', gloss = '價格對學生來說太高。' WHERE question_id = 'L3133' AND idx = 1;
UPDATE question_options SET text = 'The budget for the project is finished.', gloss = '專案預算已經用完。' WHERE question_id = 'L3134' AND idx = 0;
UPDATE question_options SET text = 'Competitors have launched already.', gloss = '競爭對手已經推出了。' WHERE question_id = 'L3134' AND idx = 1;
UPDATE question_options SET text = 'She wants to buy a new bike from the same shop.', gloss = '她想在同一家店買新腳踏車。' WHERE question_id = 'L3136' AND idx = 2;
UPDATE question_options SET text = 'She enjoys taking the bus to work.', gloss = '她喜歡搭公車上班。' WHERE question_id = 'L3136' AND idx = 3;
UPDATE question_options SET text = 'Broken brakes and a loose seat', gloss = '煞車壞了，座椅鬆動' WHERE question_id = 'L3137' AND idx = 0;
UPDATE question_options SET text = 'A bent wheel and a broken light', gloss = '輪子彎了，車燈壞了' WHERE question_id = 'L3137' AND idx = 1;
UPDATE question_options SET text = 'Lights are too bright for the staff.', gloss = '燈光對員工來說太亮。' WHERE question_id = 'L3140' AND idx = 1;
UPDATE question_options SET text = 'The last electricity bill was lost.', gloss = '上一張電費帳單弄丟了。' WHERE question_id = 'L3140' AND idx = 3;
UPDATE question_options SET text = 'Order coffee and snacks for the meeting', gloss = '幫會議訂咖啡和點心' WHERE question_id = 'L3150' AND idx = 0;
UPDATE question_options SET text = 'Reserve a larger room for the vendors', gloss = '為廠商預訂較大的會議室' WHERE question_id = 'L3150' AND idx = 1;
UPDATE question_options SET text = 'Take two tablets at once with a large glass of water', gloss = '配一大杯水一次吃兩顆' WHERE question_id = 'L3153' AND idx = 0;
UPDATE question_options SET text = 'Call the doctor immediately and stop taking the medicine', gloss = '立刻打給醫師並停藥' WHERE question_id = 'L3153' AND idx = 3;
UPDATE question_options SET text = 'Get a full refund and shop at another store', gloss = '全額退款，改去別家店買' WHERE question_id = 'L3155' AND idx = 0;
UPDATE question_options SET text = 'Wait for the next sale before buying a new coat', gloss = '等下次特賣再買新外套' WHERE question_id = 'L3155' AND idx = 3;
UPDATE question_options SET text = 'Return both of the books early', gloss = '提早歸還兩本書' WHERE question_id = 'L3161' AND idx = 0;
UPDATE question_options SET text = 'Join a study group for exams', gloss = '參加準備考試的讀書會' WHERE question_id = 'L3161' AND idx = 2;
UPDATE question_options SET text = 'She cancels it and asks for a refund', gloss = '她取消訂位並要求退費' WHERE question_id = 'L3163' AND idx = 0;
UPDATE question_options SET text = 'She changes the date to the next day', gloss = '她把日期改到隔天' WHERE question_id = 'L3163' AND idx = 3;
UPDATE question_options SET text = 'Restarting the computer before each call', gloss = '每次通話前重新啟動電腦' WHERE question_id = 'L3167' AND idx = 0;
UPDATE question_options SET text = 'Canceling the recording of the meeting', gloss = '取消會議錄影' WHERE question_id = 'L3167' AND idx = 3;
UPDATE question_options SET text = 'The course is extended by one more week', gloss = '課程延長一週' WHERE question_id = 'L3171' AND idx = 2;
UPDATE question_options SET text = 'She must repeat the course the next year', gloss = '她明年必須重上課程' WHERE question_id = 'L3171' AND idx = 3;
UPDATE question_options SET text = 'To ask the man to call the landlord for approval', gloss = '請男子打電話給房東取得同意' WHERE question_id = 'L3174' AND idx = 1;
UPDATE question_options SET text = 'To complain that the rent has gone up this year', gloss = '抱怨今年房租上漲' WHERE question_id = 'L3174' AND idx = 2;
UPDATE question_options SET text = 'It has a special discount for new clients this week', gloss = '本週對新客戶有特別折扣' WHERE question_id = 'L3179' AND idx = 0;
UPDATE question_options SET text = 'The client has agreed to pay for half of the shipping', gloss = '客戶同意支付一半運費' WHERE question_id = 'L3179' AND idx = 2;
UPDATE question_options SET text = 'Pack the order and take it to the airport', gloss = '包裝訂單並送到機場' WHERE question_id = 'L3180' AND idx = 0;
UPDATE question_options SET text = 'Renegotiate the contract with the client', gloss = '和客戶重新談合約' WHERE question_id = 'L3180' AND idx = 3;
UPDATE question_options SET text = 'Canceling a wedding because of the bad weather', gloss = '因天氣不好取消婚禮' WHERE question_id = 'L3181' AND idx = 0;
UPDATE question_options SET text = 'Hiring musicians to perform on an outdoor stage', gloss = '聘請樂手在戶外舞台表演' WHERE question_id = 'L3181' AND idx = 3;
UPDATE question_options SET text = 'A Spanish exam for beginners', gloss = '初級西班牙語考試' WHERE question_id = 'L3190' AND idx = 0;
UPDATE question_options SET text = 'A part-time job at the café', gloss = '咖啡廳的兼差工作' WHERE question_id = 'L3190' AND idx = 2;
UPDATE question_options SET text = 'One hour of conversation in Spanish only', gloss = '一小時只用西班牙語對話' WHERE question_id = 'L3191' AND idx = 0;
UPDATE question_options SET text = 'Two hours of lessons with a teacher', gloss = '由老師上兩小時的課' WHERE question_id = 'L3191' AND idx = 2;
UPDATE question_options SET text = 'Register online before Wednesday', gloss = '週三前上網報名' WHERE question_id = 'L3192' AND idx = 0;
UPDATE question_options SET text = 'Buy a set of picture cards', gloss = '買一組圖卡' WHERE question_id = 'L3192' AND idx = 1;
UPDATE question_options SET text = 'Her credit card was declined at the front desk.', gloss = '她的信用卡在櫃檯被拒。' WHERE question_id = 'N3007' AND idx = 1;
UPDATE question_options SET text = 'She arrived at the hotel on the wrong date.', gloss = '她在錯誤的日期抵達飯店。' WHERE question_id = 'N3007' AND idx = 3;
UPDATE question_options SET text = 'To request a wake-up call for tomorrow morning', gloss = '要求明早的晨喚服務' WHERE question_id = 'N3008' AND idx = 0;
UPDATE question_options SET text = 'To book a meeting room for tomorrow afternoon', gloss = '預訂明天下午的會議室' WHERE question_id = 'N3008' AND idx = 3;
UPDATE question_options SET text = 'She has already booked Room 5 for another team.', gloss = '她已經幫別的團隊訂了 5 號室。' WHERE question_id = 'N3011' AND idx = 1;
UPDATE question_options SET text = 'She wants to cancel the afternoon presentation.', gloss = '她想取消下午的簡報。' WHERE question_id = 'N3011' AND idx = 2;
UPDATE question_options SET text = 'Set up laptops for new staff', gloss = '幫新員工設定筆電' WHERE question_id = 'N3018' AND idx = 0;
UPDATE question_options SET text = 'Visit a supplier''s warehouse', gloss = '參觀供應商的倉庫' WHERE question_id = 'N3018' AND idx = 1;
UPDATE question_options SET text = 'Ask her manager to let her work from home', gloss = '請主管讓她在家工作' WHERE question_id = 'N3021' AND idx = 2;
UPDATE question_options SET text = 'Change her work schedule for next week', gloss = '更改下週的上班時間' WHERE question_id = 'N3021' AND idx = 3;
UPDATE question_options SET text = 'Call back next week for the results', gloss = '下週再打來問結果' WHERE question_id = 'N3024' AND idx = 0;
UPDATE question_options SET text = 'Bring his insurance card to the desk', gloss = '帶保險卡到櫃檯' WHERE question_id = 'N3024' AND idx = 2;
UPDATE question_options SET text = 'Attend a class at the gym', gloss = '參加健身房的課' WHERE question_id = 'N3027' AND idx = 0;
UPDATE question_options SET text = 'Fill out a form at the desk', gloss = '在櫃檯填表' WHERE question_id = 'N3027' AND idx = 1;
UPDATE question_options SET text = 'At a food stand near the gate', gloss = '入口旁的小吃攤' WHERE question_id = 'N3037' AND idx = 0;
UPDATE question_options SET text = 'At the main ticket office', gloss = '主售票處' WHERE question_id = 'N3037' AND idx = 1;
UPDATE question_options SET text = 'She plays an instrument in a band.', gloss = '她在樂團演奏樂器。' WHERE question_id = 'N3038' AND idx = 0;
UPDATE question_options SET text = 'She volunteered at the event last year.', gloss = '她去年在這個活動當志工。' WHERE question_id = 'N3038' AND idx = 2;
UPDATE question_options SET text = 'A party for festival staff', gloss = '音樂節工作人員派對' WHERE question_id = 'N3039' AND idx = 1;
UPDATE question_options SET text = 'The final concert of the festival', gloss = '音樂節的最後一場音樂會' WHERE question_id = 'N3039' AND idx = 2;
UPDATE question_options SET text = 'A new policy on carry-on bags', gloss = '手提行李的新規定' WHERE question_id = 'L401' AND idx = 0;
UPDATE question_options SET text = 'An extra security inspection', gloss = '額外的安全檢查' WHERE question_id = 'L401' AND idx = 2;
UPDATE question_options SET text = 'To confirm that a payment arrived', gloss = '確認款項已收到' WHERE question_id = 'L404' AND idx = 0;
UPDATE question_options SET text = 'To offer a discount on brochures', gloss = '提供小冊子折扣' WHERE question_id = 'L404' AND idx = 2;
UPDATE question_options SET text = 'The launch of a new product in July', gloss = '七月推出新產品' WHERE question_id = 'L416' AND idx = 1;
UPDATE question_options SET text = 'A reduction in the number of staff', gloss = '裁減員工人數' WHERE question_id = 'L416' AND idx = 2;
UPDATE question_options SET text = 'All members who live near the library branch', gloss = '所有住在分館附近的會員' WHERE question_id = 'L424' AND idx = 1;
UPDATE question_options SET text = 'Members who pay an extra fee of five dollars', gloss = '多付五美元的會員' WHERE question_id = 'L424' AND idx = 3;
UPDATE question_options SET text = 'The elevator near platform three', gloss = '三號月台附近的電梯' WHERE question_id = 'L433' AND idx = 0;
UPDATE question_options SET text = 'A shuttle bus outside the station', gloss = '車站外的接駁車' WHERE question_id = 'L433' AND idx = 2;
UPDATE question_options SET text = 'Everyone must come in daily to meet with clients.', gloss = '每個人都必須每天進辦公室見客戶。' WHERE question_id = 'L434' AND idx = 0;
UPDATE question_options SET text = 'The office will close when there are no client visits.', gloss = '沒有客戶來訪時辦公室就會關閉。' WHERE question_id = 'L434' AND idx = 1;
UPDATE question_options SET text = 'All appointments are canceled today.', gloss = '今天的預約全部取消。' WHERE question_id = 'L443' AND idx = 0;
UPDATE question_options SET text = 'Vaccines are dangerous for children.', gloss = '疫苗對兒童有危險。' WHERE question_id = 'L443' AND idx = 3;
UPDATE question_options SET text = 'All patients who book online', gloss = '所有上網預約的病人' WHERE question_id = 'L445' AND idx = 0;
UPDATE question_options SET text = 'Only patients new to the clinic', gloss = '只有第一次來診所的病人' WHERE question_id = 'L445' AND idx = 2;
UPDATE question_options SET text = 'Announcing a museum closure', gloss = '宣布博物館閉館' WHERE question_id = 'L446' AND idx = 0;
UPDATE question_options SET text = 'Describing how to build a ship', gloss = '說明如何造船' WHERE question_id = 'L446' AND idx = 1;
UPDATE question_options SET text = 'To cancel an order for samples', gloss = '取消樣品訂單' WHERE question_id = 'L449' AND idx = 0;
UPDATE question_options SET text = 'To apply for a design job', gloss = '應徵設計工作' WHERE question_id = 'L449' AND idx = 1;
UPDATE question_options SET text = 'Road construction near the market', gloss = '市場附近道路施工' WHERE question_id = 'L454' AND idx = 0;
UPDATE question_options SET text = 'Ice on bridges on Saturday', gloss = '週六橋面結冰' WHERE question_id = 'L454' AND idx = 3;
UPDATE question_options SET text = 'It came only from sales in physical stores.', gloss = '獲利只來自實體店面。' WHERE question_id = 'L455' AND idx = 0;
UPDATE question_options SET text = 'It doubled because of online sales.', gloss = '因為線上銷售而倍增。' WHERE question_id = 'L455' AND idx = 2;
UPDATE question_options SET text = 'Hire more drivers for deliveries', gloss = '多聘送貨司機' WHERE question_id = 'L457' AND idx = 1;
UPDATE question_options SET text = 'Raise the prices of all products', gloss = '調漲所有產品價格' WHERE question_id = 'L457' AND idx = 2;
UPDATE question_options SET text = 'A coding book for beginners', gloss = '給初學者的程式設計書' WHERE question_id = 'L458' AND idx = 0;
UPDATE question_options SET text = 'A monthly business magazine', gloss = '商業月刊' WHERE question_id = 'L458' AND idx = 1;
UPDATE question_options SET text = 'Printed textbooks by mail', gloss = '郵寄的紙本教科書' WHERE question_id = 'L459' AND idx = 0;
UPDATE question_options SET text = 'Help with finding a new job', gloss = '協助找新工作' WHERE question_id = 'L459' AND idx = 3;
UPDATE question_options SET text = 'Pottery classes for beginners', gloss = '初級陶藝課' WHERE question_id = 'L465' AND idx = 0;
UPDATE question_options SET text = 'Cooking classes on Saturdays', gloss = '週六烹飪課' WHERE question_id = 'L465' AND idx = 2;
UPDATE question_options SET text = 'Leave the building for the whole day', gloss = '整天離開大樓' WHERE question_id = 'L472' AND idx = 1;
UPDATE question_options SET text = 'Pay a repair fee at the main office', gloss = '到管理室繳修理費' WHERE question_id = 'L472' AND idx = 3;
UPDATE question_options SET text = 'Reply with their current password', gloss = '回覆目前的密碼' WHERE question_id = 'L474' AND idx = 0;
UPDATE question_options SET text = 'Click the link and check the sender', gloss = '點連結並確認寄件人' WHERE question_id = 'L474' AND idx = 3;
UPDATE question_options SET text = 'Offer online banking services', gloss = '提供網路銀行服務' WHERE question_id = 'L475' AND idx = 0;
UPDATE question_options SET text = 'Call customers about accounts', gloss = '打電話給客戶談帳戶' WHERE question_id = 'L475' AND idx = 3;
UPDATE question_options SET text = 'As quickly as possible by hand', gloss = '盡快徒手搬' WHERE question_id = 'L480' AND idx = 1;
UPDATE question_options SET text = 'By one person wearing a safety vest', gloss = '由一位穿安全背心的人搬' WHERE question_id = 'L480' AND idx = 2;
UPDATE question_options SET text = 'Breakfast is free for guests who call early.', gloss = '早點打電話的客人早餐免費。' WHERE question_id = 'L482' AND idx = 0;
UPDATE question_options SET text = 'The hotel has no phone service after ten p.m.', gloss = '飯店晚上十點後沒有電話服務。' WHERE question_id = 'L482' AND idx = 1;
UPDATE question_options SET text = 'To report the results of a blood test', gloss = '告知抽血結果' WHERE question_id = 'L485' AND idx = 0;
UPDATE question_options SET text = 'To cancel an appointment on Tuesday', gloss = '取消週二的預約' WHERE question_id = 'L485' AND idx = 1;
UPDATE question_options SET text = 'Exercise for an hour', gloss = '運動一小時' WHERE question_id = 'L486' AND idx = 0;
UPDATE question_options SET text = 'Take some medication', gloss = '吃一些藥' WHERE question_id = 'L486' AND idx = 1;
UPDATE question_options SET text = 'Payment in cash for the blood test', gloss = '抽血檢查的現金費用' WHERE question_id = 'L487' AND idx = 0;
UPDATE question_options SET text = 'A referral letter from another doctor', gloss = '其他醫師的轉診信' WHERE question_id = 'L487' AND idx = 3;
UPDATE question_options SET text = 'The building has no parking spaces for employees.', gloss = '大樓沒有給員工的停車位。' WHERE question_id = 'L491' AND idx = 0;
UPDATE question_options SET text = 'Parking at the new office will be free.', gloss = '新辦公室停車免費。' WHERE question_id = 'L491' AND idx = 2;
UPDATE question_options SET text = 'A campus tour led by the faculty', gloss = '由教師帶領的校園導覽' WHERE question_id = 'L496' AND idx = 1;
UPDATE question_options SET text = 'An admissions test in the main hall', gloss = '主廳的入學測驗' WHERE question_id = 'L496' AND idx = 2;
UPDATE question_options SET text = 'Customers prefer gifts to clear solutions.', gloss = '比起明確的解決辦法，顧客更喜歡禮物。' WHERE question_id = 'L4100' AND idx = 1;
UPDATE question_options SET text = 'Every company needs a loyalty program.', gloss = '每家公司都需要會員優惠計畫。' WHERE question_id = 'L4100' AND idx = 3;
UPDATE question_options SET text = 'Offer a refund for the delayed delivery', gloss = '為延誤的配送退款' WHERE question_id = 'L4101' AND idx = 0;
UPDATE question_options SET text = 'Explain the reason for the long delay', gloss = '說明延誤很久的原因' WHERE question_id = 'L4101' AND idx = 1;
UPDATE question_options SET text = 'A discount on an order next year', gloss = '明年訂單的折扣' WHERE question_id = 'L4102' AND idx = 1;
UPDATE question_options SET text = 'A vague promise to do better', gloss = '模糊地承諾會改進' WHERE question_id = 'L4102' AND idx = 3;
UPDATE question_options SET text = 'A cooking class for residents', gloss = '給居民的烹飪課' WHERE question_id = 'L4103' AND idx = 0;
UPDATE question_options SET text = 'Road repairs in the town center', gloss = '鎮中心的道路維修' WHERE question_id = 'L4103' AND idx = 3;
UPDATE question_options SET text = 'Newspapers, paper, and cardboard', gloss = '報紙、紙張和紙板' WHERE question_id = 'L4104' AND idx = 1;
UPDATE question_options SET text = 'Food waste from household kitchens', gloss = '家庭廚房的廚餘' WHERE question_id = 'L4104' AND idx = 2;
UPDATE question_options SET text = 'Transferring money abroad', gloss = '匯款到國外' WHERE question_id = 'L4106' AND idx = 0;
UPDATE question_options SET text = 'Checking account balances', gloss = '查詢帳戶餘額' WHERE question_id = 'L4106' AND idx = 3;
UPDATE question_options SET text = 'Apply for a home loan by phone', gloss = '用手機申請房貸' WHERE question_id = 'L4107' AND idx = 0;
UPDATE question_options SET text = 'Open a new account for a child', gloss = '幫孩子開新帳戶' WHERE question_id = 'L4107' AND idx = 2;
UPDATE question_options SET text = 'It must be entered again by the user.', gloss = '使用者必須重新輸入。' WHERE question_id = 'L4108' AND idx = 1;
UPDATE question_options SET text = 'It is sent to customers by mail.', gloss = '會郵寄給客戶。' WHERE question_id = 'L4108' AND idx = 3;
UPDATE question_options SET text = 'The garden behind the restaurant', gloss = '餐廳後面的菜園' WHERE question_id = 'L4110' AND idx = 0;
UPDATE question_options SET text = 'A large wholesale market', gloss = '大型批發市場' WHERE question_id = 'L4110' AND idx = 1;
UPDATE question_options SET text = 'Fully remote, with one meeting a month', gloss = '完全遠端，每月開會一次' WHERE question_id = 'L4113' AND idx = 0;
UPDATE question_options SET text = 'Five days a week in the main office', gloss = '每週五天在總公司上班' WHERE question_id = 'L4113' AND idx = 1;
UPDATE question_options SET text = 'Pay a small fine in the app', gloss = '在應用程式付少許罰款' WHERE question_id = 'L4117' AND idx = 0;
UPDATE question_options SET text = 'Call the city to ask for more time', gloss = '打給市府要求延長時間' WHERE question_id = 'L4117' AND idx = 1;
UPDATE question_options SET text = 'Work is not important to the company.', gloss = '工作對公司不重要。' WHERE question_id = 'L4118' AND idx = 0;
UPDATE question_options SET text = 'Gym memberships are mandatory for staff.', gloss = '員工一定要加入健身房。' WHERE question_id = 'L4118' AND idx = 1;
UPDATE question_options SET text = 'The full amount of the monthly fee', gloss = '每月費用全額' WHERE question_id = 'L4119' AND idx = 2;
UPDATE question_options SET text = 'Up to ten dollars for each visit', gloss = '每次最多十美元' WHERE question_id = 'L4119' AND idx = 3;
UPDATE question_options SET text = 'Free delivery on weekdays', gloss = '平日免費送貨' WHERE question_id = 'L4123' AND idx = 0;
UPDATE question_options SET text = 'A free meal at the food court', gloss = '美食街免費餐點' WHERE question_id = 'L4123' AND idx = 2;
UPDATE question_options SET text = 'To invite more charities to the run', gloss = '邀請更多慈善團體參加路跑' WHERE question_id = 'L4126' AND idx = 0;
UPDATE question_options SET text = 'To hold two charity runs in one year', gloss = '一年舉辦兩場慈善路跑' WHERE question_id = 'L4126' AND idx = 3;
UPDATE question_options SET text = 'A new flight schedule for Terminal Three', gloss = '第三航廈的新班表' WHERE question_id = 'L4127' AND idx = 0;
UPDATE question_options SET text = 'Job openings in airport construction', gloss = '機場工程的職缺' WHERE question_id = 'L4127' AND idx = 2;
UPDATE question_options SET text = 'Passengers who need help with several pieces of luggage', gloss = '有好幾件行李、需要協助的乘客' WHERE question_id = 'L4129' AND idx = 0;
UPDATE question_options SET text = 'Passengers who lost their tickets on the shuttle bus', gloss = '在接駁車上遺失機票的乘客' WHERE question_id = 'L4129' AND idx = 3;
UPDATE question_options SET text = 'Attend product training in Room 204', gloss = '在 204 室參加產品訓練' WHERE question_id = 'L4130' AND idx = 0;
UPDATE question_options SET text = 'Present a summary to their team', gloss = '向團隊報告摘要' WHERE question_id = 'L4130' AND idx = 2;
UPDATE question_options SET text = 'The renovation of a library', gloss = '圖書館整修' WHERE question_id = 'L4133' AND idx = 0;
UPDATE question_options SET text = 'New opening hours for members', gloss = '會員的新開放時間' WHERE question_id = 'L4133' AND idx = 3;
UPDATE question_options SET text = 'Seats cost five dollars for members', gloss = '會員座位要五美元' WHERE question_id = 'L4134' AND idx = 0;
UPDATE question_options SET text = 'The author requested a list of names', gloss = '作者要求提供名單' WHERE question_id = 'L4134' AND idx = 2;
UPDATE question_options SET text = 'To announce that a new doctor has arrived', gloss = '宣布有新醫師到任' WHERE question_id = 'L4136' AND idx = 1;
UPDATE question_options SET text = 'To change the clinic hours on weekdays', gloss = '更改平日看診時間' WHERE question_id = 'L4136' AND idx = 2;
UPDATE question_options SET text = 'Full refunds within thirty days of purchase', gloss = '購買三十天內全額退款' WHERE question_id = 'L4141' AND idx = 0;
UPDATE question_options SET text = 'Refunds only for members with a voucher', gloss = '只退款給持有禮券的會員' WHERE question_id = 'L4141' AND idx = 3;
UPDATE question_options SET text = 'An application form for next year', gloss = '明年的入學申請表' WHERE question_id = 'L4144' AND idx = 0;
UPDATE question_options SET text = 'A free lunch at the student center', gloss = '學生中心的免費午餐' WHERE question_id = 'L4144' AND idx = 3;
UPDATE question_options SET text = 'The opening of a new hotel by the sea', gloss = '海邊新飯店開幕' WHERE question_id = 'L4145' AND idx = 0;
UPDATE question_options SET text = 'An increase in room rates next week', gloss = '下週房價調漲' WHERE question_id = 'L4145' AND idx = 2;
UPDATE question_options SET text = 'Reply to the sender and ask for proof of identity', gloss = '回覆寄件人，要求身分證明' WHERE question_id = 'L4149' AND idx = 0;
UPDATE question_options SET text = 'Print it and show it to their department manager', gloss = '印出來給部門主管看' WHERE question_id = 'L4149' AND idx = 3;
UPDATE question_options SET text = 'A small payment at the end of each completed shift', gloss = '每次值班結束後的少許酬勞' WHERE question_id = 'L4156' AND idx = 0;
UPDATE question_options SET text = 'Reserved seats at all of the evening screenings', gloss = '所有晚場的保留座位' WHERE question_id = 'L4156' AND idx = 2;
UPDATE question_options SET text = 'Close two stores that are losing money every month', gloss = '關閉兩家每月虧損的店' WHERE question_id = 'L4159' AND idx = 0;
UPDATE question_options SET text = 'Hire a new sales team to increase online revenue', gloss = '聘請新業務團隊提升線上營收' WHERE question_id = 'L4159' AND idx = 3;
UPDATE question_options SET text = 'An increase in the rent', gloss = '房租調漲' WHERE question_id = 'L4160' AND idx = 0;
UPDATE question_options SET text = 'New rules for the laundry', gloss = '洗衣間的新規定' WHERE question_id = 'L4160' AND idx = 2;
UPDATE question_options SET text = 'Move their cars out of the basement', gloss = '把車移出地下室' WHERE question_id = 'L4162' AND idx = 0;
UPDATE question_options SET text = 'Clean the laundry room on their floor', gloss = '打掃自己樓層的洗衣間' WHERE question_id = 'L4162' AND idx = 3;
UPDATE question_options SET text = 'The ticket costs less than the express one', gloss = '車票比快車便宜' WHERE question_id = 'L4168' AND idx = 0;
UPDATE question_options SET text = 'The local train is faster in the morning', gloss = '早上普通車比較快' WHERE question_id = 'L4168' AND idx = 2;
UPDATE question_options SET text = 'For all orders placed before noon', gloss = '所有中午前下的訂單' WHERE question_id = 'L4170' AND idx = 2;
UPDATE question_options SET text = 'For every order in the first month', gloss = '第一個月的所有訂單' WHERE question_id = 'L4170' AND idx = 3;
UPDATE question_options SET text = 'Go to the service desk on the first floor of the store', gloss = '到店內一樓的服務台' WHERE question_id = 'L4171' AND idx = 0;
UPDATE question_options SET text = 'Show their receipt to a cashier near the main entrance', gloss = '在大門附近向收銀員出示收據' WHERE question_id = 'L4171' AND idx = 3;
UPDATE question_options SET text = 'They won an award from the industry.', gloss = '他們得到業界獎項。' WHERE question_id = 'N4001' AND idx = 1;
UPDATE question_options SET text = 'They hired several new staff members.', gloss = '他們聘了幾位新員工。' WHERE question_id = 'N4001' AND idx = 2;
UPDATE question_options SET text = 'A photo ID issued by the city', gloss = '市政府核發的附照片證件' WHERE question_id = 'N4009' AND idx = 0;
UPDATE question_options SET text = 'A signed copy of the contract', gloss = '簽好的合約副本' WHERE question_id = 'N4009' AND idx = 3;
UPDATE question_options SET text = 'To introduce a new employee to the team', gloss = '向團隊介紹新員工' WHERE question_id = 'N4022' AND idx = 1;
UPDATE question_options SET text = 'To advertise a product to new customers', gloss = '向新客戶宣傳產品' WHERE question_id = 'N4022' AND idx = 3;
UPDATE question_options SET text = 'It improves the security of the account.', gloss = '提高帳戶安全。' WHERE question_id = 'N4024' AND idx = 1;
UPDATE question_options SET text = 'It is required before logging in.', gloss = '登入前一定要上傳。' WHERE question_id = 'N4024' AND idx = 3;
UPDATE question_options SET text = 'The budget is too small for the work.', gloss = '預算不足以完成工程。' WHERE question_id = 'N4029' AND idx = 1;
UPDATE question_options SET text = 'The client has changed the design again.', gloss = '客戶又改了設計。' WHERE question_id = 'N4029' AND idx = 3;
UPDATE question_options SET text = 'Contact the client by e-mail', gloss = '用電子郵件聯絡客戶' WHERE question_id = 'N4030' AND idx = 0;
UPDATE question_options SET text = 'Order new flooring materials', gloss = '訂購新的地板材料' WHERE question_id = 'N4030' AND idx = 2;
UPDATE question_options SET text = 'A room with an ocean view', gloss = '海景房' WHERE question_id = 'R704' AND idx = 0;
UPDATE question_options SET text = 'Free parking at the hotel', gloss = '飯店免費停車' WHERE question_id = 'R704' AND idx = 3;
UPDATE question_options SET text = 'The history of office design in cities', gloss = '城市辦公室設計的歷史' WHERE question_id = 'R710' AND idx = 0;
UPDATE question_options SET text = 'Advice on how to find a remote job', gloss = '如何找到遠端工作的建議' WHERE question_id = 'R710' AND idx = 2;
UPDATE question_options SET text = 'More interruptions from coworkers', gloss = '同事打擾變多' WHERE question_id = 'R711' AND idx = 0;
UPDATE question_options SET text = 'Longer commuting time on some days', gloss = '有些日子通勤時間變長' WHERE question_id = 'R711' AND idx = 1;
UPDATE question_options SET text = 'Tom lost his laptop and needs a new one.', gloss = 'Tom 弄丟筆電，需要新的。' WHERE question_id = 'R713' AND idx = 1;
UPDATE question_options SET text = 'The meeting room was already in use then.', gloss = '會議室那時已有人使用。' WHERE question_id = 'R713' AND idx = 3;
UPDATE question_options SET text = 'A cover letter with two recommendations', gloss = '求職信和兩封推薦信' WHERE question_id = 'R716' AND idx = 1;
UPDATE question_options SET text = 'A short video introduction in English', gloss = '一段簡短的英文自我介紹影片' WHERE question_id = 'R716' AND idx = 3;
UPDATE question_options SET text = 'She worked at BrightMedia as a student intern.', gloss = '她當學生時在 BrightMedia 實習過。' WHERE question_id = 'R717' AND idx = 1;
UPDATE question_options SET text = 'She has only two years of experience in retail.', gloss = '她只有兩年零售業經驗。' WHERE question_id = 'R717' AND idx = 3;
UPDATE question_options SET text = 'They include unlimited group classes at no extra cost.', gloss = '包含無限次團體課程，不另收費。' WHERE question_id = 'R724' AND idx = 1;
UPDATE question_options SET text = 'They allow access to all FitZone locations in the city.', gloss = '可以使用市內所有 FitZone 分店。' WHERE question_id = 'R724' AND idx = 2;
UPDATE question_options SET text = 'the total sales that a company makes in a year', gloss = '公司一年的總銷售額' WHERE question_id = 'R731' AND idx = 2;
UPDATE question_options SET text = 'the number of new products sold each month', gloss = '每月賣出的新產品數量' WHERE question_id = 'R731' AND idx = 3;
UPDATE question_options SET text = 'It is the date when he will check out.', gloss = '那是他退房的日期。' WHERE question_id = 'R735' AND idx = 0;
UPDATE question_options SET text = 'It is the day his flight arrives in the city.', gloss = '那是他的班機抵達當地的日子。' WHERE question_id = 'R735' AND idx = 2;
UPDATE question_options SET text = 'At the front desk on Monday', gloss = '週一在櫃檯' WHERE question_id = 'R738' AND idx = 0;
UPDATE question_options SET text = 'On a list by the loading dock', gloss = '裝卸區旁的名單上' WHERE question_id = 'R738' AND idx = 3;
UPDATE question_options SET text = 'In the evening after the last class ends', gloss = '晚上最後一堂課結束後' WHERE question_id = 'R758' AND idx = 0;
UPDATE question_options SET text = 'During general admission on weekdays', gloss = '平日一般開放時段' WHERE question_id = 'R758' AND idx = 3;
UPDATE question_options SET text = 'They commute longer than older employees.', gloss = '他們通勤時間比年長員工長。' WHERE question_id = 'R767' AND idx = 0;
UPDATE question_options SET text = 'They dislike hybrid work and fixed schedules.', gloss = '他們不喜歡混合辦公和固定班表。' WHERE question_id = 'R767' AND idx = 2;
UPDATE question_options SET text = 'Banning remote work for teams with many new members', gloss = '禁止新成員多的團隊遠端工作' WHERE question_id = 'R768' AND idx = 1;
UPDATE question_options SET text = 'Letting workers choose their own office days each week', gloss = '讓員工每週自行選擇進辦公室的日子' WHERE question_id = 'R768' AND idx = 2;
UPDATE question_options SET text = 'A refund to her credit card', gloss = '退款到信用卡' WHERE question_id = 'R769' AND idx = 0;
UPDATE question_options SET text = 'A repair by a technician', gloss = '由技術人員維修' WHERE question_id = 'R769' AND idx = 1;
UPDATE question_options SET text = 'She wants to visit the store this weekend.', gloss = '她這週末想去店裡。' WHERE question_id = 'R770' AND idx = 0;
UPDATE question_options SET text = 'The coffee maker is small enough to carry.', gloss = '咖啡機夠小，可以隨身帶。' WHERE question_id = 'R770' AND idx = 1;
UPDATE question_options SET text = 'To buy their paper tickets', gloss = '購買紙本車票' WHERE question_id = 'R773' AND idx = 0;
UPDATE question_options SET text = 'To wait for the elevator', gloss = '等候電梯' WHERE question_id = 'R773' AND idx = 1;
UPDATE question_options SET text = 'Pay an extra fee at the front desk', gloss = '在櫃檯付額外費用' WHERE question_id = 'R777' AND idx = 0;
UPDATE question_options SET text = 'Arrive one hour before the class', gloss = '上課前一小時到' WHERE question_id = 'R777' AND idx = 2;
UPDATE question_options SET text = 'It is too easy for most learners.', gloss = '對多數學習者來說太簡單。' WHERE question_id = 'R780' AND idx = 1;
UPDATE question_options SET text = 'It is suitable only for beginners.', gloss = '只適合初學者。' WHERE question_id = 'R780' AND idx = 3;
UPDATE question_options SET text = 'Recorded lessons online', gloss = '線上預錄課程' WHERE question_id = 'R781' AND idx = 0;
UPDATE question_options SET text = 'The lists of phrases', gloss = '片語清單' WHERE question_id = 'R781' AND idx = 1;
UPDATE question_options SET text = 'They finish the course much faster.', gloss = '他們完成課程快很多。' WHERE question_id = 'R783' AND idx = 0;
UPDATE question_options SET text = 'They receive extra feedback each week.', gloss = '他們每週得到額外回饋。' WHERE question_id = 'R783' AND idx = 3;
UPDATE question_options SET text = 'He does not want to go outside.', gloss = '他不想出門。' WHERE question_id = 'R789' AND idx = 0;
UPDATE question_options SET text = 'The festival has been canceled.', gloss = '慶典已經取消。' WHERE question_id = 'R789' AND idx = 1;
UPDATE question_options SET text = 'She should take the elevator to the top.', gloss = '她應該搭電梯到頂樓。' WHERE question_id = 'R7164' AND idx = 0;
UPDATE question_options SET text = 'It is closed to visitors on Fridays.', gloss = '週五不開放訪客進入。' WHERE question_id = 'R7164' AND idx = 1;
UPDATE question_options SET text = 'It runs all night on weekends.', gloss = '週末整晚行駛。' WHERE question_id = 'R7190' AND idx = 0;
UPDATE question_options SET text = 'It stops next to the City Library.', gloss = '停靠在市立圖書館旁。' WHERE question_id = 'R7190' AND idx = 2;
UPDATE question_options SET text = 'The meeting room and time conflict with another booking', gloss = '會議室和時間與另一個預約衝突' WHERE question_id = 'R7199' AND idx = 0;
UPDATE question_options SET text = 'The budget copies are insufficient for all attendees', gloss = '預算表份數不夠所有出席者使用' WHERE question_id = 'R7199' AND idx = 2;
UPDATE question_options SET text = 'Call the client directly before the meeting', gloss = '開會前直接打給客戶' WHERE question_id = 'R7200' AND idx = 0;
UPDATE question_options SET text = 'Review the contract and return it to Marcus', gloss = '看完合約後交還給 Marcus' WHERE question_id = 'R7200' AND idx = 3;
UPDATE question_options SET text = 'Screens that crack after being dropped', gloss = '摔落後破裂的螢幕' WHERE question_id = 'R7206' AND idx = 0;
UPDATE question_options SET text = 'Battery replacement at any time', gloss = '隨時更換電池' WHERE question_id = 'R7206' AND idx = 3;
UPDATE question_options SET text = 'It has never changed since opening', gloss = '開幕以來從未改變' WHERE question_id = 'R7208' AND idx = 0;
UPDATE question_options SET text = 'It is printed in Italian and English', gloss = '用義大利文和英文印製' WHERE question_id = 'R7208' AND idx = 2;
UPDATE question_options SET text = 'The chairs were out of stock for a week', gloss = '椅子缺貨一週' WHERE question_id = 'R7210' AND idx = 0;
UPDATE question_options SET text = 'The address on the order was wrong', gloss = '訂單上的地址有誤' WHERE question_id = 'R7210' AND idx = 2;
UPDATE question_options SET text = 'Every morning before the first group class', gloss = '每天早上第一堂團體課前' WHERE question_id = 'R7213' AND idx = 0;
UPDATE question_options SET text = 'On weekends, when the gym closes early', gloss = '健身房提早關門的週末' WHERE question_id = 'R7213' AND idx = 2;
UPDATE question_options SET text = 'A visit to the gym with a doctor', gloss = '和醫師一起到健身房' WHERE question_id = 'R7214' AND idx = 0;
UPDATE question_options SET text = 'Payment of three months'' fees in advance', gloss = '預付三個月費用' WHERE question_id = 'R7214' AND idx = 2;
UPDATE question_options SET text = 'Experience with a programming language', gloss = '使用程式語言的經驗' WHERE question_id = 'R7216' AND idx = 0;
UPDATE question_options SET text = 'Several years of business experience', gloss = '多年商務經驗' WHERE question_id = 'R7216' AND idx = 3;
UPDATE question_options SET text = 'A free helmet and a set of lights for riding', gloss = '免費安全帽和一組車燈' WHERE question_id = 'R7220' AND idx = 0;
UPDATE question_options SET text = 'A two-year warranty on all of the parts', gloss = '所有零件兩年保固' WHERE question_id = 'R7220' AND idx = 3;
UPDATE question_options SET text = 'Where the nearest store is located', gloss = '最近的門市在哪裡' WHERE question_id = 'R7221' AND idx = 1;
UPDATE question_options SET text = 'Which of the bicycles is the fastest', gloss = '哪一款腳踏車最快' WHERE question_id = 'R7221' AND idx = 3;
UPDATE question_options SET text = 'Park in the garage and pay at the machine', gloss = '停在車庫並用機器付費' WHERE question_id = 'R7223' AND idx = 0;
UPDATE question_options SET text = 'Call the shuttle driver from the entrance', gloss = '在入口打電話給接駁車司機' WHERE question_id = 'R7223' AND idx = 2;
UPDATE question_options SET text = 'Pay a registration fee for both of them', gloss = '付兩人的報名費' WHERE question_id = 'R7228' AND idx = 0;
UPDATE question_options SET text = 'Bring gloves and bags for the whole group', gloss = '為全組帶手套和袋子' WHERE question_id = 'R7228' AND idx = 3;
UPDATE question_options SET text = 'Mail the purifier to a service center abroad', gloss = '把清淨機寄到國外的服務中心' WHERE question_id = 'R7233' AND idx = 0;
UPDATE question_options SET text = 'Subscribe to filter deliveries for one year', gloss = '訂閱一年的濾網配送' WHERE question_id = 'R7233' AND idx = 3;
UPDATE question_options SET text = 'At the café near the library', gloss = '圖書館附近的咖啡廳' WHERE question_id = 'R7235' AND idx = 0;
UPDATE question_options SET text = 'At Grace''s house on Saturday', gloss = '週六在 Grace 家' WHERE question_id = 'R7235' AND idx = 2;
UPDATE question_options SET text = 'The length of the first chapter', gloss = '第一章的長度' WHERE question_id = 'R7236' AND idx = 1;
UPDATE question_options SET text = 'The family tree on the first page', gloss = '第一頁的家族樹' WHERE question_id = 'R7236' AND idx = 3;
UPDATE question_options SET text = 'Unlimited devices for one year', gloss = '一年內不限裝置數' WHERE question_id = 'R7243' AND idx = 0;
UPDATE question_options SET text = 'Offline access to all of the notes', gloss = '離線存取所有筆記' WHERE question_id = 'R7243' AND idx = 2;
UPDATE question_options SET text = 'Weekday evenings in May', gloss = '五月的平日晚上' WHERE question_id = 'R7246' AND idx = 2;
UPDATE question_options SET text = 'Any day, by appointment', gloss = '任何一天，需預約' WHERE question_id = 'R7246' AND idx = 3;
UPDATE question_options SET text = 'How much the health screening costs', gloss = '健康檢查要多少錢' WHERE question_id = 'R7247' AND idx = 1;
UPDATE question_options SET text = 'Whether parking at the clinic is free', gloss = '診所停車是否免費' WHERE question_id = 'R7247' AND idx = 3;
UPDATE question_options SET text = 'They are turned away at the museum entrance.', gloss = '他們在博物館入口被拒絕入場。' WHERE question_id = 'R7249' AND idx = 0;
UPDATE question_options SET text = 'They pay double the normal admission price.', gloss = '他們要付兩倍的一般票價。' WHERE question_id = 'R7249' AND idx = 2;
UPDATE question_options SET text = 'It is too late to return it, even with a receipt', gloss = '就算有收據也來不及退' WHERE question_id = 'R7253' AND idx = 1;
UPDATE question_options SET text = 'It can be exchanged only for credit at the store', gloss = '只能換成店內購物金' WHERE question_id = 'R7253' AND idx = 2;
UPDATE question_options SET text = 'Employees must volunteer on weekends twice a year.', gloss = '員工每年必須有兩次在週末當志工。' WHERE question_id = 'N7002' AND idx = 1;
UPDATE question_options SET text = 'The program will be limited to department managers.', gloss = '計畫只限部門主管參加。' WHERE question_id = 'N7002' AND idx = 2;
UPDATE question_options SET text = 'Registering the bike a few days late', gloss = '晚幾天登記腳踏車' WHERE question_id = 'N7007' AND idx = 1;
UPDATE question_options SET text = 'Replacing the tires at another store', gloss = '在別家店換輪胎' WHERE question_id = 'N7007' AND idx = 3;
UPDATE question_options SET text = 'He has already finished the slides for today.', gloss = '他已經做完今天的投影片。' WHERE question_id = 'N7010' AND idx = 0;
UPDATE question_options SET text = 'The presentation will be shorter than expected.', gloss = '簡報會比預期短。' WHERE question_id = 'N7010' AND idx = 3;
UPDATE question_options SET text = 'It will be held online this week.', gloss = '這週會在線上舉行。' WHERE question_id = 'N7011' AND idx = 0;
UPDATE question_options SET text = 'It has been postponed by a day.', gloss = '延後了一天。' WHERE question_id = 'N7011' AND idx = 2;
UPDATE question_options SET text = 'To invite residents to a festival in the park', gloss = '邀請居民參加公園的慶典' WHERE question_id = 'N7013' AND idx = 0;
UPDATE question_options SET text = 'To announce the opening of a new library', gloss = '宣布新圖書館開幕' WHERE question_id = 'N7013' AND idx = 2;
UPDATE question_options SET text = 'To report the results of this year''s sales', gloss = '報告今年的銷售結果' WHERE question_id = 'N7017' AND idx = 0;
UPDATE question_options SET text = 'To announce the arrival of a new director', gloss = '宣布新主管到任' WHERE question_id = 'N7017' AND idx = 3;
UPDATE question_options SET text = 'The battery died quickly when he was on the train.', gloss = '他在火車上時，電池很快就沒電。' WHERE question_id = 'N7022' AND idx = 0;
UPDATE question_options SET text = 'The sound was unclear when he made phone calls.', gloss = '他打電話時聲音不清楚。' WHERE question_id = 'N7022' AND idx = 1;
UPDATE question_options SET text = 'On April 16, before the movers come in', gloss = '4 月 16 日搬家公司來之前' WHERE question_id = 'N7030' AND idx = 0;
UPDATE question_options SET text = 'On April 21, after they arrive at work', gloss = '4 月 21 日到公司後' WHERE question_id = 'N7030' AND idx = 1;
UPDATE question_options SET text = 'It will start in May for part-time employees.', gloss = '五月起適用於兼職員工。' WHERE question_id = 'N7031' AND idx = 1;
UPDATE question_options SET text = 'It requires the approval of every manager.', gloss = '需要每位主管同意。' WHERE question_id = 'N7031' AND idx = 3;
UPDATE question_options SET text = 'Students who register a month early', gloss = '提早一個月報名的學生' WHERE question_id = 'N7040' AND idx = 1;
UPDATE question_options SET text = 'Former students and their families', gloss = '校友和他們的家人' WHERE question_id = 'N7040' AND idx = 3;
UPDATE question_options SET text = 'She plans to move abroad after one year.', gloss = '她打算一年後搬到國外。' WHERE question_id = 'N7046' AND idx = 0;
UPDATE question_options SET text = 'They are listed as required for the job.', gloss = '職缺要求列出了這些能力。' WHERE question_id = 'N7046' AND idx = 2;
UPDATE question_options SET text = 'Her current printer is broken and cannot be fixed.', gloss = '她目前的印表機壞了，修不好。' WHERE question_id = 'N7061' AND idx = 0;
UPDATE question_options SET text = 'She is planning a conference for her clients.', gloss = '她正在為客戶籌辦會議。' WHERE question_id = 'N7061' AND idx = 2;
UPDATE question_options SET text = 'It cannot be arranged on weekdays.', gloss = '平日無法安排。' WHERE question_id = 'N7063' AND idx = 1;
UPDATE question_options SET text = 'It will be free of charge this month.', gloss = '本月免費。' WHERE question_id = 'N7063' AND idx = 2;
UPDATE question_options SET text = 'A second traveler to the reservation', gloss = '在預訂中加第二位旅客' WHERE question_id = 'N7069' AND idx = 0;
UPDATE question_options SET text = 'A guided tour of the castle on Friday', gloss = '週五的城堡導覽' WHERE question_id = 'N7069' AND idx = 3;
UPDATE question_options SET text = 'He failed the exam last year and must retake it.', gloss = '他去年考試沒過，必須重考。' WHERE question_id = 'N7072' AND idx = 0;
UPDATE question_options SET text = 'It is not required for the job he is applying for.', gloss = '他應徵的工作不需要這項證照。' WHERE question_id = 'N7072' AND idx = 2;
UPDATE question_options SET text = 'It is unused and still in its original box.', gloss = '帳篷沒用過，還在原包裝盒裡。' WHERE question_id = 'N7076' AND idx = 0;
UPDATE question_options SET text = 'She is a Rewards member with a gold card.', gloss = '她是持金卡的會員。' WHERE question_id = 'N7076' AND idx = 3;
UPDATE question_options SET text = 'He lives a long way from the center.', gloss = '他住得離中心很遠。' WHERE question_id = 'N7082' AND idx = 1;
UPDATE question_options SET text = 'He has another class just before it.', gloss = '他在這之前有另一堂課。' WHERE question_id = 'N7082' AND idx = 2;
UPDATE question_options SET text = 'It is too expensive for him.', gloss = '對他來說太貴了。' WHERE question_id = 'N7084' AND idx = 0;
UPDATE question_options SET text = 'He has taken it once before.', gloss = '他以前上過一次。' WHERE question_id = 'N7084' AND idx = 1;
UPDATE question_options SET text = 'It was printed incorrectly the last time.', gloss = '上次印錯了。' WHERE question_id = 'N7086' AND idx = 1;
UPDATE question_options SET text = 'It is too expensive for his new budget.', gloss = '對他的新預算來說太貴。' WHERE question_id = 'N7086' AND idx = 2;
UPDATE question_options SET text = 'She was charged twice for the same room.', gloss = '同一間房她被收了兩次費用。' WHERE question_id = 'N7098' AND idx = 0;
UPDATE question_options SET text = 'She canceled a meal the day before she came.', gloss = '她在抵達前一天取消了一餐。' WHERE question_id = 'N7098' AND idx = 2;
UPDATE question_options SET text = 'Cancel a meeting with a client', gloss = '取消和客戶的會議' WHERE question_id = 'N7104' AND idx = 1;
UPDATE question_options SET text = 'Choose a less expensive hotel', gloss = '選比較便宜的飯店' WHERE question_id = 'N7104' AND idx = 2;
UPDATE question_options SET text = 'To collect warm clothing for children', gloss = '為兒童募集保暖衣物' WHERE question_id = 'N7110' AND idx = 0;
UPDATE question_options SET text = 'To recruit paid staff for the holidays', gloss = '招募假期的有薪員工' WHERE question_id = 'N7110' AND idx = 1;
UPDATE question_options SET text = 'They will drive Owen to the center.', gloss = '他們會開車載 Owen 到中心。' WHERE question_id = 'N7114' AND idx = 1;
UPDATE question_options SET text = 'They have already registered online.', gloss = '他們已經上網登記了。' WHERE question_id = 'N7114' AND idx = 3;
UPDATE question_options SET text = 'She works at a store in Hillside Mall.', gloss = '她在 Hillside Mall 的商店上班。' WHERE question_id = 'N7116' AND idx = 0;
UPDATE question_options SET text = 'She drives to work when it is raining.', gloss = '下雨時她開車上班。' WHERE question_id = 'N7116' AND idx = 3;
UPDATE question_options SET text = 'He missed the last bus of the evening.', gloss = '他錯過了晚上的末班車。' WHERE question_id = 'N7118' AND idx = 0;
UPDATE question_options SET text = 'He has to pay more for his bus pass.', gloss = '他的公車月票變貴了。' WHERE question_id = 'N7118' AND idx = 2;
UPDATE question_options SET text = 'The success of a software company', gloss = '一家軟體公司的成功' WHERE question_id = 'M7001' AND idx = 1;
UPDATE question_options SET text = 'A new tax on businesses in the city', gloss = '市內對企業的新稅' WHERE question_id = 'M7001' AND idx = 2;
UPDATE question_options SET text = 'On the corner of their own desks', gloss = '自己辦公桌的角落' WHERE question_id = 'M7015' AND idx = 0;
UPDATE question_options SET text = 'In the green bins for compost waste', gloss = '綠色的堆肥桶' WHERE question_id = 'M7015' AND idx = 3;
UPDATE question_groups SET stimulus = 'To: All Employees
From: Facilities Management
Subject: Parking Lot Resurfacing

Please be advised that the north parking lot will be closed from Monday, May 5, through Friday, May 9, while the surface is repaved. During this period, employees who normally park in the north lot (1) ______ to use the overflow lot on Carver Street.

A free shuttle will run between the Carver Street lot and the main entrance every fifteen minutes from 7:00 a.m. to 7:00 p.m. (2) ______ Employees who expect to arrive before 7:00 a.m. should contact Facilities in advance so that alternative arrangements can be made.

We understand that this may cause some inconvenience, and we appreciate your (3) ______. The work has been scheduled for early May because the weather is usually dry, which allows the new surface to set properly. (4) ______ the project is completed, the north lot will have brighter lighting and thirty additional parking spaces.' WHERE id = 'N6-01';
UPDATE question_groups SET stimulus = 'Dear Mr. Hoffman,

Thank you for your recent order from Linden Home Goods. We are writing to let you know that one of the items you purchased, the Ashford ceramic table lamp, is (1) ______ out of stock. Our supplier has informed us that new stock will arrive in approximately three weeks.

The other items in your order, a set of cotton towels and a bath mat, were shipped this morning. (2) ______

For the lamp, you have two options. You may wait for the new stock to arrive, in which case we will ship the lamp at no additional (3) ______ to you. Alternatively, you may cancel this part of your order and receive a full refund to your original payment method. (4) ______, simply reply to this e-mail and let us know which option you prefer.

We apologize for the delay.

Sincerely,
Customer Care Team
Linden Home Goods' WHERE id = 'N6-02';
UPDATE question_groups SET stimulus = 'MEMO
To: Marketing Department Staff
From: Helen Brooks, Vice President
Date: March 3

I am pleased to announce that Carlos Mendez will join us as Director of Marketing on March 17. Mr. Mendez comes to us from Altavista Media, where he (1) ______ the company''s digital advertising division for the past six years. Under his leadership, the division''s revenue more than doubled.

Mr. Mendez will be responsible for (2) ______ all of our marketing campaigns and managing our relationships with outside agencies. (3) ______ He has also expressed strong interest in expanding our presence on social media platforms.

Please join me in welcoming Mr. Mendez to the team. A brief reception will be held in the fifth-floor lounge on his first day at 3:00 p.m. I hope you will all be able to (4) ______.' WHERE id = 'N6-03';
UPDATE question_groups SET stimulus = 'Westbrook Public Library — Summer Reading Challenge

This summer, the Westbrook Public Library invites readers of all ages to take part in our annual Summer Reading Challenge. The program runs from June 15 to August 15, and (1) ______ is free.

Participants set their own reading goal and record the books they finish in a reading log, which can be picked up at the front desk or downloaded from our website. (2) ______ who reach their goal will receive a certificate and a coupon for a free drink at the Corner Café.

(3) ______ On August 22, we will hold a celebration in the library garden for all participants, with live music, games, and a prize drawing. Last year, more than 800 people joined the challenge, and we hope to (4) ______ that number this year.

For more information, please speak with any member of our staff.' WHERE id = 'N6-04';
UPDATE question_groups SET stimulus = 'Dear Valued Customer,

We are writing to inform you that version 5.0 of our TaskFlow project management software will be released on October 1. This update includes several features that our customers have (1) ______ requested, including a calendar view and the ability to attach files directly to tasks.

The update will be installed automatically. (2) ______, you will not need to take any action. However, please note that TaskFlow will be unavailable for about two hours on the morning of October 1 while the update is being installed. (3) ______

We have also prepared a series of short video tutorials to help you get started with the new features. (4) ______ can be found in the Help section of our website.

Thank you for choosing TaskFlow.' WHERE id = 'N6-05';
UPDATE question_groups SET stimulus = 'Dear Ms. Chang,

Thank you for choosing the Harborview Hotel. This e-mail confirms your reservation for a deluxe room with an ocean view from November 12 to November 15.

Check-in begins at 3:00 p.m., and check-out is at 11:00 a.m. If you expect to arrive (1) ______ than 10:00 p.m., please let us know so that we can hold your room. (2) ______

As a guest of the hotel, you will have free access to our fitness center and outdoor pool. Breakfast is served daily in the Seaside Café from 6:30 to 10:30 a.m. and is (3) ______ in your room rate.

Should you need to cancel or change your reservation, please do so at least 48 hours before your arrival date. (4) ______ made after that time will be charged for one night.

We look forward to welcoming you.' WHERE id = 'N6-06';
UPDATE question_groups SET stimulus = 'Kestrel Logistics — Now Hiring: Warehouse Supervisor

Kestrel Logistics, a leading provider of shipping and storage services in the Pacific Northwest, is seeking an experienced warehouse supervisor for its new distribution center in Tacoma. The successful candidate will (1) ______ a team of approximately twenty workers on the evening shift.

Responsibilities include assigning daily tasks, monitoring inventory levels, and ensuring that all safety procedures are followed. (2) ______

Applicants should have at least three years of warehouse experience, including one year in a supervisory role. Familiarity with inventory management software is (3) ______ but not required.

We offer competitive pay, full health benefits, and paid training. (4) ______ interested candidates should submit a résumé and cover letter through our careers page by June 30.' WHERE id = 'N6-07';
UPDATE question_groups SET stimulus = 'FOR IMMEDIATE RELEASE

Chef Amira Haddad to Open Second Restaurant

PORTLAND — Chef Amira Haddad, whose restaurant Olive & Thyme has been one of the city''s most popular dining spots since 2019, will open a second location in the Pearl District next month. The new restaurant, called Saffron House, will (1) ______ in dishes from North Africa and the Middle East.

"I''ve always wanted to cook the food I grew up with," said Ms. Haddad. "Saffron House is a dream come true." (2) ______

The 80-seat restaurant will be open for dinner Tuesday through Sunday. Lunch service will be added in the spring. Reservations can be made online beginning May 1, (3) ______ walk-in guests are also welcome.

Olive & Thyme will continue to operate at its current location on Burnside Street, with its (4) ______ menu and staff.' WHERE id = 'N6-08';
UPDATE question_groups SET stimulus = 'To: All Department Managers
From: Finance Department
Re: New Expense Reporting Procedure

Starting July 1, all expense reports must be submitted through the new online system, ExpensePro. Paper forms will no longer be accepted. (1) ______

To use ExpensePro, employees will need to scan or photograph their receipts and upload them along with each claim. Managers will then receive an e-mail notification and can approve claims directly from their phones. We expect this change to reduce processing time (2) ______ nearly half.

Training sessions will be offered on June 20 and June 24 in Conference Room 2. Managers are strongly encouraged to attend one of these sessions and to share the information with their teams. A detailed user guide has also been posted on the company intranet for your (3) ______.

Questions about the new system should be (4) ______ to Paula Reyes in the Finance Department.' WHERE id = 'N6-09';
UPDATE question_groups SET stimulus = 'Dear Patients,

We are excited to announce that Brightwater Family Clinic will be moving to a larger facility at 410 Elm Avenue, effective September 8. The new building, which is located just two blocks from our current office, will allow us to see more patients and (1) ______ waiting times.

Our phone number, e-mail address, and office hours will remain the same. (2) ______ Appointments that have already been scheduled for September 8 or later will take place at the new location.

The new clinic offers free parking for patients, as well as easy access to public transportation. In addition, we have added a pharmacy on the ground floor, so you can pick up prescriptions (3) ______ after your appointment.

If you have any questions about the move, please do not hesitate to contact our front desk. We look forward to (4) ______ you at our new home.

Sincerely,
Dr. Laura Chen' WHERE id = 'N6-10';
UPDATE question_groups SET stimulus = 'Dear Mr. Patel,

Thank you for taking the time to share your feedback about your recent stay at the Meridian Inn. We were sorry to hear that the air conditioning in your room was not working (1) ______ during your visit.

I have spoken with our maintenance team, and the unit in Room 412 has since been (2) ______. We have also scheduled inspections of all units on that floor to prevent similar problems in the future.

(3) ______ As a token of our appreciation for your patience, we would like to offer you a complimentary one-night stay on your next visit. To redeem this offer, simply mention the code MI-2047 when making your reservation.

We value your business and hope to have the opportunity to welcome you back (4) ______.

Sincerely,
Ellen Walsh
Guest Relations Manager' WHERE id = 'N6-11';
UPDATE question_groups SET stimulus = 'Hamilton University School of Business — Spring Lecture Series

The School of Business is pleased to announce its spring lecture series, which will feature leaders from a variety of industries. All lectures are free and open to the public, but seating is (1) ______, so advance registration is recommended.

The series will open on February 12 with a talk by Diane Foster, founder of the online clothing retailer StyleLoop. Ms. Foster will discuss how she grew her business from a small home office into a company with more than 300 employees. (2) ______

Other speakers this spring include the CEO of a regional airline and the director of a nonprofit that supports young entrepreneurs. A complete schedule is available on our website.

Lectures begin at 6:00 p.m. in Wilson Hall. (3) ______ who are unable to attend in person can watch a live stream online. Recordings will also be posted on the website (4) ______ a week after each event.' WHERE id = 'N6-12';
UPDATE question_groups SET stimulus = 'NOTICE: Library Renovation

The central library will undergo renovation from August 1 to August 31. During this period, the reading rooms on the second floor will be closed, but the ground floor will remain (1) ______ to the public.

Borrowed books due in August may be returned in September without (2) ______. Members can also renew books online through the library website.

While work is under way, the ground floor will house a temporary help desk, the children''s collection, and eight public computers. Books reserved online can be collected from the ground-floor counter during regular opening hours. Because seating will be limited, study groups are encouraged to use the community rooms at the North Branch, which can be booked through the same online system. The book drop outside the main entrance will remain available at all times.

We apologize for any inconvenience this may cause. The renovated library will feature (3) ______ study spaces and a new computer area. (4) ______

Thank you for your understanding.' WHERE id = 'R6-02';
UPDATE question_groups SET stimulus = 'WorkHub: A Better Way to Work

Are you tired of working from home? WorkHub offers flexible office space in the heart of the city. Our membership plans (1) ______ private offices, meeting rooms, and high-speed Internet access.

Unlike traditional offices, WorkHub allows you to rent space by the month, so you are not (2) ______ into a long-term contract. (3) ______ you are a freelancer or a growing startup, we have a plan that fits your budget.

Members also have access to phone booths for private calls, lockers, a kitchen, and a lounge where informal meetings can be held. Meeting rooms can be reserved through our app, and every plan includes a monthly credit that can be used for additional room bookings or guest passes. Day passes are available for visitors who only need a desk occasionally, while teams of five or more can combine private offices with shared workstations. Our community manager organizes weekly networking lunches and can introduce new members to potential clients and collaborators in the building.

Sign up this month and receive your first week free. (4) ______' WHERE id = 'R6-04';
UPDATE question_groups SET stimulus = 'Dear Mr. Patel,

We are writing to inform you of a change to the terms of our supply agreement, effective January 1. (1) ______ rising transportation costs, a delivery surcharge of three percent will be added to all invoices issued after that date.

Fuel prices and highway tolls have increased steadily over the past year, and our delivery partners have revised their rates accordingly. Rather than raising product prices across the entire catalogue, we have chosen to apply the surcharge only to delivered orders. Customers who collect their orders from our regional warehouses will not be charged the additional fee. An updated price list showing examples for common order sizes is enclosed with this letter.

Orders placed before December 31 will not be affected, (2) ______ they are delivered in January. In addition, the minimum order quantity will be reduced from 500 to 300 units, which we hope will make it easier for smaller retailers to (3) ______ our products.

(4) ______ We value your business and appreciate your understanding.

Sincerely,
Dana Whitfield
Sales Director, Northgate Supplies' WHERE id = 'R6-06';
UPDATE question_groups SET stimulus = 'Dear Member,

Your annual membership at FitLife Gym will expire on March 31. To continue enjoying access to our facilities, please renew your membership before that date. Members who renew by March 15 will receive a 15 percent discount on the annual fee. (1) ______

We have (2) ______ added several new services, including early-morning yoga classes, a renovated locker room, and personal training sessions at reduced rates for members.

Members who renew early will keep their current locker assignment and class-booking privileges without interruption. If you expect to travel for an extended period, you may freeze your membership once during the year for up to two months; the expiration date will be extended by the length of the freeze. Guest passes included with annual memberships will be added to your account automatically after renewal. Payment can be made online, at the front desk, or in three monthly installments at no extra charge.

If you have any questions about renewal options or payment plans, please visit the front desk or call us at 555-0148. (3) ______ we value your membership and hope to see you (4) ______ your fitness journey with us.

The FitLife Team' WHERE id = 'R6-07';
UPDATE question_groups SET stimulus = 'Riverside Community Pool — Summer Season

We are happy to announce that the community pool will open for the summer season on Saturday, June 7. The pool will be open daily from 9 a.m. to 8 p.m., (1) ______ Mondays, when it closes for cleaning and maintenance.

Season passes are now available at the community center. A family pass costs $120 and (2) ______ up to two adults and three children. Daily admission is $6 for adults and $4 for children under twelve.

The facility includes a shallow children''s area, shaded picnic tables, and changing rooms with lockers. Visitors may bring their own food to the picnic area, but glass containers are not permitted anywhere inside the fence. The pool may close temporarily during thunderstorms or when required maintenance cannot be completed safely; closure notices will be posted at the entrance and on the community center website. Lost property is kept at the lifeguard office for two weeks.

For safety reasons, children under eight must be accompanied by an adult at all times. (3) ______

Swimming lessons for beginners will be offered every Tuesday and Thursday morning. Registration (4) ______ on May 20 and places are limited, so early sign-up is recommended.' WHERE id = 'R6-09';
UPDATE question_groups SET stimulus = 'MEMORANDUM

To: All Staff
From: Human Resources
Subject: Hybrid Work Policy

Starting next month, employees may work from home up to three days per week. Team members should coordinate their schedules so that at least two people from each department are in the office every day. (1) ______, client meetings held in person must be scheduled on days when the relevant team is present.

Core hours are from ten a.m. to three p.m. During this time, all employees are expected to be (2) ______ online and respond to messages within one hour. Outside core hours, staff may arrange their work in the way that suits them best, provided deadlines are met.

To work well from home, you will need a reliable computer and a secure Internet connection. (3) ______

Managers will review the policy after three months. If productivity or client service declines, the number of home days may be reduced. We appreciate your cooperation as we (4) ______ this new way of working.' WHERE id = 'R6-11';
UPDATE question_groups SET stimulus = 'Dear Customers,

We are pleased to announce version five of our mobile banking app. The redesigned home screen makes it easier to check balances, pay bills, and transfer money between accounts. You can now freeze your card instantly if it is lost or stolen, without (1) ______ the bank.

Security has also been improved. Fingerprint login is faster, and the app will automatically sign you out after five minutes of inactivity. (2) ______, we recommend that you never share your password with anyone, including people who claim to work for the bank.

The new version is available now. (3) ______ Your account information will carry over automatically when you update. If you experience any problems, our support team is available twenty-four hours a day. Thank you for (4) ______ with us.' WHERE id = 'R6-12';
UPDATE question_groups SET stimulus = 'Stay Green at the Harbor Hotel

At the Harbor Hotel, comfort and sustainability go hand in hand. Solar panels on our roof provide most of the electricity for guest rooms, and rainwater is collected to water our gardens. (1) ______, we have replaced single-use plastic bottles with refill stations on every floor.

Guests who reuse their towels for more than one night receive a five-dollar credit at our café. Bicycles are available free of charge for exploring the harbor area, and our restaurant sources vegetables from farms within fifty kilometers. (2) ______

Book directly on our website and receive a complimentary breakfast. We look forward to (3) ______ you soon and showing you that a relaxing stay can also be (4) ______ to the planet.' WHERE id = 'R6-13';
UPDATE question_groups SET stimulus = 'Dear Customer,

Thank you for shopping with us. If an item does not meet your expectations, you may return it within thirty days of delivery for a full refund. Items must be unused and in their original packaging. (1) ______, personalized products cannot be returned unless they arrive damaged.

To start a return, sign in to your account and select the order you wish to return. A prepaid shipping label will be sent to your e-mail address. Once we receive the item, refunds are processed within five business days to your original payment method. (2) ______

If you prefer an exchange, please indicate the size or color you would like. We will ship the replacement as soon as the returned item is (3) ______. For questions, contact our support team through the chat function on our website, available (4) ______ seven a.m. to eleven p.m. daily.' WHERE id = 'R6-14';
UPDATE question_groups SET stimulus = 'Dear Learner,

Enrollment is now open for our spring online courses in design, coding, and business English. Each course includes weekly live sessions, recorded lessons you can watch at your own pace, and assignments with feedback from experienced instructors.

Because many of our students work full-time, deadlines are (1) ______. You may submit assignments up to three days late without penalty, provided you inform your instructor in advance. (2) ______, students who complete at least eighty percent of the assignments receive a certificate.

Not sure whether online learning is right for you? (3) ______

Classes begin on March tenth, and places are limited to thirty students per course. Register by February twentieth to receive a ten percent early-bird discount. We hope you will (4) ______ us this spring.' WHERE id = 'R6-15';
UPDATE question_groups SET stimulus = 'Northside Clinic: Online Booking Now Available

Patients can now book, change, or cancel appointments through our website or mobile app. The system shows available times for each doctor and sends a reminder text message the day before your visit. (1) ______, you no longer need to call during office hours to make an appointment.

For urgent problems, please call the clinic directly rather than booking online. If you have a fever or other symptoms of infection, inform our staff when you arrive so that we can (2) ______ you to a separate waiting area.

The app can be used for more than making appointments. (3) ______

Please arrive ten minutes early for your first visit and bring your insurance card. We appreciate your help in keeping our clinic safe and (4) ______ for everyone.' WHERE id = 'R6-16';
UPDATE question_groups SET stimulus = 'Dear Passenger,

We are writing to inform you of changes to our baggage policy. From next month, economy passengers may check one bag weighing up to twenty-three kilograms free of charge. Additional bags can be purchased online at a discount, or at the airport for a higher fee. (1) ______, we recommend adding bags during online check-in.

Carry-on baggage must fit in the overhead bin or under the seat in front of you. Items such as laptops and medication should be kept in your carry-on, as checked bags may be delayed. (2) ______

If your bag does not arrive at your destination, please report it at the baggage desk before leaving the airport. We will deliver it to your address as soon as it is (3) ______. Thank you for choosing our airline, and we wish you a pleasant (4) ______.' WHERE id = 'R6-17';
UPDATE question_groups SET stimulus = 'Volunteers Needed at the Riverside Community Center

Our community center is looking for volunteers to help with after-school programs for children aged six to twelve. Volunteers assist with homework, lead games, and help serve snacks. No teaching experience is (1) ______, but patience and reliability are essential.

Shifts are available on weekday afternoons from three to six. We ask volunteers to commit to at least one shift per week for three months, so that children can build relationships with familiar adults. (2) ______, training and a background check are provided free of charge.

Volunteering also has benefits for those who give their time. (3) ______

If you are interested, please complete the application form on our website. Interviews will be held during the first week of September, and the program begins on September fifteenth. Join us in making a (4) ______ in children''s lives.' WHERE id = 'R6-18';
UPDATE question_groups SET stimulus = 'Dear Subscriber,

We are writing to let you know that the price of your monthly plan will increase from twelve dollars to fourteen dollars starting next month. This is our first price change in three years, and it will allow us to continue producing original programs and improving our app.

Your plan will renew automatically at the new price unless you cancel before the renewal date. (1) ______, you may switch to the annual plan and save twenty percent compared with paying monthly. (2) ______

We understand that price changes are never welcome news. If you have questions about your account, our support team is available through live chat every day. Thank you for being a loyal (3) ______ of our service. We hope you will continue to enjoy the programs we (4) ______ for you.' WHERE id = 'R6-19';
UPDATE question_groups SET stimulus = 'MEMORANDUM

To: All Employees
From: IT Security Team
Subject: Required Security Training

All employees must complete the online security training by the end of this month. The training takes about forty minutes and covers password safety, phishing e-mails, and safe use of public Wi-Fi. (1) ______ you complete the training, your access to customer data will be temporarily suspended.

Phishing attacks have increased this year. Remember that our IT team will never ask for your password by e-mail or phone. If a message seems suspicious, forward it to the security team instead of (2) ______ any links.

We will keep track of who has finished the training. (3) ______

Thank you for helping us (4) ______ company and customer information. Questions about the training can be directed to the IT help desk.' WHERE id = 'R6-20';
UPDATE question_groups SET stimulus = 'City Parking Authority Notice

New electric vehicle charging stations have been installed at the Central Parking Garage. Eight charging points are available on the second floor, near the elevators. Drivers may charge for up to four hours; after that, a fee of five dollars per hour applies to encourage drivers to (1) ______ their vehicles when charging is complete.

Payment can be made through the parking app or at the payment machine on the ground floor. (2) ______, monthly parking pass holders receive a twenty percent discount on charging fees.

Our staff check each charging point every morning. (3) ______

We plan to install additional charging stations at the Harbor Garage next year, depending on (4) ______. Thank you for supporting cleaner transportation in our city.' WHERE id = 'R6-21';
UPDATE question_groups SET stimulus = 'Library Notice: Study Room Reservations

From next month, study rooms can be reserved online up to two weeks in advance. Rooms are available for groups of two to eight people, for a maximum of three hours per day. (1) ______, reservations will be canceled if the group does not arrive within fifteen minutes of the start time.

Individual study seats on the third floor remain available without reservation. Please keep conversations quiet in all study areas, and set mobile phones to silent mode. (2) ______

We hope the new system makes it easier to plan group work. If you need help with a reservation, visit the information desk on the ground floor. Staff there can also (3) ______ you with printing and copying services. Thank you for helping us keep the library a pleasant place to (4) ______.' WHERE id = 'R6-22';
UPDATE question_groups SET stimulus = 'Dear Member,

We are excited to announce that our gym will open a new studio for yoga and stretching classes next month. The studio features large windows, heated floors, and equipment for all levels. Classes are included in your membership, but (1) ______ is required because space is limited to twenty participants.

Our popular spin classes will move to the larger room on the second floor, allowing us to add ten more bikes. (2) ______, we are extending weekend hours until ten p.m. starting in June.

For members who prefer one-on-one guidance, personal training is also available. (3) ______

Thank you for being part of our fitness community. If you have suggestions for new classes, please share them through the suggestion box in our app. We look forward to helping you reach your health (4) ______.' WHERE id = 'R6-23';
UPDATE question_groups SET stimulus = 'Dear Ms. Alvarez,

Thank you for reserving a table for four at Bella Italia on Saturday, June fourteenth, at seven p.m. We have noted your request for a quiet table near the window and will do our best to (1) ______ it.

Please let us know by Friday if anyone in your party has food allergies, so our kitchen can prepare suitable dishes. (2) ______, if your plans change, we kindly ask that you cancel at least three hours in advance so we can offer the table to other guests.

We would also like to recommend our seasonal menu. (3) ______

Parking is available in the garage next door, and we validate tickets for up to two hours. We look forward to (4) ______ you on Saturday.' WHERE id = 'R6-24';
UPDATE question_groups SET stimulus = 'MEMORANDUM

To: Department Managers
From: Operations Office
Subject: Quarterly Planning Meeting

Our quarterly planning meeting will be held on Thursday, July tenth, from nine a.m. to noon in the main conference room. Please review the attached budget report before the meeting and bring questions about your department''s spending. (1) ______, each manager will have ten minutes to present their team''s goals for the next quarter.

Lunch will be provided for those who wish to continue discussions informally. If you cannot attend, please send a representative who can make decisions on behalf of your department. (2) ______

The agenda and supporting documents are available on the internal website. Please confirm your attendance by Monday so we can (3) ______ enough materials and seating. Thank you for your (4) ______.' WHERE id = 'R6-25';
UPDATE question_groups SET stimulus = 'Dear Member,

Thank you for supporting the Harbor Museum. As a member, you are invited to a special preview of our new lighthouse exhibition on Friday evening, before it opens to the public on Saturday. The preview includes a short talk by the curator and light refreshments.

Members may bring one guest free of charge. (1) ______, please register online by Wednesday so we can estimate attendance. Space in the gallery is limited, and registration will close when we reach two hundred guests. (2) ______

We also remind you that your membership renews next month. Renewing online before the end of this month will extend your membership by an extra month at no (3) ______. We hope to see you at the preview and thank you for helping us (4) ______ local history.' WHERE id = 'R6-26';
UPDATE question_groups SET stimulus = 'Notice to Residents

The building''s laundry room will be renovated from August fourth to August fifteenth. During this period, residents may use the laundry facilities at our sister building on Pine Street, two blocks away, at no extra charge. (1) ______, a temporary laundry service will collect and return clothes every Tuesday and Friday for a small fee.

Please remove all personal items from the laundry room by August third. Items left behind will be stored in the management office for one month. (2) ______

We apologize for any inconvenience and appreciate your patience. The renovated laundry room will feature new energy-efficient machines and a folding area with seating. Questions can be directed to the management office during regular (3) ______. Thank you for your (4) ______.' WHERE id = 'R6-27';
UPDATE question_groups SET stimulus = 'Dear Mr. Hughes,

We are pleased to inform you that we have selected your company as our supplier for office furniture for the coming year. Your proposal offered the best combination of price, quality, and delivery speed. (1) ______, your commitment to using recycled materials matches our sustainability goals.

The first order, for forty desks and chairs for our new branch, is attached. Please confirm that you can deliver by September first, as our staff move into the new office the following week. (2) ______

Payment will be made within thirty days of delivery, as stated in the contract. We look forward to a successful partnership and hope this is the beginning of a long-term business (3) ______. Please contact me if you have any questions about the order or the (4) ______ of the contract.' WHERE id = 'R6-28';
UPDATE question_groups SET stimulus = 'Store, Share, and Work from Anywhere

CloudNest keeps your files safe and available on all your devices. Upload photos, documents, and videos, and share them with family or colleagues through a simple link. (1) ______, files are encrypted both during transfer and while stored on our servers.

Our basic plan includes fifteen gigabytes of storage free of charge. For teams, the business plan adds shared folders, version history, and priority support. You can upgrade or cancel at any time, and your files remain (2) ______ for thirty days after cancellation.

CloudNest also saves a new copy of your work every few minutes. (3) ______

Join millions of users who trust CloudNest with their most important files. Sign up today and receive an extra five gigabytes of (4) ______ for your first year.' WHERE id = 'R6-29';
UPDATE question_groups SET stimulus = 'Help Us Stock the Shelves

The Riverside Food Bank serves more than eight hundred families each month. Demand rises during the winter, and our shelves are running low on rice, canned vegetables, and baby formula. (1) ______, we are asking local businesses and residents to donate what they can this month.

Donations can be dropped off at the community center on weekdays between nine and five. Financial contributions are also welcome, as they allow us to purchase fresh food in bulk at lower prices. (2) ______

Volunteers are needed on Saturday mornings to sort and pack donations. If you can spare two hours, please sign up through our website. Every contribution, large or small, helps a neighbor put food on the (3) ______. Thank you for your (4) ______.' WHERE id = 'R6-30';
UPDATE question_groups SET stimulus = 'MEMORANDUM

To: All Staff
From: Human Resources
Subject: New Wellness Program

We are pleased to introduce a wellness program to support your physical and mental health. The company will reimburse gym memberships up to thirty dollars per month. (1) ______, employees may take up to three mental health days per year without a doctor''s note.

Walking meetings are encouraged for discussions that do not require a screen. Managers should ensure that team members take regular breaks, especially during busy periods. (2) ______

To claim gym reimbursement, upload your receipt through the HR portal by the end of each month. We hope this program helps you stay healthy and (3) ______ at work. Please contact HR if you have questions about (4) ______ for the program.' WHERE id = 'R6-31';
UPDATE question_groups SET stimulus = 'Travel with Peace of Mind

Whether you are planning a weekend getaway or a month-long adventure, TravelSafe insurance protects you against unexpected costs. Our plans cover trip cancellation, medical emergencies, and lost baggage. (1) ______, you can add coverage for rental cars and adventure sports.

Buying a policy takes only a few minutes online. Simply enter your destination and travel dates, and we will recommend a plan that fits your needs and budget. Claims can be filed through our app, and most are processed within five business days. (2) ______

Don''t let a canceled flight or a lost suitcase ruin your trip. Get a free quote today and travel with (3) ______. Our support team is available twenty-four hours a day, wherever you are in the (4) ______.' WHERE id = 'R6-32';
UPDATE question_groups SET stimulus = 'Community Scholarship Applications Open

Applications are now open for the Riverside Community Scholarship, which supports local students entering university or vocational training. Applicants must live in the Riverside area and demonstrate both academic effort and community involvement. (1) ______, financial need is considered but is not the only criterion.

To apply, submit your transcript, one recommendation letter, and a short essay describing your goals. Applications must be received by March thirty-first. Late applications will not be (2) ______. (3) ______

Winners will be announced in May and invited to an awards ceremony at the community center. We encourage all eligible students to apply, even if their grades are not perfect. What matters most is your commitment to learning and to your (4) ______.' WHERE id = 'R6-33';
UPDATE question_groups SET stimulus = 'FreshMart Introduces Home Delivery

Busy schedule? Let FreshMart bring your groceries to your door. Order through our app by two p.m. and receive your delivery the same evening. Our shoppers select fresh produce as carefully as you would yourself, and frozen items arrive in insulated bags.

Delivery is free for orders over fifty dollars. (1) ______, members earn double points on every delivery order this month. (2) ______

If an item is unavailable, your shopper will contact you to suggest a substitute or remove it from your bill. You only pay for what you (3) ______. Download the app today and enjoy a ten-dollar discount on your first delivery order over forty dollars. FreshMart: fresh food, delivered with (4) ______.' WHERE id = 'R6-34';
UPDATE question_groups SET stimulus = 'Dear neighbors,
The Maple Street community garden has twelve plots available for the spring season. Each plot measures three by four meters and includes access to shared tools and a watering system. (1) ______ gardeners are welcome; experienced members hold a free workshop on the first Saturday of each month to share planting tips.
To reserve a plot, please complete the form on the community center website by March 15. (2) ______ demand was high last year, plots will be assigned by lottery if applications exceed the number available. Successful applicants will be notified by email within a week.
Gardeners are asked to keep their plots tidy and to donate a small portion of their harvest to the neighborhood food bank. (3) ______
We look forward to another season of growing together. (4) ______ you have questions, contact us at garden@maplestreet.example.
The garden also includes a shared herb bed near the entrance, which all members may harvest from in small amounts. A tool shed was repaired last autumn with funds from the neighborhood association, and a rain barrel system now supplies much of the water used during dry weeks. New members are paired with an experienced gardener for their first month if they wish. Please note that dogs must remain outside the fenced area, and children are welcome when supervised by an adult.' WHERE id = 'R6-35';
UPDATE question_groups SET stimulus = 'To all staff:
Our office will relocate to the Harbor Tower on June 2. The new space offers larger meeting rooms and a dedicated area for client presentations. (1) ______ the move, please label all boxes with your name and department by May 28.
IT staff will disconnect computers on May 30 and reconnect them at the new site over the weekend. (2) ______ , employees should back up important files before leaving on Friday.
Parking at Harbor Tower is limited. (3) ______
We appreciate your patience during the transition. (4) ______ the new office is farther from the station, a shuttle will run every fifteen minutes during morning and evening rush hours.
The Harbor Tower building has a cafeteria on the second floor and a fitness room available to tenants for a monthly fee. Visitor parking is located on level B1 and must be reserved through the building portal at least one day ahead. Our current phone numbers and email addresses will not change. A floor plan showing desk assignments will be circulated next week, and department heads should confirm seating for new hires starting in June.' WHERE id = 'R6-36';
UPDATE question_groups SET stimulus = 'Welcome to the Willow Guesthouse. We hope you enjoy your stay in the valley.
Check-in begins at 3 p.m. If you expect to arrive later than 8 p.m., please let us know (1) ______ advance so we can leave the key in the lockbox by the door.
Breakfast is served in the dining room from 7 to 9:30. (2) ______ you have dietary restrictions, tell us the evening before and we will gladly adjust the menu.
The garden and terrace are open to all guests. (3) ______
Check-out is at 11 a.m. Luggage can be stored in the hallway closet if your train leaves later in the day. (4) ______ you for choosing our guesthouse, and we hope to see you again.
The guesthouse was built in 1928 and has been run by our family for three generations. Guests often ask about the photographs in the hallway, which show the valley before the lake was created in the 1960s. Bicycles are available free of charge from the shed; please sign them out in the notebook by the door and return them before dark. The nearest train station is a fifteen-minute walk, and taxis can be booked through us the night before departure.' WHERE id = 'R6-37';
UPDATE question_groups SET stimulus = 'What''s new in version 4.2
This update focuses on speed and reliability. The app now opens (1) ______ as fast as before, and photos upload in the background while you continue working.
We have also added offline mode. (2) ______ you lose your Internet connection, drafts are saved on your device and synchronized automatically when you reconnect.
Several users reported that notifications arrived late. (3) ______
To get the update, visit your app store. (4) ______ automatic updates are enabled, the new version will install overnight without any action on your part.
Behind the scenes, we rebuilt the synchronization engine so that large attachments no longer block smaller notes from uploading. The search function now recognizes text inside scanned documents in twelve languages, including Japanese and Spanish. Accessibility improvements include larger touch targets and full support for screen readers. As always, your data is encrypted both in transit and on our servers, and you can export everything at any time from the settings menu.' WHERE id = 'R6-38';
UPDATE question_groups SET stimulus = 'Greenfield Clinic Appointment Policy
To reduce waiting times, we ask patients to arrive ten minutes before their scheduled appointment. (1) ______ you are more than fifteen minutes late, your appointment may need to be rescheduled.
Cancellations should be made at least twenty-four hours in advance. (2) ______ , a fee of twenty dollars may be charged for missed appointments.
For prescription refills, please contact the pharmacy directly. (3) ______
Our online portal allows you to view test results, message your doctor, and update your insurance information. (4) ______ you need help registering for the portal, our front desk staff will be happy to assist you.
Our clinic also offers Saturday morning hours for vaccinations and routine blood tests, though physician appointments are not available on weekends. Patients who need medical records for insurance purposes may request copies through the portal; processing takes up to five business days. Interpretation services are available in Spanish, Mandarin, and Arabic when booked at least two days ahead. Please bring your insurance card and photo identification to every visit, even if your information has not changed.' WHERE id = 'R6-39';
UPDATE question_groups SET stimulus = 'Dear valued member,
Thank you for shopping with us for the past five years. As a token of our appreciation, we are adding five hundred bonus points to your account. (1) ______ points can be used toward any purchase before December 31.
This fall, we are opening a larger store near Central Station. (2) ______ the current location will remain open, the new store will carry an expanded range of home goods.
Members will receive early access to the opening sale. (3) ______
We value your loyalty and look forward to serving you for many years (4) ______ .
Over the past year, member feedback has shaped many of our decisions, from extending weekend hours to adding a wider range of locally made products. The new store will include a café corner and a service desk for repairs and alterations. Our current staff will move to the new location, so you will see familiar faces. A shuttle will run between the two stores during the opening weekend for customers who wish to visit both.' WHERE id = 'R6-40';
UPDATE question_groups SET stimulus = 'Applications are now open for the City Arts Scholarship, which supports students pursuing degrees in music, theater, or visual arts.
Applicants must submit a portfolio, two letters of recommendation, and an essay describing their artistic goals. (1) ______ materials must be uploaded by April 1; late submissions will not be considered.
The scholarship covers tuition for one academic year and includes a stipend for materials. (2) ______ , recipients are invited to exhibit their work at the city gallery in June.
Selection is based on artistic merit and financial need. (3) ______
Questions about the application should be directed (4) ______ the arts council office.
Last year''s recipients included a violinist from a rural high school, a theater student who stages plays in community centers, and a painter whose murals decorate three public libraries. Each recipient also receives mentoring from a professional artist throughout the academic year. The scholarship is funded by local businesses and individual donors who believe that financial circumstances should not limit artistic ambition. An information session will be held at the arts council office on March 10 at 6 p.m.' WHERE id = 'R6-41';
UPDATE question_groups SET stimulus = 'Harbor Table is pleased to introduce its autumn menu, featuring ingredients from farms within fifty kilometers of the city.
New dishes include roasted pumpkin soup, grilled trout with herb butter, and a pear tart made with fruit from our own orchard. (1) ______ of these dishes can be prepared without nuts on request.
Prices remain unchanged from last season. (2) ______ rising ingredient costs, we have chosen to keep the set lunch at fifteen dollars.
Reservations are recommended on weekends. (3) ______
We thank our regular guests for their support and look forward to (4) ______ you this autumn.
The dining room seats forty guests, and a private room for twelve is available for celebrations at no extra charge when a set menu is ordered. Our sommelier has selected regional wines to accompany the autumn dishes, including several from small vineyards that do not distribute widely. Cooking classes with Chef Bianchi resume in November; last year''s pasta-making class sold out within a week. Gift certificates are available at the host stand and never expire.' WHERE id = 'R6-42';
UPDATE question_groups SET stimulus = 'Notice to cyclists: The riverside bike path will be closed between Bridge Street and the stadium from Monday for resurfacing work.
A detour has been marked along Elm Avenue. (1) ______ the detour adds about ten minutes to the journey, it avoids the construction zone entirely.
Workers will be present from 7 a.m. to 6 p.m. (2) ______ , cyclists should slow down and follow the temporary signs.
The path is expected to reopen in three weeks. (3) ______
We apologize for the inconvenience and thank you for (4) ______ patience.
The resurfacing project is part of a larger plan to improve cycling routes across the city, including new lighting along the river and clearer signs at intersections. During the closure, the pedestrian path beside the bike lane will remain open, but cyclists must dismount if they choose to use it. The Elm Avenue detour passes a water fountain and a repair station near the library. City staff will inspect the new surface before reopening to ensure it meets safety standards.' WHERE id = 'R6-43';
UPDATE question_groups SET stimulus = 'Season tickets for the Grand Theater''s 2027 season are now on sale.
Subscribers receive tickets to all six productions at a twenty percent discount, plus free exchanges if their plans change. (1) ______ , subscribers may purchase additional tickets for guests at the discounted rate.
This season includes two musicals, three plays, and a ballet. (2) ______ the opening musical is expected to sell out quickly, early booking is strongly recommended.
Season ticket holders also receive invitations to open rehearsals. (3) ______
To subscribe, visit the box office or complete the form on our website. (4) ______ will be mailed in early January.
The Grand Theater, built in 1926, completed a restoration of its ceiling murals last summer, and subscribers will notice improved acoustics throughout the hall. A new elevator now serves the balcony level, making all seating areas accessible. Student rush tickets, when available, go on sale one hour before each performance with a valid student identification card. The theater café opens ninety minutes before evening shows and serves light meals and desserts.' WHERE id = 'R6-44';
COMMIT;
