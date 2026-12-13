-- TOEIC bank additions: 500 questions in 125 groups (seed_version 3)
-- Safe to run once on a bank at seed_version 2; INSERT OR IGNORE skips rows that already exist.
BEGIN;
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-001', 2, 'listening', 'Part 2 應答問題', 'Woman: When will the new printer be installed?
Man: Option A. The technician is coming this afternoon.
Man: Option B. On the third floor.
Man: Option C. It prints in color.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 393);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-002', 2, 'listening', 'Part 2 應答問題', 'Man: Who''s going to lead the training session tomorrow?
Woman: Option A. It''s been postponed until next week.
Woman: Option B. Yes, I''m going.
Woman: Option C. In the main conference room.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 394);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-003', 2, 'listening', 'Part 2 應答問題', 'Woman: Where should I put these boxes?
Man: Option A. They were delivered yesterday.
Man: Option B. Ask Mr. Grant, he''s in charge of storage.
Man: Option C. About twenty of them.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 395);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-004', 2, 'listening', 'Part 2 應答問題', 'Man: How much will the repairs cost?
Woman: Option A. About two days.
Woman: Option B. At the auto shop.
Woman: Option C. We''re still waiting for an estimate.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 396);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-005', 2, 'listening', 'Part 2 應答問題', 'Woman: Did you send the contract to the client?
Man: Option A. Yes, he''s a new client.
Man: Option B. I''m waiting for the manager''s signature.
Man: Option C. It''s a two-year contract.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 397);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-006', 2, 'listening', 'Part 2 應答問題', 'Man: What time does the shuttle leave for the airport?
Woman: Option A. Yes, I''ll take a taxi.
Woman: Option B. There''s a schedule posted at the front desk.
Woman: Option C. It takes about thirty minutes.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'travel', 398);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-007', 2, 'listening', 'Part 2 應答問題', 'Woman: Shouldn''t we hire more staff for the holiday season?
Man: Option A. The budget won''t allow it this year.
Man: Option B. She was hired last year.
Man: Option C. The holidays start in December.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 399);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-008', 2, 'listening', 'Part 2 應答問題', 'Man: Would you like to see the dessert menu?
Woman: Option A. It was delicious.
Woman: Option B. The menu changes weekly.
Woman: Option C. I''m actually quite full.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'dining', 400);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-009', 2, 'listening', 'Part 2 應答問題', 'Woman: Has the quarterly report been finalized?
Man: Option A. Every three months.
Man: Option B. Ms. Chen is reviewing the last section now.
Man: Option C. It reported strong sales.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 401);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-010', 2, 'listening', 'Part 2 應答問題', 'Man: Which supplier offered the lowest price?
Woman: Option A. We need about 500 units.
Woman: Option B. I haven''t compared the quotes yet.
Woman: Option C. The price includes shipping.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 402);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-011', 2, 'listening', 'Part 2 應答問題', 'Woman: Why isn''t the projector working?
Man: Option A. Let me check if it''s plugged in.
Man: Option B. I''m working late tonight.
Man: Option C. It was a great presentation.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'technology', 403);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-012', 2, 'listening', 'Part 2 應答問題', 'Man: Are you attending the conference in Chicago?
Woman: Option A. It''s at the convention center.
Woman: Option B. I haven''t decided yet.
Woman: Option C. Several hundred people.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 404);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-013', 2, 'listening', 'Part 2 應答問題', 'Woman: How did the client respond to our proposal?
Man: Option A. By e-mail, I think.
Man: Option B. We proposed it last week.
Man: Option C. She wants to discuss the pricing further.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 405);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-014', 2, 'listening', 'Part 2 應答問題', 'Man: Do you have this jacket in a larger size?
Woman: Option A. Yes, it''s very large.
Woman: Option B. It''s on sale this week.
Woman: Option C. Let me check the stockroom.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'shopping', 406);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-015', 2, 'listening', 'Part 2 應答問題', 'Woman: The elevator on the east side is out of order again.
Man: Option A. It''s on the east side.
Man: Option B. Yes, it''s in order.
Man: Option C. I''ll call maintenance right away.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 407);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-016', 2, 'listening', 'Part 2 應答問題', 'Man: I can''t find the file for the Anderson account.
Woman: Option A. It might be in the shared folder.
Woman: Option B. I filed it under tax.
Woman: Option C. The account number is 4032.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 408);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-017', 2, 'listening', 'Part 2 應答問題', 'Woman: The client meeting has been moved to Thursday.
Man: Option A. Then I''ll need to reschedule my flight.
Man: Option B. It''s a large meeting room.
Man: Option C. I met the client yesterday.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 409);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-018', 2, 'listening', 'Part 2 應答問題', 'Man: We''ve received more applications than we expected.
Woman: Option A. That will make the selection process longer.
Woman: Option B. I applied last month.
Woman: Option C. Please expect a delay.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 410);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-019', 2, 'listening', 'Part 2 應答問題', 'Woman: It looks like it''s going to rain this afternoon.
Man: Option A. I like the afternoon better.
Man: Option B. Then we should move the picnic indoors.
Man: Option C. It rained a lot last spring.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'weather', 411);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-020', 2, 'listening', 'Part 2 應答問題', 'Man: The new software is much easier to use than the old one.
Woman: Option A. I agree, it''s saved me a lot of time.
Woman: Option B. I''ll use it tomorrow.
Woman: Option C. The old one is in the closet.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 412);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-021', 2, 'listening', 'Part 2 應答問題', 'Woman: I heard the company is opening a branch in Toronto.
Man: Option A. I opened the window.
Man: Option B. Toronto is in Canada.
Man: Option C. Yes, it was announced in the newsletter.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 413);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-022', 2, 'listening', 'Part 2 應答問題', 'Man: This soup is a little too salty for me.
Woman: Option A. It comes with bread.
Woman: Option B. Yes, it''s a large bowl.
Woman: Option C. I can ask the chef to make another one.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'dining', 414);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-023', 2, 'listening', 'Part 2 應答問題', 'Woman: Didn''t you order more paper for the copier?
Man: Option A. Two hundred pages.
Man: Option B. It should arrive tomorrow.
Man: Option C. Yes, it copies quickly.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 415);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-024', 2, 'listening', 'Part 2 應答問題', 'Man: Isn''t the deadline for the report this Friday?
Woman: Option A. No, it was extended to next Monday.
Woman: Option B. I''ll report to the manager.
Woman: Option C. Yes, it''s a long report.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 416);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-025', 2, 'listening', 'Part 2 應答問題', 'Woman: Hasn''t Ms. Lopez worked here longer than anyone else?
Man: Option A. She works in accounting.
Man: Option B. Actually, Mr. Kim has been here even longer.
Man: Option C. For eight hours a day.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 417);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-026', 2, 'listening', 'Part 2 應答問題', 'Man: Wasn''t your flight supposed to land at noon?
Woman: Option A. It was delayed because of the fog.
Woman: Option B. I''ll have lunch at noon.
Woman: Option C. The flight attendant was helpful.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'travel', 418);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-027', 2, 'listening', 'Part 2 應答問題', 'Woman: You''ve met our new marketing director, haven''t you?
Man: Option A. The market is growing.
Man: Option B. She directs the sales team.
Man: Option C. Yes, at last week''s staff meeting.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 419);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-028', 2, 'listening', 'Part 2 應答問題', 'Man: The workshop starts at nine, doesn''t it?
Woman: Option A. That''s right, in Room B.
Woman: Option B. It''s a two-day workshop.
Woman: Option C. I''ll start working soon.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 420);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-029', 2, 'listening', 'Part 2 應答問題', 'Woman: This store accepts credit cards, doesn''t it?
Man: Option A. Only for purchases over twenty dollars.
Man: Option B. I need a new card.
Man: Option C. It closes at nine.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'shopping', 421);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-030', 2, 'listening', 'Part 2 應答問題', 'Man: Should we meet in your office or in the conference room?
Woman: Option A. I''m in the office most days.
Woman: Option B. The conference room has a projector.
Woman: Option C. Yes, let''s meet.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 422);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-031', 2, 'listening', 'Part 2 應答問題', 'Woman: Would you prefer to sit inside or on the patio?
Man: Option A. Yes, a table for two.
Man: Option B. I''ll have the salad.
Man: Option C. It''s a bit cold to sit outside.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'dining', 423);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-032', 2, 'listening', 'Part 2 應答問題', 'Man: Do you want me to print the handouts or send them by e-mail?
Woman: Option A. I''ll hand them out.
Woman: Option B. Either is fine with me.
Woman: Option C. Yes, please send it.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 424);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-033', 2, 'listening', 'Part 2 應答問題', 'Woman: Are you taking the train or driving to the conference?
Man: Option A. Yes, the train is faster.
Man: Option B. The conference is in May.
Man: Option C. My colleague is giving me a ride.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'travel', 425);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-034', 2, 'listening', 'Part 2 應答問題', 'Man: Why don''t we order lunch for the team today?
Woman: Option A. Because I already ate.
Woman: Option B. At twelve thirty.
Woman: Option C. Good idea, everyone''s been working hard.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 426);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-035', 2, 'listening', 'Part 2 應答問題', 'Woman: How about postponing the meeting until Ms. Ross returns?
Man: Option A. That makes sense, she has the figures.
Man: Option B. She returned the documents.
Man: Option C. About an hour.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 427);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-036', 2, 'listening', 'Part 2 應答問題', 'Man: Would you mind reviewing my presentation before Friday?
Woman: Option A. Yes, it''s a good presentation.
Woman: Option B. I''d be happy to, just send it over.
Woman: Option C. I reviewed it last year.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 428);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-037', 2, 'listening', 'Part 2 應答問題', 'Woman: Could you help me set up the chairs for the seminar?
Man: Option A. Sure, how many do we need?
Man: Option B. The seminar was informative.
Man: Option C. They''re comfortable chairs.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 429);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-038', 2, 'listening', 'Part 2 應答問題', 'Man: Can you send me the updated price list?
Woman: Option A. It''s a long list.
Woman: Option B. The prices went up.
Woman: Option C. I''ll e-mail it to you this afternoon.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 430);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-039', 2, 'listening', 'Part 2 應答問題', 'Woman: Would it be possible to get an extension on the deadline?
Man: Option A. It''s a very long extension cord.
Man: Option B. The deadline was yesterday.
Man: Option C. You''ll need to ask the project manager.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 431);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-040', 2, 'listening', 'Part 2 應答問題', 'Man: Where''s the nearest office supply store?
Woman: Option A. There''s one across from the bank.
Woman: Option B. It closes at six.
Woman: Option C. I need some pens.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 432);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-041', 2, 'listening', 'Part 2 應答問題', 'Woman: Who''s responsible for ordering supplies?
Man: Option A. Pens and paper, mostly.
Man: Option B. By next Tuesday.
Man: Option C. Mr. Tan in the purchasing department.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 433);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-042', 2, 'listening', 'Part 2 應答問題', 'Man: When does the new manager start?
Woman: Option A. She''s from the Boston office.
Woman: Option B. In the main building.
Woman: Option C. At the beginning of next month.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 434);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-043', 2, 'listening', 'Part 2 應答問題', 'Woman: Why was the staff meeting canceled?
Man: Option A. In conference room A.
Man: Option B. Yes, it was canceled.
Man: Option C. The director is out sick today.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 435);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-044', 2, 'listening', 'Part 2 應答問題', 'Man: How long does it take to get to the convention center?
Woman: Option A. About fifteen minutes by taxi.
Woman: Option B. Since last year.
Woman: Option C. It''s very long.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'travel', 436);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-045', 2, 'listening', 'Part 2 應答問題', 'Woman: How often do you visit the factory?
Man: Option A. It''s a large factory.
Man: Option B. Twice a month, usually.
Man: Option C. For three years.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 437);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-046', 2, 'listening', 'Part 2 應答問題', 'Man: What''s the topic of tomorrow''s lecture?
Woman: Option A. Professor Allen is giving it.
Woman: Option B. Digital marketing strategies.
Woman: Option C. It''s at ten o''clock.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 438);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-047', 2, 'listening', 'Part 2 應答問題', 'Woman: Which of these laptops would you recommend?
Man: Option A. Yes, I''d recommend it.
Man: Option B. The silver one has a longer battery life.
Man: Option C. I bought it last week.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'shopping', 439);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-048', 2, 'listening', 'Part 2 應答問題', 'Man: How many people signed up for the workshop?
Woman: Option A. It''s a one-day workshop.
Woman: Option B. Sign here, please.
Woman: Option C. Around thirty so far.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 440);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-049', 2, 'listening', 'Part 2 應答問題', 'Woman: Whose turn is it to clean the break room?
Man: Option A. It''s a large room.
Man: Option B. I think it''s Paul''s this week.
Man: Option C. The break is at three.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 441);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-050', 2, 'listening', 'Part 2 應答問題', 'Man: How do I get to the hotel from the train station?
Woman: Option A. It''s a four-star hotel.
Woman: Option B. About ten minutes ago.
Woman: Option C. You can take the number 5 bus.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'travel', 442);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-051', 2, 'listening', 'Part 2 應答問題', 'Woman: When are we supposed to hear back about the grant?
Man: Option A. The grant is for research.
Man: Option B. They said sometime before the end of the quarter.
Man: Option C. I heard it on the radio.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 443);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-052', 2, 'listening', 'Part 2 應答問題', 'Man: Is the new hire starting on Monday or Tuesday?
Woman: Option A. She''s very qualified.
Woman: Option B. Her start date hasn''t been confirmed.
Woman: Option C. Yes, she started.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 444);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-053', 2, 'listening', 'Part 2 應答問題', 'Woman: Do you know who''s catering the company picnic?
Man: Option A. The picnic area is near the lake.
Man: Option B. Ms. Hall is handling the arrangements.
Man: Option C. Yes, it''s on Saturday.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 445);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-054', 2, 'listening', 'Part 2 應答問題', 'Man: Where can I get my parking ticket validated?
Woman: Option A. I parked on the second level.
Woman: Option B. Just show it to the receptionist.
Woman: Option C. The ticket was ten dollars.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 446);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-055', 2, 'listening', 'Part 2 應答問題', 'Woman: I don''t think we have enough chairs for everyone.
Man: Option A. The chairs are new.
Man: Option B. We could borrow some from the training room.
Man: Option C. Everyone is coming.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 447);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-056', 2, 'listening', 'Part 2 應答問題', 'Man: Our sales numbers dropped slightly last month.
Woman: Option A. The number is 555-0142.
Woman: Option B. I dropped my phone.
Woman: Option C. That''s normal for this time of year.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 448);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-057', 2, 'listening', 'Part 2 應答問題', 'Woman: You''ll be able to attend the board meeting, won''t you?
Man: Option A. The board approved it.
Man: Option B. It''s in the boardroom.
Man: Option C. I''ll be back from Tokyo just in time.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 449);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-058', 2, 'listening', 'Part 2 應答問題', 'Man: Let''s take a short break before we continue.
Woman: Option A. Sure, I could use some coffee.
Woman: Option B. It broke last week.
Woman: Option C. We''ll continue tomorrow.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'daily', 450);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-059', 2, 'listening', 'Part 2 應答問題', 'Woman: Please remember to lock the door when you leave.
Man: Option A. The lock is new.
Man: Option B. I''ll be the last one here tonight anyway.
Man: Option C. I left at six.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 451);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-060', 2, 'listening', 'Part 2 應答問題', 'Man: Has anyone figured out why the website is so slow?
Woman: Option A. It''s a new website.
Woman: Option B. I''ll figure it out by tomorrow.
Woman: Option C. The IT team is looking into it now.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'technology', 452);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-061', 2, 'listening', 'Part 2 應答問題', 'Woman: Aren''t you supposed to be on vacation this week?
Man: Option A. My trip got pushed back to next month.
Man: Option B. I like vacations.
Man: Option C. Yes, it''s a busy week.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'business', 453);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-062', 2, 'listening', 'Part 2 應答問題', 'Man: The library will be closed for renovations next week.
Woman: Option A. I''d better return these books today, then.
Woman: Option B. It''s a large library.
Woman: Option C. I renovated my kitchen.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'community', 454);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N2-063', 2, 'listening', 'Part 2 應答問題', 'Woman: How was the concert last night?
Man: Option A. By subway.
Man: Option B. At eight o''clock.
Man: Option C. The second half was especially good.', 'Part 2 應答問題・逐字稿', NULL, NULL, 'entertainment', 455);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-01', 3, 'listening', 'Part 3 對話・印刷訂單延誤', 'Woman: Hi, this is Laura Kim from Westfield Consulting. I''m calling about the brochures we ordered last week. They were supposed to be delivered this morning, but they haven''t arrived.
Man: I''m sorry about that, Ms. Kim. Let me check your order. It looks like one of our printing machines broke down on Monday, so we''re running about two days behind schedule.
Woman: That''s a problem. We need them for a trade show that starts on Thursday morning.
Man: I understand. I can have our other location print your order today. It''s a bit farther away, but we''ll send it by courier, and it should reach your office by tomorrow afternoon. There won''t be any extra charge.
Woman: All right, that should work. Please send me a confirmation when it ships.', 'Part 3 對話・印刷訂單延誤・逐字稿', NULL, NULL, 'business', 456);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-02', 3, 'listening', 'Part 3 對話・新進員工訓練', 'Man: Jessica, do you have a minute? Our two new sales associates start on Monday, and I''d like you to lead their training.
Woman: I''d be glad to. Should I use the same materials we used last spring?
Man: Mostly, yes. But the product catalog has changed a lot since then, so please update the section on our new kitchen appliances.
Woman: OK. I''ll also need access to the training room for the whole week.
Man: I already reserved it from Monday to Wednesday. On Thursday and Friday they''ll be shadowing experienced staff on the sales floor.
Woman: That sounds good. I''ll send you a draft of the schedule by Friday so you can look it over.', 'Part 3 對話・新進員工訓練・逐字稿', NULL, NULL, 'business', 457);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-03', 3, 'listening', 'Part 3 對話・飯店訂房問題', 'Woman: Good evening. I have a reservation under the name Sandra Ortiz for three nights.
Man: Welcome, Ms. Ortiz. Hmm, I''m sorry, but I see your reservation is for a standard room with one bed. Your confirmation says two beds?
Woman: Yes, my colleague is joining me tomorrow. We specifically asked for two beds.
Man: I apologize. All of our two-bed rooms are booked tonight, but one will be available tomorrow. For tonight, I can put you in a suite at no extra cost, and we''ll move you tomorrow afternoon.
Woman: A suite sounds great, actually. But I have a meeting until four tomorrow, so I won''t be able to move my things until then.
Man: No problem. Our staff can move your luggage for you while you''re out.', 'Part 3 對話・飯店訂房問題・逐字稿', NULL, NULL, 'travel', 458);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-04', 3, 'listening', 'Part 3 對話・會議投影設備', 'Mr. Novak: The client presentation starts in twenty minutes, and the projector in Room 3 isn''t turning on.
Ms. Shah: I had the same problem last week. I think the power cable is loose. Did you check it?
Mr. Novak: Yes, it''s plugged in. Mr. Torres, you''re in charge of the equipment. Any ideas?
Mr. Torres: That projector has been unreliable for months. Let''s not take a chance. Room 5 has a brand-new one, and it''s free until noon.
Ms. Shah: Room 5 is smaller, though. There are eight people from the client''s side coming.
Mr. Torres: It seats ten, so it''ll be fine. I''ll go set it up now.
Mr. Novak: Thanks. I''ll put a sign on the door of Room 3 so the visitors know where to go.', 'Part 3 對話・會議投影設備・逐字稿', NULL, NULL, 'business', 459);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-05', 3, 'listening', 'Part 3 對話・退換商品', 'Man: Hello, I bought this coffee maker here, but it''s too big for my kitchen counter. Can I get my money back?
Woman: Certainly. Do you have the receipt?
Man: I do. Here it is. I bought it on the third of this month.
Woman: Let''s see, today''s the twenty-fifth, so that''s twenty-two days ago. I''m afraid it''s too late for a refund. But you could choose a different model instead.
Man: All right. Do you have anything smaller?
Woman: Yes, the CafePro Mini is very popular. It makes up to four cups and fits under most cabinets. It''s on aisle seven.', 'Part 3 對話・退換商品・逐字稿', 'Store Policy | Time Limit
Exchange (any reason) | 30 days
Refund with receipt | 14 days
Store credit without receipt | 60 days', '圖表（作答時對照音檔）', 'shopping', 460);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-06', 3, 'listening', 'Part 3 對話・預算與供應商', 'Woman: Tom, I''ve been looking at the quotes for the new office chairs. Comfort Seating''s price is the lowest, but their delivery takes six weeks.
Man: Six weeks? The new employees start in less than a month.
Woman: Exactly. Pro Office can deliver in ten days, but they''re about fifteen percent more expensive.
Man: Hmm. We have some extra money in the equipment budget because the laptops cost less than expected. I think we can afford it.
Woman: Good point. I''ll need approval from finance before I place the order, though.
Man: I''ll be meeting with the finance director this afternoon. I''ll bring it up then.', 'Part 3 對話・預算與供應商・逐字稿', NULL, NULL, 'business', 461);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-07', 3, 'listening', 'Part 3 對話・通勤與公車改線', 'Man: Did you see the notice? Starting next month, Route 12 won''t stop at Oak Avenue anymore.
Woman: Really? That''s the stop right in front of our office. How am I supposed to get here?
Man: The closest stop will be on Main Street, about a ten-minute walk away.
Woman: That''s not too bad, I guess. I usually work Saturdays, though, and the buses don''t run very often then.
Man: You could try the bike-sharing program. There''s a station right next to the Main Street stop.
Woman: Good idea. I''ll sign up online tonight.', 'Part 3 對話・通勤與公車改線・逐字稿', 'Bus Route 12 | Departs Main St.
Weekday morning | every 10 min
Weekday afternoon | every 20 min
Saturday | every 30 min
Sunday | no service', '圖表（作答時對照音檔）', 'transport', 462);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-08', 3, 'listening', 'Part 3 對話・牙醫診所預約', 'Woman: Riverside Dental Clinic, how can I help you?
Man: Hi, I''d like to schedule a cleaning. I''m a new patient, and a coworker recommended your clinic.
Woman: Great. Our earliest opening is next Tuesday at nine a.m. Would that work?
Man: I''m afraid I work mornings. Do you have anything after five?
Woman: We''re open until seven on Thursdays. I have a slot at five thirty next Thursday.
Man: Perfect, I''ll take it.
Woman: Since you''re a new patient, please arrive fifteen minutes early to fill out some forms. You can also download them from our website and bring them with you.', 'Part 3 對話・牙醫診所預約・逐字稿', NULL, NULL, 'health', 463);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-09', 3, 'listening', 'Part 3 對話・線上課程註冊', 'Ms. Reed: Hi, Mr. Ito. Ms. Brooks and I are interested in the data analysis course the company is offering.
Mr. Ito: Great. The next session starts on May first. It''s twelve weeks, with one online class every Wednesday evening.
Ms. Brooks: Will the company cover the course fee?
Mr. Ito: It covers eighty percent. You''ll pay the rest, but only if you complete the course with a passing grade.
Ms. Reed: That''s reasonable. How do we sign up?
Mr. Ito: You''ll need your manager''s approval first. Then fill out the request form on the HR portal before April fifteenth.
Ms. Brooks: I''ll talk to our manager today.', 'Part 3 對話・線上課程註冊・逐字稿', NULL, NULL, 'education', 464);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-10', 3, 'listening', 'Part 3 對話・餐廳活動訂位', 'Man: Hello, I''m calling from Brightline Software. We''d like to reserve your private dining room for our team dinner on the twentieth.
Woman: Let me check. Yes, it''s available that evening. How many people will be in your group?
Man: Around twenty-five, but some people still haven''t confirmed.
Woman: The room holds up to thirty, so that''s fine. We do require a final headcount three days in advance, along with a deposit of two hundred dollars.
Man: Understood. And do you offer vegetarian options? Several of our team members don''t eat meat.
Woman: Of course. Our set menu includes two vegetarian main courses. I''ll e-mail you the menu right now.', 'Part 3 對話・餐廳活動訂位・逐字稿', NULL, NULL, 'dining', 465);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-11', 3, 'listening', 'Part 3 對話・辦公室溫度問題', 'Woman: Excuse me, Daniel. Is it just me, or is it really cold in this part of the office?
Man: It''s not just you. Several people have complained. The building manager said the heating system is being upgraded this week.
Woman: How long will that take? I can barely type, my hands are so cold.
Man: They said it should be finished by Friday. In the meantime, there are some portable heaters in the storage room.
Woman: Oh, that would help. Do I need permission to use one?
Man: Just write your name on the sign-out sheet on the door. I can show you where it is if you like.', 'Part 3 對話・辦公室溫度問題・逐字稿', NULL, NULL, 'business', 466);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-12', 3, 'listening', 'Part 3 對話・會議簡報時間表', 'Man: Maria, I just got a message from Kevin. His train is delayed, and he won''t get here until eleven thirty.
Woman: Oh no. He''s supposed to speak at eleven. Could we switch him with someone?
Man: That''s what I was thinking. Could you go at eleven instead, and Kevin takes your earlier slot?
Woman: That won''t help. He''ll still be on the train then. Why don''t we just move him to the end, right after lunch?
Man: Good idea. Lunch ends at one, so he''ll have plenty of time. I''ll update the agenda and send it to everyone.', 'Part 3 對話・會議簡報時間表・逐字稿', 'Time | Speaker | Topic
9:00 | Ana Silva | Opening remarks
9:30 | David Wu | Sales results
10:15 | Maria Lopez | New product line
11:00 | Kevin Park | Customer feedback', '圖表（作答時對照音檔）', 'business', 467);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N3-13', 3, 'listening', 'Part 3 對話・音樂節志工', 'Woman: Hi, I saw your sign about volunteering at the summer music festival. Are you still looking for people?
Man: We are! We especially need help at the information booth and with cleanup after the shows.
Woman: I''d prefer the information booth. I worked at a visitor center for two years, so I''m used to answering questions.
Man: Perfect. Shifts are four hours long. Volunteers get a free festival T-shirt and a ticket to the final concert.
Woman: That''s a nice bonus. What do I need to do to sign up?
Man: There''s an orientation session next Saturday at ten. You''ll get your schedule and badge there.', 'Part 3 對話・音樂節志工・逐字稿', NULL, NULL, 'entertainment', 468);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-01', 4, 'listening', 'Part 4 短講・公司內部會議開場', 'Good morning, everyone, and thanks for coming in early. Before we start, I want to congratulate the customer support team. Last quarter, our average response time dropped from six hours to just under two, and customer satisfaction scores are the highest they''ve been in three years. That''s a remarkable achievement. Now, the main item on today''s agenda is the new ticketing software we''ll be switching to next month. The vendor will run training sessions on the eighth and ninth, and everyone in the department must attend one of them. I''ll pass around a sign-up sheet in a moment. Please choose a session that doesn''t conflict with your scheduled shifts. If neither date works for you, let me know by Friday, and I''ll arrange a recorded version.', 'Part 4 短講・公司內部會議開場・逐字稿', NULL, NULL, 'business', 469);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-02', 4, 'listening', 'Part 4 短講・機場延誤廣播', 'Attention, passengers on Coastal Airways Flight 318 to Vancouver. Due to a mechanical inspection, this flight''s departure has been delayed. We now expect to begin boarding at approximately two fifteen, about ninety minutes later than originally scheduled. We apologize for the inconvenience. Passengers with connecting flights in Vancouver should speak with an agent at the customer service desk, located across from Gate 22, to discuss rebooking options. In addition, all passengers on this flight are entitled to a fifteen-dollar meal voucher, which can be used at any restaurant in the terminal. Vouchers will be distributed at the gate starting now. Please keep an eye on the departure screens for further updates. Thank you for your patience.', 'Part 4 短講・機場延誤廣播・逐字稿', NULL, NULL, 'travel', 470);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-03', 4, 'listening', 'Part 4 短講・電話留言：面試安排', 'Hello, Mr. Alvarez. This is Grace Lin from the human resources department at Hartwell Engineering. Thank you for applying for the project coordinator position. We were very impressed with your application, and we''d like to invite you for an interview. We''re holding interviews next Wednesday and Thursday. You''ll meet with me and with Mr. Davies, who leads the team you''d be joining. The interview will take about an hour, and you''ll also be asked to complete a short written exercise. Please bring a copy of your portfolio, since Mr. Davies would like to see examples of past projects. Could you call me back at 555-0187 by Monday to let me know which day works better for you? I look forward to speaking with you.', 'Part 4 短講・電話留言：面試安排・逐字稿', NULL, NULL, 'business', 471);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-04', 4, 'listening', 'Part 4 短講・超市廣播促銷', 'Good afternoon, shoppers, and welcome to Greenway Market. Don''t miss our weekend specials, available through Sunday evening. This week, we''re especially excited about our bakery section, which has just been expanded. We''ve added a new line of whole-grain breads made fresh every morning, and all bakery items are part of this weekend''s promotion. Also, members of our Greenway Rewards program earn double points on every purchase this weekend. If you''re not a member yet, you can sign up in just two minutes at any checkout counter, and it''s completely free. Finally, please note that starting next Monday, the store will open one hour earlier, at seven a.m., to serve our early-morning customers.', 'Part 4 短講・超市廣播促銷・逐字稿', 'Weekend Specials | Discount
Fresh produce | 20% off
Bakery items | Buy one, get one free
Frozen foods | 30% off
Dairy products | 15% off', '圖表（作答時對照音檔）', 'shopping', 472);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-05', 4, 'listening', 'Part 4 短講・社區活動通知', 'Hi, everyone. I''m Rachel Moore, coordinator of the Lakeside Community Center. I have a few announcements. First, our annual spring cleanup will take place on Saturday, April twelfth. Volunteers will meet at the main entrance at eight thirty, and gloves and trash bags will be provided. Last year, more than sixty residents took part, and we''re hoping to beat that number this year. Second, the community garden still has five plots available for the season. They''re assigned on a first-come, first-served basis, so if you''re interested, stop by the front office soon. And finally, I''m happy to report that the city has approved funding for a new playground behind the center. Construction is expected to begin in June.', 'Part 4 短講・社區活動通知・逐字稿', NULL, NULL, 'community', 473);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-06', 4, 'listening', 'Part 4 短講・工廠參觀導覽', 'Welcome to the Northfield Beverage plant. I''m Victor, and I''ll be your guide this morning. Our tour will last about forty-five minutes. We''ll start in the bottling area, where you''ll see how we fill and seal up to thirty thousand bottles an hour. Then we''ll visit our quality control lab, where every batch is tested before it leaves the building. Please stay with the group at all times, and don''t touch any of the equipment. You''ll notice that the bottling area is quite loud, so I''ll hand out earplugs before we go in. Photography is not allowed inside the plant, but at the end of the tour, you''re welcome to take pictures in our visitor center, where we''ll also serve free samples of our newest flavors.', 'Part 4 短講・工廠參觀導覽・逐字稿', NULL, NULL, 'business', 474);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-07', 4, 'listening', 'Part 4 短講・廣播氣象與交通', 'This is Jenna Hart with your WKRP weather and traffic update. It''s been a beautiful week so far, but that''s about to change. A storm system moving in from the west will bring heavy rain and strong winds, so if you''re planning to drive tomorrow, give yourself extra time. Things will clear up a bit by Saturday, and the weekend should end with plenty of sunshine. Speaking of the weekend, the Riverside Food Festival has been rescheduled because of the storm. Organizers have moved it to the sunny day at the end of the weekend. In traffic news, the left lane of Highway 9 near the Elm Street exit remains closed for road repairs, so expect delays there during rush hour.', 'Part 4 短講・廣播氣象與交通・逐字稿', 'Day | Forecast
Thursday | Sunny
Friday | Heavy rain
Saturday | Cloudy
Sunday | Sunny', '圖表（作答時對照音檔）', 'weather', 475);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-08', 4, 'listening', 'Part 4 短講・新系統教學影片開場', 'Hi, and welcome to the first video in our training series for the new Brightdesk scheduling system. In this video, I''ll show you how to log in for the first time and set up your profile. It should take less than ten minutes. Before you begin, make sure you have the temporary password that was e-mailed to you by the IT department on Monday. If you can''t find it, check your spam folder. When you log in, you''ll be asked to create a new password right away. After that, I recommend uploading a profile photo, since it makes it easier for coworkers to recognize you in shared calendars. In our next video, we''ll cover how to book meeting rooms and invite colleagues.', 'Part 4 短講・新系統教學影片開場・逐字稿', NULL, NULL, 'technology', 476);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-09', 4, 'listening', 'Part 4 短講・大學講座介紹講者', 'Good evening, and welcome to the final lecture in this year''s Future of Business series. Our speaker tonight is Dr. Michael Grant, who has spent the last twenty years studying how small businesses adapt to new technology. His most recent book, The Digital Storefront, was published last fall and has already been translated into six languages. Tonight, Dr. Grant will talk about the challenges local retailers face as more customers shop online. After his talk, there''ll be a thirty-minute question-and-answer session. Please write your questions on the cards that were handed out at the entrance, and our staff will collect them. Copies of Dr. Grant''s book are on sale in the lobby, and he''ll be happy to sign them after the event.', 'Part 4 短講・大學講座介紹講者・逐字稿', NULL, NULL, 'education', 477);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N4-10', 4, 'listening', 'Part 4 短講・主管語音信箱：專案延誤', 'Hi, Priya, it''s Ben. I''m calling about the Harmon office renovation. I just got off the phone with the flooring supplier, and unfortunately, the materials we ordered won''t arrive until the twenty-second, which is a week later than planned. That means the painters can''t start until the floors are done, so the whole schedule will shift. I know the client wanted the office ready by the first of the month. Honestly, I don''t think that''s possible anymore. I''d like to call them this afternoon to explain the situation and propose a new completion date. Before I do, could you check whether the painting crew is available the week of the twenty-fifth? Please call me back as soon as you can.', 'Part 4 短講・主管語音信箱：專案延誤・逐字稿', NULL, NULL, 'business', 478);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-01', 6, 'reading', 'Part 6 段落填空・員工停車場公告', 'To: All Employees
From: Facilities Management
Subject: Parking Lot Resurfacing

Please be advised that the north parking lot will be closed from Monday, May 5, through Friday, May 9, while the surface is repaved. During this period, employees who normally park in the north lot (1) ______ to use the overflow lot on Carver Street.

A free shuttle will run between the Carver Street lot and the main entrance every fifteen minutes from 7:00 a.m. to 7:00 p.m. (2) ______. Employees who expect to arrive before 7:00 a.m. should contact Facilities in advance so that alternative arrangements can be made.

We understand that this may cause some inconvenience, and we appreciate your (3) ______. The work has been scheduled for early May because the weather is usually dry, which allows the new surface to set properly. (4) ______ the project is completed, the north lot will have brighter lighting and thirty additional parking spaces.', 'Part 6 段落填空・員工停車場公告', NULL, NULL, 'business', 479);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-02', 6, 'reading', 'Part 6 段落填空・線上商店顧客信', 'Dear Mr. Hoffman,

Thank you for your recent order from Linden Home Goods. We are writing to let you know that one of the items you purchased, the Ashford ceramic table lamp, is (1) ______ out of stock. Our supplier has informed us that new stock will arrive in approximately three weeks.

The other items in your order, a set of cotton towels and a bath mat, were shipped this morning. (2) ______.

For the lamp, you have two options. You may wait for the new stock to arrive, in which case we will ship the lamp at no additional (3) ______ to you. Alternatively, you may cancel this part of your order and receive a full refund to your original payment method. (4) ______, simply reply to this e-mail and let us know which option you prefer.

We apologize for the delay.

Sincerely,
Customer Care Team
Linden Home Goods', 'Part 6 段落填空・線上商店顧客信', NULL, NULL, 'shopping', 480);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-03', 6, 'reading', 'Part 6 段落填空・新任主管介紹備忘錄', 'MEMO
To: Marketing Department Staff
From: Helen Brooks, Vice President
Date: March 3

I am pleased to announce that Carlos Mendez will join us as Director of Marketing on March 17. Mr. Mendez comes to us from Altavista Media, where he (1) ______ the company''s digital advertising division for the past six years. Under his leadership, the division''s revenue more than doubled.

Mr. Mendez will be responsible for (2) ______ all of our marketing campaigns and managing our relationships with outside agencies. (3) ______. He has also expressed strong interest in expanding our presence on social media platforms.

Please join me in welcoming Mr. Mendez to the team. A brief reception will be held in the fifth-floor lounge on his first day at 3:00 p.m. I hope you will all be able to (4) ______.', 'Part 6 段落填空・新任主管介紹備忘錄', NULL, NULL, 'business', 481);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-04', 6, 'reading', 'Part 6 段落填空・圖書館活動公告', 'Westbrook Public Library — Summer Reading Challenge

This summer, the Westbrook Public Library invites readers of all ages to take part in our annual Summer Reading Challenge. The program runs from June 15 to August 15, and (1) ______ is free.

Participants set their own reading goal and record the books they finish in a reading log, which can be picked up at the front desk or downloaded from our website. (2) ______ who reach their goal will receive a certificate and a coupon for a free drink at the Corner Café.

(3) ______. On August 22, we will hold a celebration in the library garden for all participants, with live music, games, and a prize drawing. Last year, more than 800 people joined the challenge, and we hope to (4) ______ that number this year.

For more information, please speak with any member of our staff.', 'Part 6 段落填空・圖書館活動公告', NULL, NULL, 'community', 482);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-05', 6, 'reading', 'Part 6 段落填空・軟體更新通知', 'Dear Valued Customer,

We are writing to inform you that version 5.0 of our TaskFlow project management software will be released on October 1. This update includes several features that our customers have (1) ______ requested, including a calendar view and the ability to attach files directly to tasks.

The update will be installed automatically. (2) ______, you will not need to take any action. However, please note that TaskFlow will be unavailable for about two hours on the morning of October 1 while the update is being installed. (3) ______.

We have also prepared a series of short video tutorials to help you get started with the new features. (4) ______ can be found in the Help section of our website.

Thank you for choosing TaskFlow.', 'Part 6 段落填空・軟體更新通知', NULL, NULL, 'technology', 483);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-06', 6, 'reading', 'Part 6 段落填空・飯店住宿確認信', 'Dear Ms. Chang,

Thank you for choosing the Harborview Hotel. This e-mail confirms your reservation for a deluxe room with an ocean view from November 12 to November 15.

Check-in begins at 3:00 p.m., and check-out is at 11:00 a.m. If you expect to arrive (1) ______ than 10:00 p.m., please let us know so that we can hold your room. (2) ______.

As a guest of the hotel, you will have free access to our fitness center and outdoor pool. Breakfast is served daily in the Seaside Café from 6:30 to 10:30 a.m. and is (3) ______ in your room rate.

Should you need to cancel or change your reservation, please do so at least 48 hours before your arrival date. (4) ______ made after that time will be charged for one night.

We look forward to welcoming you.', 'Part 6 段落填空・飯店住宿確認信', NULL, NULL, 'travel', 484);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-07', 6, 'reading', 'Part 6 段落填空・求才廣告', 'Kestrel Logistics — Now Hiring: Warehouse Supervisor

Kestrel Logistics, a leading provider of shipping and storage services in the Pacific Northwest, is seeking an experienced warehouse supervisor for its new distribution center in Tacoma. The successful candidate will (1) ______ a team of approximately twenty workers on the evening shift.

Responsibilities include assigning daily tasks, monitoring inventory levels, and ensuring that all safety procedures are followed. (2) ______.

Applicants should have at least three years of warehouse experience, including one year in a supervisory role. Familiarity with inventory management software is (3) ______ but not required.

We offer competitive pay, full health benefits, and paid training. (4) ______ interested candidates should submit a résumé and cover letter through our careers page by June 30.', 'Part 6 段落填空・求才廣告', NULL, NULL, 'business', 485);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-08', 6, 'reading', 'Part 6 段落填空・餐廳開幕新聞稿', 'FOR IMMEDIATE RELEASE

Chef Amira Haddad to Open Second Restaurant

PORTLAND — Chef Amira Haddad, whose restaurant Olive & Thyme has been one of the city''s most popular dining spots since 2019, will open a second location in the Pearl District next month. The new restaurant, called Saffron House, will (1) ______ in dishes from North Africa and the Middle East.

"I''ve always wanted to cook the food I grew up with," said Ms. Haddad. "Saffron House is a dream come true." (2) ______.

The 80-seat restaurant will be open for dinner Tuesday through Sunday. Lunch service will be added in the spring. Reservations can be made online beginning May 1, (3) ______ walk-in guests are also welcome.

Olive & Thyme will continue to operate at its current location on Burnside Street, with its (4) ______ menu and staff.', 'Part 6 段落填空・餐廳開幕新聞稿', NULL, NULL, 'dining', 486);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-09', 6, 'reading', 'Part 6 段落填空・會計部門通知', 'To: All Department Managers
From: Finance Department
Re: New Expense Reporting Procedure

Starting July 1, all expense reports must be submitted through the new online system, ExpensePro. Paper forms will no longer be accepted. (1) ______.

To use ExpensePro, employees will need to scan or photograph their receipts and upload them along with each claim. Managers will then receive an e-mail notification and can approve claims directly from their phones. We expect this change to reduce processing time (2) ______ nearly half.

Training sessions will be offered on June 20 and June 24 in Conference Room 2. Managers are strongly encouraged to attend one of these sessions and to share the information with their teams. A detailed user guide has also been posted on the company intranet for your (3) ______.

Questions about the new system should be (4) ______ to Paula Reyes in the Finance Department.', 'Part 6 段落填空・會計部門通知', NULL, NULL, 'business', 487);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-10', 6, 'reading', 'Part 6 段落填空・診所搬遷通知信', 'Dear Patients,

We are excited to announce that Brightwater Family Clinic will be moving to a larger facility at 410 Elm Avenue, effective September 8. The new building, which is located just two blocks from our current office, will allow us to see more patients and (1) ______ waiting times.

Our phone number, e-mail address, and office hours will remain the same. (2) ______. Appointments that have already been scheduled for September 8 or later will take place at the new location.

The new clinic offers free parking for patients, as well as easy access to public transportation. In addition, we have added a pharmacy on the ground floor, so you can pick up prescriptions (3) ______ after your appointment.

If you have any questions about the move, please do not hesitate to contact our front desk. We look forward to (4) ______ you at our new home.

Sincerely,
Dr. Laura Chen', 'Part 6 段落填空・診所搬遷通知信', NULL, NULL, 'health', 488);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-11', 6, 'reading', 'Part 6 段落填空・客戶意見回覆', 'Dear Mr. Patel,

Thank you for taking the time to share your feedback about your recent stay at the Meridian Inn. We were sorry to hear that the air conditioning in your room was not working (1) ______ during your visit.

I have spoken with our maintenance team, and the unit in Room 412 has since been (2) ______. We have also scheduled inspections of all units on that floor to prevent similar problems in the future.

(3) ______. As a token of our appreciation for your patience, we would like to offer you a complimentary one-night stay on your next visit. To redeem this offer, simply mention the code MI-2047 when making your reservation.

We value your business and hope to have the opportunity to welcome you back (4) ______.

Sincerely,
Ellen Walsh
Guest Relations Manager', 'Part 6 段落填空・客戶意見回覆', NULL, NULL, 'business', 489);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N6-12', 6, 'reading', 'Part 6 段落填空・大學講座系列公告', 'Hamilton University School of Business — Spring Lecture Series

The School of Business is pleased to announce its spring lecture series, which will feature leaders from a variety of industries. All lectures are free and open to the public, but seating is (1) ______, so advance registration is recommended.

The series will open on February 12 with a talk by Diane Foster, founder of the online clothing retailer StyleLoop. Ms. Foster will discuss how she grew her business from a small home office into a company with more than 300 employees. (2) ______.

Other speakers this spring include the CEO of a regional airline and the director of a nonprofit that supports young entrepreneurs. A complete schedule is available on our website.

Lectures begin at 6:00 p.m. in Wilson Hall. (3) ______ who are unable to attend in person can watch a live stream online. Recordings will also be posted on the website (4) ______ a week after each event.', 'Part 6 段落填空・大學講座系列公告', NULL, NULL, 'education', 490);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-01', 7, 'reading', 'Part 7 閱讀・公司電子報：員工志工計畫（單篇）', 'Greenleaf Insurance Monthly Update — October

Community Volunteer Program Expands

Since its launch two years ago, Greenleaf''s Community Volunteer Program has given employees the chance to spend one paid workday per year helping a local charity of their choice. — [1] — Last year, 214 employees took part, contributing a total of more than 1,700 hours to organizations ranging from food banks to animal shelters.

Beginning in January, the program will be expanded. Employees will now receive two paid volunteer days per year instead of one. — [2] — In addition, the company will match employee donations to registered charities, up to $500 per employee annually.

"Our staff told us they wanted to do more," said Marcus Webb, Director of Human Resources. "The response to the first two years has been overwhelming, and we want to build on that momentum." — [3] —

To request a volunteer day, employees should submit the online form at least two weeks in advance and obtain approval from their supervisor. — [4] — A list of partner organizations that regularly welcome Greenleaf volunteers is available on the HR page of the intranet.', 'Part 7 閱讀・公司電子報：員工志工計畫（單篇）', NULL, NULL, 'business', 491);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-02', 7, 'reading', 'Part 7 閱讀・產品保固說明（單篇）', 'VELOCITY E-BIKES — LIMITED WARRANTY

Thank you for purchasing a Velocity electric bicycle. Your bike is covered by the following warranty, which begins on the date of purchase.

Frame: Lifetime warranty against defects in materials and workmanship for the original owner.
Battery and motor: Two years, or 10,000 kilometers, whichever comes first.
All other components (brakes, gears, lights, etc.): One year.

This warranty does not cover normal wear and tear, such as worn tires or brake pads, or damage resulting from accidents, improper maintenance, or unauthorized modifications. Using a battery or charger not made by Velocity will void the warranty on the motor and battery.

To make a claim, bring your bike and proof of purchase to any authorized Velocity dealer. Do not attempt to open the battery or motor housing yourself. Repairs or replacements under warranty are provided free of charge. If a replacement part is not immediately available, the dealer will provide a loaner bike at no cost while you wait.

Register your bike at velocitybikes.com/register within 30 days of purchase to receive maintenance reminders and news about software updates.', 'Part 7 閱讀・產品保固說明（單篇）', NULL, NULL, 'shopping', 492);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-03', 7, 'reading', 'Part 7 閱讀・簡訊串：客戶簡報準備（單篇）', 'Nadia Petrova (9:12 a.m.)
Hi Sam. The Fairmont presentation got moved up to 2:00 today instead of tomorrow. Can you finish the cost slides by noon?

Sam Okoro (9:14 a.m.)
That''s tight. I''m still waiting on the updated shipping rates from logistics.

Nadia Petrova (9:15 a.m.)
I just forwarded you Ken''s e-mail from yesterday. The rates are at the bottom.

Sam Okoro (9:21 a.m.)
Got it, thanks. That should save me an hour. I''ll send you a draft by 11:30.

Nadia Petrova (9:22 a.m.)
Great. Also, Fairmont is bringing their new CFO, so expect detailed questions on pricing.

Sam Okoro (9:24 a.m.)
Understood. I''ll add a backup slide with the full cost breakdown.', 'Part 7 閱讀・簡訊串：客戶簡報準備（單篇）', NULL, NULL, 'business', 493);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-04', 7, 'reading', 'Part 7 閱讀・社區公告：公園整修（單篇）', 'NOTICE TO RESIDENTS

Maple Grove Park Improvement Project

The City of Fairview Parks Department will begin renovations at Maple Grove Park on Monday, March 3. The project is expected to take approximately ten weeks, weather permitting.

Planned improvements include:
• Replacement of the playground equipment with new, accessible structures
• Resurfacing of the walking path around the pond
• Installation of six new benches and additional lighting along the path
• Expansion of the parking area by 25 spaces

During construction, the playground and parking area will be closed. The walking path will remain open on weekends only. Residents are asked to use the parking lot at the Fairview Library, two blocks north, when visiting the park.

The project is funded by a state grant awarded to the city last year. Questions or comments may be directed to the Parks Department at 555-0193 or parks@fairview.gov. A public meeting to present the final design will be held at City Hall on February 20 at 7:00 p.m.', 'Part 7 閱讀・社區公告：公園整修（單篇）', NULL, NULL, 'community', 494);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-05', 7, 'reading', 'Part 7 閱讀・會議邀請電子郵件（單篇）', 'To: Regional Sales Managers
From: Olivia Hart
Subject: Annual Sales Conference
Date: August 4

Dear Colleagues,

I am pleased to confirm that this year''s Annual Sales Conference will take place from October 14 to 16 at the Lakeshore Resort in Traverse City. As in past years, the conference will bring together our sales teams from all twelve regions to review results, share best practices, and plan for the coming year.

This year, we are introducing a new format. Instead of a full day of presentations on the first day, we will hold small-group workshops in the mornings, leaving the afternoons free for one-on-one meetings with product specialists. We believe this will make the sessions more practical and interactive.

Please confirm your attendance by August 31 using the registration link below. The company will cover the cost of accommodations and meals; however, travel arrangements should be booked through our corporate travel agency, Summit Travel, to qualify for reimbursement.

Finally, each region will be asked to give a ten-minute presentation highlighting one successful client project from this year. Please send your topic to me by September 15.

Best regards,
Olivia Hart
Director of Sales Operations', 'Part 7 閱讀・會議邀請電子郵件（單篇）', NULL, NULL, 'business', 495);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-06', 7, 'reading', 'Part 7 閱讀・線上商店評論（單篇）', 'Customer Reviews — SoundWave Pro Wireless Headphones

★★★★☆ "Great sound, but check the fit"
Posted by Daniel K. on June 3

I''ve been using these headphones for about a month, mostly during my daily train commute. The noise cancellation is excellent; I can barely hear the announcements, which is actually a problem sometimes. Sound quality is rich and clear, and the battery easily lasts the advertised thirty hours.

My only complaint is the fit. I wear glasses, and after about an hour, the ear cushions start to press uncomfortably against the frames. — [1] — I contacted customer service, and they quickly sent me a pair of larger, softer replacement cushions at no charge. — [2] — They''re better, though still not perfect.

The companion app is easy to use and lets you adjust the sound settings. — [3] — However, I wish it allowed you to save more than two custom profiles.

Overall, I''d recommend these to anyone looking for strong noise cancellation at a reasonable price. — [4] — If you wear glasses, though, I''d suggest trying them on in a store first.', 'Part 7 閱讀・線上商店評論（單篇）', NULL, NULL, 'technology', 496);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-07', 7, 'reading', 'Part 7 閱讀・旅遊行程說明（單篇）', 'Coastal Highlights Tour — Day 3 Itinerary

7:30 a.m. Breakfast at the hotel restaurant. Please check out and leave your luggage in the lobby by 8:15. Our driver will load it onto the bus.

8:30 a.m. Depart for Cape Morrow Lighthouse (approximately 90 minutes). The lighthouse, built in 1872, is one of the oldest still operating on the coast. Guests may climb the 120 steps to the top for panoramic views. Those who prefer not to climb can visit the small maritime museum at the base.

11:30 a.m. Lunch at Harbor Fish House. A choice of three main dishes, including a vegetarian option, is included in the tour price. Drinks are not included.

1:00 p.m. Free time in the village of Port Ellis. Browse the galleries and craft shops, or join an optional one-hour kayak trip ($35 per person, payable directly to the operator).

4:00 p.m. Depart for Seabrook Inn, our final hotel. Dinner will be served at 7:00 p.m.

Note: The lighthouse climb is not recommended for guests with heart or knee problems. Comfortable shoes are strongly advised.', 'Part 7 閱讀・旅遊行程說明（單篇）', NULL, NULL, 'travel', 497);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-08', 7, 'reading', 'Part 7 閱讀・公司內部備忘錄：辦公室改裝（單篇）', 'MEMORANDUM

To: All Staff, Third Floor
From: Building Services
Date: April 2
Re: Office Reconfiguration

As part of our effort to create a more collaborative work environment, the third floor will be reconfigured during the weekend of April 19–20. — [1] — The current individual cubicles will be replaced with an open layout consisting of shared desks, four small meeting rooms, and a quiet zone for focused work.

Before you leave on Friday, April 18, please pack all personal items from your desk into the boxes that will be delivered to each workstation on April 16. — [2] — Label each box clearly with your name and employee number. Items left on desks will be removed by the moving crew and stored in the basement.

Because there will be fewer desks than employees, a desk reservation system will be introduced. — [3] — Employees can book a desk up to one week in advance using the new WorkSpace app. Lockers will also be provided for storing personal belongings overnight.

Please note that the third floor will be closed on April 21 so that the IT team can set up computers and phones. — [4] — Third-floor staff should work from home that day. Normal operations will resume on April 22.', 'Part 7 閱讀・公司內部備忘錄：辦公室改裝（單篇）', NULL, NULL, 'business', 498);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-09', 7, 'reading', 'Part 7 閱讀・商業新聞報導（單篇）', 'Local Bakery Chain Plans Expansion

BRIGHTON — Hearth & Grain, the bakery chain known for its sourdough breads and seasonal pastries, announced on Tuesday that it will open four new locations across the region over the next eighteen months.

The company, founded in 2015 by siblings Ana and Luis Ferreira, currently operates six bakeries, all within the Brighton city limits. The new stores will be located in the nearby towns of Westford, Millbrook, and Carlton, with two planned for Westford alone because of strong demand there.

"Many of our customers drive from Westford every weekend," said Ana Ferreira, the company''s chief executive. "It made sense to bring our bread closer to them."

To support the expansion, Hearth & Grain will build a central production facility in an industrial park just outside Brighton. Currently, each bakery produces its own bread on-site. The new facility will handle much of the baking, while each store will continue to make pastries daily. The company expects to hire about 60 new employees, including bakers, drivers, and retail staff.

Construction on the production facility is scheduled to begin in May. The first of the new stores is expected to open in Millbrook in the fall.', 'Part 7 閱讀・商業新聞報導（單篇）', NULL, NULL, 'business', 499);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-10', 7, 'reading', 'Part 7 閱讀・線上課程介紹（單篇）', 'Professional Writing for the Workplace
Online Course — Riverside Community College, Continuing Education

Clear writing is one of the most valued skills in today''s workplace. This six-week online course will help you write e-mails, reports, and proposals that are concise, well-organized, and persuasive.

Course topics include:
Week 1: Understanding your audience
Week 2: Writing effective e-mails
Week 3: Structuring reports
Week 4: Writing persuasive proposals
Week 5: Editing and proofreading
Week 6: Final project

The course is taught by Dr. Ellen Moss, who spent fifteen years as a corporate communications manager before joining the college. Each week includes a recorded lecture, readings, and a short writing assignment. Dr. Moss provides individual written feedback on every assignment.

Live discussion sessions are held on Tuesday evenings, but attendance is optional; recordings are posted for students who cannot attend. Students who complete all assignments will receive a certificate of completion.

Tuition: $295. Employees of businesses that are members of the Riverside Chamber of Commerce receive a 15% discount. Registration closes on September 5.', 'Part 7 閱讀・線上課程介紹（單篇）', NULL, NULL, 'education', 500);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-11', 7, 'reading', 'Part 7 閱讀・公寓管理通知（單篇）', 'Willow Creek Apartments — Notice to All Residents

Water Shut-Off: Thursday, November 13

Please be advised that water service to Buildings B and C will be shut off on Thursday, November 13, from 9:00 a.m. to approximately 3:00 p.m. so that plumbers can replace a main supply valve. Building A will not be affected.

We recommend that residents store enough water for drinking and cooking before the shut-off begins. Bottled water will be available free of charge at the leasing office for residents of the affected buildings.

When service is restored, the water may appear cloudy for a short time. This is normal and is caused by air in the pipes. Simply run your cold-water tap for a few minutes until the water is clear.

We apologize for the inconvenience. This repair is necessary to prevent more serious problems this winter. If you have any questions, please contact the leasing office at 555-0128, Monday through Saturday, 8:00 a.m. to 6:00 p.m.

— Willow Creek Management', 'Part 7 閱讀・公寓管理通知（單篇）', NULL, NULL, 'daily', 501);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-12', 7, 'reading', 'Part 7 閱讀・求職信（單篇）', 'Dear Mr. Lindqvist,

I am writing to apply for the position of Event Coordinator at Northstar Conference Center, which was advertised on your website last week. With five years of experience planning corporate events and a strong record of managing budgets, I believe I would be a valuable addition to your team.

In my current role at Bayview Hotel Group, I coordinate an average of eight events per month, ranging from small board meetings to conferences of more than 500 attendees. — [1] — Last year, I led the planning of the Pacific Tech Summit, a three-day event that received the highest attendee satisfaction scores in its ten-year history.

I am particularly interested in Northstar because of its reputation for hosting international events. — [2] — I am fluent in Spanish and Portuguese, which has been especially useful when working with clients from Latin America.

I have attached my résumé and a list of references. — [3] — I would welcome the opportunity to discuss how my experience could benefit Northstar. I am available for an interview at your convenience and can be reached at 555-0164. — [4] —

Thank you for your consideration.

Sincerely,
Carmen Alvarez', 'Part 7 閱讀・求職信（單篇）', NULL, NULL, 'business', 502);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-13', 7, 'reading', 'Part 7 閱讀・機場停車資訊（單篇）', 'Grand Valley Airport — Parking Information

Short-Term Parking (Lot A)
Located directly across from the terminal. Ideal for picking up or dropping off passengers.
$4 per hour; maximum $36 per day.

Long-Term Parking (Lot C)
A free shuttle runs to the terminal every 10 minutes, 24 hours a day.
$14 per day; $80 per week.

Economy Parking (Lot E)
Shuttle service every 20 minutes from 4:00 a.m. to midnight.
$9 per day; no weekly rate.

Reserve online at least 24 hours in advance and save 15% on long-term and economy parking. Reservations are not available for Lot A.

Electric vehicle charging stations are available in Lots A and C. Drivers using these spaces must move their vehicles once charging is complete.

Lost ticket? A fee equal to the maximum daily rate will be charged for each day your vehicle has been in the lot, as shown by our license plate recognition system.', 'Part 7 閱讀・機場停車資訊（單篇）', NULL, NULL, 'travel', 503);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-14', 7, 'reading', 'Part 7 閱讀・劇院會員方案（單篇）', 'Join the Harmon Theater Members'' Circle

For more than 40 years, the Harmon Theater has brought outstanding drama, music, and dance to our community. Members play an important role in keeping our programs affordable and accessible to all.

Membership Levels:
Friend ($75/year) — 10% off all tickets; advance notice of new productions
Supporter ($150/year) — All Friend benefits, plus free ticket exchanges and two complimentary drink vouchers per show
Patron ($300/year) — All Supporter benefits, plus priority seating and an invitation to our annual opening-night reception

New this season: Members at the Supporter level and above may bring a guest to one rehearsal per season, giving you a behind-the-scenes look at how a show comes together.

Memberships can be purchased at the box office or online at harmontheater.org. Membership fees are partially tax-deductible. Please consult our website for details.', 'Part 7 閱讀・劇院會員方案（單篇）', NULL, NULL, 'entertainment', 504);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-15', 7, 'reading', 'Part 7 閱讀・軟體方案比較（單篇）', 'CloudNote Plans — Compare and Choose

Basic — Free
• Up to 3 notebooks
• 1 GB storage
• Sync across 2 devices

Plus — $4.99/month
• Unlimited notebooks
• 20 GB storage
• Sync across unlimited devices
• Offline access

Team — $9.99/user/month (minimum 3 users)
• Everything in Plus
• Shared team notebooks
• Admin controls and usage reports
• Priority customer support

Annual billing saves 20% on Plus and Team plans. All paid plans include a 14-day free trial; no credit card is required to start. You can upgrade, downgrade, or cancel at any time. If you downgrade to Basic, notebooks beyond the limit will become read-only but will not be deleted.', 'Part 7 閱讀・軟體方案比較（單篇）', NULL, NULL, 'technology', 505);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-16', 7, 'reading', 'Part 7 閱讀・辦公設備租賃廣告與詢問信（雙篇）', '[Advertisement]
OfficeEase Equipment Rentals
Why buy when you can rent? OfficeEase offers short- and long-term rentals of printers, copiers, and projectors for businesses of every size.

Rental Rates (per month):
Color laser printer — $45
High-speed copier — $120
Conference projector — $60

• Free delivery and installation within 30 kilometers of our Denton warehouse; a $25 fee applies beyond that distance.
• Maintenance and repairs are included at no extra charge.
• Rent for 12 months or longer and receive a 10% discount on the monthly rate.
• Ask about our rent-to-own option!

[E-mail]
To: rentals@officeease.com
From: Mei Tanaka <mtanaka@brightpathdesign.com>
Date: February 10
Subject: Rental inquiry

Hello,

Our design firm is opening a second office in Carver Falls next month, about 45 kilometers from Denton. We would like to rent two color laser printers and one high-speed copier for at least a year. Since we are a small company, we would prefer not to make a large purchase right now, but we may want to buy the copier eventually if it works well for us.

Could you confirm the total monthly cost for this equipment and let me know whether delivery could be arranged for March 3? Also, could someone explain how your rent-to-own program works?

Thank you,
Mei Tanaka
Office Manager, Brightpath Design', 'Part 7 閱讀・辦公設備租賃廣告與詢問信（雙篇）', NULL, NULL, 'business', 506);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-17', 7, 'reading', 'Part 7 閱讀・旅遊團行程與顧客來信（雙篇）', '[Tour Information]
Highland Rail Journeys — 5-Day Scottish Highlands Tour

Departures: Every Monday from May through September
Price: $1,850 per person (double room); single room supplement: $320

Day 1: Edinburgh — Welcome dinner
Day 2: Train to Inverness via the Cairngorms
Day 3: Loch Ness cruise and Urquhart Castle
Day 4: Train to the Isle of Skye; free afternoon
Day 5: Return to Edinburgh by coach

Price includes: hotel accommodation, all train and coach travel, daily breakfast, and two dinners (Days 1 and 4). Lunches are not included.
Book by March 31 and receive a 10% early-booking discount.

[E-mail]
To: bookings@highlandrail.com
From: Robert Hayes
Date: April 6
Subject: Tour booking

Hello,

I''d like to book your 5-Day Scottish Highlands Tour for the departure on June 16. I will be traveling alone, so I will need a single room.

I have a few questions. First, I noticed that Day 4 includes a free afternoon on the Isle of Skye. Are there any guided activities available that day, such as a hiking trip? Second, I have a gluten allergy. Will the meals included in the tour be able to accommodate this?

Finally, I''ll be arriving in Edinburgh a day early. Would it be possible to add an extra night at the tour hotel?

Best regards,
Robert Hayes', 'Part 7 閱讀・旅遊團行程與顧客來信（雙篇）', NULL, NULL, 'travel', 507);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-18', 7, 'reading', 'Part 7 閱讀・職缺公告與應徵信（雙篇）', '[Job Posting]
Sunridge Foods — Quality Assurance Specialist (Full-time)

Sunridge Foods, a producer of organic snacks, is seeking a Quality Assurance Specialist for its plant in Fresno.

Responsibilities:
• Inspect products at each stage of production
• Maintain accurate records of test results
• Train production staff on food safety procedures

Requirements:
• Bachelor''s degree in food science, biology, or a related field
• At least two years of experience in food manufacturing
• Food safety certification (or willingness to obtain within six months of hiring)
• Ability to work occasional weekend shifts

To apply, send a résumé and cover letter to hr@sunridgefoods.com by July 15.

[E-mail]
To: hr@sunridgefoods.com
From: Tomás Rivera
Date: July 9
Subject: Application — Quality Assurance Specialist

Dear Hiring Manager,

I am excited to apply for the Quality Assurance Specialist position at Sunridge Foods. I hold a bachelor''s degree in biology and have worked for the past three years as a quality technician at Valley Fresh Juice Company, where I conduct daily product inspections and keep detailed testing records.

In addition, I have trained more than forty new employees on hygiene and safety procedures. Although I do not yet have a food safety certification, I have registered for the certification exam in September.

I am familiar with your products and admire Sunridge''s commitment to organic ingredients. I am available to work flexible hours, including weekends.

My résumé is attached. Thank you for your consideration.

Sincerely,
Tomás Rivera', 'Part 7 閱讀・職缺公告與應徵信（雙篇）', NULL, NULL, 'business', 508);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-19', 7, 'reading', 'Part 7 閱讀・退貨政策與顧客聊天記錄（雙篇）', '[Return Policy]
Northwind Outdoor Gear — Returns & Exchanges

• Unused items in original packaging may be returned within 60 days for a full refund.
• Used items may be returned within 30 days if they are defective. A store credit will be issued.
• Sale items marked "Final Sale" cannot be returned or exchanged.
• Online orders may be returned by mail or at any Northwind store. Return shipping is free for Northwind Rewards members; others will be charged $7.95.
• Refunds are issued to the original payment method within 5–7 business days.

[Online Chat Transcript]
Customer (Lena Park): Hi, I bought a tent on your website about three weeks ago. We used it once on a camping trip last weekend, and one of the poles snapped.
Agent (Josh): I''m sorry to hear that, Ms. Park. Was the tent a Final Sale item?
Customer: No, it was full price.
Agent: OK. In that case, you''re eligible to return it. Would you prefer to mail it back or bring it to a store?
Customer: There''s a store near my office, so I''ll bring it there. I''d really like the same tent, though. Is it in stock?
Agent: It is. The store can exchange it for a new one directly. Please bring your order confirmation.', 'Part 7 閱讀・退貨政策與顧客聊天記錄（雙篇）', NULL, NULL, 'shopping', 509);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-20', 7, 'reading', 'Part 7 閱讀・社區課程表與報名信（雙篇）', '[Schedule]
Oakdale Community Center — Fall Classes (September 8 – November 14)

Class | Day | Time | Fee
Beginner Watercolor | Monday | 6:00–8:00 p.m. | $90
Introduction to Photography | Tuesday | 7:00–9:00 p.m. | $110
Conversational Spanish | Wednesday | 6:30–8:00 p.m. | $85
Yoga for Beginners | Thursday | 9:00–10:00 a.m. | $70
Home Cooking Basics | Saturday | 10:00 a.m.–1:00 p.m. | $130*

*Includes all ingredients.
Oakdale residents receive a $15 discount on each class. Register at the front desk or online.

[E-mail]
To: classes@oakdalecc.org
From: Gregory Walsh
Date: August 25
Subject: Fall registration

Hello,

I''m a resident of Oakdale, and I''d like to register for two of your fall classes. I''ve always wanted to learn to paint, and I''m also hoping to improve my Spanish before a trip to Mexico in December.

However, I work until 6:00 p.m. on weekdays, and my office is about twenty minutes from the community center. Do you know whether the painting instructor would mind if I arrived a little late for the first few sessions? If that''s a problem, I''m also interested in the photography class instead.

Thank you,
Gregory Walsh', 'Part 7 閱讀・社區課程表與報名信（雙篇）', NULL, NULL, 'community', 510);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-21', 7, 'reading', 'Part 7 閱讀・供應商報價與回覆（雙篇）', '[Quote]
Pinewood Printing Co.
Quote #4471 — Prepared for: Ridgeway Marketing (Attn: Alan Cho)
Date: May 2 | Valid for 30 days

Item | Quantity | Unit Price | Total
Tri-fold brochures (full color) | 2,000 | $0.45 | $900
Business cards (two-sided) | 1,000 | $0.08 | $80
Vinyl banner (2 m × 1 m) | 2 | $65 | $130
Subtotal: $1,110
Rush production (5 business days instead of 10): add 20% to subtotal

Orders over $1,000 qualify for free local delivery.

[E-mail]
To: Sophie Grant, Pinewood Printing
From: Alan Cho, Ridgeway Marketing
Date: May 9
Subject: Quote #4471

Hi Sophie,

Thanks for sending the quote. We''d like to go ahead with the brochures and banners. However, we''ve decided to order the business cards from another supplier that we already use for our stationery, so please remove them from the order.

Also, our client moved their product launch up by a week, so we will need the rush service. Could you send a revised invoice? I''d also like to confirm that the order still qualifies for free delivery.

Best,
Alan', 'Part 7 閱讀・供應商報價與回覆（雙篇）', NULL, NULL, 'business', 511);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-22', 7, 'reading', 'Part 7 閱讀・研討會議程、報名確認與電子郵件（三篇）', '[Conference Program]
Midwest Small Business Forum — Saturday, April 26
Hartley Convention Center, Columbus

9:00 a.m. | Keynote: "Growing Without Borrowing" — Paula Jensen, Founder, Jensen Home Goods | Main Hall
10:30 a.m. | Workshop A: Social Media on a Budget | Room 101
10:30 a.m. | Workshop B: Hiring Your First Employee | Room 102
12:00 p.m. | Networking Lunch | Atrium
1:30 p.m. | Workshop C: Managing Cash Flow | Room 101
1:30 p.m. | Workshop D: Selling to Large Retailers | Room 102
3:00 p.m. | Panel Discussion: Lessons from Local Entrepreneurs | Main Hall

Registration includes lunch and all sessions. Workshop seating is limited to 40 people per room; please select your workshops when registering.

[Registration Confirmation]
Midwest Small Business Forum — Registration Confirmed
Name: Derek Simmons
Business: Simmons Bicycle Repair
Workshops selected: Workshop B (10:30 a.m.), Workshop D (1:30 p.m.)
Payment received: $85 (early registration rate)
Please bring this confirmation and a photo ID to the registration desk.

[E-mail]
To: Derek Simmons
From: Forum Organizing Committee
Date: April 22
Subject: Schedule change

Dear Mr. Simmons,

We regret to inform you that the speaker for Workshop D, Martin Ellis, will be unable to attend because of a family emergency. Workshop D has therefore been canceled. Participants who registered for it may instead attend Workshop C, which has been moved to the Main Hall to accommodate the additional attendees.

In addition, Mr. Ellis''s colleague, Rita Sandoval, has kindly agreed to join the afternoon panel discussion and will share some of the material Mr. Ellis had planned to present.

We apologize for the inconvenience and look forward to seeing you on Saturday.', 'Part 7 閱讀・研討會議程、報名確認與電子郵件（三篇）', NULL, NULL, 'business', 512);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-23', 7, 'reading', 'Part 7 閱讀・飯店方案、訂房確認與客訴信（三篇）', '[Web Page]
Seacliff Resort — Special Packages

Romantic Getaway: Two nights in an ocean-view room, dinner for two at our Bayside Grill, and a bottle of sparkling wine. $640
Family Fun: Three nights in a two-bedroom suite, daily breakfast for up to four people, and passes to the Seacliff Aquarium. $1,150
Wellness Retreat: Two nights in a garden-view room, two 60-minute spa treatments per guest, and daily yoga classes. $720

All packages are subject to availability and must be booked at least seven days in advance. Packages cannot be combined with other discounts.

[Booking Confirmation]
Guest: Hannah and Leo Martins
Package: Family Fun
Check-in: July 18 | Check-out: July 21
Guests: 2 adults, 2 children
Total charged: $1,150

[E-mail]
To: guestservices@seacliffresort.com
From: Hannah Martins
Date: July 23
Subject: Recent stay

Dear Guest Services,

My family and I have just returned from a stay at Seacliff Resort. Overall, we had a wonderful time. The suite was spacious, and the staff were very friendly.

However, I wanted to mention one problem. On our second morning, we were told at the restaurant that breakfast was included for only two guests, and we were charged $38 for our children''s meals. When I showed the server our confirmation, she said she would check with the manager, but no one followed up with us.

I would appreciate it if you could look into this and refund the charge to my credit card.

Sincerely,
Hannah Martins', 'Part 7 閱讀・飯店方案、訂房確認與客訴信（三篇）', NULL, NULL, 'travel', 513);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-24', 7, 'reading', 'Part 7 閱讀・公司出差政策、申請表與主管回信（三篇）', '[Policy Excerpt]
Corvel Technologies — Business Travel Policy (Section 4)

4.1 All business travel must be approved by the employee''s department head at least 14 days before departure.
4.2 Employees traveling for five days or fewer are entitled to a daily meal allowance of $60. For trips longer than five days, the allowance is $50 per day.
4.3 Economy-class airfare must be booked through the company travel portal. Business-class travel is permitted only for international flights longer than eight hours.
4.4 Hotel costs may not exceed $200 per night unless approved in advance by the Finance Department.

[Travel Request Form]
Employee: Nora Lindgren | Department: Product Design
Destination: Singapore
Purpose: Meetings with manufacturing partner
Travel dates: October 6 – October 12
Flight: Business class (San Francisco – Singapore, approx. 16 hours)
Hotel: Marina Park Hotel, $245 per night
Date submitted: September 15

[E-mail]
To: Nora Lindgren
From: Victor Osei, Head of Product Design
Date: September 17
Subject: Re: Singapore travel request

Hi Nora,

I''ve approved your travel request. The flight is fine. As for the hotel, I understand you chose the Marina Park because it''s next to the factory, which will save time and taxi fares. I agree that makes sense, but you''ll still need to get the Finance Department''s approval before you book it. Please send them a short note explaining the reason.

Also, I''d like you to visit our new supplier in Kuala Lumpur while you''re in the region. Could you look into adding a day to your trip?

Victor', 'Part 7 閱讀・公司出差政策、申請表與主管回信（三篇）', NULL, NULL, 'business', 514);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-25', 7, 'reading', 'Part 7 閱讀・產品發表新聞、規格表與顧客評論（三篇）', '[Press Release]
NOVA ELECTRONICS UNVEILS AIRDESK LAPTOP LINE

SAN JOSE, March 4 — Nova Electronics today announced the AirDesk series, a new line of lightweight laptops designed for professionals who travel frequently. "Our customers told us they wanted a laptop that could last a full workday without being plugged in," said product manager Kenji Mori. The AirDesk 13 and AirDesk 15 will be available in stores and online beginning March 20. Customers who preorder before March 20 will receive a free laptop sleeve.

[Specifications]
Model | Screen | Weight | Battery Life | Price
AirDesk 13 | 13.3 inches | 1.1 kg | up to 14 hours | $999
AirDesk 15 | 15.6 inches | 1.6 kg | up to 12 hours | $1,299
Both models include a backlit keyboard, fingerprint reader, and one-year warranty.

[Customer Review]
★★★★★ Perfect travel companion
Reviewed by Iris Navarro, April 2

I travel almost every week for work, so weight is my top priority. I chose the lighter of the two AirDesk models, and I''m glad I did; I barely notice it in my bag. On a recent flight from Boston to Seattle, I worked the whole trip and still had more than half the battery left when I landed. My only wish is that the screen were a little bigger, but that''s the trade-off for portability. Bonus: because I ordered it early, I got a free sleeve to protect it!', 'Part 7 閱讀・產品發表新聞、規格表與顧客評論（三篇）', NULL, NULL, 'technology', 515);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-26', 7, 'reading', 'Part 7 閱讀・志工招募、報名表與感謝信（三篇）', '[Flyer]
Volunteers Needed — Riverside Food Bank Holiday Drive
November 20 – December 20

Help us provide holiday meals to more than 2,000 local families!
Volunteer roles:
• Sorting donations (weekdays, 9 a.m. – noon)
• Packing meal boxes (weekends, 10 a.m. – 2 p.m.)
• Delivery drivers (Saturdays, 8 a.m. – 1 p.m.; valid driver''s license and own vehicle required)
Volunteers must be at least 16 years old. Those under 18 need a signed parental consent form.
Sign up at riversidefoodbank.org/volunteer.

[Online Form]
Name: Owen Bradley
Age: 17
Availability: Saturdays and Sundays only
Preferred role: Delivery driver
Second choice: Packing meal boxes
Comments: I''ll be volunteering with two friends from my school''s community service club.

[E-mail]
To: Owen Bradley
From: Carla Medina, Volunteer Coordinator
Date: November 12
Subject: Your volunteer registration

Dear Owen,

Thank you for signing up for our Holiday Drive! Unfortunately, our delivery drivers must be at least 21 years old for insurance reasons, so we are unable to assign you to that role. I''ve placed you in your second choice instead. Your first shift will be on Saturday, November 22.

Before your first shift, please remember to send us the form mentioned on our flyer. I''ve attached a copy. Your friends are welcome to join the same shift; just ask them to register online and mention your name in the comments.

Warm regards,
Carla Medina', 'Part 7 閱讀・志工招募、報名表與感謝信（三篇）', NULL, NULL, 'community', 516);
INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES ('N7-27', 7, 'reading', 'Part 7 閱讀・公車服務變更公告、時刻表與通勤者訊息（三篇）', '[Notice]
Metro Valley Transit — Service Changes Effective June 2

Route 8 will be extended to serve the new Lakeside Business Park. To keep travel times reasonable, Route 8 buses will no longer stop at Elm Street and 4th Avenue. Riders who used these stops may use the Route 3 bus, which serves both locations. Monthly pass prices will remain unchanged at $65.

[Timetable]
Route 8 — Weekday Morning Departures (from Central Station)
Central Station | Park Road | Hillside Mall | Lakeside Business Park
6:45 | 6:58 | 7:10 | 7:25
7:15 | 7:28 | 7:40 | 7:55
7:45 | 7:58 | 8:10 | 8:25
8:15 | 8:28 | 8:40 | 8:55

[Text Messages]
Priya (May 30, 6:12 p.m.): Did you see that Route 8 is going all the way to Lakeside Business Park starting Monday? I won''t have to change buses anymore!
James (May 30, 6:15 p.m.): Great news for you. Not so great for me. I always get on at Elm Street.
Priya (May 30, 6:16 p.m.): You can take Route 3 instead, right?
James (May 30, 6:18 p.m.): Yes, but it only runs every 30 minutes. I''ll have to leave home earlier.
Priya (May 30, 6:20 p.m.): My office opens at 8:30. If I take the 7:45 from Central Station, I''ll be right on time.', 'Part 7 閱讀・公車服務變更公告、時刻表與通勤者訊息（三篇）', NULL, NULL, 'transport', 517);
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2001', 'N2-001', 'listening', 'Part 2・間接應答', 'When will the new printer be installed?', 0, '問：新印表機什麼時候安裝？答：技術人員今天下午會來。', '沒有直接說安裝時間，但「技術人員下午來」間接回答了時間。其他兩個選項分別回答功能和地點。', '間接回答：用相關事實代替直接答案', 2, 'Part 2 應答', NULL, 4, 'business', 1800);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2001', 0, 'The technician is coming this afternoon.', '技術人員今天下午會來。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2001', 1, 'On the third floor.', '在三樓。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2001', 2, 'It prints in color.', '它可以彩色列印。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2002', 'N2-002', 'listening', 'Part 2・間接應答', 'Who''s going to lead the training session tomorrow?', 0, '問：明天誰帶訓練課？答：延到下週了。', '回答者指出前提已改變（課程延期），是 Part 2 常見的間接回答。', '「延期／取消」類回答常是正解', 2, 'Part 2 應答', NULL, 4, 'business', 1801);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2002', 0, 'It''s been postponed until next week.', '延到下週了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2002', 1, 'Yes, I''m going.', '對，我會去。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2002', 2, 'In the main conference room.', '在大會議室。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2003', 'N2-003', 'listening', 'Part 2・間接應答', 'Where should I put these boxes?', 1, '問：這些箱子要放哪裡？答：問葛蘭特先生，他負責倉儲。', '回答者不知道答案，轉介給負責的人，是典型的間接回答。', '「問某人／我不確定」常是正解', 2, 'Part 2 應答', NULL, 4, 'business', 1802);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2003', 0, 'They were delivered yesterday.', '它們昨天送來的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2003', 1, 'Ask Mr. Grant, he''s in charge of storage.', '問葛蘭特先生，他負責倉儲。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2003', 2, 'About twenty of them.', '大約二十個。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2004', 'N2-004', 'listening', 'Part 2・間接應答', 'How much will the repairs cost?', 2, '問：維修要花多少錢？答：我們還在等估價。', '用「還不知道」回答 How much。About two days 回答的是 How long。', '「還不知道／還在等」是間接正解', 2, 'Part 2 應答', NULL, 4, 'business', 1803);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2004', 0, 'About two days.', '大約兩天。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2004', 1, 'At the auto shop.', '在修車廠。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2004', 2, 'We''re still waiting for an estimate.', '我們還在等估價。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2005', 'N2-005', 'listening', 'Part 2・間接應答', 'Did you send the contract to the client?', 1, '問：你把合約寄給客戶了嗎？答：我在等經理簽名。', '沒有說 yes/no，而是說明還沒寄的原因。另外兩個重複題目中的字（client、contract）是陷阱。', '重複題目字詞的選項常是陷阱', 2, 'Part 2 應答', NULL, 4, 'business', 1804);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2005', 0, 'Yes, he''s a new client.', '是的，他是新客戶。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2005', 1, 'I''m waiting for the manager''s signature.', '我在等經理簽名。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2005', 2, 'It''s a two-year contract.', '是兩年的合約。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2006', 'N2-006', 'listening', 'Part 2・間接應答', 'What time does the shuttle leave for the airport?', 1, '問：機場接駁車幾點出發？答：櫃檯有貼時刻表。', '告訴對方去哪裡查答案。It takes thirty minutes 回答 How long，Yes 不能回答 What time。', '疑問詞問句不能用 Yes/No 回答', 2, 'Part 2 應答', NULL, 4, 'travel', 1805);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2006', 0, 'Yes, I''ll take a taxi.', '對，我會搭計程車。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2006', 1, 'There''s a schedule posted at the front desk.', '櫃檯有貼時刻表。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2006', 2, 'It takes about thirty minutes.', '大約三十分鐘。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2007', 'N2-007', 'listening', 'Part 2・間接應答', 'Shouldn''t we hire more staff for the holiday season?', 0, '問：我們不是應該為假期旺季多聘些人嗎？答：今年預算不允許。', '否定疑問句仍是問「該不該」，用預算限制回答表示不行。', '否定疑問句 = 一般 Yes/No 問句', 2, 'Part 2 應答', NULL, 5, 'business', 1806);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2007', 0, 'The budget won''t allow it this year.', '今年的預算不允許。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2007', 1, 'She was hired last year.', '她去年被錄用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2007', 2, 'The holidays start in December.', '假期從十二月開始。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2008', 'N2-008', 'listening', 'Part 2・間接應答', 'Would you like to see the dessert menu?', 2, '問：您想看甜點菜單嗎？答：我其實很飽了。', '「很飽了」間接表示不要。', '用狀態表達婉拒', 2, 'Part 2 應答', NULL, 4, 'dining', 1807);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2008', 0, 'It was delicious.', '很好吃。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2008', 1, 'The menu changes weekly.', '菜單每週更換。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2008', 2, 'I''m actually quite full.', '我其實很飽了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2009', 'N2-009', 'listening', 'Part 2・間接應答', 'Has the quarterly report been finalized?', 1, '問：季報定稿了嗎？答：陳小姐正在審最後一節。', '表示「還沒，但快了」。Every three months 是 quarterly 的聯想陷阱。', '字義聯想陷阱（quarterly → every three months）', 2, 'Part 2 應答', NULL, 4, 'business', 1808);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2009', 0, 'Every three months.', '每三個月。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2009', 1, 'Ms. Chen is reviewing the last section now.', '陳小姐正在審最後一節。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2009', 2, 'It reported strong sales.', '報告顯示銷售強勁。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2010', 'N2-010', 'listening', 'Part 2・間接應答', 'Which supplier offered the lowest price?', 1, '問：哪家供應商報價最低？答：我還沒比較報價。', '「還沒比較」間接表示還不知道。', '「還沒做」是常見正解', 2, 'Part 2 應答', NULL, 5, 'business', 1809);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2010', 0, 'We need about 500 units.', '我們需要約 500 件。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2010', 1, 'I haven''t compared the quotes yet.', '我還沒比較報價。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2010', 2, 'The price includes shipping.', '價格含運費。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2011', 'N2-011', 'listening', 'Part 2・間接應答', 'Why isn''t the projector working?', 0, '問：投影機為什麼不能用？答：我看看插頭有沒有插好。', '提出處理行動，間接回應原因。I''m working late 重複 working，是陷阱。', '相同字（working）陷阱', 2, 'Part 2 應答', NULL, 4, 'technology', 1810);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2011', 0, 'Let me check if it''s plugged in.', '我看看插頭有沒有插好。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2011', 1, 'I''m working late tonight.', '我今晚加班。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2011', 2, 'It was a great presentation.', '簡報很棒。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2012', 'N2-012', 'listening', 'Part 2・間接應答', 'Are you attending the conference in Chicago?', 1, '問：你會參加芝加哥的研討會嗎？答：我還沒決定。', '「還沒決定」是 Yes/No 問句的常見正解。', '「還沒決定」= 合理回應', 2, 'Part 2 應答', NULL, 4, 'business', 1811);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2012', 0, 'It''s at the convention center.', '在會議中心。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2012', 1, 'I haven''t decided yet.', '我還沒決定。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2012', 2, 'Several hundred people.', '幾百人。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2013', 'N2-013', 'listening', 'Part 2・間接應答', 'How did the client respond to our proposal?', 2, '問：客戶對我們的提案反應如何？答：她想再討論價格。', 'How did... respond 問反應，回答客戶想再談價格。By e-mail 回答的是「用什麼方式」，是 How 的另一種意思陷阱。', 'How 問反應 vs 問方式', 2, 'Part 2 應答', NULL, 5, 'business', 1812);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2013', 0, 'By e-mail, I think.', '我想是用電子郵件。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2013', 1, 'We proposed it last week.', '我們上週提出的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2013', 2, 'She wants to discuss the pricing further.', '她想再討論價格。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2014', 'N2-014', 'listening', 'Part 2・間接應答', 'Do you have this jacket in a larger size?', 2, '問：這件外套有大一號的嗎？答：我去倉庫看看。', '店員用行動回應。Yes, it''s very large 文不對題。', '用行動回應', 2, 'Part 2 應答', NULL, 4, 'shopping', 1813);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2014', 0, 'Yes, it''s very large.', '對，它很大。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2014', 1, 'It''s on sale this week.', '這週特價。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2014', 2, 'Let me check the stockroom.', '我去倉庫看看。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2015', 'N2-015', 'listening', 'Part 2・陳述句回應', 'The elevator on the east side is out of order again.', 2, '說：東側電梯又故障了。回：我馬上打給維修部。', '陳述句說出問題，合理回應是提出解決行動。', '陳述問題 → 回應解決辦法', 2, 'Part 2 應答', NULL, 4, 'business', 1814);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2015', 0, 'It''s on the east side.', '在東側。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2015', 1, 'Yes, it''s in order.', '是的，順序是對的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2015', 2, 'I''ll call maintenance right away.', '我馬上打給維修部。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2016', 'N2-016', 'listening', 'Part 2・陳述句回應', 'I can''t find the file for the Anderson account.', 0, '說：我找不到安德森客戶的檔案。回：可能在共用資料夾。', '回應對方的困難，提供可能的位置。', '陳述困難 → 提供協助', 2, 'Part 2 應答', NULL, 4, 'business', 1815);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2016', 0, 'It might be in the shared folder.', '可能在共用資料夾。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2016', 1, 'I filed it under tax.', '我把它歸在稅務類。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2016', 2, 'The account number is 4032.', '帳號是 4032。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2017', 'N2-017', 'listening', 'Part 2・陳述句回應', 'The client meeting has been moved to Thursday.', 0, '說：客戶會議改到週四了。回：那我得改機票。', '說明這個改變對自己的影響。', '陳述變動 → 回應影響', 2, 'Part 2 應答', NULL, 4, 'business', 1816);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2017', 0, 'Then I''ll need to reschedule my flight.', '那我得改機票。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2017', 1, 'It''s a large meeting room.', '是間大會議室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2017', 2, 'I met the client yesterday.', '我昨天見過客戶。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2018', 'N2-018', 'listening', 'Part 2・陳述句回應', 'We''ve received more applications than we expected.', 0, '說：我們收到的應徵比預期多。回：那篩選過程會更久。', '對這項事實提出推論。Please expect a delay 借用 expect 一字，語意不連貫。', '相同字（expect）陷阱', 2, 'Part 2 應答', NULL, 5, 'business', 1817);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2018', 0, 'That will make the selection process longer.', '那篩選過程會更久。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2018', 1, 'I applied last month.', '我上個月應徵的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2018', 2, 'Please expect a delay.', '請預期會延誤。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2019', 'N2-019', 'listening', 'Part 2・陳述句回應', 'It looks like it''s going to rain this afternoon.', 1, '說：看起來今天下午會下雨。回：那我們該把野餐移到室內。', '針對天氣提出因應。', '陳述 → 提出因應', 2, 'Part 2 應答', NULL, 4, 'weather', 1818);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2019', 0, 'I like the afternoon better.', '我比較喜歡下午。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2019', 1, 'Then we should move the picnic indoors.', '那我們應該把野餐移到室內。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2019', 2, 'It rained a lot last spring.', '去年春天雨很多。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2020', 'N2-020', 'listening', 'Part 2・陳述句回應', 'The new software is much easier to use than the old one.', 0, '說：新軟體比舊的好用多了。回：我同意，它幫我省了很多時間。', '對意見表示同意並補充理由。', '陳述意見 → 同意或反對', 2, 'Part 2 應答', NULL, 4, 'business', 1819);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2020', 0, 'I agree, it''s saved me a lot of time.', '我同意，它幫我省了很多時間。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2020', 1, 'I''ll use it tomorrow.', '我明天會用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2020', 2, 'The old one is in the closet.', '舊的在櫃子裡。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2021', 'N2-021', 'listening', 'Part 2・陳述句回應', 'I heard the company is opening a branch in Toronto.', 2, '說：我聽說公司要在多倫多開分公司。回：對，電子報有公布。', '確認消息並說明來源。', '陳述消息 → 確認或補充', 2, 'Part 2 應答', NULL, 5, 'business', 1820);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2021', 0, 'I opened the window.', '我開了窗戶。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2021', 1, 'Toronto is in Canada.', '多倫多在加拿大。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2021', 2, 'Yes, it was announced in the newsletter.', '對，電子報有公布。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2022', 'N2-022', 'listening', 'Part 2・陳述句回應', 'This soup is a little too salty for me.', 2, '說：這湯對我來說有點太鹹。回：我可以請主廚再做一份。', '服務生回應抱怨並提出補救。', '抱怨 → 補救', 2, 'Part 2 應答', NULL, 4, 'dining', 1821);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2022', 0, 'It comes with bread.', '附麵包。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2022', 1, 'Yes, it''s a large bowl.', '對，是大碗的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2022', 2, 'I can ask the chef to make another one.', '我可以請主廚再做一份。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2023', 'N2-023', 'listening', 'Part 2・否定疑問句', 'Didn''t you order more paper for the copier?', 1, '問：你不是訂了影印紙嗎？答：應該明天會到。', '表示已經訂了，明天會到。', '否定疑問句 = 確認事實', 2, 'Part 2 應答', NULL, 4, 'business', 1822);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2023', 0, 'Two hundred pages.', '兩百頁。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2023', 1, 'It should arrive tomorrow.', '應該明天會到。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2023', 2, 'Yes, it copies quickly.', '對，影印很快。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2024', 'N2-024', 'listening', 'Part 2・否定疑問句', 'Isn''t the deadline for the report this Friday?', 0, '問：報告截止日不是這週五嗎？答：不是，延到下週一了。', '否定疑問句回答時，No 表示「不是週五」，再說明正確日期。', '否定疑問句的 Yes/No 看事實', 2, 'Part 2 應答', NULL, 4, 'business', 1823);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2024', 0, 'No, it was extended to next Monday.', '不是，延到下週一了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2024', 1, 'I''ll report to the manager.', '我會向經理報告。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2024', 2, 'Yes, it''s a long report.', '對，報告很長。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2025', 'N2-025', 'listening', 'Part 2・否定疑問句', 'Hasn''t Ms. Lopez worked here longer than anyone else?', 1, '問：羅培茲小姐不是在這裡待最久的嗎？答：其實金先生更久。', '糾正對方的認知。', 'Actually 常引導更正', 2, 'Part 2 應答', NULL, 5, 'business', 1824);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2025', 0, 'She works in accounting.', '她在會計部。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2025', 1, 'Actually, Mr. Kim has been here even longer.', '其實金先生待得更久。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2025', 2, 'For eight hours a day.', '一天八小時。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2026', 'N2-026', 'listening', 'Part 2・否定疑問句', 'Wasn''t your flight supposed to land at noon?', 0, '問：你的班機不是應該中午降落嗎？答：因為起霧延誤了。', '解釋為何沒照原定時間。', '解釋原因的回答', 2, 'Part 2 應答', NULL, 4, 'travel', 1825);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2026', 0, 'It was delayed because of the fog.', '因為起霧延誤了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2026', 1, 'I''ll have lunch at noon.', '我中午吃午餐。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2026', 2, 'The flight attendant was helpful.', '空服員很幫忙。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2027', 'N2-027', 'listening', 'Part 2・附加問句', 'You''ve met our new marketing director, haven''t you?', 2, '問：你見過我們新的行銷總監，對吧？答：有，在上週員工會議上。', '附加問句是確認，回答 Yes 並補充地點。', '附加問句 = 確認', 2, 'Part 2 應答', NULL, 4, 'business', 1826);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2027', 0, 'The market is growing.', '市場正在成長。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2027', 1, 'She directs the sales team.', '她領導業務團隊。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2027', 2, 'Yes, at last week''s staff meeting.', '有，在上週員工會議上。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2028', 'N2-028', 'listening', 'Part 2・附加問句', 'The workshop starts at nine, doesn''t it?', 0, '問：研習九點開始，對吧？答：沒錯，在 B 室。', 'That''s right 確認時間並補充地點。', 'That''s right = 確認', 2, 'Part 2 應答', NULL, 4, 'business', 1827);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2028', 0, 'That''s right, in Room B.', '沒錯，在 B 室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2028', 1, 'It''s a two-day workshop.', '是兩天的研習。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2028', 2, 'I''ll start working soon.', '我很快會開始工作。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2029', 'N2-029', 'listening', 'Part 2・附加問句', 'This store accepts credit cards, doesn''t it?', 0, '問：這家店收信用卡，對吧？答：只限二十美元以上的消費。', '有條件的肯定回答。', '有條件的回答', 2, 'Part 2 應答', NULL, 5, 'shopping', 1828);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2029', 0, 'Only for purchases over twenty dollars.', '只限二十美元以上的消費。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2029', 1, 'I need a new card.', '我需要一張新卡。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2029', 2, 'It closes at nine.', '九點打烊。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2030', 'N2-030', 'listening', 'Part 2・二選一問句', 'Should we meet in your office or in the conference room?', 1, '問：我們在你辦公室還是會議室見？答：會議室有投影機。', '選擇疑問句不能用 Yes 回答；用理由間接選了會議室。', '二選一 → 不能答 Yes/No', 2, 'Part 2 應答', NULL, 4, 'business', 1829);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2030', 0, 'I''m in the office most days.', '我大部分日子在辦公室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2030', 1, 'The conference room has a projector.', '會議室有投影機。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2030', 2, 'Yes, let''s meet.', '好，見面吧。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2031', 'N2-031', 'listening', 'Part 2・二選一問句', 'Would you prefer to sit inside or on the patio?', 2, '問：您想坐室內還是露台？答：坐外面有點冷。', '間接選擇室內。', '二選一的間接回答', 2, 'Part 2 應答', NULL, 4, 'dining', 1830);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2031', 0, 'Yes, a table for two.', '是的，兩人桌。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2031', 1, 'I''ll have the salad.', '我要沙拉。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2031', 2, 'It''s a bit cold to sit outside.', '坐外面有點冷。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2032', 'N2-032', 'listening', 'Part 2・二選一問句', 'Do you want me to print the handouts or send them by e-mail?', 1, '問：講義要我印出來還是用電子郵件寄？答：兩種都可以。', 'Either is fine 表示都可以，是二選一的常見答法。', 'Either / Neither / Whichever 常是正解', 2, 'Part 2 應答', NULL, 5, 'business', 1831);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2032', 0, 'I''ll hand them out.', '我會發下去。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2032', 1, 'Either is fine with me.', '兩種都可以。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2032', 2, 'Yes, please send it.', '好，請寄出。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2033', 'N2-033', 'listening', 'Part 2・二選一問句', 'Are you taking the train or driving to the conference?', 2, '問：你搭火車還是開車去研討會？答：同事會載我。', '給了第三個選項，也是合理答案。', '第三種選項也可以是正解', 2, 'Part 2 應答', NULL, 4, 'travel', 1832);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2033', 0, 'Yes, the train is faster.', '對，火車比較快。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2033', 1, 'The conference is in May.', '研討會在五月。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2033', 2, 'My colleague is giving me a ride.', '同事會載我。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2034', 'N2-034', 'listening', 'Part 2・提議', 'Why don''t we order lunch for the team today?', 2, '問：今天幫團隊訂午餐如何？答：好主意，大家都很辛苦。', 'Why don''t we 是提議，不是問原因，用 Because 回答是陷阱。', 'Why don''t we = 提議，不是問原因', 2, 'Part 2 應答', NULL, 4, 'business', 1833);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2034', 0, 'Because I already ate.', '因為我已經吃了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2034', 1, 'At twelve thirty.', '十二點半。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2034', 2, 'Good idea, everyone''s been working hard.', '好主意，大家都很辛苦。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2035', 'N2-035', 'listening', 'Part 2・提議', 'How about postponing the meeting until Ms. Ross returns?', 0, '問：等羅斯小姐回來再開會如何？答：有道理，數據在她那裡。', 'How about + V-ing 是提議，同意並說明理由。', 'How about = 提議', 2, 'Part 2 應答', NULL, 4, 'business', 1834);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2035', 0, 'That makes sense, she has the figures.', '有道理，數據在她那裡。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2035', 1, 'She returned the documents.', '她歸還了文件。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2035', 2, 'About an hour.', '大約一小時。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2036', 'N2-036', 'listening', 'Part 2・提議', 'Would you mind reviewing my presentation before Friday?', 1, '問：可以請你週五前幫我看簡報嗎？答：很樂意，寄給我吧。', 'Would you mind 是請求，接受時回答 I''d be happy to 或 Not at all。', 'Would you mind...? → Not at all / Sure', 2, 'Part 2 應答', NULL, 5, 'business', 1835);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2036', 0, 'Yes, it''s a good presentation.', '對，是很好的簡報。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2036', 1, 'I''d be happy to, just send it over.', '很樂意，寄給我吧。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2036', 2, 'I reviewed it last year.', '我去年看過了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2037', 'N2-037', 'listening', 'Part 2・請求', 'Could you help me set up the chairs for the seminar?', 0, '問：你能幫我擺研討會的椅子嗎？答：好啊，需要幾張？', '接受請求並追問細節。', '請求 → 接受或婉拒', 2, 'Part 2 應答', NULL, 4, 'business', 1836);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2037', 0, 'Sure, how many do we need?', '好啊，需要幾張？');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2037', 1, 'The seminar was informative.', '研討會很有收穫。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2037', 2, 'They''re comfortable chairs.', '椅子很舒服。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2038', 'N2-038', 'listening', 'Part 2・請求', 'Can you send me the updated price list?', 2, '問：你能把更新的價目表寄給我嗎？答：我下午寄給你。', '接受請求並說明時間。', '請求 → 說明何時處理', 2, 'Part 2 應答', NULL, 4, 'business', 1837);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2038', 0, 'It''s a long list.', '這份清單很長。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2038', 1, 'The prices went up.', '價格上漲了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2038', 2, 'I''ll e-mail it to you this afternoon.', '我今天下午寄給你。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2039', 'N2-039', 'listening', 'Part 2・請求', 'Would it be possible to get an extension on the deadline?', 2, '問：截止日可以延期嗎？答：你需要問專案經理。', '轉介給有權決定的人。extension cord 是 extension 的另一個意思，陷阱。', '一字多義陷阱（extension）', 2, 'Part 2 應答', NULL, 5, 'business', 1838);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2039', 0, 'It''s a very long extension cord.', '延長線很長。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2039', 1, 'The deadline was yesterday.', '截止日是昨天。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2039', 2, 'You''ll need to ask the project manager.', '你需要問專案經理。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2040', 'N2-040', 'listening', 'Part 2・Where 地點', 'Where''s the nearest office supply store?', 0, '問：最近的文具店在哪？答：銀行對面有一間。', 'Where 問地點，回答位置。', 'Where → 地點', 2, 'Part 2 應答', NULL, 3, 'business', 1839);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2040', 0, 'There''s one across from the bank.', '銀行對面有一間。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2040', 1, 'It closes at six.', '六點關門。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2040', 2, 'I need some pens.', '我需要一些筆。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2041', 'N2-041', 'listening', 'Part 2・Who 人物', 'Who''s responsible for ordering supplies?', 2, '問：誰負責訂購用品？答：採購部的譚先生。', 'Who 問人，回答人名或部門。', 'Who → 人／部門', 2, 'Part 2 應答', NULL, 3, 'business', 1840);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2041', 0, 'Pens and paper, mostly.', '主要是筆和紙。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2041', 1, 'By next Tuesday.', '下週二前。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2041', 2, 'Mr. Tan in the purchasing department.', '採購部的譚先生。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2042', 'N2-042', 'listening', 'Part 2・When 時間', 'When does the new manager start?', 2, '問：新經理什麼時候上任？答：下個月初。', 'When 問時間。', 'When → 時間', 2, 'Part 2 應答', NULL, 3, 'business', 1841);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2042', 0, 'She''s from the Boston office.', '她來自波士頓辦公室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2042', 1, 'In the main building.', '在主大樓。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2042', 2, 'At the beginning of next month.', '下個月初。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2043', 'N2-043', 'listening', 'Part 2・Why 原因', 'Why was the staff meeting canceled?', 2, '問：員工會議為什麼取消？答：主任今天生病請假。', 'Why 問原因，回答原因可以不用 because。Yes 不能回答疑問詞問句。', 'Why → 原因（不一定有 because）', 2, 'Part 2 應答', NULL, 4, 'business', 1842);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2043', 0, 'In conference room A.', '在 A 會議室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2043', 1, 'Yes, it was canceled.', '對，取消了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2043', 2, 'The director is out sick today.', '主任今天生病請假。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2044', 'N2-044', 'listening', 'Part 2・How long 期間', 'How long does it take to get to the convention center?', 0, '問：到會議中心要多久？答：搭計程車約十五分鐘。', 'How long 問所需時間。', 'How long → 時間長度', 2, 'Part 2 應答', NULL, 3, 'travel', 1843);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2044', 0, 'About fifteen minutes by taxi.', '搭計程車約十五分鐘。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2044', 1, 'Since last year.', '從去年開始。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2044', 2, 'It''s very long.', '很長。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2045', 'N2-045', 'listening', 'Part 2・How often 頻率', 'How often do you visit the factory?', 1, '問：你多久去一次工廠？答：通常一個月兩次。', 'How often 問頻率。For three years 回答的是 How long。', 'How often → 頻率', 2, 'Part 2 應答', NULL, 3, 'business', 1844);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2045', 0, 'It''s a large factory.', '是間大工廠。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2045', 1, 'Twice a month, usually.', '通常一個月兩次。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2045', 2, 'For three years.', '三年了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2046', 'N2-046', 'listening', 'Part 2・What 資訊', 'What''s the topic of tomorrow''s lecture?', 1, '問：明天演講的主題是什麼？答：數位行銷策略。', 'What''s the topic 問主題。', 'What → 內容', 2, 'Part 2 應答', NULL, 3, 'business', 1845);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2046', 0, 'Professor Allen is giving it.', '艾倫教授主講。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2046', 1, 'Digital marketing strategies.', '數位行銷策略。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2046', 2, 'It''s at ten o''clock.', '十點。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2047', 'N2-047', 'listening', 'Part 2・Which 選擇', 'Which of these laptops would you recommend?', 1, '問：這些筆電你推薦哪一台？答：銀色那台電池較耐用。', 'Which 要選出一個，用 the silver one 指出。', 'Which → the + 形容詞 + one', 2, 'Part 2 應答', NULL, 4, 'shopping', 1846);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2047', 0, 'Yes, I''d recommend it.', '對，我推薦。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2047', 1, 'The silver one has a longer battery life.', '銀色那台電池續航力比較長。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2047', 2, 'I bought it last week.', '我上週買的。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2048', 'N2-048', 'listening', 'Part 2・How many 數量', 'How many people signed up for the workshop?', 2, '問：多少人報名研習？答：目前約三十人。', 'How many 問數量。Sign here 用 sign 重複題目字，是陷阱。', 'How many → 數量', 2, 'Part 2 應答', NULL, 3, 'business', 1847);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2048', 0, 'It''s a one-day workshop.', '是一天的研習。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2048', 1, 'Sign here, please.', '請在這裡簽名。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2048', 2, 'Around thirty so far.', '目前約三十人。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2049', 'N2-049', 'listening', 'Part 2・Whose 所屬', 'Whose turn is it to clean the break room?', 1, '問：這次輪到誰打掃休息室？答：我想這週輪到保羅。', 'Whose 問「誰的」，回答人名所有格。', 'Whose → 某人的', 2, 'Part 2 應答', NULL, 4, 'business', 1848);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2049', 0, 'It''s a large room.', '是間大房間。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2049', 1, 'I think it''s Paul''s this week.', '我想這週輪到保羅。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2049', 2, 'The break is at three.', '休息是三點。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2050', 'N2-050', 'listening', 'Part 2・How 方法', 'How do I get to the hotel from the train station?', 2, '問：從火車站怎麼到飯店？答：可以搭 5 號公車。', 'How 問方法，回答交通方式。', 'How → 方法', 2, 'Part 2 應答', NULL, 4, 'travel', 1849);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2050', 0, 'It''s a four-star hotel.', '是四星級飯店。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2050', 1, 'About ten minutes ago.', '大約十分鐘前。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2050', 2, 'You can take the number 5 bus.', '你可以搭 5 號公車。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2051', 'N2-051', 'listening', 'Part 2・間接應答', 'When are we supposed to hear back about the grant?', 1, '問：我們應該什麼時候會收到補助的消息？答：他們說本季結束前。', '回答一個大約的時間。I heard 重複 hear，是陷阱。', '相同字（hear）陷阱', 2, 'Part 2 應答', NULL, 5, 'business', 1850);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2051', 0, 'The grant is for research.', '補助是給研究用的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2051', 1, 'They said sometime before the end of the quarter.', '他們說本季結束前。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2051', 2, 'I heard it on the radio.', '我在廣播聽到的。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2052', 'N2-052', 'listening', 'Part 2・間接應答', 'Is the new hire starting on Monday or Tuesday?', 1, '問：新人週一還是週二到職？答：到職日還沒確定。', '二選一，回答「還沒確定」也合理。', '二選一也可答「還不確定」', 2, 'Part 2 應答', NULL, 5, 'business', 1851);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2052', 0, 'She''s very qualified.', '她很有資格。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2052', 1, 'Her start date hasn''t been confirmed.', '她的到職日還沒確定。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2052', 2, 'Yes, she started.', '對，她開始了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2053', 'N2-053', 'listening', 'Part 2・間接應答', 'Do you know who''s catering the company picnic?', 1, '問：你知道公司野餐是誰負責餐點嗎？答：霍爾小姐在負責安排。', 'Do you know who 是間接問句，重點在 who，回答負責人。', '間接問句重點在後面的疑問詞', 2, 'Part 2 應答', NULL, 5, 'business', 1852);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2053', 0, 'The picnic area is near the lake.', '野餐區在湖邊。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2053', 1, 'Ms. Hall is handling the arrangements.', '霍爾小姐在負責安排。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2053', 2, 'Yes, it''s on Saturday.', '對，在週六。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2054', 'N2-054', 'listening', 'Part 2・間接應答', 'Where can I get my parking ticket validated?', 1, '問：我在哪裡可以讓停車券蓋章？答：拿給櫃檯人員就可以。', '回答處理的地方（接待處）。', 'validate a parking ticket = 停車券蓋章／折抵', 2, 'Part 2 應答', NULL, 5, 'business', 1853);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2054', 0, 'I parked on the second level.', '我停在二樓。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2054', 1, 'Just show it to the receptionist.', '拿給櫃檯人員就可以。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2054', 2, 'The ticket was ten dollars.', '停車費十美元。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2055', 'N2-055', 'listening', 'Part 2・陳述句回應', 'I don''t think we have enough chairs for everyone.', 1, '說：我想椅子不夠大家坐。回：可以向訓練室借一些。', '提出解決辦法。', '陳述問題 → 解決辦法', 2, 'Part 2 應答', NULL, 5, 'business', 1854);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2055', 0, 'The chairs are new.', '椅子是新的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2055', 1, 'We could borrow some from the training room.', '我們可以向訓練室借一些。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2055', 2, 'Everyone is coming.', '大家都會來。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2056', 'N2-056', 'listening', 'Part 2・陳述句回應', 'Our sales numbers dropped slightly last month.', 2, '說：上個月銷售數字稍微下降。回：每年這時候都正常。', '對消息給出解讀。另外兩個選項重複 dropped 和 number，是陷阱。', '相同字陷阱（dropped、number）', 2, 'Part 2 應答', NULL, 5, 'business', 1855);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2056', 0, 'The number is 555-0142.', '號碼是 555-0142。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2056', 1, 'I dropped my phone.', '我手機掉了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2056', 2, 'That''s normal for this time of year.', '每年這時候都這樣。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2057', 'N2-057', 'listening', 'Part 2・附加問句', 'You''ll be able to attend the board meeting, won''t you?', 2, '問：你能參加董事會，對吧？答：我剛好會從東京趕回來。', '沒有說 yes，但「剛好趕回來」表示能參加。', '間接的肯定回答', 2, 'Part 2 應答', NULL, 5, 'business', 1856);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2057', 0, 'The board approved it.', '董事會核准了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2057', 1, 'It''s in the boardroom.', '在董事會議室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2057', 2, 'I''ll be back from Tokyo just in time.', '我剛好會從東京趕回來。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2058', 'N2-058', 'listening', 'Part 2・提議', 'Let''s take a short break before we continue.', 0, '說：我們休息一下再繼續吧。回：好啊，我正想喝咖啡。', '同意提議。broke 是 break 的發音聯想陷阱。', '發音相似陷阱（break / broke）', 2, 'Part 2 應答', NULL, 4, 'daily', 1857);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2058', 0, 'Sure, I could use some coffee.', '好啊，我正想喝咖啡。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2058', 1, 'It broke last week.', '上週壞了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2058', 2, 'We''ll continue tomorrow.', '我們明天繼續。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2059', 'N2-059', 'listening', 'Part 2・請求', 'Please remember to lock the door when you leave.', 1, '說：離開時記得鎖門。回：反正我今晚是最後一個走的。', '間接表示會負責鎖門。', '間接接受請求', 2, 'Part 2 應答', NULL, 4, 'business', 1858);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2059', 0, 'The lock is new.', '鎖是新的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2059', 1, 'I''ll be the last one here tonight anyway.', '反正我今晚是最後一個走的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2059', 2, 'I left at six.', '我六點離開的。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2060', 'N2-060', 'listening', 'Part 2・間接應答', 'Has anyone figured out why the website is so slow?', 2, '問：有人知道網站為什麼這麼慢嗎？答：資訊部正在查。', '說明正在處理。最後一項重複 figure out，而且說法和問題不連貫。', '「正在處理」是常見正解', 2, 'Part 2 應答', NULL, 5, 'technology', 1859);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2060', 0, 'It''s a new website.', '是新網站。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2060', 1, 'I''ll figure it out by tomorrow.', '我明天前會想出來。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2060', 2, 'The IT team is looking into it now.', '資訊部正在查。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2061', 'N2-061', 'listening', 'Part 2・間接應答', 'Aren''t you supposed to be on vacation this week?', 0, '問：你這週不是應該在休假嗎？答：我的旅行延到下個月了。', '解釋為何還在公司。', '否定疑問句 → 解釋', 2, 'Part 2 應答', NULL, 5, 'business', 1860);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2061', 0, 'My trip got pushed back to next month.', '我的旅行延到下個月了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2061', 1, 'I like vacations.', '我喜歡度假。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2061', 2, 'Yes, it''s a busy week.', '對，這週很忙。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2062', 'N2-062', 'listening', 'Part 2・陳述句回應', 'The library will be closed for renovations next week.', 0, '說：圖書館下週將因整修關閉。回：那我最好今天還書。', '回應此消息對自己的影響。', '陳述 → 回應影響', 2, 'Part 2 應答', NULL, 4, 'community', 1861);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2062', 0, 'I''d better return these books today, then.', '那我最好今天就還書。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2062', 1, 'It''s a large library.', '是間大圖書館。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2062', 2, 'I renovated my kitchen.', '我整修了廚房。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N2063', 'N2-063', 'listening', 'Part 2・How 意見', 'How was the concert last night?', 2, '問：昨晚音樂會怎麼樣？答：下半場特別好。', 'How was... 問感想。By subway 是把 How 誤解為「方法」。', 'How was...? = 問感想', 2, 'Part 2 應答', NULL, 4, 'entertainment', 1862);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2063', 0, 'By subway.', '搭地鐵。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2063', 1, 'At eight o''clock.', '八點。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N2063', 2, 'The second half was especially good.', '下半場特別好。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3001', 'N3-01', 'listening', 'Part 3・細節', 'Why is the woman calling?', 1, '問：女士為什麼打電話？答：詢問延遲的訂單。', '女士一開頭說訂的手冊早上應該送到但沒到，是在追問延遲的訂單。', '打電話目的聽開頭', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'business', 1863);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3001', 0, 'To change a delivery address', '更改送貨地址');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3001', 1, 'To ask about a delayed order', '詢問延遲的訂單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3001', 2, 'To request a price estimate', '要求報價');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3001', 3, 'To register for a trade show', '報名貿易展');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3002', 'N3-01', 'listening', 'Part 3・細節', 'What caused the problem?', 1, '問：問題的原因是什麼？答：一台機器故障了。', '男士說 one of our printing machines broke down，broke down 換說成 stopped working。', 'broke down = stopped working（換句話說）', 3, 'Part 3 對話・第 2/3 題', NULL, 4, 'business', 1864);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3002', 0, 'An order form was incomplete.', '訂單填寫不完整。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3002', 1, 'A machine stopped working.', '一台機器故障。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3002', 2, 'A staff member was absent.', '一名員工缺席。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3002', 3, 'A shipment was lost.', '一批貨遺失了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3003', 'N3-01', 'listening', 'Part 3・細節', 'What does the man offer to do?', 3, '問：男士提議做什麼？答：讓另一間分店處理訂單。', '男士說 I can have our other location print your order today，other location 換說成 another branch。不會額外收費不等於打折。', 'other location = another branch', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'business', 1865);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3003', 0, 'Print fewer copies', '少印一些');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3003', 1, 'Deliver the brochures in person', '親自送手冊');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3003', 2, 'Give the woman a discount', '給女士折扣');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3003', 3, 'Have another branch handle the order', '讓另一間分店處理訂單');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3004', 'N3-02', 'listening', 'Part 3・主旨', 'What are the speakers mainly discussing?', 2, '問：兩人主要在討論什麼？答：新員工的訓練。', '男士請女士帶兩位新業務員的訓練，整段都在安排訓練內容與時間。', '主旨題聽第一段', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'business', 1866);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3004', 0, 'A product launch event', '產品上市活動');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3004', 1, 'A customer complaint', '顧客投訴');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3004', 2, 'Training for new employees', '新員工的訓練');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3004', 3, 'Renovating a training room', '整修訓練室');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3005', 'N3-02', 'listening', 'Part 3・細節', 'What does the man ask the woman to change?', 3, '問：男士請女士修改什麼？答：關於新產品的章節。', '男士說要更新 the section on our new kitchen appliances，即新產品的部分。', 'update the section on = 修改……的部分', 3, 'Part 3 對話・第 2/3 題', NULL, 4, 'business', 1867);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3005', 0, 'A list of trainers', '講師名單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3005', 1, 'The location of the training', '訓練地點');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3005', 2, 'The length of the program', '課程長度');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3005', 3, 'A section about new products', '關於新產品的章節');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3006', 'N3-02', 'listening', 'Part 3・下一步', 'What will the woman send by Friday?', 3, '問：女士週五前會寄什麼？答：時間表草稿。', '女士最後說 I''ll send you a draft of the schedule by Friday。', '下一步題聽結尾 I''ll...', 3, 'Part 3 對話・第 3/3 題', NULL, 3, 'business', 1868);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3006', 0, 'An employee evaluation', '員工考核');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3006', 1, 'A product catalog', '產品型錄');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3006', 2, 'A room reservation', '會議室預約');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3006', 3, 'A draft schedule', '時間表草稿');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3007', 'N3-03', 'listening', 'Part 3・細節', 'What problem does the woman have?', 0, '問：女士遇到什麼問題？答：訂房的房型錯了。', '預訂紀錄是一張床，但她要的是兩張床，所以是房型錯誤。', '問題題聽對話前半', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'travel', 1869);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3007', 0, 'Her reservation has the wrong room type.', '訂房的房型錯了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3007', 1, 'Her credit card was declined.', '她的信用卡被拒。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3007', 2, 'Her luggage was lost.', '她的行李遺失了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3007', 3, 'She arrived on the wrong date.', '她日期弄錯了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3008', 'N3-03', 'listening', 'Part 3・言外之意', 'Why does the woman say, "I have a meeting until four tomorrow"?', 1, '問：女士為什麼說「我明天開會到四點」？答：說明她不能早點換房。', '前一句飯店說隔天下午換房，她接著說開會到四點，所以四點前沒辦法搬行李。', '言外之意題要看前後句', 3, 'Part 3 對話・第 2/3 題', NULL, 5, 'travel', 1870);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3008', 0, 'To request a wake-up call', '要求晨喚服務');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3008', 1, 'To explain why she cannot change rooms earlier', '說明為何不能早點換房');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3008', 2, 'To ask for a late checkout', '要求延遲退房');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3008', 3, 'To book a meeting room', '預訂會議室');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3009', 'N3-03', 'listening', 'Part 3・下一步', 'What does the man say the staff will do?', 1, '問：男士說員工會做什麼？答：幫女士搬行李。', 'Our staff can move your luggage for you，luggage 換說成 bags。', 'luggage = bags', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'travel', 1871);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3009', 0, 'Upgrade her colleague''s room', '幫同事升等房間');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3009', 1, 'Move the woman''s bags', '幫女士搬行李');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3009', 2, 'Call a taxi', '叫計程車');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3009', 3, 'Refund one night', '退還一晚房費');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3010', 'N3-04', 'listening', 'Part 3・細節', 'What is the problem?', 3, '問：問題是什麼？答：投影機不能用。', '第一句就說 the projector in Room 3 isn''t turning on。', 'isn''t turning on = does not work', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'business', 1872);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3010', 0, 'A presentation file is missing.', '簡報檔不見了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3010', 1, 'A client is late.', '客戶遲到。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3010', 2, 'A room is double-booked.', '會議室重複預訂。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3010', 3, 'A projector does not work.', '投影機不能用。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3011', 'N3-04', 'listening', 'Part 3・言外之意', 'What does Ms. Shah imply when she says, "Room 5 is smaller, though"?', 0, '問：Shah 小姐說「不過 5 號室比較小」暗示什麼？答：她擔心空間不夠。', '她接著說客戶有八人要來，表示擔心坐不下。', 'though 表示保留、擔憂', 3, 'Part 3 對話・第 2/3 題', NULL, 5, 'business', 1873);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3011', 0, 'She is worried there may not be enough space.', '她擔心空間不夠。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3011', 1, 'She has already booked Room 5.', '她已經訂了 5 號室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3011', 2, 'She wants to cancel the presentation.', '她想取消簡報。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3011', 3, 'She prefers to stay in Room 3.', '她比較想留在 3 號室。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3012', 'N3-04', 'listening', 'Part 3・下一步', 'What will Mr. Novak do next?', 3, '問：Novak 先生接下來會做什麼？答：張貼告示。', '他最後說 I''ll put a sign on the door of Room 3。', 'put a sign = post a sign', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'business', 1874);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3012', 0, 'Fix a cable', '修電線');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3012', 1, 'Call the client', '打給客戶');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3012', 2, 'Order new equipment', '訂購新設備');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3012', 3, 'Post a sign', '張貼告示');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3013', 'N3-05', 'listening', 'Part 3・細節', 'Why does the man want to return the coffee maker?', 3, '問：男士為什麼要退咖啡機？答：太大了。', '他說 it''s too big for my kitchen counter。', 'too big = too large', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'shopping', 1875);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3013', 0, 'It is the wrong color.', '顏色不對。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3013', 1, 'It does not work.', '不能用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3013', 2, 'It was a gift.', '是別人送的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3013', 3, 'It is too large.', '太大了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3014', 'N3-05', 'listening', 'Part 3・圖表整合', 'Look at the graphic. What option does the man have?', 2, '問：看圖表，男士有什麼選擇？答：換貨。', '購買已 22 天，超過退款的 14 天，但在換貨的 30 天內，店員也說可以換別的型號。', '圖表題：算天數再對照表格', 3, 'Part 3 對話・第 2/3 題', NULL, 5, 'shopping', 1876);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3014', 0, 'Free repair', '免費維修');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3014', 1, 'Store credit without receipt', '無收據換購物金');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3014', 2, 'Exchange', '換貨');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3014', 3, 'Refund with receipt', '憑收據退款');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3015', 'N3-05', 'listening', 'Part 3・細節', 'What does the woman say about the CafePro Mini?', 0, '問：女士說 CafePro Mini 怎樣？答：是熱門商品。', '她說 the CafePro Mini is very popular。', 'very popular = a popular item', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'shopping', 1877);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3015', 0, 'It is a popular item.', '是熱門商品。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3015', 1, 'It is out of stock.', '缺貨。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3015', 2, 'It comes in several colors.', '有多種顏色。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3015', 3, 'It is on sale.', '正在特價。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3016', 'N3-06', 'listening', 'Part 3・主旨', 'What are the speakers discussing?', 2, '問：兩人在討論什麼？答：購買辦公家具。', '對話一開始就談新辦公椅的報價。', 'chairs → office furniture（上位詞換說法）', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'business', 1878);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3016', 0, 'Hiring new employees', '招募新員工');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3016', 1, 'Repairing laptops', '修理筆電');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3016', 2, 'Purchasing office furniture', '購買辦公家具');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3016', 3, 'Preparing a budget report', '準備預算報告');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3017', 'N3-06', 'listening', 'Part 3・言外之意', 'What does the man mean when he says, "The new employees start in less than a month"?', 1, '問：男士說「新員工不到一個月就到職」是什麼意思？答：交貨時間太長了。', '前一句女士說要六週才能送到，男士指出新人不到一個月就來，表示來不及。', '言外之意：連結前一句的 six weeks', 3, 'Part 3 對話・第 2/3 題', NULL, 5, 'business', 1879);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3017', 0, 'The employees will bring their own chairs.', '員工會自備椅子。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3017', 1, 'The delivery time is too long.', '交貨時間太長了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3017', 2, 'The hiring was delayed.', '招募延後了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3017', 3, 'More chairs are needed.', '需要更多椅子。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3018', 'N3-06', 'listening', 'Part 3・下一步', 'What will the man do this afternoon?', 2, '問：男士今天下午會做什麼？答：和財務長談。', '他說下午會和財務長開會並提出這件事。', 'bring it up = 提出（話題）', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'business', 1880);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3018', 0, 'Set up laptops', '設定筆電');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3018', 1, 'Visit a supplier', '拜訪供應商');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3018', 2, 'Talk to a finance director', '和財務長談');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3018', 3, 'Place an order', '下訂單');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3019', 'N3-07', 'listening', 'Part 3・細節', 'What change is announced?', 2, '問：公告了什麼變動？答：一個公車站將被取消。', 'Route 12 won''t stop at Oak Avenue anymore，即取消 Oak Avenue 站。', 'won''t stop at = 不再停靠', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'transport', 1881);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3019', 0, 'A new bus route will open.', '將開新路線。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3019', 1, 'A bus fare will increase.', '公車票價將上漲。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3019', 2, 'A bus stop will be removed.', '一個公車站將取消。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3019', 3, 'The office will move.', '辦公室將搬遷。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3020', 'N3-07', 'listening', 'Part 3・圖表整合', 'Look at the graphic. How often does the bus run on the day the woman usually works?', 0, '問：看圖表，女士通常上班的那天公車多久一班？答：每 30 分鐘。', '她說 I usually work Saturdays，表格中週六是每 30 分鐘。', '圖表題：先找關鍵資訊（Saturday）再查表', 3, 'Part 3 對話・第 2/3 題', NULL, 5, 'transport', 1882);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3020', 0, 'Every 30 minutes', '每 30 分鐘');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3020', 1, 'It does not run.', '不行駛');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3020', 2, 'Every 10 minutes', '每 10 分鐘');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3020', 3, 'Every 20 minutes', '每 20 分鐘');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3021', 'N3-07', 'listening', 'Part 3・下一步', 'What will the woman do tonight?', 0, '問：女士今晚會做什麼？答：報名共享單車。', '她說 I''ll sign up online tonight，指男士建議的 bike-sharing program。', 'sign up = register', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'transport', 1883);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3021', 0, 'Register for a bike-sharing program', '報名共享單車');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3021', 1, 'Buy a monthly bus pass', '買公車月票');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3021', 2, 'Ask to work from home', '申請在家工作');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3021', 3, 'Change her work schedule', '換班');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3022', 'N3-08', 'listening', 'Part 3・細節', 'Why is the man calling?', 2, '問：男士為什麼打電話？答：預約。', '他說 I''d like to schedule a cleaning。', 'schedule = make an appointment', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'health', 1884);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3022', 0, 'To cancel a visit', '取消看診');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3022', 1, 'To ask about a bill', '詢問帳單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3022', 2, 'To make an appointment', '預約');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3022', 3, 'To recommend a clinic', '推薦診所');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3023', 'N3-08', 'listening', 'Part 3・細節', 'How did the man learn about the clinic?', 3, '問：男士怎麼知道這家診所？答：從同事那裡。', 'a coworker recommended your clinic。網站是後面提到下載表格用的，不是得知診所的管道。', '注意干擾：website 在對話中出現但用途不同', 3, 'Part 3 對話・第 2/3 題', NULL, 3, 'health', 1885);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3023', 0, 'From his doctor', '從醫生');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3023', 1, 'From an advertisement', '從廣告');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3023', 2, 'From a website', '從網站');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3023', 3, 'From a coworker', '從同事那裡');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3024', 'N3-08', 'listening', 'Part 3・細節', 'What does the woman suggest the man do?', 3, '問：女士建議男士做什麼？答：事先填好表格。', '她說可以從網站下載表格並帶來，也就是事先完成。', '建議題聽 You can... / Please...', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'health', 1886);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3024', 0, 'Call back next week', '下週再打來');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3024', 1, 'Arrive at nine a.m.', '九點到');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3024', 2, 'Bring his insurance card', '帶保險卡');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3024', 3, 'Complete some forms in advance', '事先填好表格');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3025', 'N3-09', 'listening', 'Part 3・主旨', 'What are the speakers mainly discussing?', 1, '問：三人主要在討論什麼？答：一門培訓課程。', '一開頭就說對公司提供的資料分析課程有興趣。', '主旨聽第一句', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'education', 1887);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3025', 0, 'A software purchase', '購買軟體');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3025', 1, 'A training course', '一門培訓課程');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3025', 2, 'A job opening', '職缺');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3025', 3, 'A company merger', '公司合併');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3026', 'N3-09', 'listening', 'Part 3・細節', 'What is mentioned about the course fee?', 0, '問：關於課程費用提到什麼？答：大部分由公司支付。', '公司負擔 80%，換說成 most of it。', '80 percent → most（數字換說法）', 3, 'Part 3 對話・第 2/3 題', NULL, 5, 'education', 1888);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3026', 0, 'Most of it is paid by the company.', '大部分由公司支付。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3026', 1, 'It must be paid in advance.', '必須預付。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3026', 2, 'It is refunded after one week.', '一週後退費。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3026', 3, 'It is free for managers.', '主管免費。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3027', 'N3-09', 'listening', 'Part 3・下一步', 'What will Ms. Brooks do today?', 2, '問：Brooks 小姐今天會做什麼？答：和主管談。', '她說 I''ll talk to our manager today，因為要先取得主管核准。填表是之後的步驟。', '注意順序：先核准再填表', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'education', 1889);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3027', 0, 'Attend a class', '上課');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3027', 1, 'Fill out a form', '填表');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3027', 2, 'Speak with a manager', '和主管談');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3027', 3, 'Pay a fee', '付費');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3028', 'N3-10', 'listening', 'Part 3・細節', 'What does the man want to do?', 0, '問：男士想做什麼？答：預訂活動包廂。', '他說想預訂 private dining room 辦團隊晚餐。', 'reserve = book', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'dining', 1890);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3028', 0, 'Book a room for an event', '預訂活動包廂');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3028', 1, 'Complain about a meal', '抱怨餐點');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3028', 2, 'Apply for a job', '應徵工作');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3028', 3, 'Order food for delivery', '訂外送');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3029', 'N3-10', 'listening', 'Part 3・細節', 'What must the man provide three days in advance?', 1, '問：男士必須提前三天提供什麼？答：最終人數。', '女士說 we require a final headcount three days in advance，headcount 是人數。', 'headcount = number of people', 3, 'Part 3 對話・第 2/3 題', NULL, 4, 'dining', 1891);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3029', 0, 'A copy of an invoice', '發票影本');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3029', 1, 'The final number of guests', '最終人數');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3029', 2, 'A seating chart', '座位表');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3029', 3, 'A list of menu choices', '菜單選擇');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3030', 'N3-10', 'listening', 'Part 3・下一步', 'What will the woman send?', 1, '問：女士會寄什麼？答：菜單。', '她最後說 I''ll e-mail you the menu right now。', '下一步題聽結尾', 3, 'Part 3 對話・第 3/3 題', NULL, 3, 'dining', 1892);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3030', 0, 'A receipt', '收據');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3030', 1, 'A menu', '菜單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3030', 2, 'A contract', '合約');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3030', 3, 'A map', '地圖');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3031', 'N3-11', 'listening', 'Part 3・細節', 'What is the woman''s problem?', 3, '問：女士的問題是什麼？答：工作區太冷了。', '她一開頭就說辦公室這一區很冷。', '問題題聽開頭', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'business', 1893);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3031', 0, 'Her desk was moved.', '她的桌子被搬了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3031', 1, 'She lost a key.', '她弄丟了鑰匙。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3031', 2, 'Her computer is broken.', '她的電腦壞了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3031', 3, 'Her work area is too cold.', '她的工作區太冷了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3032', 'N3-11', 'listening', 'Part 3・細節', 'According to the man, what is happening this week?', 3, '問：男士說這週在做什麼？答：一套系統正在升級。', 'the heating system is being upgraded this week。', '細節題找原句關鍵字', 3, 'Part 3 對話・第 2/3 題', NULL, 4, 'business', 1894);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3032', 0, 'The office is being painted.', '辦公室正在粉刷。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3032', 1, 'New staff are arriving.', '新員工要來。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3032', 2, 'Heaters are being sold.', '暖氣機在特賣。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3032', 3, 'A system is being upgraded.', '一套系統正在升級。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3033', 'N3-11', 'listening', 'Part 3・細節', 'What should the woman do to use a heater?', 3, '問：女士要用暖氣機該怎麼做？答：在登記表簽名。', '男士說 write your name on the sign-out sheet，即在登記表上簽名。', 'write your name = sign', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'business', 1895);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3033', 0, 'E-mail the building manager', '寄信給大樓管理員');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3033', 1, 'Ask her supervisor', '問主管');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3033', 2, 'Fill out an online form', '填線上表單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3033', 3, 'Sign a sheet', '在登記表簽名');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3034', 'N3-12', 'listening', 'Part 3・細節', 'What problem does the man mention?', 1, '問：男士提到什麼問題？答：一位講者會遲到。', 'Kevin 的火車誤點，十一點半才會到。', 'delayed / won''t get here until = 遲到', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'business', 1896);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3034', 0, 'The agenda was lost.', '議程不見了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3034', 1, 'A speaker will arrive late.', '一位講者會遲到。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3034', 2, 'A room is unavailable.', '會議室不能用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3034', 3, 'A presentation was canceled.', '一場簡報取消。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3035', 'N3-12', 'listening', 'Part 3・圖表整合', 'Look at the graphic. What time was the woman originally scheduled to speak?', 1, '問：看圖表，女士原本排在幾點演講？答：10:15。', '男士叫她 Maria，表格中 Maria Lopez 是 10:15。', '圖表題：用名字對照表格', 3, 'Part 3 對話・第 2/3 題', NULL, 5, 'business', 1897);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3035', 0, '9:00', '9:00');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3035', 1, '10:15', '10:15');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3035', 2, '9:30', '9:30');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3035', 3, '11:00', '11:00');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3036', 'N3-12', 'listening', 'Part 3・下一步', 'What will the man do next?', 0, '問：男士接下來會做什麼？答：修改議程。', 'I''ll update the agenda，update 換說成 revise。', 'update = revise', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'business', 1898);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3036', 0, 'Revise the agenda', '修改議程');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3036', 1, 'Order lunch', '訂午餐');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3036', 2, 'Call Kevin', '打給 Kevin');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3036', 3, 'Book a later train', '訂晚一點的火車');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3037', 'N3-13', 'listening', 'Part 3・細節', 'Where does the woman want to work?', 3, '問：女士想在哪裡工作？答：在服務台。', '她說 I''d prefer the information booth。', 'prefer = 想要', 3, 'Part 3 對話・第 1/3 題', NULL, 3, 'entertainment', 1899);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3037', 0, 'At a food stand', '在餐飲攤位');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3037', 1, 'At a ticket office', '在售票處');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3037', 2, 'On a cleanup crew', '在清潔組');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3037', 3, 'At an information booth', '在服務台');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3038', 'N3-13', 'listening', 'Part 3・細節', 'Why does the woman think she is qualified?', 1, '問：女士為什麼覺得自己能勝任？答：她有相關工作經驗。', '她在遊客中心工作兩年，習慣回答問題，是相關經驗。', '細節換說法：worked at a visitor center → work experience', 3, 'Part 3 對話・第 2/3 題', NULL, 4, 'entertainment', 1900);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3038', 0, 'She plays an instrument.', '她會演奏樂器。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3038', 1, 'She has related work experience.', '她有相關工作經驗。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3038', 2, 'She volunteered last year.', '她去年當過志工。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3038', 3, 'She lives near the venue.', '她住在場地附近。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N3039', 'N3-13', 'listening', 'Part 3・細節', 'What will happen next Saturday?', 0, '問：下週六會有什麼？答：說明會。', 'There''s an orientation session next Saturday at ten。', 'orientation = 說明會、新人訓', 3, 'Part 3 對話・第 3/3 題', NULL, 4, 'entertainment', 1901);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3039', 0, 'An orientation session', '說明會');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3039', 1, 'A staff party', '員工派對');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3039', 2, 'The final concert', '閉幕音樂會');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N3039', 3, 'A ticket sale', '售票');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4001', 'N4-01', 'listening', 'Part 4・細節', 'Why does the speaker congratulate the customer support team?', 3, '問：說話者為什麼恭喜客服團隊？答：他們更快回覆客戶。', '平均回覆時間從六小時降到不到兩小時，即回覆更快。', 'response time dropped = faster', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'business', 1902);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4001', 0, 'They reduced costs.', '他們降低了成本。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4001', 1, 'They won an industry award.', '他們贏得業界獎項。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4001', 2, 'They hired new staff.', '他們招募了新人。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4001', 3, 'They responded to customers faster.', '他們更快回覆客戶。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4002', 'N4-01', 'listening', 'Part 4・主旨', 'What is the main topic of the meeting?', 2, '問：會議主要議題是什麼？答：軟體更換。', 'the main item on today''s agenda is the new ticketing software we''ll be switching to。', 'the main item on the agenda = 主要議題', 4, 'Part 4 短講・第 2/3 題', NULL, 3, 'business', 1903);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4002', 0, 'A holiday schedule', '假期排班');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4002', 1, 'A new office location', '新辦公地點');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4002', 2, 'A change in software', '軟體更換');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4002', 3, 'A customer survey', '顧客調查');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4003', 'N4-01', 'listening', 'Part 4・細節', 'What should listeners do if they cannot attend either session?', 1, '問：兩場都不能參加的人該怎麼做？答：週五前告知說話者。', 'If neither date works for you, let me know by Friday。', 'let me know = inform the speaker', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'business', 1904);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4003', 0, 'Read a user manual', '閱讀使用手冊');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4003', 1, 'Inform the speaker by Friday', '週五前告知說話者');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4003', 2, 'Change their shifts', '調班');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4003', 3, 'Contact the vendor directly', '直接聯絡廠商');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4004', 'N4-02', 'listening', 'Part 4・細節', 'What is the reason for the delay?', 3, '問：延誤的原因是什麼？答：飛機檢查。', 'Due to a mechanical inspection，即飛機檢查。', 'due to 後面就是原因', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'travel', 1905);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4004', 0, 'Heavy airport traffic', '機場交通繁忙');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4004', 1, 'A crew shortage', '機組人員不足');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4004', 2, 'Bad weather', '天候不佳');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4004', 3, 'An aircraft inspection', '飛機檢查');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4005', 'N4-02', 'listening', 'Part 4・細節', 'Who should go to the customer service desk?', 0, '問：誰應該去客服櫃檯？答：需要轉機的旅客。', 'Passengers with connecting flights in Vancouver should speak with an agent。餐券是在登機門發，不是客服櫃檯。', '注意干擾：餐券在 gate 發放', 4, 'Part 4 短講・第 2/3 題', NULL, 4, 'travel', 1906);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4005', 0, 'Passengers with connecting flights', '需要轉機的旅客');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4005', 1, 'Passengers who want a meal voucher', '想要餐券的旅客');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4005', 2, 'Passengers traveling with children', '帶小孩的旅客');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4005', 3, 'Passengers with heavy luggage', '行李很重的旅客');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4006', 'N4-02', 'listening', 'Part 4・細節', 'What are passengers offered?', 2, '問：旅客可以得到什麼？答：餐券。', 'entitled to a fifteen-dollar meal voucher。', 'be entitled to = 有權獲得', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'travel', 1907);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4006', 0, 'A hotel room', '飯店房間');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4006', 1, 'A seat upgrade', '座位升等');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4006', 2, 'A meal voucher', '餐券');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4006', 3, 'Free Internet access', '免費網路');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4007', 'N4-03', 'listening', 'Part 4・主旨', 'Why is the speaker calling?', 0, '問：說話者為什麼打電話？答：安排面試。', 'we''d like to invite you for an interview，並請對方選日期。', 'invite for an interview = 安排面試', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'business', 1908);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4007', 0, 'To schedule an interview', '安排面試');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4007', 1, 'To cancel a meeting', '取消會議');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4007', 2, 'To offer a job', '提供工作');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4007', 3, 'To request a reference', '要求推薦人');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4008', 'N4-03', 'listening', 'Part 4・細節', 'Who is Mr. Davies?', 0, '問：Davies 先生是誰？答：團隊主管。', 'Mr. Davies, who leads the team you''d be joining。', 'leads the team = team leader', 4, 'Part 4 短講・第 2/3 題', NULL, 4, 'business', 1909);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4008', 0, 'A team leader', '團隊主管');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4008', 1, 'A company client', '公司客戶');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4008', 2, 'A job applicant', '應徵者');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4008', 3, 'A human resources assistant', '人資助理');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4009', 'N4-03', 'listening', 'Part 4・細節', 'What is the listener asked to bring?', 2, '問：聽者被要求帶什麼？答：過去作品範例。', 'bring a copy of your portfolio... examples of past projects。', 'portfolio = samples of previous work', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'business', 1910);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4009', 0, 'A photo ID', '附照片證件');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4009', 1, 'A list of references', '推薦人名單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4009', 2, 'Samples of previous work', '過去作品範例');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4009', 3, 'A signed contract', '簽好的合約');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4010', 'N4-04', 'listening', 'Part 4・圖表整合', 'Look at the graphic. What discount is offered on the items from the recently expanded section?', 0, '問：看圖表，最近擴大的區域商品有什麼優惠？答：買一送一。', '剛擴大的是 bakery section，表格中 Bakery items 是買一送一。', '圖表題：先聽出區域再查表', 4, 'Part 4 短講・第 1/3 題', NULL, 4, 'shopping', 1911);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4010', 0, 'Buy one, get one free', '買一送一');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4010', 1, '15% off', '八五折');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4010', 2, '20% off', '八折');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4010', 3, '30% off', '七折');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4011', 'N4-04', 'listening', 'Part 4・細節', 'What can rewards members receive this weekend?', 1, '問：會員這個週末可以得到什麼？答：加倍點數。', 'earn double points on every purchase。', 'double points = extra points', 4, 'Part 4 短講・第 2/3 題', NULL, 3, 'shopping', 1912);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4011', 0, 'Free bread', '免費麵包');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4011', 1, 'Extra points', '加倍點數');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4011', 2, 'Free delivery', '免運費');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4011', 3, 'A gift card', '禮物卡');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4012', 'N4-04', 'listening', 'Part 4・細節', 'What will change next Monday?', 0, '問：下週一會有什麼改變？答：開店時間。', 'the store will open one hour earlier。', 'open earlier = 開店時間改變', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'shopping', 1913);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4012', 0, 'The store''s opening time', '開店時間');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4012', 1, 'The checkout process', '結帳方式');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4012', 2, 'The price of membership', '會員費');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4012', 3, 'The location of the bakery', '麵包區位置');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4013', 'N4-05', 'listening', 'Part 4・細節', 'What will volunteers receive at the cleanup?', 1, '問：志工在清潔活動中會拿到什麼？答：用品。', 'gloves and trash bags will be provided，手套和垃圾袋就是 supplies。', 'gloves and trash bags → supplies（上位詞）', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'community', 1914);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4013', 0, 'A free lunch', '免費午餐');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4013', 1, 'Supplies', '用品');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4013', 2, 'A certificate', '證書');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4013', 3, 'A T-shirt', 'T 恤');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4014', 'N4-05', 'listening', 'Part 4・言外之意', 'Why does the speaker say, "Last year, more than sixty residents took part"?', 1, '問：說話者為什麼說「去年有超過六十位居民參加」？答：鼓勵更多人參加。', '接著說 we''re hoping to beat that number，表示想吸引更多人。', '言外之意看下一句', 4, 'Part 4 短講・第 2/3 題', NULL, 5, 'community', 1915);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4014', 0, 'To thank a sponsor', '感謝贊助者');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4014', 1, 'To encourage more people to join', '鼓勵更多人參加');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4014', 2, 'To explain a schedule change', '說明時程變動');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4014', 3, 'To complain about a problem', '抱怨問題');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4015', 'N4-05', 'listening', 'Part 4・細節', 'According to the speaker, what has the city approved?', 2, '問：市政府核准了什麼？答：遊樂場的經費。', 'the city has approved funding for a new playground。', 'funding = money', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'community', 1916);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4015', 0, 'More garden plots', '更多菜園地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4015', 1, 'A new parking lot', '新停車場');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4015', 2, 'Money for a playground', '遊樂場的經費');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4015', 3, 'A larger community center', '更大的社區中心');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4016', 'N4-06', 'listening', 'Part 4・細節', 'Where most likely are the listeners?', 2, '問：聽者最可能在哪裡？答：在工廠。', 'Welcome to the Northfield Beverage plant，plant 是工廠。', 'plant = factory', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'business', 1917);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4016', 0, 'At a laboratory supply store', '在實驗用品店');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4016', 1, 'At a museum', '在博物館');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4016', 2, 'At a factory', '在工廠');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4016', 3, 'At a restaurant', '在餐廳');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4017', 'N4-06', 'listening', 'Part 4・細節', 'What will the speaker give the listeners before entering the bottling area?', 3, '問：進入裝瓶區前，說話者會給聽者什麼？答：耳塞。', 'I''ll hand out earplugs before we go in。試喝是在最後的訪客中心。', 'earplugs = ear protection', 4, 'Part 4 短講・第 2/3 題', NULL, 4, 'business', 1918);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4017', 0, 'Visitor badges', '訪客證');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4017', 1, 'Product samples', '產品試喝');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4017', 2, 'Safety glasses', '護目鏡');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4017', 3, 'Ear protection', '耳塞');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4018', 'N4-06', 'listening', 'Part 4・細節', 'What are listeners allowed to do in the visitor center?', 0, '問：聽者在訪客中心可以做什麼？答：拍照。', '廠內禁止拍照，但 you''re welcome to take pictures in our visitor center。', 'take pictures = take photographs', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'business', 1919);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4018', 0, 'Take photographs', '拍照');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4018', 1, 'Meet the founder', '見創辦人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4018', 2, 'Operate machines', '操作機器');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4018', 3, 'Buy tickets', '買票');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4019', 'N4-07', 'listening', 'Part 4・細節', 'What does the speaker advise drivers to do tomorrow?', 3, '問：說話者建議明天開車的人怎麼做？答：預留更多交通時間。', 'give yourself extra time。避開公路沒有被建議，只說會塞車。', 'give yourself extra time = allow extra travel time', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'weather', 1920);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4019', 0, 'Avoid Highway 9', '避開 9 號公路');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4019', 1, 'Use public transportation', '搭大眾運輸');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4019', 2, 'Check their tires', '檢查輪胎');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4019', 3, 'Allow extra travel time', '預留更多交通時間');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4020', 'N4-07', 'listening', 'Part 4・圖表整合', 'Look at the graphic. On which day will the food festival be held?', 2, '問：看圖表，美食節將在哪一天舉行？答：星期日。', '移到週末結束的晴天，週末是週六、日，表格中週日晴天。', '圖表題：the end of the weekend + sunny → Sunday', 4, 'Part 4 短講・第 2/3 題', NULL, 5, 'weather', 1921);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4020', 0, 'Saturday', '星期六');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4020', 1, 'Thursday', '星期四');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4020', 2, 'Sunday', '星期日');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4020', 3, 'Friday', '星期五');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4021', 'N4-07', 'listening', 'Part 4・細節', 'What is mentioned about Highway 9?', 0, '問：關於 9 號公路提到什麼？答：有一條車道封閉。', 'the left lane of Highway 9 ... remains closed。', 'left lane closed = one lane is closed', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'weather', 1922);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4021', 0, 'One lane is closed.', '有一條車道封閉。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4021', 1, 'A new exit has opened.', '新出口開通了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4021', 2, 'Tolls will increase.', '過路費會漲。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4021', 3, 'It will close this weekend.', '週末會封閉。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4022', 'N4-08', 'listening', 'Part 4・主旨', 'What is the purpose of the video?', 2, '問：這支影片的目的是什麼？答：說明如何開始使用系統。', '說明如何第一次登入並設定個人資料。', '主旨題聽開頭', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'technology', 1923);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4022', 0, 'To announce a policy change', '宣布政策變更');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4022', 1, 'To introduce a new employee', '介紹新員工');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4022', 2, 'To explain how to start using a system', '說明如何開始使用系統');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4022', 3, 'To advertise a new product', '廣告新產品');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4023', 'N4-08', 'listening', 'Part 4・細節', 'What should listeners do if they cannot find their temporary password?', 0, '問：找不到臨時密碼該怎麼辦？答：查看垃圾郵件匣。', 'If you can''t find it, check your spam folder。', 'check = look in', 4, 'Part 4 短講・第 2/3 題', NULL, 4, 'technology', 1924);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4023', 0, 'Look in their spam folder', '查看垃圾郵件匣');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4023', 1, 'Watch another video', '看另一支影片');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4023', 2, 'Call the IT department', '打給資訊部');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4023', 3, 'Ask a coworker', '問同事');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4024', 'N4-08', 'listening', 'Part 4・細節', 'Why does the speaker recommend uploading a photo?', 0, '問：說話者為什麼建議上傳照片？答：讓同事認得使用者。', 'it makes it easier for coworkers to recognize you。', 'recognize = identify', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'technology', 1925);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4024', 0, 'It helps coworkers identify the user.', '讓同事認得使用者。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4024', 1, 'It improves security.', '提高安全性。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4024', 2, 'It speeds up the system.', '讓系統變快。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4024', 3, 'It is required to log in.', '登入時必須上傳。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4025', 'N4-09', 'listening', 'Part 4・細節', 'What is Dr. Grant''s area of research?', 1, '問：Grant 博士的研究領域是什麼？答：小型企業如何運用科技。', 'studying how small businesses adapt to new technology。', 'adapt to technology ≈ use technology', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'education', 1926);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4025', 0, 'The history of online shopping', '網購的歷史');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4025', 1, 'How small businesses use technology', '小型企業如何運用科技');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4025', 2, 'How to manage large companies', '如何管理大企業');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4025', 3, 'Language translation', '語言翻譯');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4026', 'N4-09', 'listening', 'Part 4・細節', 'How should listeners submit questions?', 0, '問：聽者要怎麼提問？答：寫在卡片上。', 'Please write your questions on the cards。', '細節題找原句', 4, 'Part 4 短講・第 2/3 題', NULL, 4, 'education', 1927);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4026', 0, 'By writing them on cards', '寫在卡片上');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4026', 1, 'By raising their hands', '舉手');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4026', 2, 'By sending a text message', '傳簡訊');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4026', 3, 'By using a microphone', '用麥克風');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4027', 'N4-09', 'listening', 'Part 4・細節', 'What will Dr. Grant do after the event?', 2, '問：活動後 Grant 博士會做什麼？答：簽書。', 'he''ll be happy to sign them after the event。', 'sign = 簽名', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'education', 1928);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4027', 0, 'Give a second lecture', '再講一場');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4027', 1, 'Answer questions online', '線上回答問題');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4027', 2, 'Sign books', '簽書');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4027', 3, 'Visit local stores', '參觀在地商店');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4028', 'N4-10', 'listening', 'Part 4・細節', 'What problem does the speaker report?', 0, '問：說話者報告了什麼問題？答：一批交貨延誤了。', '地板材料要晚一週才到。', 'won''t arrive until = 延誤', 4, 'Part 4 短講・第 1/3 題', NULL, 3, 'business', 1929);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4028', 0, 'A delivery has been delayed.', '一批交貨延誤了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4028', 1, 'A client canceled a project.', '客戶取消了專案。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4028', 2, 'A worker was injured.', '一名工人受傷。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4028', 3, 'Some paint was the wrong color.', '油漆顏色錯了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4029', 'N4-10', 'listening', 'Part 4・言外之意', 'What does the speaker imply when he says, "I don''t think that''s possible anymore"?', 0, '問：說話者說「我認為已經不可能了」暗示什麼？答：可能趕不上期限。', '前一句是客戶希望月初完工，他認為已不可能，即會錯過期限。', '言外之意連結前一句', 4, 'Part 4 短講・第 2/3 題', NULL, 5, 'business', 1930);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4029', 0, 'The deadline will probably be missed.', '可能趕不上期限。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4029', 1, 'The budget is too small.', '預算太少。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4029', 2, 'The supplier made an error.', '供應商出錯了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4029', 3, 'The client changed the design.', '客戶改了設計。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N4030', 'N4-10', 'listening', 'Part 4・細節', 'What does the speaker ask the listener to do?', 1, '問：說話者請聽者做什麼？答：確認工班是否有空。', 'could you check whether the painting crew is available。聯絡客戶是說話者自己要做的事。', '注意誰做什麼：I''d like to call them（說話者）', 4, 'Part 4 短講・第 3/3 題', NULL, 4, 'business', 1931);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4030', 0, 'Contact the client', '聯絡客戶');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4030', 1, 'Confirm a crew''s availability', '確認工班是否有空');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4030', 2, 'Order new materials', '訂新材料');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N4030', 3, 'Visit the office', '去辦公室');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5001', NULL, 'grammar', '時態', 'By the time the client arrives, we ______ the presentation slides.', 3, '等客戶抵達時，我們將已完成簡報投影片。', 'by the time + 現在式（未來時間），主要子句用未來完成式，表示到那時之前已完成。', 'by the time + 現在式 → 未來完成式', 5, NULL, NULL, 3, 'business', 1932);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5001', 0, 'will finish', '將完成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5001', 1, 'finished', '完成了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5001', 2, 'have finished', '已完成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5001', 3, 'will have finished', '將已完成');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5002', NULL, 'grammar', '時態', 'Ms. Green ______ at this company since she graduated from university.', 0, '葛林小姐從大學畢業後就一直在這家公司工作。', 'since + 過去時間點，主要子句用現在完成式。', 'since + 過去時間 → 現在完成式', 5, NULL, NULL, 3, 'business', 1933);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5002', 0, 'has worked', '一直工作');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5002', 1, 'worked', '工作了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5002', 2, 'works', '工作');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5002', 3, 'is working', '正在工作');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5003', NULL, 'grammar', '時態', 'The shipment ______ yesterday, so it should arrive by Thursday.', 0, '貨物昨天已寄出，應該週四前會到。', 'yesterday 是明確過去時間用過去式，貨物「被寄出」用被動。', '明確過去時間 → 過去式；物當主詞 → 被動', 5, NULL, NULL, 3, 'business', 1934);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5003', 0, 'was sent', '被寄出');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5003', 1, 'has been sending', '一直在寄');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5003', 2, 'sends', '寄出');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5003', 3, 'will send', '將寄出');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5004', NULL, 'grammar', '時態', 'Mr. Ross ______ a conference call when the fire alarm went off.', 0, '火警警報響起時，羅斯先生正在主持電話會議。', '過去某動作（警報響）發生時正在進行的動作，用過去進行式。', 'when + 過去式，正在進行 → 過去進行式', 5, NULL, NULL, 4, 'business', 1935);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5004', 0, 'was leading', '正在主持');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5004', 1, 'will lead', '將主持');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5004', 2, 'has led', '已主持');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5004', 3, 'leads', '主持');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5005', NULL, 'grammar', '時態', 'The board ______ the new budget at next week''s meeting.', 1, '董事會將在下週會議討論新預算。', 'next week 是未來時間，用未來式。', '未來時間 → will + V', 5, NULL, NULL, 3, 'business', 1936);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5005', 0, 'has discussed', '已討論');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5005', 1, 'will discuss', '將討論');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5005', 2, 'was discussing', '當時正在討論');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5005', 3, 'discussed', '討論了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5006', NULL, 'grammar', '時態', 'Sales ______ steadily over the past three quarters.', 1, '過去三季銷售額穩定上升。', 'over the past + 期間，表示到現在為止的變化，用現在完成式。', 'over the past... → 現在完成式', 5, NULL, NULL, 4, 'business', 1937);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5006', 0, 'are rising', '正在上升');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5006', 1, 'have risen', '一直上升');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5006', 2, 'will rise', '將上升');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5006', 3, 'rise', '上升');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5007', NULL, 'grammar', '時態', 'If the weather ______ tomorrow, the outdoor reception will be moved indoors.', 0, '如果明天天氣變差，戶外接待會將移到室內。', '條件句 if 子句用現在式表示未來，主要子句才用 will。', 'if 子句用現在式代替未來', 5, NULL, NULL, 4, 'business', 1938);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5007', 0, 'worsens', '變糟');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5007', 1, 'will worsen', '將變糟');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5007', 2, 'worsening', '變糟中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5007', 3, 'worsened', '變糟了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5008', NULL, 'grammar', '被動語態', 'The conference room ______ every evening by the cleaning staff.', 1, '會議室每天晚上由清潔人員打掃。', '會議室是被打掃的對象，用被動，every evening 表習慣用現在式。', '物當主詞 + by → 被動', 5, NULL, NULL, 3, 'business', 1939);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5008', 0, 'cleaning', '清潔中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5008', 1, 'is cleaned', '被清潔');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5008', 2, 'has cleaned', '已清潔');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5008', 3, 'cleans', '清潔');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5009', NULL, 'grammar', '被動語態', 'All new employees are required ______ a confidentiality agreement.', 2, '所有新員工都必須簽署保密協議。', 'be required to + 原形動詞 是固定句型。', 'be required to V = 被要求', 5, NULL, NULL, 4, 'business', 1940);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5009', 0, 'signed', '簽了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5009', 1, 'sign', '簽署（原形）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5009', 2, 'to sign', '簽署');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5009', 3, 'signing', '簽署中');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5010', NULL, 'grammar', '被動語態', 'The new product line ______ at the trade show in Berlin next month.', 1, '新產品線將在下個月柏林貿易展上發表。', '產品是被發表的，用被動；next month 用未來式。', '未來被動：will be + p.p.', 5, NULL, NULL, 4, 'business', 1941);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5010', 0, 'will unveil', '將發表');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5010', 1, 'will be unveiled', '將被發表');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5010', 2, 'has unveiled', '已發表');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5010', 3, 'unveiled', '發表了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5011', NULL, 'grammar', '被動語態', 'The results of the survey ______ to all department heads last Friday.', 0, '調查結果上週五已分發給所有部門主管。', '結果是被分發的，用被動；last Friday 用過去式。', '過去被動：was/were + p.p.', 5, NULL, NULL, 4, 'business', 1942);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5011', 0, 'were distributed', '被分發');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5011', 1, 'have distributed', '已分發');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5011', 2, 'distributing', '分發中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5011', 3, 'distributed', '分發了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5012', NULL, 'grammar', '主謂一致', 'The list of approved vendors ______ updated every month.', 1, '核准供應商名單每月更新。', '主詞是 The list（單數），of approved vendors 只是修飾語，動詞用單數 is。', '主詞 = of 前面的名詞', 5, NULL, NULL, 3, 'business', 1943);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5012', 0, 'be', '是（原形）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5012', 1, 'is', '是（單數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5012', 2, 'being', '正在');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5012', 3, 'are', '是（複數）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5013', NULL, 'grammar', '主謂一致', 'Neither the manager nor the employees ______ aware of the change.', 1, '經理和員工都不知道這個變動。', 'neither A nor B，動詞與靠近的 B（the employees，複數）一致。', 'neither A nor B → 動詞配 B', 5, NULL, NULL, 4, 'business', 1944);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5013', 0, 'was', '是（單數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5013', 1, 'were', '是（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5013', 2, 'is', '是（單數現在）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5013', 3, 'has been', '已經是');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5014', NULL, 'grammar', '主謂一致', 'Each of the new laptops ______ a two-year warranty.', 3, '每台新筆電都附有兩年保固。', 'Each of + 複數名詞，主詞是 each，動詞用單數。', 'each of + 複數 → 單數動詞', 5, NULL, NULL, 4, 'business', 1945);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5014', 0, 'come with', '附有（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5014', 1, 'coming with', '附帶中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5014', 2, 'have come with', '已附有');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5014', 3, 'comes with', '附有');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5015', NULL, 'grammar', '主謂一致', 'A number of customers ______ complained about the long wait times.', 3, '許多顧客抱怨等候時間太長。', 'a number of + 複數名詞 = many，動詞用複數。the number of 才用單數。', 'a number of → 複數；the number of → 單數', 5, NULL, NULL, 4, 'business', 1946);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5015', 0, 'having', '有');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5015', 1, 'to have', '要有');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5015', 2, 'has', '已（單數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5015', 3, 'have', '已（複數）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5016', NULL, 'grammar', '不定詞', 'The purpose of the meeting is ______ next year''s marketing strategy.', 3, '這次會議的目的是確定明年的行銷策略。', 'The purpose is to V 是常見句型，to 不定詞當補語。', 'purpose is to V', 5, NULL, NULL, 3, 'business', 1947);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5016', 0, 'finalizes', '定案');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5016', 1, 'finalization', '定案（名詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5016', 2, 'finalized', '定案了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5016', 3, 'to finalize', '定案');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5017', NULL, 'grammar', '動名詞', 'Thank you for ______ the survey about our customer service.', 2, '感謝您填寫我們的客服問卷。', '介系詞 for 後接動名詞。', '介系詞 + V-ing', 5, NULL, NULL, 3, 'business', 1948);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5017', 0, 'complete', '完成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5017', 1, 'to complete', '去完成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5017', 2, 'completing', '完成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5017', 3, 'completed', '完成了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5018', NULL, 'grammar', '動名詞', 'The manager suggested ______ the meeting until all members could attend.', 1, '經理建議把會議延到所有成員都能出席時。', 'suggest 後接動名詞，不接 to V。', 'suggest + V-ing', 5, NULL, NULL, 4, 'business', 1949);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5018', 0, 'postpone', '延後（原形）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5018', 1, 'postponing', '延後');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5018', 2, 'postponed', '延後了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5018', 3, 'to postpone', '延後');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5019', NULL, 'grammar', '不定詞', 'The company decided ______ its headquarters to a larger building.', 3, '公司決定把總部搬到更大的大樓。', 'decide 後接 to V。', 'decide + to V', 5, NULL, NULL, 4, 'business', 1950);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5019', 0, 'moving', '搬遷');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5019', 1, 'moved', '搬了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5019', 2, 'move', '搬遷（原形）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5019', 3, 'to move', '搬遷');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5020', NULL, 'grammar', '分詞', 'The documents ______ to the application must be originals, not copies.', 2, '附在申請書上的文件必須是正本，不能是影本。', '文件是「被附上」的，用過去分詞後位修飾 documents。', 'N + p.p.（被動修飾）', 5, NULL, NULL, 4, 'business', 1951);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5020', 0, 'attach', '附上（原形）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5020', 1, 'to attach', '要附上');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5020', 2, 'attached', '附上的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5020', 3, 'attaching', '附上');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5021', NULL, 'grammar', '分詞', 'Passengers ______ for Flight 208 should proceed to Gate 12.', 2, '等候 208 班機的旅客請前往 12 號登機門。', '旅客主動「等候」，用現在分詞後位修飾 passengers。句子已有動詞 should proceed，不能再放 are waiting。', 'N + V-ing（主動修飾）', 5, NULL, NULL, 4, 'business', 1952);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5021', 0, 'to wait', '要等');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5021', 1, 'are waiting', '正在等');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5021', 2, 'waiting', '等候');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5021', 3, 'waited', '等了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5022', NULL, 'grammar', '關係子句', 'The consultant ______ we hired last month has already improved our workflow.', 3, '我們上個月聘請的顧問已經改善了工作流程。', '先行詞是人且在子句中當 hired 的受詞，用 whom（或 who / that）。', '人當受詞 → whom', 5, NULL, NULL, 3, 'business', 1953);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5022', 0, 'what', '所……的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5022', 1, 'which', '那個（物）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5022', 2, 'whose', '誰的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5022', 3, 'whom', '（受格）那位');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5023', NULL, 'grammar', '關係子句', 'Ms. Lin, ______ team won the innovation award, will speak at the dinner.', 3, '團隊贏得創新獎的林小姐將在晚宴上致詞。', '空格後是名詞 team，表示「林小姐的團隊」，用所有格關係代名詞 whose。', 'whose + 名詞', 5, NULL, NULL, 4, 'business', 1954);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5023', 0, 'who', '她（主格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5023', 1, 'whom', '她（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5023', 2, 'which', '那個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5023', 3, 'whose', '她的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5024', NULL, 'grammar', '關係子句', 'The office building ______ we moved last year has a rooftop garden.', 1, '我們去年搬進的辦公大樓有頂樓花園。', '子句 we moved 不缺受詞（move 是不及物），先行詞是地點，用關係副詞 where（= into which）。', '地點 + 完整子句 → where', 5, NULL, NULL, 4, 'business', 1955);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5024', 0, 'who', '那位');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5024', 1, 'where', '在那裡');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5024', 2, 'what', '所……的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5024', 3, 'which', '那棟');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5025', NULL, 'grammar', '連接詞', '______ the train was delayed, Mr. Shah still arrived at the meeting on time.', 0, '雖然火車誤點，沙阿先生還是準時到會議。', '空格後是完整子句，要用連接詞；Despite 是介系詞，後面只能接名詞。語意是讓步，用 Although。', 'Although + 子句；Despite + 名詞', 5, NULL, NULL, 3, 'business', 1956);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5025', 0, 'Although', '雖然');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5025', 1, 'Because', '因為');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5025', 2, 'Despite', '儘管');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5025', 3, 'Unless', '除非');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5026', NULL, 'grammar', '介系詞', '______ the heavy rain, the outdoor concert went ahead as planned.', 1, '儘管下大雨，戶外音樂會仍照原定計畫舉行。', '空格後是名詞片語 the heavy rain，要用介系詞 Despite。Although 和 Even though 是連接詞，後面要接子句。', 'Despite + 名詞片語', 5, NULL, NULL, 3, 'business', 1957);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5026', 0, 'Because', '因為');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5026', 1, 'Despite', '儘管');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5026', 2, 'Even though', '即使');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5026', 3, 'Although', '雖然');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5027', NULL, 'grammar', '連接詞', 'Please submit your report by Friday ______ we can review it before the meeting.', 3, '請在週五前交報告，以便我們在會議前審閱。', '空格後是子句且表示目的，用 so that。in order 後要接 to V 或 that。', 'so that + 子句 = 以便', 5, NULL, NULL, 3, 'business', 1958);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5027', 0, 'because of', '因為');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5027', 1, 'in order', '為了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5027', 2, 'such as', '例如');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5027', 3, 'so that', '以便');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5028', NULL, 'grammar', '介系詞', 'The store will be closed ______ the renovation period.', 3, '整修期間這家店將暫停營業。', '空格後是名詞片語，用介系詞 during。while 是連接詞，後接子句。', 'during + 名詞；while + 子句', 5, NULL, NULL, 3, 'business', 1959);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5028', 0, 'when', '當');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5028', 1, 'while', '當……時');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5028', 2, 'meanwhile', '同時');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5028', 3, 'during', '在……期間');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5029', NULL, 'grammar', '連接詞', '______ you need technical support, please call the help desk at extension 220.', 1, '每當您需要技術支援，請撥分機 220 給服務台。', '空格連接兩個子句並表示時間「每當」，用 Whenever。', 'whenever = 每當', 5, NULL, NULL, 4, 'business', 1960);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5029', 0, 'Whichever', '無論哪一個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5029', 1, 'Whenever', '每當');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5029', 2, 'Whatever', '無論什麼');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5029', 3, 'However', '然而');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5030', NULL, 'grammar', '介系詞', '______ the success of the pilot program, the company will expand it nationwide.', 0, '試辦計畫成功之後，公司將推廣到全國。', '空格後是名詞片語，需要介系詞，following 當介系詞表示「在……之後」。After that 和 Afterwards 是副詞。', 'following + N = after + N', 5, NULL, NULL, 4, 'business', 1961);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5030', 0, 'Following', '在……之後');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5030', 1, 'Then', '然後');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5030', 2, 'After that', '在那之後');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5030', 3, 'Afterwards', '之後');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5031', NULL, 'grammar', '連接詞', 'The seminar will be canceled ______ at least twenty people register.', 2, '除非至少有二十人報名，否則研討會將取消。', '語意是「沒有足夠人報名就取消」，用 unless。', 'unless = if not', 5, NULL, NULL, 4, 'business', 1962);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5031', 0, 'despite', '儘管');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5031', 1, 'whether', '是否');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5031', 2, 'unless', '除非');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5031', 3, 'if', '如果');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5032', NULL, 'grammar', '介系詞', '______ to the new policy, all visitors must be accompanied by a staff member.', 1, '根據新規定，所有訪客都必須有員工陪同。', 'according to 表示「根據」，符合「依規定必須……」的語意。due to 是因果，語意不合。', 'according to = 根據', 5, NULL, NULL, 4, 'business', 1963);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5032', 0, 'Due', '由於');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5032', 1, 'According', '根據');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5032', 2, 'Regarding', '關於');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5032', 3, 'Owing', '由於');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5033', NULL, 'grammar', '連接詞', 'Mr. Okafor will attend the conference ______ he can finish the report in time.', 2, '只要能及時完成報告，奧卡福先生就會出席研討會。', '空格後是完整子句，表示條件，用 provided that。in case of 後面接名詞。', 'provided that = 只要（條件）', 5, NULL, NULL, 4, 'business', 1964);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5033', 0, 'in case of', '萬一');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5033', 1, 'rather than', '而不是');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5033', 2, 'provided that', '只要');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5033', 3, 'even', '甚至');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5034', NULL, 'grammar', '介系詞', 'The new employees will receive training ______ their first week.', 2, '新員工在第一週全程都會接受訓練。', '空格後是名詞片語，用介系詞 throughout 表示「整段期間」。', 'throughout + 期間', 5, NULL, NULL, 3, 'business', 1965);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5034', 0, 'whereas', '然而');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5034', 1, 'along', '沿著');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5034', 2, 'throughout', '在整個……期間');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5034', 3, 'while', '當……時');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5035', NULL, 'grammar', '連接詞', '______ the budget is approved, construction on the new wing can begin.', 1, '預算一旦核准，新側翼就能開工。', '空格連接兩個子句，語意是「一……就」，用 Once。', 'once + 子句', 5, NULL, NULL, 5, 'business', 1966);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5035', 0, 'Until', '直到');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5035', 1, 'Once', '一旦');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5035', 2, 'Whereas', '然而');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5035', 3, 'Rather', '寧願');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5036', NULL, 'grammar', '介系詞', 'The meeting was moved to Thursday ______ a scheduling conflict.', 3, '會議因為行程衝突改到週四。', '空格後是名詞片語，用介系詞片語 because of。because 是連接詞，後接子句。', 'because of + 名詞；because + 子句', 5, NULL, NULL, 4, 'business', 1967);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5036', 0, 'even though', '即使');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5036', 1, 'because', '因為（連接詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5036', 2, 'so that', '以便');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5036', 3, 'because of', '因為');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5037', NULL, 'grammar', '連接詞', 'Ms. Park checked the figures twice ______ there would be no errors in the report.', 1, '朴小姐把數字檢查兩次，以確保報告中沒有錯誤。', '空格後是子句，表示目的，to ensure that + 子句。', 'to ensure that = 以確保', 5, NULL, NULL, 4, 'business', 1968);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5037', 0, 'in spite of', '儘管');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5037', 1, 'to ensure that', '以確保');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5037', 2, 'as a result', '結果');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5037', 3, 'due to', '由於');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5038', NULL, 'grammar', '比較級', 'This year''s conference attracted ______ participants than last year''s.', 2, '今年的研討會吸引的參加者比去年多。', '後面有 than，要用比較級 more。', '比較級 + than', 5, NULL, NULL, 3, 'business', 1969);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5038', 0, 'many', '許多');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5038', 1, 'most', '最多');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5038', 2, 'more', '更多');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5038', 3, 'much', '很多');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5039', NULL, 'grammar', '比較級', 'The new model is ______ the most energy-efficient refrigerator on the market.', 0, '新款是目前市面上最節能的冰箱，遙遙領先。', '強調最高級用 by far。very 只能放在 the very best 這種結構，不能放在 the most 前。', 'by far + 最高級', 5, NULL, NULL, 4, 'business', 1970);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5039', 0, 'by far', '顯然');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5039', 1, 'very', '非常');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5039', 2, 'so', '如此');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5039', 3, 'too', '太');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5040', NULL, 'grammar', '比較級', 'The second applicant is ______ qualified than the first.', 0, '第二位應徵者的資格不如第一位。', '後面有 than，形容詞 qualified 前用比較級 less。fewer 修飾可數名詞。', 'less + 形容詞 + than', 5, NULL, NULL, 4, 'business', 1971);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5040', 0, 'less', '較不');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5040', 1, 'little', '少');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5040', 2, 'fewer', '較少（可數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5040', 3, 'least', '最不');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5041', NULL, 'grammar', '假設語氣', 'If the company had invested in the new technology earlier, it ______ more competitive now.', 3, '如果公司早點投資新技術，現在會更有競爭力。', '混合假設：過去沒做（if 用過去完成式），影響「現在」（now），主要子句用 would + 原形。', '混合假設：if + had p.p., would V + now', 5, NULL, NULL, 5, 'business', 1972);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5041', 0, 'would have been', '當時會是');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5041', 1, 'will be', '將是');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5041', 2, 'had been', '曾是');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5041', 3, 'would be', '會是');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5042', NULL, 'grammar', '假設語氣', 'It is essential that every employee ______ the safety training.', 3, '每位員工都必須完成安全訓練，這點非常重要。', 'It is essential that + 主詞 + (should) + 原形動詞。', 'essential/necessary that + S + 原形', 5, NULL, NULL, 4, 'business', 1973);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5042', 0, 'completes', '完成（第三人稱）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5042', 1, 'will complete', '將完成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5042', 2, 'completed', '完成了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5042', 3, 'complete', '完成（原形）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5043', NULL, 'grammar', '數量詞', 'There is very ______ time left before the deadline.', 0, '距離截止期限剩下的時間很少。', 'time 是不可數名詞，用 little；few 修飾可數名詞。', 'little + 不可數；few + 可數', 5, NULL, NULL, 3, 'business', 1974);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5043', 0, 'little', '很少');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5043', 1, 'many', '很多');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5043', 2, 'a few', '幾個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5043', 3, 'few', '很少（可數）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5044', NULL, 'grammar', '數量詞', '______ of the two printers is working, so we need to call a technician.', 0, '兩台印表機都壞了，所以我們需要叫技師。', '兩者都不用 neither；none 用於三者以上；Both 後動詞應為 are。', 'neither of the two = 兩者都不', 5, NULL, NULL, 4, 'business', 1975);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5044', 0, 'Neither', '兩者都不');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5044', 1, 'Both', '兩者都');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5044', 2, 'None', '都沒有（三者以上）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5044', 3, 'Either', '兩者之一');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5045', NULL, 'grammar', '倒裝句', 'Only after the contract was signed ______ the details of the merger.', 2, '直到合約簽訂後，公司才公布合併細節。', 'Only + 副詞子句放句首，主要子句要倒裝：助動詞 + 主詞 + 原形動詞。', 'Only after... + 倒裝', 5, NULL, NULL, 5, 'business', 1976);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5045', 0, 'the company did reveal', '公司確實公布');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5045', 1, 'revealed the company', '公布了公司');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5045', 2, 'did the company reveal', '公司才公布');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5045', 3, 'the company revealed', '公司公布了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5046', NULL, 'grammar', '代名詞', 'Ms. Carter asked her assistant to send the files to ______ by noon.', 0, '卡特小姐請助理在中午前把檔案寄給她。', '介系詞 to 後面接受格 her。herself 只有在主詞和受詞是同一人時才用，這裡寄件的是助理。', '介系詞後接受格', 5, NULL, NULL, 2, 'business', 1977);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5046', 0, 'her', '她（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5046', 1, 'hers', '她的（所有格代名詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5046', 2, 'she', '她（主格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5046', 3, 'herself', '她自己');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5047', NULL, 'grammar', '代名詞', 'The managers reviewed the proposal ______ before sending it to the client.', 2, '經理們在寄給客戶前親自審閱了提案。', '句子已完整，空格補充強調「親自」，用反身代名詞 themselves。', '反身代名詞強調「親自」', 5, NULL, NULL, 3, 'business', 1978);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5047', 0, 'their', '他們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5047', 1, 'them', '他們（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5047', 2, 'themselves', '親自');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5047', 3, 'theirs', '他們的（所有格代名詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5048', NULL, 'grammar', '代名詞', 'Mr. Hughes prefers to make travel arrangements by ______.', 0, '休斯先生比較喜歡自己安排行程。', 'by oneself 是固定說法「靠自己、獨自」。', 'by + 反身代名詞 = 獨自', 5, NULL, NULL, 3, 'business', 1979);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5048', 0, 'himself', '他自己');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5048', 1, 'he', '他（主格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5048', 2, 'him', '他（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5048', 3, 'his', '他的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5049', NULL, 'grammar', '代名詞', 'Employees should keep ______ identification badges visible at all times.', 1, '員工應隨時讓識別證保持可見。', '名詞 identification badges 前面要用所有格形容詞 their。', '所有格 + 名詞', 5, NULL, NULL, 2, 'business', 1980);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5049', 0, 'themselves', '他們自己');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5049', 1, 'their', '他們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5049', 2, 'they', '他們（主格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5049', 3, 'them', '他們（受格）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5050', NULL, 'grammar', '代名詞', 'The laptop on the desk is not mine; I think it is ______.', 1, '桌上那台筆電不是我的，我想是你的。', '空格在 be 動詞後單獨使用，代替「你的筆電」，用所有格代名詞 yours。', '所有格代名詞 = 所有格 + 名詞', 5, NULL, NULL, 3, 'business', 1981);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5050', 0, 'you', '你');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5050', 1, 'yours', '你的（東西）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5050', 2, 'yourself', '你自己');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5050', 3, 'your', '你的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5051', NULL, 'grammar', '代名詞', '______ who wish to attend the seminar must register by Friday.', 0, '想參加研討會的人必須在週五前報名。', 'those who 是固定用法「……的人們」，they 後面不接 who 引導的子句。', 'those who + V = ……的人', 5, NULL, NULL, 3, 'business', 1982);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5051', 0, 'Those', '那些人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5051', 1, 'They', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5051', 2, 'Them', '他們（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5051', 3, 'These', '這些');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5052', NULL, 'grammar', '代名詞', 'Ms. Kim and ______ will present the sales figures at the meeting.', 3, '金小姐和我會在會議上報告銷售數字。', '空格是主詞的一部分，要用主格 I。', '主詞位置用主格', 5, NULL, NULL, 3, 'business', 1983);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5052', 0, 'my', '我的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5052', 1, 'me', '我（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5052', 2, 'myself', '我自己');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5052', 3, 'I', '我');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5053', NULL, 'grammar', '代名詞', 'The company rewards employees who distinguish ______ through outstanding service.', 1, '公司獎勵那些以傑出服務表現突出的員工。', 'distinguish oneself 是「使自己出眾」，受詞與主詞 who（employees）相同，用反身代名詞。', 'distinguish oneself = 表現突出', 5, NULL, NULL, 4, 'business', 1984);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5053', 0, 'their', '他們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5053', 1, 'themselves', '他們自己');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5053', 2, 'them', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5053', 3, 'theirs', '他們的東西');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5054', NULL, 'grammar', '代名詞', 'Please inform Mr. Lee that the client wants to meet with ______ tomorrow.', 1, '請告訴李先生，客戶明天想和他見面。', '介系詞 with 後面接受格 him。', 'with + 受格', 5, NULL, NULL, 3, 'business', 1985);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5054', 0, 'himself', '他自己');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5054', 1, 'him', '他（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5054', 2, 'his', '他的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5054', 3, 'he', '他（主格）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5055', NULL, 'grammar', '代名詞', 'Although the two proposals are similar, ______ is more cost-effective.', 1, '雖然兩份提案很相似，但我們的比較符合成本效益。', '空格當主詞並代替「我們的提案」，用所有格代名詞 ours。', 'ours = our proposal', 5, NULL, NULL, 4, 'business', 1986);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5055', 0, 'our', '我們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5055', 1, 'ours', '我們的（提案）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5055', 2, 'we', '我們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5055', 3, 'us', '我們');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5056', NULL, 'grammar', '代名詞', 'The new interns introduced ______ to the rest of the team on Monday.', 3, '新實習生週一向團隊其他人自我介紹。', 'introduce oneself 是自我介紹，主詞與受詞同一群人，用反身代名詞。', 'introduce oneself = 自我介紹', 5, NULL, NULL, 3, 'business', 1987);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5056', 0, 'their', '他們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5056', 1, 'they', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5056', 2, 'them', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5056', 3, 'themselves', '他們自己');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5057', NULL, 'grammar', '代名詞', 'The hotel manager thanked the guests for ______ patience during the renovation.', 1, '飯店經理感謝客人在整修期間的耐心。', '名詞 patience 前用所有格形容詞。', '所有格 + 名詞', 5, NULL, NULL, 3, 'business', 1988);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5057', 0, 'themselves', '他們自己');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5057', 1, 'their', '他們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5057', 2, 'theirs', '他們的東西');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5057', 3, 'them', '他們');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5058', NULL, 'grammar', '代名詞', 'Ms. Rivera designed the company logo ______, without help from an agency.', 3, '里維拉小姐自己設計了公司標誌，沒有找廣告公司幫忙。', '句子已完整，用反身代名詞 herself 強調「親自」。', '反身代名詞強調親自做', 5, NULL, NULL, 4, 'business', 1989);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5058', 0, 'her', '她');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5058', 1, 'she', '她');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5058', 2, 'hers', '她的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5058', 3, 'herself', '她自己');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5059', NULL, 'grammar', '代名詞', 'If you have any questions about the schedule, please contact Ms. Patel or ______.', 1, '如果對行程有任何問題，請聯絡帕特爾小姐或我。', 'contact 的受詞要用受格，or 連接兩個受詞。', '動詞受詞用受格', 5, NULL, NULL, 3, 'business', 1990);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5059', 0, 'my', '我的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5059', 1, 'me', '我（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5059', 2, 'mine', '我的東西');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5059', 3, 'I', '我');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5060', NULL, 'grammar', '代名詞', 'The sales figures for this year are higher than ______ for last year.', 0, '今年的銷售數字比去年的高。', '比較時用 those 代替前面提過的複數名詞 sales figures，避免重複。', 'those of / for = 代替複數名詞', 5, NULL, NULL, 4, 'business', 1991);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5060', 0, 'those', '那些');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5060', 1, 'they', '它們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5060', 2, 'these', '這些');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5060', 3, 'them', '它們');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5061', NULL, 'grammar', '代名詞', 'The cost of shipping by air is much higher than ______ of shipping by sea.', 1, '空運的費用比海運高得多。', '比較時用 that 代替前面的單數名詞 the cost。', 'that of = 代替單數名詞', 5, NULL, NULL, 4, 'business', 1992);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5061', 0, 'this', '這個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5061', 1, 'that', '那個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5061', 2, 'those', '那些');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5061', 3, 'it', '它');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5062', NULL, 'grammar', '代名詞', 'Each of the managers has submitted ______ budget proposal.', 2, '每位經理都已提交自己的預算提案。', 'each of 加複數名詞時主詞是單數（each），多益標準寫法用單數所有格 his or her。', 'Each of + 複數名詞 → 單數', 5, NULL, NULL, 3, 'business', 1993);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5062', 0, 'them', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5062', 1, 'they', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5062', 2, 'his or her', '他或她的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5062', 3, 'theirs', '他們的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5063', NULL, 'grammar', '代名詞', 'We were able to finish the project on time because ______ team worked overtime.', 0, '我們能準時完成專案，是因為我們團隊加班。', '名詞 team 前用所有格形容詞 our。', '所有格 + 名詞', 5, NULL, NULL, 3, 'business', 1994);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5063', 0, 'our', '我們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5063', 1, 'we', '我們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5063', 2, 'us', '我們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5063', 3, 'ours', '我們的東西');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5064', NULL, 'grammar', '代名詞', 'Ms. Ahmed reminded ______ to back up all files before leaving the office.', 2, '艾哈邁德小姐提醒大家離開辦公室前要備份所有檔案。', '提醒「所有人」最自然。anyone 多用於疑問或否定句，no one 語意相反。', 'remind everyone to V', 5, NULL, NULL, 4, 'business', 1995);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5064', 0, 'no one', '沒有人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5064', 1, 'anyone', '任何人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5064', 2, 'everyone', '每個人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5064', 3, 'someone', '某人');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5065', NULL, 'grammar', '分詞', 'Neither of the applicants had the experience ______ for the position.', 0, '兩位應徵者都沒有這個職位所需的經驗。', 'the experience (that is) required for 是過去分詞後位修飾，表示「被要求的」。', 'N + p.p.（被動後位修飾）', 5, NULL, NULL, 4, 'business', 1996);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5065', 0, 'required', '所需的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5065', 1, 'requires', '需要（第三人稱）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5065', 2, 'require', '需要');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5065', 3, 'requiring', '需要');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5066', NULL, 'grammar', '代名詞', 'The award was given to Mr. Santos and ______ for their work on the project.', 2, '這個獎頒給了桑托斯先生和她，表彰他們在專案上的努力。', '介系詞 to 的受詞用受格，and 連接兩個受詞，都要受格。', '介系詞 + A and 受格', 5, NULL, NULL, 3, 'business', 1997);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5066', 0, 'hers', '她的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5066', 1, 'she', '她');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5066', 2, 'her', '她（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5066', 3, 'herself', '她自己');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5067', NULL, 'grammar', '代名詞', 'Some of the staff prefer working from home, while ______ enjoy coming to the office.', 1, '有些員工喜歡在家工作，而其他人喜歡來辦公室。', 'some... others... 是固定對照用法，others 當代名詞表示「其他人（複數）」。', 'some... others...', 5, NULL, NULL, 4, 'business', 1998);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5067', 0, 'another', '另一個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5067', 1, 'others', '其他人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5067', 2, 'other', '其他的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5067', 3, 'the other', '另一個（兩者中）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5068', NULL, 'grammar', '代名詞', 'The two candidates are both qualified, but one has more management experience than ______.', 0, '兩位人選都合格，但其中一位的管理經驗比另一位多。', '兩者之中，一個用 one，另一個用 the other。', 'one... the other...（兩者）', 5, NULL, NULL, 4, 'business', 1999);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5068', 0, 'the other', '另一位');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5068', 1, 'another', '另一個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5068', 2, 'other', '其他的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5068', 3, 'others', '其他人');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5069', NULL, 'grammar', '代名詞', 'Visitors must sign ______ names in the logbook at the entrance.', 3, '訪客必須在入口處的登記簿上簽名。', '名詞 names 前用所有格形容詞。', '所有格 + 名詞', 5, NULL, NULL, 3, 'business', 2000);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5069', 0, 'them', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5069', 1, 'theirs', '他們的東西');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5069', 2, 'they', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5069', 3, 'their', '他們的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5070', NULL, 'grammar', '代名詞', 'Ms. Ito is an expert whose advice is valued by ______ who work with her.', 1, '伊藤小姐是位專家，與她共事的人都重視她的建議。', '空格當介系詞 by 的受詞並接 who 子句，all who 表示「所有……的人」。every 和 each 不能單獨當代名詞後接 who 複數。', 'all who = 所有……的人', 5, NULL, NULL, 5, 'business', 2001);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5070', 0, 'whole', '整個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5070', 1, 'all', '所有人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5070', 2, 'each', '每個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5070', 3, 'every', '每個');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5071', NULL, 'vocab', '動詞', 'The marketing director has ______ a new strategy to attract younger customers.', 0, '行銷總監設計出一套吸引年輕顧客的新策略。', 'devise a strategy / plan 是「擬定策略」。deploy 多用於部署人力或系統，deprive 是剝奪，deposit 是存放。', 'devise a strategy = 擬定策略', 5, NULL, NULL, 4, 'business', 2002);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5071', 0, 'devised', '設計出');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5071', 1, 'deprived', '剝奪');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5071', 2, 'deposited', '存入');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5071', 3, 'deployed', '部署');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5072', NULL, 'vocab', '名詞', 'Please keep your ______ as proof of purchase in case you need to return the item.', 1, '請保留收據作為購買證明，以備退貨時使用。', 'proof of purchase 指的是收據 receipt。其他三個字拼法相近，是常見陷阱。', 'receipt 收據 / recipient 收件人 / reception 接待', 5, NULL, NULL, 4, 'business', 2003);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5072', 0, 'recipient', '收件人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5072', 1, 'receipt', '收據');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5072', 2, 'recipe', '食譜');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5072', 3, 'reception', '接待處');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5073', NULL, 'vocab', '形容詞', 'The hotel is ______ located near the convention center and several restaurants.', 3, '飯店位置便利，鄰近會議中心和幾家餐廳。', 'be conveniently located 是描述地點的固定說法。', 'conveniently located = 位置便利', 5, NULL, NULL, 4, 'business', 2004);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5073', 0, 'considerably', '相當地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5073', 1, 'confidentially', '機密地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5073', 2, 'consecutively', '連續地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5073', 3, 'conveniently', '便利地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5074', NULL, 'vocab', '動詞', 'The company will ______ all travel expenses incurred during the training program.', 1, '公司將核銷培訓期間產生的所有差旅費。', 'reimburse expenses 是「報銷、退還費用」，多益高頻。', 'reimburse expenses = 報銷費用', 5, NULL, NULL, 4, 'business', 2005);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5074', 0, 'reiterate', '重申');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5074', 1, 'reimburse', '核銷；補償');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5074', 2, 'reinforce', '強化');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5074', 3, 'relinquish', '放棄');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5075', NULL, 'vocab', '名詞', 'Due to high ______, the concert has been moved to a larger venue.', 0, '由於需求很高，音樂會已改到更大的場地。', 'high demand 表示需求很高，是因應改場地的合理原因。', 'high demand = 需求很高', 5, NULL, NULL, 4, 'business', 2006);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5075', 0, 'demand', '需求');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5075', 1, 'remand', '還押');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5075', 2, 'reprimand', '斥責');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5075', 3, 'command', '命令');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5076', NULL, 'vocab', '動詞', 'The new regulations will ______ significant changes to how we handle customer data.', 3, '新法規將使我們處理顧客資料的方式必須大幅改變。', 'necessitate changes 是「使改變成為必要」。negotiate changes 也有可能但語意是兩方協商，與「法規」當主詞不合。', 'necessitate = make necessary', 5, NULL, NULL, 5, 'business', 2007);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5076', 0, 'nominate', '提名');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5076', 1, 'neutralize', '抵消');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5076', 2, 'negotiate', '協商');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5076', 3, 'necessitate', '使成為必要');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5077', NULL, 'vocab', '形容詞', 'Applicants must have a ______ driver''s license and a clean driving record.', 0, '應徵者必須持有有效駕照且無不良駕駛紀錄。', 'valid license / passport / ticket 是「有效的證件」。', 'valid = 有效的', 5, NULL, NULL, 4, 'business', 2008);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5077', 0, 'valid', '有效的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5077', 1, 'vacant', '空著的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5077', 2, 'various', '各種的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5077', 3, 'vague', '模糊的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5078', NULL, 'vocab', '名詞', 'The CEO announced the ______ of a new research center in Singapore.', 0, '執行長宣布在新加坡設立新研究中心。', 'the establishment of 表示「設立」，與 research center 搭配。', 'announce the establishment of', 5, NULL, NULL, 4, 'business', 2009);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5078', 0, 'establishment', '設立');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5078', 1, 'estate', '地產');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5078', 2, 'esteem', '尊重');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5078', 3, 'estimation', '估計');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5079', NULL, 'vocab', '動詞', 'Our technicians will ______ the equipment to make sure it meets safety standards.', 0, '我們的技術人員會檢查設備，確保符合安全標準。', 'inspect equipment 是檢查設備。', 'inspect = 檢查', 5, NULL, NULL, 4, 'business', 2010);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5079', 0, 'inspect', '檢查');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5079', 1, 'insist', '堅持');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5079', 2, 'instruct', '指導');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5079', 3, 'inspire', '激勵');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5080', NULL, 'vocab', '形容詞', 'The figures in the draft report are only ______ and may change after the final audit.', 1, '草稿報告中的數字只是初步的，最終審計後可能會變動。', 'preliminary figures / results 是「初步數據」，與 may change 呼應。', 'preliminary = 初步的', 5, NULL, NULL, 5, 'business', 2011);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5080', 0, 'prominent', '傑出的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5080', 1, 'preliminary', '初步的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5080', 2, 'punctual', '準時的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5080', 3, 'preventive', '預防的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5081', NULL, 'vocab', '名詞', 'Mr. Ozawa has the ______ to approve purchases of up to $5,000.', 3, '小澤先生有權核准最高 5,000 美元的採購。', 'have the authority to V 是「有權做某事」。autonomy 是自主權，通常不接 to approve。', 'have the authority to V', 5, NULL, NULL, 4, 'business', 2012);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5081', 0, 'autonomy', '自主權');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5081', 1, 'authenticity', '真實性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5081', 2, 'authorship', '作者身分');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5081', 3, 'authority', '權限');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5082', NULL, 'vocab', '動詞', 'The museum has ______ its opening hours to accommodate more visitors during the summer.', 2, '博物館延長了開放時間，以便夏季容納更多遊客。', '時間的延長用 extend hours。export 是出口，exceed 是超過，exclude 是排除。', 'extend hours / deadline = 延長', 5, NULL, NULL, 4, 'business', 2013);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5082', 0, 'exported', '出口');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5082', 1, 'excluded', '排除');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5082', 2, 'extended', '延長');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5082', 3, 'exceeded', '超過');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5083', NULL, 'vocab', '形容詞', 'The company offers a ______ salary along with health insurance and paid vacation.', 3, '公司提供具競爭力的薪資，以及健保和有薪假。', 'competitive salary 是徵才廣告高頻搭配。', 'competitive salary = 有競爭力的薪水', 5, NULL, NULL, 4, 'business', 2014);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5083', 0, 'complacent', '自滿的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5083', 1, 'comparative', '比較的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5083', 2, 'compulsive', '強迫性的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5083', 3, 'competitive', '有競爭力的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5084', NULL, 'vocab', '名詞', 'The training program is designed to improve employee ______ and job satisfaction.', 3, '這個培訓計畫旨在提升員工生產力與工作滿意度。', 'employee productivity 是「員工生產力」，與 job satisfaction 並列。', 'employee productivity', 5, NULL, NULL, 4, 'business', 2015);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5084', 0, 'product', '產品');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5084', 1, 'production', '生產');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5084', 2, 'producer', '生產者');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5084', 3, 'productivity', '生產力');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5085', NULL, 'vocab', '動詞', 'Ms. Barnes was asked to ______ the team while the director was overseas.', 1, '主任出國期間，巴恩斯小姐受託監督團隊。', 'oversee 是監督管理。overlook 是忽略，常見混淆。', 'oversee 監督 vs overlook 忽略', 5, NULL, NULL, 5, 'business', 2016);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5085', 0, 'overlook', '忽略；俯瞰');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5085', 1, 'oversee', '監督');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5085', 2, 'overtake', '超越');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5085', 3, 'overhear', '無意中聽到');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5086', NULL, 'vocab', '形容詞', 'Participants must register in advance because seating is ______.', 2, '座位有限，參加者必須事先報名。', 'seating is limited 是活動公告常見說法。', 'seating is limited = 座位有限', 5, NULL, NULL, 4, 'business', 2017);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5086', 0, 'limitation', '限制');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5086', 1, 'limitless', '無限的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5086', 2, 'limited', '有限的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5086', 3, 'limiting', '限制性的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5087', NULL, 'vocab', '名詞', 'The two companies reached an ______ after several weeks of negotiations.', 3, '兩家公司經過數週談判後達成協議。', 'reach an agreement 是固定搭配「達成協議」。', 'reach an agreement', 5, NULL, NULL, 5, 'business', 2018);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5087', 0, 'arrangement', '安排');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5087', 1, 'assessment', '評估');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5087', 2, 'assignment', '任務');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5087', 3, 'agreement', '協議');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5088', NULL, 'vocab', '動詞', 'Please ______ the attached form and return it to the HR office by Friday.', 1, '請填寫附件表格，並在週五前交回人資室。', 'fill out a form 是填寫表格。carry out 是執行任務或計畫。', 'fill out a form = 填表', 5, NULL, NULL, 4, 'business', 2019);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5088', 0, 'take out', '拿出');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5088', 1, 'fill out', '填寫');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5088', 2, 'carry out', '執行');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5088', 3, 'fill up', '裝滿');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5089', NULL, 'vocab', '形容詞', 'The board was ______ in its decision to appoint Ms. Reyes as the new CEO.', 1, '董事會一致決定任命雷耶斯小姐為新任執行長。', 'unanimous decision 是「一致通過的決定」。anonymous 拼法相近但意思是匿名。', 'unanimous 一致的 vs anonymous 匿名的', 5, NULL, NULL, 5, 'business', 2020);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5089', 0, 'anonymous', '匿名的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5089', 1, 'unanimous', '全體一致的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5089', 2, 'uniform', '統一的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5089', 3, 'unequal', '不平等的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5090', NULL, 'vocab', '名詞', 'The new security system will be installed at no additional ______ to tenants.', 1, '新保全系統安裝不會向房客額外收費。', 'at no additional cost 是固定說法「不另外收費」。fare 是車資、toll 是過路費，都不適用。', 'at no additional cost = 不另收費', 5, NULL, NULL, 4, 'business', 2021);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5090', 0, 'price', '價格');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5090', 1, 'cost', '費用');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5090', 2, 'toll', '通行費');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5090', 3, 'fare', '車資');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5091', NULL, 'vocab', '動詞', 'Due to a technical problem, the online store will ______ operations for two hours tonight.', 0, '由於技術問題，網路商店今晚將暫停營運兩小時。', 'suspend operations / service 是「暫停營運」。', 'suspend = 暫停', 5, NULL, NULL, 4, 'business', 2022);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5091', 0, 'suspend', '暫停');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5091', 1, 'sustain', '維持');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5091', 2, 'suppose', '假設');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5091', 3, 'suspect', '懷疑');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5092', NULL, 'vocab', '形容詞', 'The report provides an ______ overview of current market conditions.', 1, '報告對目前的市場狀況提供了準確的概述。', 'accurate overview / information 是「準確的概述」。', 'accurate = 準確的', 5, NULL, NULL, 4, 'business', 2023);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5092', 0, 'accountable', '負責的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5092', 1, 'accurate', '準確的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5092', 2, 'accidental', '意外的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5092', 3, 'accustomed', '習慣的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5093', NULL, 'vocab', '名詞', 'Employees are entitled to two weeks of paid leave after one year of continuous ______.', 3, '員工連續服務滿一年後，可享兩週有薪假。', 'continuous service 指「連續的服務年資」。', 'continuous service = 連續年資', 5, NULL, NULL, 5, 'business', 2024);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5093', 0, 'servant', '僕人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5093', 1, 'server', '伺服器');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5093', 2, 'serving', '一份（食物）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5093', 3, 'service', '服務年資');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5094', NULL, 'vocab', '動詞', 'Customers can ______ their orders online through our website.', 3, '顧客可以透過網站線上追蹤訂單。', 'track an order / a package 是追蹤訂單。', 'track an order = 追蹤訂單', 5, NULL, NULL, 4, 'business', 2025);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5094', 0, 'trace', '描摹；追溯');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5094', 1, 'trail', '拖著');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5094', 2, 'train', '訓練');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5094', 3, 'track', '追蹤');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5095', NULL, 'vocab', '形容詞', 'The museum is ______ to the public free of charge on the first Sunday of every month.', 0, '博物館每月第一個星期日免費對外開放。', 'be open to the public 是「對外開放」。', 'be open to the public', 5, NULL, NULL, 4, 'business', 2026);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5095', 0, 'open', '開放的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5095', 1, 'opener', '開瓶器');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5095', 2, 'openly', '公開地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5095', 3, 'opening', '開幕');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5096', NULL, 'vocab', '名詞', 'The new manager quickly gained the ______ of her colleagues through her hard work.', 0, '新經理靠努力很快贏得同事的尊重。', 'gain the respect of 是「贏得……的尊重」。', 'gain the respect of = 贏得尊重', 5, NULL, NULL, 5, 'business', 2027);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5096', 0, 'respect', '尊重');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5096', 1, 'prospect', '前景');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5096', 2, 'suspect', '嫌犯');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5096', 3, 'aspect', '方面');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5097', NULL, 'vocab', '動詞', 'The company plans to ______ its product line to include outdoor furniture.', 2, '公司計畫讓產品線多樣化，加入戶外家具。', 'diversify a product line 是「讓產品線多元化」。', 'diversify = 多樣化', 5, NULL, NULL, 5, 'business', 2028);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5097', 0, 'dispose', '處理掉');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5097', 1, 'divert', '轉移');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5097', 2, 'diversify', '使多樣化');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5097', 3, 'divide', '分割');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5098', NULL, 'vocab', '形容詞', 'All personal information you provide will be kept strictly ______.', 1, '您提供的所有個人資料都將嚴格保密。', 'kept strictly confidential 是「嚴格保密」。confident 是有信心，拼法相近。', 'confidential 機密 vs confident 有信心', 5, NULL, NULL, 4, 'business', 2029);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5098', 0, 'confident', '有信心的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5098', 1, 'confidential', '機密的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5098', 2, 'conditional', '有條件的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5098', 3, 'considerate', '體貼的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5099', NULL, 'vocab', '名詞', 'The airline apologized for the ______ caused by the flight cancellation.', 1, '航空公司為航班取消造成的不便致歉。', 'apologize for the inconvenience 是道歉高頻句。', 'apologize for the inconvenience', 5, NULL, NULL, 4, 'business', 2030);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5099', 0, 'incompetence', '無能');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5099', 1, 'inconvenience', '不便');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5099', 2, 'independence', '獨立');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5099', 3, 'insistence', '堅持');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5100', NULL, 'vocab', '動詞', 'Ms. Fischer will ______ on behalf of the company at the awards ceremony.', 2, '費雪小姐將在頒獎典禮上代表公司致詞。', '不接受詞、表示公開致詞用 speak；say 和 tell 後面需要受詞，speech 是名詞。on behalf of 是「代表」。', 'speak on behalf of = 代表……致詞', 5, NULL, NULL, 5, 'business', 2031);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5100', 0, 'speech', '演講（名詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5100', 1, 'say', '說');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5100', 2, 'speak', '致詞');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5100', 3, 'tell', '告訴');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5101', NULL, 'grammar', '詞性', 'The new software allows employees to complete their expense reports more ______.', 2, '新軟體讓員工能更有效率地完成費用報告。', '空格修飾動詞片語 complete their expense reports，比較級 more 後要接副詞，efficiently 是副詞。efficient 是形容詞，efficiency 是名詞。', '修飾動詞 → 副詞（-ly）', 5, NULL, NULL, 3, 'business', 2032);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5101', 0, 'efficiencies', '效率（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5101', 1, 'efficient', '有效率的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5101', 2, 'efficiently', '有效率地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5101', 3, 'efficiency', '效率');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5102', NULL, 'grammar', '詞性', 'Ms. Tanaka was praised for her ______ to the success of the product launch.', 1, '田中小姐因為對產品上市成功的貢獻而受到讚揚。', '所有格 her 後面要接名詞，contribution 是名詞，contribution to 表示「對……的貢獻」。', '所有格 + 名詞；contribution to = 對……的貢獻', 5, NULL, NULL, 3, 'business', 2033);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5102', 0, 'contributed', '貢獻了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5102', 1, 'contribution', '貢獻');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5102', 2, 'contribute', '貢獻（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5102', 3, 'contributing', '貢獻中');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5103', NULL, 'grammar', '詞性', 'All visitors must show a valid form of ______ at the front desk.', 2, '所有訪客都必須在櫃檯出示有效的身分證明。', '介系詞 of 後面接名詞，a valid form of identification 是固定說法「有效證件」。', '介系詞後接名詞；form of identification = 證件', 5, NULL, NULL, 2, 'business', 2034);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5103', 0, 'identify', '辨認');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5103', 1, 'identifiable', '可辨認的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5103', 2, 'identification', '身分證明');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5103', 3, 'identified', '被辨認的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5104', NULL, 'grammar', '詞性', 'The committee will make a final ______ on the budget proposal next Monday.', 2, '委員會將在下週一對預算提案做出最終決定。', '冠詞 a 加形容詞 final 後面要接名詞，make a decision 是固定搭配。', 'make a decision on = 對……做決定', 5, NULL, NULL, 3, 'business', 2035);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5104', 0, 'decisive', '果斷的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5104', 1, 'decide', '決定（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5104', 2, 'decision', '決定');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5104', 3, 'decisively', '果斷地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5105', NULL, 'grammar', '詞性', 'Customers who are not ______ satisfied with their purchase may return it within 30 days.', 3, '對購買商品不完全滿意的顧客，可在 30 天內退貨。', '空格修飾形容詞 satisfied，修飾形容詞要用副詞 completely。', '副詞修飾形容詞：completely satisfied', 5, NULL, NULL, 3, 'shopping', 2036);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5105', 0, 'completed', '已完成的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5105', 1, 'completion', '完成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5105', 2, 'complete', '完整的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5105', 3, 'completely', '完全地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5106', NULL, 'grammar', '詞性', 'The marketing team presented several ______ ideas for the holiday campaign.', 1, '行銷團隊為假期活動提出了幾個有創意的點子。', '空格位在 several 與名詞 ideas 之間，要用形容詞修飾名詞。', '形容詞 + 名詞：creative ideas', 5, NULL, NULL, 3, 'business', 2037);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5106', 0, 'creativity', '創造力');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5106', 1, 'creative', '有創意的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5106', 2, 'creatively', '有創意地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5106', 3, 'create', '創造');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5107', NULL, 'grammar', '詞性', 'Please read the safety instructions ______ before operating the new equipment.', 2, '操作新設備前，請仔細閱讀安全說明。', 'read the safety instructions 已是完整的動詞片語，後面補充方式要用副詞。', '完整句子後補副詞說明方式', 5, NULL, NULL, 4, 'business', 2038);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5107', 0, 'careful', '仔細的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5107', 1, 'care', '照顧');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5107', 2, 'carefully', '仔細地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5107', 3, 'cared', '照顧了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5108', NULL, 'grammar', '詞性', 'The hotel''s ______ location makes it popular with business travelers.', 1, '這家飯店便利的地點讓它很受商務旅客歡迎。', '所有格 The hotel''s 後面先放形容詞再放名詞 location，形容詞 convenient 修飾 location。', '所有格 + 形容詞 + 名詞', 5, NULL, NULL, 3, 'business', 2039);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5108', 0, 'convenience', '便利');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5108', 1, 'convenient', '便利的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5108', 2, 'conveniences', '便利設施');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5108', 3, 'conveniently', '便利地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5109', NULL, 'grammar', '詞性', 'Mr. Ruiz has been ______ for overseeing the renovation of the main office.', 3, '魯伊斯先生一直負責監督總部的整修工作。', 'be 動詞後接形容詞當補語，be responsible for 表示「負責……」。名詞 responsibility 不能接 for 這樣用在 be 後面描述人。', 'be responsible for + N/V-ing', 5, NULL, NULL, 4, 'business', 2040);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5109', 0, 'responsibilities', '責任（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5109', 1, 'responsibility', '責任');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5109', 2, 'responsibly', '負責地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5109', 3, 'responsible', '負責的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5110', NULL, 'grammar', '詞性', 'The IT department recommends that all passwords be changed ______.', 1, '資訊部門建議所有密碼都要定期更換。', '空格修飾動詞 be changed，要用副詞 regularly。', '被動語態後補副詞：be changed regularly', 5, NULL, NULL, 3, 'technology', 2041);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5110', 0, 'regular', '定期的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5110', 1, 'regularly', '定期地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5110', 2, 'regulate', '調節');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5110', 3, 'regularity', '規律性');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5111', NULL, 'grammar', '詞性', 'The company''s profits increased ______ after it expanded into Asian markets.', 2, '公司擴展到亞洲市場後，利潤顯著增加。', 'increase 是不及物動詞，後面直接接副詞說明增加的程度。', '不及物動詞 + 副詞：increase significantly', 5, NULL, NULL, 4, 'business', 2042);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5111', 0, 'significance', '重要性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5111', 1, 'significant', '顯著的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5111', 2, 'significantly', '顯著地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5111', 3, 'signify', '表示');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5112', NULL, 'grammar', '詞性', 'Applicants with previous ______ in sales will be given priority.', 3, '有銷售經驗的應徵者將優先考慮。', '形容詞 previous 後面要接名詞，experience in 表示「在……方面的經驗」。', 'previous experience in = 之前在……的經驗', 5, NULL, NULL, 3, 'business', 2043);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5112', 0, 'experienced', '有經驗的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5112', 1, 'experiencing', '經歷');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5112', 2, 'experiential', '經驗上的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5112', 3, 'experience', '經驗');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5113', NULL, 'grammar', '詞性', 'Ms. Chen''s proposal was the most ______ of all the plans submitted.', 2, '陳小姐的提案是所有提交計畫中最有說服力的。', 'the most 加形容詞構成最高級，be 動詞後的補語要用形容詞。', 'the most + 形容詞（最高級）', 5, NULL, NULL, 4, 'business', 2044);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5113', 0, 'persuasively', '有說服力地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5113', 1, 'persuasion', '說服');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5113', 2, 'persuasive', '有說服力的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5113', 3, 'persuade', '說服');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5114', NULL, 'grammar', '詞性', 'The new policy will take effect ______ after it is approved by the board.', 3, '新政策經董事會核准後將立即生效。', '空格修飾後面的 after 子句，表示時間的副詞 immediately after 是常見組合。', 'immediately after = 一……就', 5, NULL, NULL, 3, 'business', 2045);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5114', 0, 'immediateness', '即時');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5114', 1, 'immediate', '立即的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5114', 2, 'immediacy', '即時性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5114', 3, 'immediately', '立即');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5115', NULL, 'grammar', '詞性', 'Due to rising costs, the restaurant has decided to raise its prices ______.', 3, '由於成本上升，這家餐廳決定稍微調漲價格。', 'raise its prices 是完整的動詞片語，後面用副詞 slightly 說明程度。', '副詞說明程度：raise prices slightly', 5, NULL, NULL, 4, 'business', 2046);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5115', 0, 'slightness', '輕微');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5115', 1, 'slightest', '最輕微的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5115', 2, 'slight', '輕微的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5115', 3, 'slightly', '稍微地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5116', NULL, 'grammar', '詞性', 'Staff members are asked to submit ______ for vacation time at least two weeks in advance.', 0, '員工被要求至少提前兩週提交休假申請。', 'submit 後需要名詞當受詞；可數名詞 request 單數前必須有冠詞，這裡沒有冠詞，所以用複數 requests。', '可數名詞單數不能單獨出現 → 用複數', 5, NULL, NULL, 3, 'business', 2047);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5116', 0, 'requests', '申請');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5116', 1, 'requested', '被要求的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5116', 2, 'request', '申請（單數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5116', 3, 'requesting', '要求中');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5117', NULL, 'grammar', '詞性', 'The training session was ______ informative, so many participants asked for a follow-up.', 0, '這場培訓非常有收穫，所以很多參加者要求再辦後續課程。', '空格修飾形容詞 informative，要用副詞。highly 表示「非常」，常與 informative、recommended 等搭配。', 'highly + 形容詞：highly informative', 5, NULL, NULL, 4, 'business', 2048);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5117', 0, 'highly', '非常');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5117', 1, 'heighten', '提高');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5117', 2, 'high', '高的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5117', 3, 'height', '高度');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5118', NULL, 'grammar', '詞性', 'Our consultants provide ______ advice to small business owners.', 2, '我們的顧問為小型企業主提供專業建議。', '空格修飾名詞 advice，用形容詞 professional。', '形容詞 + 不可數名詞 advice', 5, NULL, NULL, 3, 'business', 2049);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5118', 0, 'professionally', '專業地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5118', 1, 'professionalism', '專業精神');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5118', 2, 'professional', '專業的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5118', 3, 'profession', '職業');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5119', NULL, 'grammar', '詞性', 'The updated app is noticeably faster and more ______ than the previous version.', 3, '更新後的應用程式明顯比前一版更快、更可靠。', '與 faster 並列，都在 be 動詞後當補語，要用形容詞 reliable。', '對等連接詞 and 兩邊詞性相同', 5, NULL, NULL, 4, 'technology', 2050);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5119', 0, 'rely', '依賴');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5119', 1, 'reliably', '可靠地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5119', 2, 'reliability', '可靠性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5119', 3, 'reliable', '可靠的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5120', NULL, 'grammar', '詞性', 'Ms. Patel will ______ the department while Mr. Lee is on leave.', 2, '李先生休假期間，由帕特爾小姐監督這個部門。', '助動詞 will 後面接原形動詞。', '助動詞 + 原形動詞', 5, NULL, NULL, 3, 'business', 2051);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5120', 0, 'supervision', '監督（名詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5120', 1, 'supervisory', '監督的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5120', 2, 'supervise', '監督');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5120', 3, 'supervisor', '主管');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5121', NULL, 'grammar', '詞性', 'The success of the project depends ______ on the cooperation of all team members.', 3, '專案能否成功，很大程度取決於全體成員的合作。', '空格在動詞 depends 與介系詞 on 之間，修飾動詞要用副詞。depend largely on 是常見說法。', 'depend largely on = 主要取決於', 5, NULL, NULL, 4, 'business', 2052);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5121', 0, 'enlarge', '擴大');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5121', 1, 'large', '大的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5121', 2, 'largeness', '巨大');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5121', 3, 'largely', '很大程度上');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5122', NULL, 'grammar', '詞性', 'The manager was impressed by the ______ of the new assistant.', 1, '經理對新助理的熱忱印象深刻。', 'the ______ of 結構中要放名詞。enthusiast 是「熱衷某事的人」，語意不合。', 'the + N + of；enthusiasm 熱忱', 5, NULL, NULL, 3, 'business', 2053);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5122', 0, 'enthusiast', '愛好者');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5122', 1, 'enthusiasm', '熱忱');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5122', 2, 'enthusiastic', '熱情的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5122', 3, 'enthusiastically', '熱情地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5123', NULL, 'grammar', '詞性', 'Annual performance reviews help employees identify areas where they can improve ______.', 3, '年度績效考核幫助員工找出可以在專業上進步的地方。', 'improve 在此是不及物動詞，後面用副詞說明在哪方面進步。', '不及物動詞 + 副詞', 5, NULL, NULL, 4, 'business', 2054);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5123', 0, 'professions', '職業（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5123', 1, 'professional', '專業的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5123', 2, 'profession', '職業');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5123', 3, 'professionally', '在專業上');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5124', NULL, 'grammar', '詞性', 'The tour guide gave a detailed ______ of the castle''s history.', 2, '導遊詳細解說了這座城堡的歷史。', 'a detailed 後面要接名詞，give an explanation of 表示「說明……」。', 'give an explanation of = 解說', 5, NULL, NULL, 3, 'travel', 2055);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5124', 0, 'explanatory', '說明性的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5124', 1, 'explained', '解釋過的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5124', 2, 'explanation', '解說');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5124', 3, 'explain', '解釋');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5125', NULL, 'grammar', '詞性', 'Ms. Owens has worked ______ with the design team to finalize the brochure.', 3, '歐文斯小姐一直和設計團隊密切合作，完成手冊定稿。', 'work 是不及物動詞，修飾它用副詞 closely；work closely with 是固定說法。close 當副詞是「靠近」，不表示「密切」。', 'work closely with = 與……密切合作', 5, NULL, NULL, 4, 'business', 2056);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5125', 0, 'closure', '關閉');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5125', 1, 'close', '接近的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5125', 2, 'closeness', '親近');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5125', 3, 'closely', '密切地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5126', NULL, 'grammar', '詞性', 'The board approved the ______ of two new branch offices in Seoul.', 0, '董事會核准在首爾設立兩間新的分公司。', 'the ______ of 結構要放名詞，establishment 指「設立」。', 'the establishment of = ……的設立', 5, NULL, NULL, 3, 'business', 2057);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5126', 0, 'establishment', '設立');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5126', 1, 'established', '已確立的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5126', 2, 'establishing', '設立中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5126', 3, 'establish', '設立（動詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5127', NULL, 'grammar', '詞性', 'Survey results indicate that customers are ______ satisfied with our delivery service.', 1, '調查結果顯示，顧客大致上對我們的配送服務感到滿意。', '空格在 be 動詞與形容詞 satisfied 之間，修飾形容詞用副詞。', 'be + 副詞 + 形容詞', 5, NULL, NULL, 4, 'business', 2058);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5127', 0, 'general', '一般的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5127', 1, 'generally', '大致上');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5127', 2, 'generality', '一般性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5127', 3, 'generalize', '概括');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5128', NULL, 'grammar', '詞性', 'The ______ of the annual conference has been moved to the Grand Hotel.', 3, '年度研討會的地點已改到格蘭飯店。', '主詞位置的 The ______ of 要用名詞。', '主詞 = the + 名詞', 5, NULL, NULL, 3, 'business', 2059);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5128', 0, 'locally', '在當地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5128', 1, 'located', '位於');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5128', 2, 'locate', '找到；設於');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5128', 3, 'location', '地點');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5129', NULL, 'grammar', '詞性', 'Because of the storm, the shipment arrived ______ later than expected.', 0, '因為暴風雨，貨物比預期晚了相當久才送達。', '空格修飾比較級副詞 later，修飾比較級用副詞 considerably、much、far 等。', '副詞修飾比較級：considerably later', 5, NULL, NULL, 4, 'business', 2060);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5129', 0, 'considerably', '相當地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5129', 1, 'consideration', '考慮');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5129', 2, 'consider', '考慮');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5129', 3, 'considerable', '相當大的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5130', NULL, 'grammar', '詞性', 'Mr. Kim''s ______ to detail makes him an excellent editor.', 2, '金先生對細節的用心讓他成為出色的編輯。', '所有格 Mr. Kim''s 後面接名詞，attention to detail 是固定說法「注重細節」。', 'attention to detail = 注重細節', 5, NULL, NULL, 3, 'business', 2061);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5130', 0, 'attentively', '專注地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5130', 1, 'attend', '出席');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5130', 2, 'attention', '注意');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5130', 3, 'attentive', '留心的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5131', NULL, 'grammar', '詞性', 'The new regulations are expected to have a ______ impact on small retailers.', 0, '新法規預計會對小型零售商造成重大影響。', '冠詞 a 與名詞 impact 之間要放形容詞。', 'a + 形容詞 + 名詞', 5, NULL, NULL, 4, 'business', 2062);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5131', 0, 'substantial', '重大的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5131', 1, 'substantially', '大幅地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5131', 2, 'substance', '物質');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5131', 3, 'substantiate', '證實');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5132', NULL, 'grammar', '詞性', 'Please contact the receptionist if you require ______ assistance.', 2, '如果您需要額外協助，請聯絡接待人員。', '空格修飾名詞 assistance，用形容詞 additional。', 'additional + 名詞 = 額外的……', 5, NULL, NULL, 3, 'business', 2063);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5132', 0, 'addition', '增加');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5132', 1, 'additionally', '此外');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5132', 2, 'additional', '額外的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5132', 3, 'add', '增加（動詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5133', NULL, 'grammar', '詞性', 'The factory has ______ reduced its energy consumption over the past five years.', 3, '這間工廠過去五年穩定地減少了能源消耗。', '完成式 has ______ reduced 中間的位置放副詞修飾動詞。', 'have + 副詞 + p.p.', 5, NULL, NULL, 4, 'business', 2064);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5133', 0, 'steady', '穩定的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5133', 1, 'steadied', '使穩定了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5133', 2, 'steadiness', '穩定性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5133', 3, 'steadily', '穩定地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5134', NULL, 'grammar', '詞性', 'Several employees expressed ______ about the new parking policy.', 1, '幾位員工對新的停車規定表示擔憂。', '動詞 expressed 後要接名詞當受詞，express concern about 是常見搭配。concerning 是介系詞「關於」。', 'express concern about = 對……表示擔憂', 5, NULL, NULL, 3, 'business', 2065);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5134', 0, 'concernedly', '擔憂地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5134', 1, 'concern', '擔憂');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5134', 2, 'concerned', '擔心的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5134', 3, 'concerning', '關於');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5135', NULL, 'grammar', '詞性', 'The CEO''s speech was so ______ that it received a standing ovation.', 2, '執行長的演講非常鼓舞人心，全場起立鼓掌。', 'so ______ that 中間放形容詞，演講「令人鼓舞」用 -ing 形容詞 inspiring。', 'so + 形容詞 + that；-ing 形容詞 = 令人……', 5, NULL, NULL, 4, 'business', 2066);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5135', 0, 'inspiringly', '鼓舞地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5135', 1, 'inspiration', '靈感');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5135', 2, 'inspiring', '鼓舞人心的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5135', 3, 'inspire', '鼓舞');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5136', NULL, 'grammar', '詞性', 'Employees were ______ to learn that the office would close early on Friday.', 0, '員工得知週五辦公室會提早關門，都很高興。', '描述人的感受用 -ed 形容詞 pleased；pleasing 是「令人愉快的」，用來描述事物。', '人的感受用 -ed；事物用 -ing', 5, NULL, NULL, 4, 'business', 2067);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5136', 0, 'pleased', '高興的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5136', 1, 'pleasantly', '愉快地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5136', 2, 'pleasing', '令人愉快的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5136', 3, 'pleasure', '樂趣');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5137', NULL, 'grammar', '詞性', 'The store offers a wide ______ of kitchen appliances at competitive prices.', 2, '這家店以具競爭力的價格提供多樣的廚房電器。', 'a wide ______ of 中間要放名詞，a wide selection of 是「多樣的選擇」。', 'a wide selection / range / variety of', 5, NULL, NULL, 3, 'shopping', 2068);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5137', 0, 'selective', '有選擇性的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5137', 1, 'select', '挑選');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5137', 2, 'selection', '選擇');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5137', 3, 'selectively', '有選擇地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5138', NULL, 'grammar', '詞性', 'The quarterly report must be reviewed by the finance team ______ to its release.', 2, '季度報告公布前必須先經財務團隊審閱。', 'prior to 是固定介系詞片語，意思是「在……之前」，等於 before。', 'prior to + N = before', 5, NULL, NULL, 4, 'business', 2069);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5138', 0, 'prioritize', '排定優先順序');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5138', 1, 'priority', '優先事項');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5138', 2, 'prior', '在……之前');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5138', 3, 'priorities', '優先事項（複數）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5139', NULL, 'grammar', '詞性', 'The new manager plans to make the hiring process more ______.', 1, '新經理打算讓招募流程更透明。', 'make + 受詞 + 形容詞（受詞補語），more ______ 要放形容詞。', 'make + O + 形容詞', 5, NULL, NULL, 3, 'business', 2070);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5139', 0, 'transparently', '透明地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5139', 1, 'transparent', '透明的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5139', 2, 'transparency', '透明度');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5139', 3, 'transparencies', '投影片');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5140', NULL, 'grammar', '詞性', 'The two companies have agreed to share the costs of research ______.', 0, '兩家公司同意平均分攤研究費用。', 'share the costs of research 已完整，後面用副詞 equally 說明分攤方式。', 'share costs equally = 平均分攤', 5, NULL, NULL, 4, 'business', 2071);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5140', 0, 'equally', '平均地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5140', 1, 'equal', '相等的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5140', 2, 'equality', '平等');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5140', 3, 'equalize', '使相等');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5141', NULL, 'grammar', '詞性', 'Attendance at the safety workshop is ______ for all warehouse staff.', 3, '所有倉庫人員都必須參加安全研習。', 'be 動詞後的補語要用形容詞，mandatory 意思是「強制的、必須的」。mandate 是名詞或動詞，不能直接當補語描述 attendance 的性質。', 'be mandatory for = 對……是強制的', 5, NULL, NULL, 3, 'business', 2072);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5141', 0, 'mandate', '命令');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5141', 1, 'mandates', '命令（複數名詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5141', 2, 'mandatorily', '強制地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5141', 3, 'mandatory', '強制的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5142', NULL, 'grammar', '詞性', 'The sales figures for March were ______ higher than those for February.', 3, '三月的銷售數字明顯高於二月。', '修飾比較級形容詞 higher 用副詞。', '副詞 + 比較級', 5, NULL, NULL, 4, 'business', 2073);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5142', 0, 'noticed', '注意到');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5142', 1, 'notice', '注意');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5142', 2, 'noticeable', '明顯的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5142', 3, 'noticeably', '明顯地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5143', NULL, 'grammar', '詞性', 'Our firm specializes in the ______ of corporate events.', 0, '我們公司專門籌辦企業活動。', 'the ______ of 要放名詞，指「籌辦」這件事，organizer 是人，語意不合。', 'specialize in + N；the organization of = ……的籌辦', 5, NULL, NULL, 3, 'business', 2074);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5143', 0, 'organization', '籌辦');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5143', 1, 'organized', '有條理的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5143', 2, 'organizer', '籌辦者');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5143', 3, 'organize', '籌辦（動詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5144', NULL, 'grammar', '詞性', 'The merger is ______ to be completed by the end of the fiscal year.', 3, '合併案預計在會計年度結束前完成。', 'be ______ to be completed 是被動語態，be + p.p.，anticipated 表示「被預期」。', 'be anticipated / expected to = 預計', 5, NULL, NULL, 5, 'business', 2075);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5144', 0, 'anticipatory', '預先的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5144', 1, 'anticipate', '預期');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5144', 2, 'anticipation', '預期（名詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5144', 3, 'anticipated', '預期的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5145', NULL, 'grammar', '詞性', 'Mr. Novak was promoted because he handled the client''s complaint so ______.', 3, '諾瓦克先生把客戶的抱怨處理得很圓融，因此獲得升遷。', 'so 後面修飾動詞 handled，要用副詞。', '修飾動詞 → 副詞；so + 副詞', 5, NULL, NULL, 4, 'business', 2076);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5145', 0, 'tactful', '圓融的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5145', 1, 'tact', '圓融');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5145', 2, 'tactless', '不得體的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5145', 3, 'tactfully', '圓融地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5146', NULL, 'grammar', '詞性', 'Please keep all receipts as ______ of your business expenses.', 2, '請保留所有收據作為業務費用的證明。', 'as 在此是介系詞「作為」，後面接名詞。', 'as proof of = 作為……的證明', 5, NULL, NULL, 3, 'business', 2077);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5146', 0, 'prove', '證明（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5146', 1, 'provable', '可證明的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5146', 2, 'proof', '證明');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5146', 3, 'proven', '已證實的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5147', NULL, 'grammar', '詞性', 'Ms. Diaz is ______ the most experienced accountant in our office.', 2, '迪亞茲小姐可以說是我們辦公室最有經驗的會計。', '空格修飾最高級 the most experienced，用副詞 arguably「可以說」。', 'arguably + 最高級 = 可以說是最……', 5, NULL, NULL, 4, 'business', 2078);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5147', 0, 'arguable', '有爭議的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5147', 1, 'argue', '爭論');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5147', 2, 'arguably', '可以說是');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5147', 3, 'argument', '論點');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5148', NULL, 'grammar', '詞性', 'The company introduced flexible working hours to improve employee ______.', 0, '公司推出彈性工時以提高員工滿意度。', 'improve 的受詞要用名詞，employee satisfaction 是名詞片語。', 'employee satisfaction = 員工滿意度', 5, NULL, NULL, 3, 'business', 2079);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5148', 0, 'satisfaction', '滿意度');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5148', 1, 'satisfactory', '令人滿意的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5148', 2, 'satisfied', '滿意的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5148', 3, 'satisfy', '使滿意');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5149', NULL, 'grammar', '詞性', 'The contract will be renewed ______ unless either party gives written notice.', 2, '除非任一方提出書面通知，否則合約將自動續約。', '修飾被動動詞 be renewed，用副詞。', 'be renewed automatically = 自動續約', 5, NULL, NULL, 4, 'business', 2080);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5149', 0, 'automate', '使自動化');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5149', 1, 'automatic', '自動的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5149', 2, 'automatically', '自動地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5149', 3, 'automation', '自動化');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5150', NULL, 'grammar', '詞性', 'The new office furniture is both comfortable and ______.', 2, '新辦公家具既舒適又價格實惠。', 'both A and B 兩邊詞性相同，comfortable 是形容詞，所以填形容詞 affordable。', 'both + 形容詞 + and + 形容詞', 5, NULL, NULL, 3, 'business', 2081);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5150', 0, 'affordably', '負擔得起地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5150', 1, 'affordability', '可負擔性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5150', 2, 'affordable', '負擔得起的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5150', 3, 'afford', '負擔得起');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5151', NULL, 'grammar', '詞性', 'The company is committed to reducing its ______ impact.', 2, '公司致力於減少對環境的影響。', '所有格 its 與名詞 impact 之間放形容詞。', 'its + 形容詞 + 名詞', 5, NULL, NULL, 3, 'business', 2082);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5151', 0, 'environmentalist', '環保人士');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5151', 1, 'environmentally', '在環境方面');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5151', 2, 'environmental', '環境的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5151', 3, 'environment', '環境');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5152', NULL, 'grammar', '詞性', 'The software upgrade went ______, with no interruption to customer service.', 1, '軟體升級進行得很順利，客服完全沒有中斷。', 'go 在此是不及物動詞「進行」，修飾它用副詞 smoothly。', 'go smoothly = 進行順利', 5, NULL, NULL, 4, 'business', 2083);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5152', 0, 'smoothness', '順暢');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5152', 1, 'smoothly', '順利地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5152', 2, 'smooth', '順利的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5152', 3, 'smoothed', '使平順了');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5153', NULL, 'grammar', '詞性', 'The director asked for a ______ summary of the meeting.', 1, '主任要求一份簡短的會議摘要。', '冠詞 a 與名詞 summary 之間放形容詞。', 'a + 形容詞 + 名詞', 5, NULL, NULL, 3, 'business', 2084);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5153', 0, 'briefly', '簡短地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5153', 1, 'brief', '簡短的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5153', 2, 'briefness', '簡短');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5153', 3, 'briefed', '已聽取簡報的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5154', NULL, 'grammar', '詞性', 'Please note that the parking garage will be closed for ______ this weekend.', 1, '請注意，停車場本週末將因維修保養而關閉。', '介系詞 for 後接名詞，closed for maintenance 是常見公告用語。', 'closed for maintenance = 因維修關閉', 5, NULL, NULL, 4, 'business', 2085);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5154', 0, 'maintainable', '可維護的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5154', 1, 'maintenance', '維修保養');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5154', 2, 'maintain', '維修');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5154', 3, 'maintained', '維修過的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5155', NULL, 'grammar', '詞性', 'The new printer is ______ with most laptops and tablets.', 1, '新印表機與大部分筆電和平板相容。', 'be 動詞後的補語用形容詞，be compatible with 表示「與……相容」。', 'be compatible with = 與……相容', 5, NULL, NULL, 3, 'technology', 2086);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5155', 0, 'compatibles', '相容產品');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5155', 1, 'compatible', '相容的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5155', 2, 'compatibility', '相容性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5155', 3, 'compatibly', '相容地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5156', NULL, 'grammar', '詞性', 'Mr. Brooks spoke ______ about the need to cut operating costs.', 1, '布魯克斯先生坦白地談到削減營運成本的必要。', '修飾動詞 spoke 用副詞 frankly。', '修飾動詞 → 副詞', 5, NULL, NULL, 4, 'business', 2087);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5156', 0, 'franker', '更坦白的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5156', 1, 'frankly', '坦白地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5156', 2, 'frankness', '坦率');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5156', 3, 'frank', '坦白的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5157', NULL, 'grammar', '詞性', 'We appreciate your ______ while the elevators are being repaired.', 0, '電梯維修期間，感謝您的耐心等候。', '所有格 your 後面接名詞。patients 是「病人」，語意不合。', 'appreciate your patience = 感謝您的耐心', 5, NULL, NULL, 3, 'business', 2088);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5157', 0, 'patience', '耐心');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5157', 1, 'patients', '病人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5157', 2, 'patiently', '耐心地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5157', 3, 'patient', '有耐心的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5158', NULL, 'grammar', '詞性', 'The proposal was rejected because the projected costs were ______ high.', 2, '由於預估成本高得令人卻步，提案被否決。', '空格修飾形容詞 high，用副詞 prohibitively，常說 prohibitively expensive / high。', 'prohibitively expensive = 貴到負擔不起', 5, NULL, NULL, 5, 'business', 2089);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5158', 0, 'prohibitive', '過高而令人卻步的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5158', 1, 'prohibition', '禁止');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5158', 2, 'prohibitively', '高得令人卻步地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5158', 3, 'prohibit', '禁止（動詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5159', NULL, 'grammar', '詞性', 'Ms. Lopez gave a ______ presentation on market trends in Southeast Asia.', 1, '羅培茲小姐針對東南亞市場趨勢做了一場全面的簡報。', '冠詞 a 與名詞 presentation 之間放形容詞。comprehension 是「理解力」，與 comprehensive 意思不同，是常見混淆。', 'comprehensive 全面的 vs comprehension 理解', 5, NULL, NULL, 4, 'business', 2090);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5159', 0, 'comprehension', '理解');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5159', 1, 'comprehensive', '全面的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5159', 2, 'comprehend', '理解（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5159', 3, 'comprehensively', '全面地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5160', NULL, 'grammar', '詞性', 'The restaurant was fully ______ for the entire weekend.', 2, '這家餐廳整個週末都被訂滿了。', 'fully 是副詞，後面接過去分詞形容詞 booked，be fully booked 是「客滿」。', 'be fully booked = 全部訂滿', 5, NULL, NULL, 3, 'business', 2091);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5160', 0, 'books', '書');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5160', 1, 'book', '預訂');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5160', 2, 'booked', '訂滿的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5160', 3, 'booking', '預訂（名詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5161', NULL, 'grammar', '詞性', 'The marketing budget was increased ______ to the success of last year''s campaign.', 1, '由於去年活動成功，行銷預算增加了。', 'owing to 是介系詞片語，意思是「由於」，等於 because of。', 'owing to / due to + N = 由於', 5, NULL, NULL, 4, 'business', 2092);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5161', 0, 'owe', '虧欠');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5161', 1, 'owing', '由於');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5161', 2, 'owed', '欠了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5161', 3, 'owner', '擁有者');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5162', NULL, 'grammar', '詞性', 'Each department head is ______ for preparing an annual budget.', 2, '每位部門主管都要負責準備年度預算。', 'be 動詞後要形容詞，be accountable for 表示「為……負責」。', 'be accountable for = 對……負責', 5, NULL, NULL, 3, 'business', 2093);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5162', 0, 'accountably', '負責地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5162', 1, 'accountability', '責任');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5162', 2, 'accountable', '負有責任的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5162', 3, 'account', '帳戶');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5163', NULL, 'grammar', '詞性', 'The device stores data ______, so it can be accessed from anywhere.', 1, '這台裝置以遠端方式儲存資料，所以從任何地方都能存取。', 'stores data 是完整的動詞片語，後面用副詞說明方式。', '動詞 + 受詞 + 副詞', 5, NULL, NULL, 4, 'technology', 2094);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5163', 0, 'remote', '遙遠的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5163', 1, 'remotely', '遠端地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5163', 2, 'remoteness', '遙遠');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5163', 3, 'remoter', '更遠的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5164', NULL, 'grammar', '詞性', 'The hotel offers ______ shuttle service to and from the airport.', 2, '這家飯店提供往返機場的免費接駁服務。', '名詞片語 shuttle service 前面放形容詞 complimentary「免費贈送的」。compliment 是「讚美」，拼法近似要小心。', 'complimentary = 免費的（≠ complementary 互補的）', 5, NULL, NULL, 3, 'business', 2095);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5164', 0, 'complimented', '讚美了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5164', 1, 'complimenting', '讚美中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5164', 2, 'complimentary', '免費的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5164', 3, 'compliment', '讚美');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5165', NULL, 'grammar', '詞性', 'The ______ of the new product line exceeded management''s expectations.', 0, '新產品線的獲利能力超出管理層的預期。', '主詞 The ______ of 要用名詞。profitable 是形容詞、profitably 是副詞、profited 是動詞過去式，只有 profitability 是名詞。', 'the profitability of = ……的獲利能力', 5, NULL, NULL, 4, 'business', 2096);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5165', 0, 'profitability', '獲利能力');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5165', 1, 'profitably', '有利地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5165', 2, 'profited', '獲利了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5165', 3, 'profitable', '有利潤的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5166', NULL, 'grammar', '詞性', 'Our customer service team responds to all inquiries ______.', 2, '我們的客服團隊會迅速回覆所有詢問。', 'responds to all inquiries 已完整，後面用副詞說明方式。', 'respond promptly = 迅速回覆', 5, NULL, NULL, 3, 'business', 2097);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5166', 0, 'promptness', '迅速');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5166', 1, 'prompted', '促使了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5166', 2, 'promptly', '迅速地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5166', 3, 'prompt', '迅速的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5167', NULL, 'grammar', '詞性', 'The new branch manager has an ______ background in retail operations.', 0, '新任分店經理在零售營運方面有豐富的背景。', '冠詞 an 與名詞 background 之間放形容詞；an 後面接母音開頭的 extensive。', 'an extensive background in = 在……有豐富經歷', 5, NULL, NULL, 4, 'business', 2098);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5167', 0, 'extensive', '廣泛的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5167', 1, 'extension', '延長');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5167', 2, 'extend', '延伸');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5167', 3, 'extensively', '廣泛地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5168', NULL, 'grammar', '詞性', 'Interested candidates should send their résumés ______ to the human resources office.', 1, '有興趣的應徵者應直接將履歷寄到人資辦公室。', '修飾動詞 send 用副詞 directly。directive 是名詞「指示」，direction 是「方向」，director 是「主任」。', 'send directly to = 直接寄給', 5, NULL, NULL, 3, 'business', 2099);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5168', 0, 'director', '主任');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5168', 1, 'directly', '直接地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5168', 2, 'direction', '方向');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5168', 3, 'directive', '指示');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5169', NULL, 'grammar', '詞性', 'The company''s ______ to customer service has earned it many loyal clients.', 1, '公司對客戶服務的投入為它贏得許多忠實客戶。', '所有格 The company''s 後接名詞，commitment to 表示「對……的投入」。', 'commitment to + N/V-ing', 5, NULL, NULL, 4, 'business', 2100);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5169', 0, 'committed', '投入的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5169', 1, 'commitment', '承諾；投入');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5169', 2, 'commit', '承諾（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5169', 3, 'committing', '投入中');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5170', NULL, 'grammar', '詞性', 'Workshop participants found the guest speaker very ______.', 0, '研習參加者覺得客座講者非常有學識。', 'find + 受詞 + 形容詞，very 後面放形容詞。', 'find + O + 形容詞', 5, NULL, NULL, 3, 'business', 2101);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5170', 0, 'knowledgeable', '知識豐富的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5170', 1, 'knowledgeably', '博學地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5170', 2, 'know', '知道');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5170', 3, 'knowledge', '知識');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5171', NULL, 'grammar', '詞性', 'Store hours may vary ______ during public holidays.', 0, '國定假日期間，營業時間可能略有不同。', 'vary 是不及物動詞，後面用副詞說明程度。', 'vary slightly = 略有不同', 5, NULL, NULL, 4, 'business', 2102);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5171', 0, 'slightly', '稍微');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5171', 1, 'slight', '輕微的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5171', 2, 'slightness', '輕微');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5171', 3, 'slighted', '被輕視的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5172', NULL, 'grammar', '詞性', 'Despite the economic downturn, the firm remained ______ profitable.', 3, '儘管經濟衰退，這家公司仍一直保持獲利。', 'remain 後面接形容詞 profitable，空格修飾形容詞，用副詞 consistently。', 'remain + 副詞 + 形容詞', 5, NULL, NULL, 5, 'business', 2103);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5172', 0, 'consist', '組成');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5172', 1, 'consistency', '一致性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5172', 2, 'consistent', '一貫的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5172', 3, 'consistently', '一貫地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5173', NULL, 'grammar', '詞性', 'The ______ for the marketing position must have at least three years of experience.', 1, '行銷職位的應徵者必須至少有三年經驗。', '主詞位置要名詞，且「必須有經驗」的是人，所以用 candidate。', '人當主詞 → candidate', 5, NULL, NULL, 3, 'business', 2104);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5173', 0, 'candid', '坦白的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5173', 1, 'candidate', '候選人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5173', 2, 'candidacy', '候選資格');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5173', 3, 'candidly', '坦白地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5174', NULL, 'grammar', '詞性', 'The training manual explains each procedure ______.', 2, '訓練手冊詳盡地說明每一項程序。', 'explains each procedure 已完整，後面用副詞。through 與 thorough 拼法相似但意思不同。', 'thoroughly 徹底地 vs through 穿過', 5, NULL, NULL, 4, 'business', 2105);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5174', 0, 'thoroughness', '周全');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5174', 1, 'thorough', '徹底的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5174', 2, 'thoroughly', '徹底地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5174', 3, 'through', '通過');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5175', NULL, 'grammar', '詞性', 'The new lounge is ______ to all employees on the third floor.', 2, '三樓的新休息室開放給全體員工使用。', 'be 動詞後要形容詞，be accessible to 表示「可供……使用」。access 是名詞或動詞。', 'be accessible to = 可供……使用', 5, NULL, NULL, 3, 'business', 2106);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5175', 0, 'accessibility', '可及性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5175', 1, 'accessibly', '易於接近地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5175', 2, 'accessible', '可使用的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5175', 3, 'access', '使用權');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5176', NULL, 'grammar', '詞性', 'The plant manager made several ______ to improve worker safety.', 1, '廠長提出了幾項改善工人安全的建議。', 'several 後接可數名詞複數。', 'several + 複數名詞', 5, NULL, NULL, 4, 'business', 2107);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5176', 0, 'recommend', '建議（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5176', 1, 'recommendations', '建議');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5176', 2, 'recommended', '推薦的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5176', 3, 'recommending', '推薦中');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5177', NULL, 'grammar', '詞性', 'Travelers should arrive at the airport two hours before ______.', 1, '旅客應在起飛前兩小時抵達機場。', '介系詞 before 後接名詞或動名詞；此處名詞 departure 最自然。', 'before departure = 出發前', 5, NULL, NULL, 3, 'travel', 2108);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5177', 0, 'departing', '即將出發的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5177', 1, 'departure', '出發');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5177', 2, 'depart', '出發（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5177', 3, 'departed', '已離開的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5178', NULL, 'grammar', '詞性', 'The quarterly earnings were ______ lower than analysts had predicted.', 0, '季度盈餘略低於分析師預測。', '修飾比較級 lower 用副詞。', 'marginally lower = 略低', 5, NULL, NULL, 4, 'business', 2109);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5178', 0, 'marginally', '稍微地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5178', 1, 'margins', '利潤率（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5178', 2, 'marginal', '些微的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5178', 3, 'margin', '邊緣；利潤率');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5179', NULL, 'grammar', '詞性', 'Ms. Grant is known for her ______ leadership style.', 1, '格蘭特小姐以合作型的領導風格著稱。', '所有格 her 與名詞 leadership style 之間放形容詞。', 'her + 形容詞 + 名詞', 5, NULL, NULL, 3, 'business', 2110);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5179', 0, 'collaboration', '合作（名詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5179', 1, 'collaborative', '合作的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5179', 2, 'collaboratively', '合作地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5179', 3, 'collaborate', '合作（動詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5180', NULL, 'grammar', '詞性', 'All products are ______ inspected before they leave the factory.', 3, '所有產品出廠前都經過嚴格檢驗。', '被動語態 are inspected 中間修飾動詞用副詞。', 'be + 副詞 + p.p.', 5, NULL, NULL, 4, 'business', 2111);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5180', 0, 'rigor', '嚴謹');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5180', 1, 'rigorous', '嚴格的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5180', 2, 'rigors', '艱苦');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5180', 3, 'rigorously', '嚴格地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5181', NULL, 'grammar', '詞性', 'The company held a party in ______ of its 50th anniversary.', 0, '公司舉辦派對慶祝創立 50 週年。', 'in ______ of 中間放名詞，in celebration of 是固定片語。', 'in celebration of = 為了慶祝', 5, NULL, NULL, 3, 'business', 2112);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5181', 0, 'celebration', '慶祝');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5181', 1, 'celebratory', '慶祝的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5181', 2, 'celebrate', '慶祝（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5181', 3, 'celebrated', '著名的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5182', NULL, 'grammar', '詞性', 'Ms. Webb''s research was ______ to the development of the new medication.', 0, '韋伯小姐的研究在新藥開發上起了關鍵作用。', 'be 動詞後要形容詞，be instrumental in / to 表示「起重要作用」。', 'be instrumental in/to = 起關鍵作用', 5, NULL, NULL, 5, 'business', 2113);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5182', 0, 'instrumental', '起關鍵作用的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5182', 1, 'instrumentally', '作為手段地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5182', 2, 'instrument', '儀器');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5182', 3, 'instruments', '儀器（複數）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5183', NULL, 'grammar', '連接詞', 'The board will vote on the proposal ______ the financial review is complete.', 1, '財務審查一完成，董事會就會對提案表決。', '空格連接兩個子句，需要連接詞；once 當連接詞意思是「一旦……就」。', 'once + 子句 = 一旦', 5, NULL, NULL, 4, 'business', 2114);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5183', 0, 'one', '一');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5183', 1, 'once', '一旦');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5183', 2, 'only', '只');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5183', 3, 'ones', '那些');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5184', NULL, 'grammar', '詞性', 'We are ______ seeking volunteers for the community clean-up event.', 1, '我們目前正在招募社區清掃活動的志工。', '進行式 are seeking 中間放副詞 currently。currency 是「貨幣」，常見混淆。', 'be currently V-ing = 目前正在', 5, NULL, NULL, 3, 'business', 2115);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5184', 0, 'current', '目前的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5184', 1, 'currently', '目前');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5184', 2, 'currency', '貨幣');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5184', 3, 'currents', '水流');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5185', NULL, 'grammar', '詞性', 'Mr. Hale''s report provides a ______ analysis of last year''s spending.', 1, '黑爾先生的報告對去年的支出做了詳細分析。', '冠詞 a 與名詞 analysis 之間要放形容詞，過去分詞 detailed 當形容詞「詳細的」。', 'a detailed analysis = 詳細分析', 5, NULL, NULL, 4, 'business', 2116);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5185', 0, 'detailing', '詳述');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5185', 1, 'detailed', '詳細的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5185', 2, 'details', '細節（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5185', 3, 'detail', '細節');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5186', NULL, 'grammar', '詞性', 'The new filing system has made our office much more ______.', 1, '新的歸檔系統讓我們辦公室更有條理。', 'make + 受詞 + 形容詞，more 後面放形容詞 organized。', 'make + O + 形容詞', 5, NULL, NULL, 3, 'business', 2117);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5186', 0, 'organize', '整理');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5186', 1, 'organized', '有條理的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5186', 2, 'organization', '組織');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5186', 3, 'organizer', '整理者');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5187', NULL, 'grammar', '詞性', 'The cost of raw materials has risen ______ over the past year.', 0, '過去一年原物料成本急劇上升。', 'rise 是不及物動詞，後面用副詞說明幅度。', 'rise sharply = 急劇上升', 5, NULL, NULL, 4, 'business', 2118);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5187', 0, 'sharply', '急劇地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5187', 1, 'sharp', '急劇的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5187', 2, 'sharpen', '使銳利');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5187', 3, 'sharpness', '銳利');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5188', NULL, 'grammar', '詞性', 'Please read the ______ terms carefully before signing the lease.', 1, '簽租約前，請仔細閱讀以下條款。', 'the 與名詞 terms 之間放形容詞，following 當形容詞表示「以下的」。', 'the following + N = 以下的……', 5, NULL, NULL, 3, 'business', 2119);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5188', 0, 'followed', '跟隨了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5188', 1, 'following', '以下的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5188', 2, 'follow', '跟隨');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5188', 3, 'follower', '追隨者');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5189', NULL, 'grammar', '詞性', 'The company provides ______ training for all new employees.', 2, '公司為所有新進員工提供完整的訓練。', '空格修飾名詞 training，用形容詞。extent 是名詞「程度」。', 'extensive training = 完整訓練', 5, NULL, NULL, 4, 'business', 2120);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5189', 0, 'extend', '延長');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5189', 1, 'extent', '程度');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5189', 2, 'extensive', '廣泛的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5189', 3, 'extensively', '廣泛地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5190', NULL, 'grammar', '詞性', 'Mr. Ford''s ______ as a sales representative begins next Monday.', 3, '福特先生下週一開始擔任業務代表。', '所有格 Mr. Ford''s 後接名詞。employer 是「雇主」，與 Mr. Ford 擔任業務代表語意不合。', 'employment 受雇 vs employer 雇主 vs employee 員工', 5, NULL, NULL, 3, 'business', 2121);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5190', 0, 'employed', '受雇的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5190', 1, 'employ', '雇用');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5190', 2, 'employer', '雇主');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5190', 3, 'employment', '受雇');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5191', NULL, 'grammar', '詞性', 'The two firms'' merger plans were announced ______ on Tuesday.', 1, '兩家公司的合併計畫於週二同時宣布。', '修飾被動動詞 were announced 用副詞。', '副詞修飾動詞', 5, NULL, NULL, 5, 'business', 2122);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5191', 0, 'simulate', '模擬');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5191', 1, 'simultaneously', '同時地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5191', 2, 'simultaneous', '同時的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5191', 3, 'simultaneity', '同時性');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5192', NULL, 'grammar', '詞性', 'Our goal is to make the online ordering process as ______ as possible.', 2, '我們的目標是讓線上訂購流程盡可能簡單。', 'make + O + 形容詞，as ______ as 中間在此要放形容詞補語。', 'as + 形容詞 + as possible', 5, NULL, NULL, 4, 'business', 2123);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5192', 0, 'simply', '簡單地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5192', 1, 'simplify', '簡化');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5192', 2, 'simple', '簡單的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5192', 3, 'simplicity', '簡單');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5193', NULL, 'grammar', '詞性', 'The workshop will focus on ______ communication in the workplace.', 3, '研習將聚焦在職場上的有效溝通。', '介系詞 on 後接名詞片語，空格修飾名詞 communication，用形容詞。', 'effective communication = 有效溝通', 5, NULL, NULL, 3, 'business', 2124);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5193', 0, 'effectively', '有效地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5193', 1, 'effect', '效果');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5193', 2, 'effectiveness', '有效性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5193', 3, 'effective', '有效的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5194', NULL, 'grammar', '詞性', 'The company has ______ expanded its operations into three new countries.', 2, '公司已成功將業務擴展到三個新國家。', '完成式 has expanded 中間放副詞。', 'have + 副詞 + p.p.', 5, NULL, NULL, 4, 'business', 2125);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5194', 0, 'success', '成功');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5194', 1, 'successful', '成功的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5194', 2, 'successfully', '成功地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5194', 3, 'succeed', '成功（動詞）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5195', NULL, 'grammar', '詞性', 'The ______ of the parking lot will begin in early May.', 1, '停車場的擴建工程將在五月初開始。', '主詞位置 The ______ of 用名詞。', 'the expansion of = ……的擴建', 5, NULL, NULL, 3, 'business', 2126);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5195', 0, 'expanded', '擴大的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5195', 1, 'expansion', '擴建');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5195', 2, 'expansive', '遼闊的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5195', 3, 'expand', '擴大');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5196', NULL, 'grammar', '詞性', 'The museum''s new exhibit is ______ popular with young visitors.', 1, '博物館的新展覽特別受到年輕參觀者歡迎。', '修飾形容詞 popular 用副詞。', 'particularly + 形容詞 = 特別……', 5, NULL, NULL, 4, 'business', 2127);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5196', 0, 'particularity', '特殊性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5196', 1, 'particularly', '特別地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5196', 2, 'particulars', '細節');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5196', 3, 'particular', '特別的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5197', NULL, 'grammar', '詞性', 'Ms. Yoon''s ______ handling of the crisis prevented further losses.', 3, '尹小姐果斷處理危機，避免了更多損失。', '所有格 Ms. Yoon''s 與名詞 handling 之間放形容詞。', '所有格 + 形容詞 + 名詞（handling 當名詞）', 5, NULL, NULL, 5, 'business', 2128);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5197', 0, 'decision', '決定');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5197', 1, 'decide', '決定（動詞）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5197', 2, 'decisively', '果斷地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5197', 3, 'decisive', '果斷的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5198', NULL, 'grammar', '詞性', 'The restaurant''s chef uses only ______ ingredients.', 0, '這家餐廳的主廚只使用新鮮食材。', '空格修飾名詞 ingredients，用形容詞。freshly 修飾過去分詞，如 freshly baked。', 'fresh ingredients；freshly + p.p.', 5, NULL, NULL, 3, 'business', 2129);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5198', 0, 'fresh', '新鮮的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5198', 1, 'freshness', '新鮮度');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5198', 2, 'freshly', '新鮮地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5198', 3, 'freshen', '使清新');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5199', NULL, 'grammar', '詞性', 'Mr. Lin will ______ the results of the customer survey at Friday''s meeting.', 0, '林先生將在週五的會議上總結顧客調查的結果。', '助動詞 will 後接原形動詞。', 'will + 原形動詞', 5, NULL, NULL, 4, 'business', 2130);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5199', 0, 'summarize', '總結');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5199', 1, 'summarily', '立即地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5199', 2, 'summaries', '摘要（複數）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5199', 3, 'summary', '摘要');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5200', NULL, 'grammar', '詞性', 'The firm is looking for an ______ person to manage its social media accounts.', 0, '公司正在找一位充滿活力的人來管理社群媒體帳號。', '冠詞 an 與名詞 person 之間放形容詞。', 'an + 形容詞 + 名詞', 5, NULL, NULL, 3, 'business', 2131);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5200', 0, 'energetic', '充滿活力的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5200', 1, 'energy', '精力');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5200', 2, 'energize', '使有活力');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5200', 3, 'energetically', '充滿活力地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N5201', NULL, 'grammar', '詞性', 'Our sales team ______ exceeded its target for the third quarter.', 2, '我們的業務團隊輕鬆超越了第三季目標。', '主詞與動詞 exceeded 之間放副詞修飾動詞。', '主詞 + 副詞 + 動詞', 5, NULL, NULL, 4, 'business', 2132);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5201', 0, 'ease', '輕鬆');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5201', 1, 'easy', '容易的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5201', 2, 'easily', '輕鬆地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N5201', 3, 'easier', '更容易的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6001', 'N6-01', 'reading', 'Part 6・文法', '空格 (1)：employees who normally park in the north lot ______ to use the overflow lot', 2, '在此期間，平常停在北側停車場的員工請改用卡佛街的臨時停車場。', '主詞 employees 是「被要求」的一方，用被動 are asked；句子缺主要動詞，to ask 與 asking 都不是限定動詞。', 'be asked to V = 被要求做', 6, 'Part 6 段落填空・第 1/4 題', 1, 3, 'business', 2133);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6001', 0, 'to ask', '去要求');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6001', 1, 'have asked', '已要求');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6001', 2, 'are asked', '被要求');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6001', 3, 'asking', '要求');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6002', 'N6-01', 'reading', 'Part 6・句子插入', '空格 (2)：哪一句最適合放在此處？', 2, '接駁車車程約五分鐘。', '前一句介紹接駁車，補充車程最自然。訪客停北側和公告「北側關閉」矛盾，其他兩句與段落無關。', '句子插入：與前後句同一主題且不矛盾', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'business', 2134);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6002', 0, 'Visitors may park in the north lot.', '訪客可以停在北側停車場。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6002', 1, 'Please submit your timesheets on Friday.', '請在週五繳交工時表。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6002', 2, 'The ride takes approximately five minutes.', '車程大約五分鐘。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6002', 3, 'The north lot was built in 1998.', '北側停車場建於 1998 年。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6003', 'N6-01', 'reading', 'Part 6・單字', '空格 (3)：we appreciate your ______.', 0, '我們理解這可能造成不便，感謝您的配合。', 'appreciate your cooperation 是公告結尾的固定說法。', 'appreciate your cooperation', 6, 'Part 6 段落填空・第 3/4 題', 3, 3, 'business', 2135);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6003', 0, 'cooperation', '配合');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6003', 1, 'consumption', '消費');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6003', 2, 'construction', '建設');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6003', 3, 'competition', '競爭');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6004', 'N6-01', 'reading', 'Part 6・連接詞', '空格 (4)：______ the project is completed, the north lot will have brighter lighting...', 3, '工程完成後，北側停車場將有更亮的照明和多三十個車位。', '空格後是完整子句，需要連接詞，Once 表示「一旦完成」。Despite 和 During 是介系詞，Instead 是副詞。', 'once + 子句', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'business', 2136);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6004', 0, 'Despite', '儘管');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6004', 1, 'Instead', '相反地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6004', 2, 'During', '在……期間');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6004', 3, 'Once', '一旦');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6005', 'N6-02', 'reading', 'Part 6・單字', '空格 (1)：the Ashford ceramic table lamp, is ______ out of stock.', 3, '您購買的其中一項商品艾許佛陶瓷檯燈目前暫時缺貨。', '後文說三週後會到貨，所以是「暫時」缺貨，不是永久。', 'temporarily out of stock = 暫時缺貨', 6, 'Part 6 段落填空・第 1/4 題', 1, 3, 'shopping', 2137);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6005', 0, 'permanently', '永久地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6005', 1, 'previously', '先前地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6005', 2, 'frequently', '經常地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6005', 3, 'temporarily', '暫時地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6006', 'N6-02', 'reading', 'Part 6・句子插入', '空格 (2)：哪一句最適合放在此處？', 3, '您應該會在三到五個工作天內收到。', '前一句說其他商品今早已寄出，接著說明預計到貨時間最連貫。', '寄出 → 預計到貨', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'shopping', 2138);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6006', 0, 'We hope you enjoyed your stay with us.', '希望您住得愉快。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6006', 1, 'Our store hours have recently changed.', '我們最近更改了營業時間。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6006', 2, 'The lamp is available in three colors.', '檯燈有三種顏色。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6006', 3, 'You should receive them within three to five business days.', '您應會在三到五個工作天內收到。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6007', 'N6-02', 'reading', 'Part 6・單字', '空格 (3)：we will ship the lamp at no additional ______ to you.', 0, '我們會免費為您寄送檯燈，不另收費。', 'at no additional cost 是固定片語「不另外收費」。', 'at no additional cost', 6, 'Part 6 段落填空・第 3/4 題', 3, 4, 'shopping', 2139);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6007', 0, 'cost', '費用');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6007', 1, 'price', '價格');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6007', 2, 'value', '價值');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6007', 3, 'amount', '數量');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6008', 'N6-02', 'reading', 'Part 6・連接詞', '空格 (4)：______, simply reply to this e-mail and let us know which option you prefer.', 1, '無論哪一種選擇，只要回覆這封信告訴我們您的偏好即可。', '前面列了兩個選項，接著說「不管選哪個都請回信」，用 In either case。', 'in either case = 兩種情況都', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'shopping', 2140);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6008', 0, 'For instance', '例如');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6008', 1, 'In either case', '無論哪一種情況');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6008', 2, 'As a result', '因此');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6008', 3, 'In contrast', '相對地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6009', 'N6-03', 'reading', 'Part 6・時態', '空格 (1)：where he ______ the company''s digital advertising division for the past six years.', 2, '門德斯先生來自 Altavista Media，過去六年他在那裡領導數位廣告部門。', 'for the past six years 表示到現在為止持續的期間，用現在完成式。', 'for the past + 期間 → 現在完成式', 6, 'Part 6 段落填空・第 1/4 題', 1, 4, 'business', 2141);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6009', 0, 'leads', '領導');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6009', 1, 'will lead', '將領導');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6009', 2, 'has led', '一直領導');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6009', 3, 'is leading', '正在領導');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6010', 'N6-03', 'reading', 'Part 6・文法', '空格 (2)：Mr. Mendez will be responsible for ______ all of our marketing campaigns', 0, '門德斯先生將負責監督我們所有的行銷活動。', '介系詞 for 後接動名詞，且與後面的 managing 對稱。', 'be responsible for + V-ing', 6, 'Part 6 段落填空・第 2/4 題', 2, 3, 'business', 2142);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6010', 0, 'overseeing', '監督');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6010', 1, 'oversaw', '監督了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6010', 2, 'oversee', '監督（原形）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6010', 3, 'overseen', '被監督的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6011', 'N6-03', 'reading', 'Part 6・句子插入', '空格 (3)：哪一句最適合放在此處？', 2, '他將直接向我報告。', '本段在描述他的職責與工作方式，說明他的匯報對象最自然。接待會還沒舉行，不能說已經成功；3 月 17 日是他到職日，不會休息。', '句子插入：時態與事實要一致', 6, 'Part 6 段落填空・第 3/4 題', 3, 5, 'business', 2143);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6011', 0, 'The reception was a great success.', '接待會非常成功。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6011', 1, 'Altavista Media was founded in Spain.', 'Altavista Media 創立於西班牙。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6011', 2, 'He will report directly to me.', '他將直接向我報告。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6011', 3, 'Our office will be closed on March 17.', '我們辦公室 3 月 17 日休息。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6012', 'N6-03', 'reading', 'Part 6・單字', '空格 (4)：I hope you will all be able to ______.', 1, '希望大家都能出席。', '邀請大家參加接待會，用 attend。', 'attend = 出席', 6, 'Part 6 段落填空・第 4/4 題', 4, 3, 'business', 2144);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6012', 0, 'attract', '吸引');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6012', 1, 'attend', '出席');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6012', 2, 'afford', '負擔');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6012', 3, 'arrange', '安排');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6013', 'N6-04', 'reading', 'Part 6・單字', '空格 (1)：The program runs from June 15 to August 15, and ______ is free.', 3, '活動從 6 月 15 日到 8 月 15 日，報名免費。', '參加活動「報名免費」用 registration。', 'registration is free = 免費報名', 6, 'Part 6 段落填空・第 1/4 題', 1, 3, 'community', 2145);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6013', 0, 'recognition', '認可');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6013', 1, 'regulation', '規定');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6013', 2, 'reservation', '預約');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6013', 3, 'registration', '報名');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6014', 'N6-04', 'reading', 'Part 6・代名詞指涉', '空格 (2)：______ who reach their goal will receive a certificate', 2, '達成目標的人將獲得一張證書和角落咖啡館的免費飲料券。', 'Those who 表示「……的人」，當主詞。', 'those who = ……的人', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'community', 2146);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6014', 0, 'Them', '他們（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6014', 1, 'Theirs', '他們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6014', 2, 'Those', '那些人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6014', 3, 'These', '這些');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6015', 'N6-04', 'reading', 'Part 6・句子插入', '空格 (3)：哪一句最適合放在此處？', 1, '樂趣還不只這樣。', '前段講完成目標的獎勵，後面再介紹慶祝活動，用「還不只這樣」承上啟下。圖書館八月休館與 8 月 22 日的活動矛盾。', '承上啟下的過渡句', 6, 'Part 6 段落填空・第 3/4 題', 3, 4, 'community', 2147);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6015', 0, 'Books must be returned within two weeks.', '書必須在兩週內歸還。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6015', 1, 'The fun does not end there.', '樂趣還不只這樣。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6015', 2, 'The café opens at seven a.m.', '咖啡館早上七點開門。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6015', 3, 'The library will be closed in August.', '圖書館八月休館。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6016', 'N6-04', 'reading', 'Part 6・單字', '空格 (4)：we hope to ______ that number this year.', 1, '去年有超過 800 人參加，我們希望今年人數更多。', '希望參加人數超越去年，用 exceed。', 'exceed a number = 超過某數字', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'community', 2148);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6016', 0, 'reduce', '減少');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6016', 1, 'exceed', '超過');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6016', 2, 'repeat', '重複');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6016', 3, 'divide', '分割');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6017', 'N6-05', 'reading', 'Part 6・單字', '空格 (1)：several features that our customers have ______ requested', 1, '此次更新包含客戶經常要求的幾項功能。', '「客戶經常要求的功能」最合理，barely 和 reluctantly 語意不合。', 'frequently requested = 經常被要求', 6, 'Part 6 段落填空・第 1/4 題', 1, 4, 'technology', 2149);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6017', 0, 'formerly', '以前');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6017', 1, 'frequently', '經常');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6017', 2, 'barely', '幾乎沒有');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6017', 3, 'reluctantly', '勉強地');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6018', 'N6-05', 'reading', 'Part 6・連接詞', '空格 (2)：______, you will not need to take any action.', 1, '更新會自動安裝，因此您不需要做任何動作。', '前句「自動安裝」是原因，後句「不需動作」是結果，用 Therefore。', '因果 → Therefore', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'technology', 2150);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6018', 0, 'Similarly', '同樣地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6018', 1, 'Therefore', '因此');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6018', 2, 'Otherwise', '否則');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6018', 3, 'Nevertheless', '儘管如此');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6019', 'N6-05', 'reading', 'Part 6・句子插入', '空格 (3)：哪一句最適合放在此處？', 0, '建議您在那之前儲存您的工作。', '前一句說系統將停止使用兩小時，提醒先存檔最合理。', '句子插入：針對前一句的提醒', 6, 'Part 6 段落填空・第 3/4 題', 3, 5, 'technology', 2151);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6019', 0, 'We recommend saving your work before then.', '建議您在那之前儲存工作。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6019', 1, 'Please renew your subscription today.', '請今天就續訂。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6019', 2, 'The software was first released ten years ago.', '軟體在十年前首次推出。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6019', 3, 'Our office is located downtown.', '我們辦公室在市中心。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6020', 'N6-05', 'reading', 'Part 6・代名詞指涉', '空格 (4)：______ can be found in the Help section of our website.', 2, '這些影片可在我們網站的說明區找到。', '指前一句的 a series of short video tutorials，複數主詞用 They。', '代名詞要與前面名詞的單複數一致', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'technology', 2152);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6020', 0, 'Theirs', '它們的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6020', 1, 'Them', '它們（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6020', 2, 'They', '它們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6020', 3, 'It', '它');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6021', 'N6-06', 'reading', 'Part 6・比較級', '空格 (1)：If you expect to arrive ______ than 10:00 p.m.', 1, '若您預計在晚上十點後抵達，請告知我們以便保留房間。', '後面有 than，用比較級 later。lately 是「最近」，不是 late 的副詞比較。', 'later than = 晚於', 6, 'Part 6 段落填空・第 1/4 題', 1, 3, 'travel', 2153);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6021', 0, 'late', '晚');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6021', 1, 'later', '較晚');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6021', 2, 'lately', '最近');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6021', 3, 'latest', '最晚');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6022', 'N6-06', 'reading', 'Part 6・句子插入', '空格 (2)：哪一句最適合放在此處？', 1, '地下停車場每日收費提供停車。', '這段在說明抵達相關事項，補充停車資訊合理。泳池冬季關閉與下一段說可使用泳池矛盾；住宿還沒開始，不能說希望住得愉快。', '句子插入：與後文不矛盾', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'travel', 2154);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6022', 0, 'Your flight has been canceled.', '您的航班已取消。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6022', 1, 'Parking is available in our underground garage for a daily fee.', '地下停車場每日收費提供停車。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6022', 2, 'We hope you enjoyed your stay.', '希望您住得愉快。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6022', 3, 'The pool is closed for the winter.', '游泳池冬季關閉。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6023', 'N6-06', 'reading', 'Part 6・單字', '空格 (3)：Breakfast ... is ______ in your room rate.', 1, '早餐每天在海景咖啡館供應，並已包含在房價中。', 'be included in 表示「包含在……裡」。', 'be included in the rate = 含在價格內', 6, 'Part 6 段落填空・第 3/4 題', 3, 3, 'travel', 2155);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6023', 0, 'informed', '通知');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6023', 1, 'included', '包含');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6023', 2, 'involved', '涉及');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6023', 3, 'invited', '邀請');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6024', 'N6-06', 'reading', 'Part 6・單字', '空格 (4)：______ made after that time will be charged for one night.', 0, '在那之後才取消的，將收取一晚房費。', '前一句說取消要在 48 小時前，所以之後的取消會被收費。', '上下文判斷：cancel → cancellations', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'travel', 2156);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6024', 0, 'Cancellations', '取消');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6024', 1, 'Payments', '付款');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6024', 2, 'Reservations', '預訂');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6024', 3, 'Arrivals', '抵達');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6025', 'N6-07', 'reading', 'Part 6・單字', '空格 (1)：The successful candidate will ______ a team of approximately twenty workers', 2, '錄取者將督導晚班約二十名員工。', '職位是 supervisor，管理團隊用 supervise。', 'supervise a team = 督導團隊', 6, 'Part 6 段落填空・第 1/4 題', 1, 3, 'business', 2157);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6025', 0, 'apply', '申請');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6025', 1, 'resign', '辭職');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6025', 2, 'supervise', '督導');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6025', 3, 'retire', '退休');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6026', 'N6-07', 'reading', 'Part 6・句子插入', '空格 (2)：哪一句最適合放在此處？', 2, '主管也將負責訓練新員工。', '本段列出職責，補充另一項職責最自然。職位已補滿與徵才廣告矛盾。', '句子插入：延續列舉', 6, 'Part 6 段落填空・第 2/4 題', 2, 5, 'business', 2158);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6026', 0, 'The position has been filled.', '職位已經補滿。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6026', 1, 'Customers can track packages online.', '顧客可以線上追蹤包裹。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6026', 2, 'The supervisor will also train new employees.', '主管也負責訓練新員工。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6026', 3, 'The warehouse was sold last year.', '倉庫去年賣掉了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6027', 'N6-07', 'reading', 'Part 6・形容詞', '空格 (3)：Familiarity with inventory management software is ______ but not required.', 2, '熟悉庫存管理軟體者優先，但非必要。', 'preferred but not required 是徵才廣告的固定說法「加分但非必要」。', 'preferred but not required', 6, 'Part 6 段落填空・第 3/4 題', 3, 4, 'business', 2159);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6027', 0, 'presented', '被呈現的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6027', 1, 'prevented', '被阻止的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6027', 2, 'preferred', '優先考慮的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6027', 3, 'prepared', '準備好的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6028', 'N6-07', 'reading', 'Part 6・連接詞', '空格 (4)：______ interested candidates should submit a résumé', 2, '所有有興趣的應徵者應在 6 月 30 日前透過徵才頁面提交履歷和求職信。', 'candidates 是複數，用 All；every 和 each 後面接單數名詞，much 修飾不可數。', 'all + 複數名詞', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'business', 2160);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6028', 0, 'Each', '每個');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6028', 1, 'Much', '很多');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6028', 2, 'All', '所有');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6028', 3, 'Every', '每個');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6029', 'N6-08', 'reading', 'Part 6・片語', '空格 (1)：The new restaurant, called Saffron House, will ______ in dishes from North Africa', 0, '新餐廳名為 Saffron House，將專門提供北非與中東料理。', 'specialize in 表示「專門做……」。', 'specialize in = 專精於', 6, 'Part 6 段落填空・第 1/4 題', 1, 4, 'dining', 2161);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6029', 0, 'specialize', '專精');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6029', 1, 'specify', '具體說明');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6029', 2, 'spend', '花費');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6029', 3, 'speculate', '推測');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6030', 'N6-08', 'reading', 'Part 6・句子插入', '空格 (2)：哪一句最適合放在此處？', 2, '許多食譜來自她的祖母。', '前面引述她想做從小吃的料理，補充食譜來自祖母最連貫。', '句子插入：延續前一句的主題', 6, 'Part 6 段落填空・第 2/4 題', 2, 5, 'dining', 2162);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6030', 0, 'The restaurant closed in 2019.', '餐廳在 2019 年關閉。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6030', 1, 'Tickets are available at the door.', '門票可在入口購買。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6030', 2, 'Many of the recipes come from her grandmother.', '許多食譜來自她的祖母。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6030', 3, 'The weather in Portland is mild.', '波特蘭氣候溫和。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6031', 'N6-08', 'reading', 'Part 6・連接詞', '空格 (3)：Reservations can be made online beginning May 1, ______ walk-in guests are also welcome.', 2, '5 月 1 日起可上網訂位，不過也歡迎現場候位的客人。', '前句說可訂位，後句說不訂位也歡迎，是讓步語氣，用 although。', '對比/讓步 → although', 6, 'Part 6 段落填空・第 3/4 題', 3, 4, 'dining', 2163);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6031', 0, 'so', '所以');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6031', 1, 'unless', '除非');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6031', 2, 'although', '雖然');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6031', 3, 'because', '因為');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6032', 'N6-08', 'reading', 'Part 6・形容詞', '空格 (4)：with its ______ menu and staff.', 3, 'Olive & Thyme 將繼續在 Burnside 街現址營業，菜單與員工不變。', 'continue to operate 表示維持原樣，existing 是「現有的」。', 'existing = 現有的', 6, 'Part 6 段落填空・第 4/4 題', 4, 3, 'dining', 2164);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6032', 0, 'exciting', '令人興奮的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6032', 1, 'exited', '離開的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6032', 2, 'exhausted', '疲憊的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6032', 3, 'existing', '現有的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6033', 'N6-09', 'reading', 'Part 6・句子插入', '空格 (1)：哪一句最適合放在此處？', 2, '該日期之後收到的紙本表格將被退回。', '前一句說不再接受紙本，接著說明收到紙本的處理方式最連貫。', '句子插入：補充前一句的規定', 6, 'Part 6 段落填空・第 1/4 題', 1, 5, 'business', 2165);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6033', 0, 'Please submit your vacation requests early.', '請提早申請休假。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6033', 1, 'The finance office is moving to the third floor.', '財務部將搬到三樓。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6033', 2, 'Any paper forms received after that date will be returned.', '該日後收到的紙本表格將被退回。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6033', 3, 'Employees will receive a raise in July.', '員工七月將加薪。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6034', 'N6-09', 'reading', 'Part 6・介系詞', '空格 (2)：We expect this change to reduce processing time ______ nearly half.', 3, '我們預計這項改變能讓處理時間減少近一半。', '表示增減的幅度用 by，reduce by half 是「減半」。', 'increase / reduce by + 幅度', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'business', 2166);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6034', 0, 'with', '和');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6034', 1, 'of', '的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6034', 2, 'at', '在');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6034', 3, 'by', '減少了（幅度）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6035', 'N6-09', 'reading', 'Part 6・名詞', '空格 (3)：A detailed user guide has also been posted on the company intranet for your ______.', 2, '詳細的使用手冊也已放在公司內網供您參考。', 'for your reference 是固定說法「供您參考」。', 'for your reference', 6, 'Part 6 段落填空・第 3/4 題', 3, 3, 'business', 2167);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6035', 0, 'referral', '轉介');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6035', 1, 'refusal', '拒絕');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6035', 2, 'reference', '參考');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6035', 3, 'reflection', '反射');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6036', 'N6-09', 'reading', 'Part 6・文法', '空格 (4)：Questions about the new system should be ______ to Paula Reyes', 2, '關於新系統的問題請洽財務部的 Paula Reyes。', 'should be + p.p. 被動語態，direct questions to 表示「把問題提給某人」。', 'questions should be directed to = 問題請洽', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'business', 2168);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6036', 0, 'directing', '引導中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6036', 1, 'directly', '直接地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6036', 2, 'directed', '提交；轉給');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6036', 3, 'direction', '方向');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6037', 'N6-10', 'reading', 'Part 6・單字', '空格 (1)：allow us to see more patients and ______ waiting times.', 1, '新大樓讓我們能看更多病人並縮短候診時間。', '搬到更大的地方應是縮短等候時間。', 'shorten waiting times', 6, 'Part 6 段落填空・第 1/4 題', 1, 3, 'health', 2169);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6037', 0, 'widen', '加寬');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6037', 1, 'shorten', '縮短');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6037', 2, 'lengthen', '延長');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6037', 3, 'deepen', '加深');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6038', 'N6-10', 'reading', 'Part 6・句子插入', '空格 (2)：哪一句最適合放在此處？', 1, '您不需要更新我們的聯絡資訊。', '前一句說電話、信箱不變，接著說不用更新聯絡資料最自然。永久關閉與搬遷矛盾。', '句子插入：延續前句的結論', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'health', 2170);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6038', 0, 'Please pay your bill online.', '請線上繳費。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6038', 1, 'You do not need to update your contact information for us.', '您不需要更新我們的聯絡資訊。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6038', 2, 'Our clinic will close permanently.', '本診所將永久關閉。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6038', 3, 'We are hiring new nurses.', '我們正在招募護理師。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6039', 'N6-10', 'reading', 'Part 6・副詞', '空格 (3)：you can pick up prescriptions ______ after your appointment.', 1, '一樓新增了藥局，您看診後可以立刻領藥。', 'right after 是「緊接在……之後」。', 'right after = 緊接著', 6, 'Part 6 段落填空・第 3/4 題', 3, 4, 'health', 2171);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6039', 0, 'very', '非常');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6039', 1, 'right', '立刻');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6039', 2, 'too', '太');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6039', 3, 'such', '如此');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6040', 'N6-10', 'reading', 'Part 6・動名詞', '空格 (4)：We look forward to ______ you at our new home.', 3, '期待在新家迎接您。', 'look forward to 的 to 是介系詞，後接動名詞。', 'look forward to + V-ing', 6, 'Part 6 段落填空・第 4/4 題', 4, 3, 'health', 2172);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6040', 0, 'be welcomed', '被歡迎');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6040', 1, 'welcomed', '歡迎了');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6040', 2, 'welcome', '歡迎（原形）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6040', 3, 'welcoming', '歡迎');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6041', 'N6-11', 'reading', 'Part 6・副詞', '空格 (1)：the air conditioning in your room was not working ______ during your visit.', 0, '很遺憾得知您住宿期間房間冷氣運作不正常。', '修飾動詞 working 用副詞 properly。', 'work properly = 正常運作', 6, 'Part 6 段落填空・第 1/4 題', 1, 4, 'business', 2173);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6041', 0, 'properly', '正常地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6041', 1, 'property', '財產');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6041', 2, 'proper', '適當的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6041', 3, 'propriety', '得體');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6042', 'N6-11', 'reading', 'Part 6・文法', '空格 (2)：the unit in Room 412 has since been ______.', 1, '412 號房的冷氣之後已修好。', 'has been + p.p. 現在完成被動。', 'have been + p.p.', 6, 'Part 6 段落填空・第 2/4 題', 2, 4, 'business', 2174);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6042', 0, 'repairing', '修理中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6042', 1, 'repaired', '被修好');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6042', 2, 'repairs', '修理（第三人稱）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6042', 3, 'repair', '修理（原形）');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6043', 'N6-11', 'reading', 'Part 6・句子插入', '空格 (3)：哪一句最適合放在此處？', 0, '我們能理解這一定讓您很不舒服。', '下一句說為了感謝您的耐心而提供補償，前面先表達同理最自然。', '致歉信：同理 → 補償', 6, 'Part 6 段落填空・第 3/4 題', 3, 5, 'business', 2175);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6043', 0, 'We understand how uncomfortable this must have been.', '我們能理解這一定讓您很不舒服。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6043', 1, 'Our hotel has 200 rooms.', '本飯店有 200 間客房。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6043', 2, 'The pool is open year-round.', '游泳池全年開放。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6043', 3, 'Please check out by noon.', '請在中午前退房。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6044', 'N6-11', 'reading', 'Part 6・副詞', '空格 (4)：hope to have the opportunity to welcome you back ______.', 3, '我們重視您的光臨，希望很快有機會再迎接您。', '期待未來再光臨，用 soon。ago 用於過去，already、yet 不合句意。', 'welcome you back soon', 6, 'Part 6 段落填空・第 4/4 題', 4, 3, 'business', 2176);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6044', 0, 'already', '已經');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6044', 1, 'ago', '以前');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6044', 2, 'yet', '還沒');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6044', 3, 'soon', '很快');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6045', 'N6-12', 'reading', 'Part 6・形容詞', '空格 (1)：but seating is ______, so advance registration is recommended.', 1, '所有講座都免費並對外開放，但座位有限，建議事先報名。', '因為座位有限才建議事先報名，so 表示因果。', 'seating is limited', 6, 'Part 6 段落填空・第 1/4 題', 1, 3, 'education', 2177);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6045', 0, 'comfortable', '舒適的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6045', 1, 'limited', '有限的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6045', 2, 'unlimited', '無限的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6045', 3, 'temporary', '暫時的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6046', 'N6-12', 'reading', 'Part 6・句子插入', '空格 (2)：哪一句最適合放在此處？', 2, '她也會分享給第一次創業者的建議。', '本段介紹 Foster 的演講內容，補充另一個主題最自然。StyleLoop 是服飾零售商，不是賣家具；Wilson 大樓整修與後文講座在該處舉行矛盾。', '句子插入：與已知事實不矛盾', 6, 'Part 6 段落填空・第 2/4 題', 2, 5, 'education', 2178);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6046', 0, 'The lecture was canceled last year.', '講座去年取消了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6046', 1, 'Wilson Hall is being renovated.', 'Wilson 大樓正在整修。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6046', 2, 'She will also share advice for first-time business owners.', '她也會分享給首次創業者的建議。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6046', 3, 'StyleLoop sells furniture.', 'StyleLoop 賣家具。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6047', 'N6-12', 'reading', 'Part 6・代名詞', '空格 (3)：______ who are unable to attend in person can watch a live stream online.', 2, '無法親自出席的人可以線上觀看直播。', 'Those who 表示「……的人」。', 'those who', 6, 'Part 6 段落填空・第 3/4 題', 3, 4, 'education', 2179);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6047', 0, 'They', '他們');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6047', 1, 'Them', '他們（受格）');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6047', 2, 'Those', '那些人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6047', 3, 'These', '這些');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N6048', 'N6-12', 'reading', 'Part 6・介系詞', '空格 (4)：Recordings will also be posted on the website ______ a week after each event.', 1, '錄影也會在每場活動後一週內放上網站。', 'within a week 表示「一週之內」。', 'within + 時間 = 在……之內', 6, 'Part 6 段落填空・第 4/4 題', 4, 4, 'education', 2180);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6048', 0, 'beside', '在旁邊');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6048', 1, 'within', '在……之內');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6048', 2, 'among', '在……之中');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N6048', 3, 'along', '沿著');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7001', 'N7-01', 'reading', 'Part 7・主旨', 'What is the article mainly about?', 0, '問：這篇文章主要在講什麼？答：員工計畫的變動。', '標題是志工計畫擴大，內文說明從明年起的新做法。', '主旨看標題與第一、二段', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'business', 2181);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7001', 0, 'Changes to an employee program', '員工計畫的變動');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7001', 1, 'The opening of an animal shelter', '動物收容所開幕');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7001', 2, 'A change in company leadership', '公司領導階層異動');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7001', 3, 'A new insurance product', '新保險產品');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7002', 'N7-01', 'reading', 'Part 7・細節', 'According to the article, what will change in January?', 3, '問：一月起會有什麼改變？答：員工有更多有薪志工時間。', '有薪志工日從一天增加到兩天。', 'two paid volunteer days instead of one', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'business', 2182);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7002', 0, 'Supervisors will choose the charities.', '主管會選擇慈善機構。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7002', 1, 'Employees must volunteer on weekends.', '員工必須週末當志工。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7002', 2, 'The program will be limited to managers.', '計畫只限主管。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7002', 3, 'Employees will get more paid volunteer time.', '員工有更多有薪志工時間。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7003', 'N7-01', 'reading', 'Part 7・字彙', 'The word "momentum" in paragraph 3 is closest in meaning to', 2, '問：第三段的 momentum 意思最接近？答：progress（進展）。', 'build on that momentum 指在已有的好勢頭上繼續推進，最接近 progress。', 'momentum = 勢頭、進展', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'business', 2183);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7003', 0, 'payment', '付款');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7003', 1, 'schedule', '時程');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7003', 2, 'progress', '進展');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7003', 3, 'weight', '重量');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7004', 'N7-01', 'reading', 'Part 7・句子插入', 'In which of the positions marked [1], [2], [3], and [4] does the following sentence best belong? "Approval is usually granted within three business days."', 3, '問：「核准通常在三個工作天內完成」最適合放在哪？答：[4]。', '[4] 前一句說要取得主管核准，接著說明核准所需時間最連貫。', '句子插入：找 approval 的前文', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 5, 'business', 2184);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7004', 0, '[1]', '[1]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7004', 1, '[2]', '[2]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7004', 2, '[3]', '[3]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7004', 3, '[4]', '[4]');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7005', 'N7-02', 'reading', 'Part 7・細節', 'How long is the battery covered?', 2, '問：電池保固多久？答：最多兩年。', 'Battery and motor: Two years, or 10,000 kilometers, whichever comes first，所以最多兩年。', 'whichever comes first = 以先到者為準', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'shopping', 2185);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7005', 0, 'One year', '一年');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7005', 1, 'For the original owner''s lifetime', '原購買者終身');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7005', 2, 'Up to two years', '最多兩年');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7005', 3, 'Thirty days', '三十天');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7006', 'N7-02', 'reading', 'Part 7・NOT 題', 'What is NOT covered by the warranty?', 0, '問：哪一項不在保固範圍？答：磨損的煞車皮。', '文中說保固不包含正常磨損，例如 worn tires or brake pads。', 'NOT 題：逐一刪去文中有提到保固的項目', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'shopping', 2186);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7006', 0, 'Worn brake pads', '磨損的煞車皮');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7006', 1, 'A faulty motor within the first year', '第一年內故障的馬達');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7006', 2, 'A defective light', '有瑕疵的車燈');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7006', 3, 'A cracked frame caused by a manufacturing defect', '製造瑕疵造成的車架裂痕');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7007', 'N7-02', 'reading', 'Part 7・推論', 'What would most likely cancel the battery warranty?', 0, '問：哪種情況最可能讓電池保固失效？答：使用其他品牌充電器。', 'Using a battery or charger not made by Velocity will void the warranty。void 是「使無效」。', 'void = cancel / make invalid', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'shopping', 2187);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7007', 0, 'Using a different brand of charger', '使用其他品牌充電器');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7007', 1, 'Registering the bike late', '太晚註冊');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7007', 2, 'Riding more than 5,000 km', '騎超過 5,000 公里');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7007', 3, 'Replacing the tires', '更換輪胎');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7008', 'N7-02', 'reading', 'Part 7・細節', 'What will a dealer provide if a part is not available?', 3, '問：零件缺貨時經銷商會提供什麼？答：暫用的腳踏車。', 'the dealer will provide a loaner bike，loaner 是借用品。', 'loaner = 暫借用的物品', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'shopping', 2188);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7008', 0, 'Free delivery', '免費運送');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7008', 1, 'A discount coupon', '折價券');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7008', 2, 'A full refund', '全額退款');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7008', 3, 'A temporary bicycle', '暫用的腳踏車');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7009', 'N7-03', 'reading', 'Part 7・細節', 'Why did Ms. Petrova send the first message?', 1, '問：Petrova 小姐為什麼傳第一則訊息？答：會議時間改了。', '簡報從明天提前到今天下午兩點。', 'moved up = 提前', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'business', 2189);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7009', 0, 'Some slides were lost.', '一些投影片不見了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7009', 1, 'A meeting time has changed.', '會議時間改了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7009', 2, 'A client canceled an order.', '客戶取消訂單。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7009', 3, 'A colleague is sick.', '同事生病了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7010', 'N7-03', 'reading', 'Part 7・意圖', 'At 9:21 a.m., what does Mr. Okoro mean when he writes, "That should save me an hour"?', 1, '問：Okoro 先生寫「這可以幫我省一小時」是什麼意思？答：他不用再等某些資料了。', '他原本在等運費資料，Petrova 轉寄的信裡就有，所以省了等待的時間。', '意圖題：看前一則訊息的內容', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 5, 'business', 2190);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7010', 0, 'He has already finished the slides.', '他已完成投影片。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7010', 1, 'He no longer has to wait for some information.', '他不用再等某些資料。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7010', 2, 'He will leave work early.', '他會提早下班。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7010', 3, 'The presentation will be shorter.', '簡報會變短。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7011', 'N7-03', 'reading', 'Part 7・推論', 'What is suggested about the Fairmont meeting?', 3, '問：關於 Fairmont 會議可推知什麼？答：一位新任主管會出席。', 'Fairmont is bringing their new CFO，CFO 是財務長，屬於高階主管。', 'CFO = executive', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'business', 2191);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7011', 0, 'It will be held online.', '會在線上舉行。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7011', 1, 'Ken will lead it.', 'Ken 會主持。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7011', 2, 'It has been postponed.', '已延期。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7011', 3, 'A new executive will attend.', '一位新任主管會出席。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7012', 'N7-03', 'reading', 'Part 7・下一步', 'What will Mr. Okoro most likely do next?', 2, '問：Okoro 先生接下來最可能做什麼？答：準備一張額外的投影片。', 'I''ll add a backup slide with the full cost breakdown。', 'backup slide = extra slide', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'business', 2192);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7012', 0, 'Contact the CFO', '聯絡財務長');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7012', 1, 'Call Ken', '打給 Ken');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7012', 2, 'Prepare an extra slide', '準備一張額外的投影片');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7012', 3, 'Reschedule the meeting', '重新安排會議');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7013', 'N7-04', 'reading', 'Part 7・主旨', 'What is the purpose of the notice?', 1, '問：這份公告的目的是什麼？答：告知居民施工事項。', '公告說明公園整修的內容、期間與期間的限制。', '主旨看標題 Improvement Project', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'community', 2193);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7013', 0, 'To invite residents to a festival', '邀請居民參加節慶');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7013', 1, 'To inform residents about construction work', '告知居民施工事項');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7013', 2, 'To announce a new library', '宣布新圖書館');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7013', 3, 'To request donations', '募款');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7014', 'N7-04', 'reading', 'Part 7・NOT 題', 'What is NOT mentioned as part of the project?', 2, '問：哪一項沒有被提到？答：新游泳池。', '文中只有 pond（池塘）的步道，沒有游泳池。benches = seating。', 'NOT 題：注意 pond ≠ pool', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'community', 2194);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7014', 0, 'More parking spaces', '更多停車位');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7014', 1, 'New seating', '新座椅');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7014', 2, 'A new swimming pool', '新游泳池');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7014', 3, 'Improved lighting', '改善照明');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7015', 'N7-04', 'reading', 'Part 7・細節', 'When can residents use the walking path during the project?', 0, '問：施工期間居民何時可以使用步道？答：週六和週日。', 'The walking path will remain open on weekends only。', 'weekends = Saturdays and Sundays', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'community', 2195);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7015', 0, 'On Saturdays and Sundays', '週六和週日');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7015', 1, 'At no time', '完全不能');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7015', 2, 'Only after 7:00 p.m.', '只限晚上七點後');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7015', 3, 'On weekday mornings', '平日早上');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7016', 'N7-04', 'reading', 'Part 7・細節', 'How is the project being paid for?', 3, '問：這個工程經費來源是什麼？答：州政府補助。', 'The project is funded by a state grant。', 'funded by = paid for with', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'community', 2196);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7016', 0, 'With parking fees', '停車費');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7016', 1, 'With a city tax increase', '市府加稅');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7016', 2, 'With donations from residents', '居民捐款');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7016', 3, 'With a grant from the state', '州政府補助');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7017', 'N7-05', 'reading', 'Part 7・細節', 'What is the purpose of the e-mail?', 2, '問：這封信的目的是什麼？答：提供即將舉行活動的細節。', '信中說明年度業務會議的日期、地點、形式與報名方式。', '主旨看第一段', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'business', 2197);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7017', 0, 'To report this year''s sales results', '報告今年業績');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7017', 1, 'To recommend a hotel', '推薦一家飯店');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7017', 2, 'To provide details about an upcoming event', '提供即將舉行活動的細節');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7017', 3, 'To announce a new sales director', '宣布新任業務主管');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7018', 'N7-05', 'reading', 'Part 7・細節', 'What is new about this year''s conference?', 1, '問：今年的會議有什麼新的地方？答：議程的安排方式。', 'we are introducing a new format，早上小組研習、下午一對一會談。', 'new format = 新的安排方式', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'business', 2198);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7018', 0, 'The number of regions attending', '參加的區域數');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7018', 1, 'The way sessions are organized', '議程的安排方式');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7018', 2, 'The location', '地點');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7018', 3, 'The length of the event', '活動天數');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7019', 'N7-05', 'reading', 'Part 7・細節', 'What must managers do to be reimbursed for travel?', 0, '問：經理要怎麼做才能報銷交通費？答：使用指定旅行社。', 'travel arrangements should be booked through ... Summit Travel to qualify for reimbursement。', 'to qualify for = 才符合資格', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'business', 2199);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7019', 0, 'Use a particular travel agency', '使用指定旅行社');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7019', 1, 'Stay at the Lakeshore Resort', '住 Lakeshore 度假村');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7019', 2, 'Submit receipts by August 31', '在 8 月 31 日前交收據');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7019', 3, 'Travel with their team', '與團隊同行');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7020', 'N7-05', 'reading', 'Part 7・細節', 'What should managers send by September 15?', 3, '問：經理在 9 月 15 日前要寄出什麼？答：簡報主題。', 'Please send your topic to me by September 15。', '細節題找日期', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'business', 2200);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7020', 0, 'A travel itinerary', '行程表');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7020', 1, 'A list of clients', '客戶名單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7020', 2, 'A registration form', '報名表');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7020', 3, 'A presentation topic', '簡報主題');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7021', 'N7-06', 'reading', 'Part 7・細節', 'Where does Daniel mainly use the headphones?', 3, '問：Daniel 主要在哪裡使用耳機？答：通勤時。', 'mostly during my daily train commute。', 'commute = 通勤', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'technology', 2201);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7021', 0, 'On airplanes', '在飛機上');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7021', 1, 'At the office', '在辦公室');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7021', 2, 'While exercising', '運動時');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7021', 3, 'While commuting', '通勤時');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7022', 'N7-06', 'reading', 'Part 7・細節', 'What problem did Daniel have?', 3, '問：Daniel 遇到什麼問題？答：戴眼鏡時耳機不舒服。', '耳墊會壓到眼鏡框，戴一小時後不舒服。', '抱怨內容找 My only complaint', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'technology', 2202);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7022', 0, 'The battery died quickly.', '電池很快沒電。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7022', 1, 'The sound was unclear.', '聲音不清楚。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7022', 2, 'The app did not work.', '應用程式不能用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7022', 3, 'The headphones were uncomfortable with his glasses.', '戴眼鏡時耳機不舒服。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7023', 'N7-06', 'reading', 'Part 7・推論', 'What is suggested about the company''s customer service?', 2, '問：關於客服可推知什麼？答：回應很有幫助。', '客服很快且免費寄來替換耳墊。', 'quickly... at no charge → helpful', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'technology', 2203);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7023', 0, 'It was difficult to reach.', '很難聯絡上。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7023', 1, 'It charged a fee for parts.', '零件要收費。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7023', 2, 'It responded helpfully.', '回應很有幫助。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7023', 3, 'It offered a refund.', '提供退款。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7024', 'N7-06', 'reading', 'Part 7・句子插入', 'In which of the positions marked [1], [2], [3], and [4] does the following sentence best belong? "For example, you can boost the bass or reduce background hiss."', 2, '問：「例如，你可以加強低音或降低背景雜音」最適合放在哪？答：[3]。', '[3] 前一句說 app 可以調整音效設定，接著舉例最連貫。', 'For example 要接在被舉例的句子後', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 5, 'technology', 2204);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7024', 0, '[1]', '[1]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7024', 1, '[2]', '[2]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7024', 2, '[3]', '[3]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7024', 3, '[4]', '[4]');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7025', 'N7-07', 'reading', 'Part 7・細節', 'What should guests do by 8:15 a.m.?', 3, '問：旅客 8:15 前要做什麼？答：把行李放在大廳。', 'check out and leave your luggage in the lobby by 8:15。', 'luggage = bags', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'travel', 2205);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7025', 0, 'Pay for kayaking', '付獨木舟費用');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7025', 1, 'Eat breakfast', '吃早餐');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7025', 2, 'Board the bus', '上巴士');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7025', 3, 'Leave their bags in the lobby', '把行李放在大廳');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7026', 'N7-07', 'reading', 'Part 7・細節', 'What is mentioned about the lighthouse?', 0, '問：關於燈塔提到什麼？答：仍在使用中。', 'one of the oldest still operating，表示仍在運作。', 'still operating = still in use', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'travel', 2206);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7026', 0, 'It is still in use.', '仍在使用中。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7026', 1, 'It was recently rebuilt.', '最近重建過。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7026', 2, 'It is closed to visitors.', '不開放參觀。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7026', 3, 'It has an elevator.', '有電梯。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7027', 'N7-07', 'reading', 'Part 7・推論', 'What is implied about lunch?', 3, '問：關於午餐可以推知什麼？答：旅客需自付飲料。', 'Drinks are not included，所以飲料要自費。有素食選項，所以不是只有魚。', 'not included → 需自費', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'travel', 2207);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7027', 0, 'It is optional.', '可自由選擇是否參加。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7027', 1, 'It will be eaten on the bus.', '在巴士上吃。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7027', 2, 'Only fish is served.', '只供應魚。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7027', 3, 'Guests must pay for beverages.', '旅客需自付飲料。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7028', 'N7-07', 'reading', 'Part 7・字彙', 'The word "optional" in paragraph 4 is closest in meaning to', 1, '問：optional 意思最接近？答：voluntary（自願的）。', 'optional 是「可選擇參加的」，與 voluntary 最接近。', 'optional = not required', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'travel', 2208);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7028', 0, 'popular', '受歡迎的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7028', 1, 'voluntary', '自願的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7028', 2, 'necessary', '必要的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7028', 3, 'expensive', '昂貴的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7029', 'N7-08', 'reading', 'Part 7・主旨', 'What is the purpose of the memo?', 1, '問：這份備忘錄的目的是什麼？答：說明辦公室格局的改變。', '第一段說三樓會重新配置成開放式辦公。', 'reconfigure = 改變配置', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'business', 2209);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7029', 0, 'To introduce new IT staff', '介紹新的資訊人員');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7029', 1, 'To explain changes to an office layout', '說明辦公室格局的改變');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7029', 2, 'To describe a new hiring policy', '說明新的招募政策');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7029', 3, 'To announce a company relocation', '宣布公司搬遷');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7030', 'N7-08', 'reading', 'Part 7・細節', 'When should employees pack their belongings?', 2, '問：員工應在何時打包私人物品？答：4 月 18 日下班前。', 'Before you leave on Friday, April 18, please pack all personal items。4 月 16 日是箱子送到的日子。', '注意干擾：箱子送達日 vs 打包期限', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'business', 2210);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7030', 0, 'On April 16', '4 月 16 日');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7030', 1, 'On April 21', '4 月 21 日');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7030', 2, 'Before the end of the workday on April 18', '4 月 18 日下班前');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7030', 3, 'By April 22', '4 月 22 日前');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7031', 'N7-08', 'reading', 'Part 7・推論', 'What is suggested about the new desk system?', 0, '問：關於新座位系統可推知什麼？答：不是每位員工都有固定座位。', '桌子比員工少，所以要預約，表示沒有固定座位。', 'fewer desks than employees → 不固定', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'business', 2211);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7031', 0, 'Not every employee will have a permanent desk.', '不是每位員工都有固定座位。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7031', 1, 'It will start in May.', '五月開始。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7031', 2, 'It will be used on all floors.', '所有樓層都會用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7031', 3, 'It requires manager approval.', '需要主管核准。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7032', 'N7-08', 'reading', 'Part 7・句子插入', 'In which of the positions marked [1], [2], [3], and [4] does the following sentence best belong? "Additional boxes can be requested from the front desk if needed."', 1, '問：「如有需要，可向櫃檯索取更多箱子」最適合放在哪？答：[2]。', '[2] 前一句說箱子會送到每個座位，接著說可再索取最連貫。', '句子插入：找提到 boxes 的位置', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 5, 'business', 2212);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7032', 0, '[1]', '[1]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7032', 1, '[2]', '[2]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7032', 2, '[3]', '[3]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7032', 3, '[4]', '[4]');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7033', 'N7-09', 'reading', 'Part 7・主旨', 'What is the article mainly about?', 1, '問：這篇報導主要在講什麼？答：一家公司的擴張計畫。', '標題與第一段說要開四家新店。', 'expansion = growth', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'business', 2213);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7033', 0, 'The retirement of a founder', '創辦人退休');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7033', 1, 'A company''s growth plans', '一家公司的擴張計畫');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7033', 2, 'A new type of bread', '一種新麵包');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7033', 3, 'A change in prices', '價格調整');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7034', 'N7-09', 'reading', 'Part 7・細節', 'Why will two stores open in Westford?', 1, '問：為什麼 Westford 會開兩家？答：很多顧客來自那裡。', 'because of strong demand there，以及執行長說很多客人每週末從 Westford 開車來。', 'strong demand = 需求強', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'business', 2214);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7034', 0, 'Rent is cheaper there.', '那裡房租較便宜。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7034', 1, 'Many customers come from there.', '很多顧客來自那裡。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7034', 2, 'The founders live there.', '創辦人住在那裡。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7034', 3, 'A competitor closed there.', '那裡有競爭者關門了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7035', 'N7-09', 'reading', 'Part 7・細節', 'What will change about the way bread is produced?', 1, '問：麵包的生產方式會有什麼改變？答：大部分將在一個地方生產。', '目前各店自己烤，之後由中央工廠處理大部分的烘焙。', 'central production facility = one location', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'business', 2215);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7035', 0, 'Each store will make more varieties.', '每家店會做更多種類。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7035', 1, 'Most of it will be made in one location.', '大部分將在一個地方生產。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7035', 2, 'It will be made by a partner company.', '將由合作公司生產。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7035', 3, 'It will be produced only on weekends.', '只在週末生產。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7036', 'N7-09', 'reading', 'Part 7・細節', 'Where will the first new store open?', 1, '問：第一家新店在哪裡開？答：Millbrook。', 'The first of the new stores is expected to open in Millbrook。', '細節題找 first', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 3, 'business', 2216);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7036', 0, 'In Brighton', '在 Brighton');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7036', 1, 'In Millbrook', '在 Millbrook');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7036', 2, 'In Carlton', '在 Carlton');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7036', 3, 'In Westford', '在 Westford');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7037', 'N7-10', 'reading', 'Part 7・細節', 'In which week will students learn about proposals?', 2, '問：學生哪一週學提案？答：第四週。', 'Week 4: Writing persuasive proposals。', '細節題查表', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'education', 2217);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7037', 0, 'Week 2', '第二週');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7037', 1, 'Week 5', '第五週');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7037', 2, 'Week 4', '第四週');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7037', 3, 'Week 3', '第三週');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7038', 'N7-10', 'reading', 'Part 7・推論', 'What is suggested about Dr. Moss?', 2, '問：關於 Moss 博士可推知什麼？答：她有企業經驗。', '她當過十五年企業溝通經理。', 'corporate communications manager → business experience', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'education', 2218);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7038', 0, 'She is a published novelist.', '她是出版過的小說家。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7038', 1, 'She teaches only on Tuesdays.', '她只在週二教課。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7038', 2, 'She has business experience.', '她有企業經驗。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7038', 3, 'She founded the college.', '她創立了這所學院。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7039', 'N7-10', 'reading', 'Part 7・細節', 'How can students earn a certificate?', 2, '問：學生怎樣才能拿到證書？答：完成所有作業。', 'Students who complete all assignments will receive a certificate。直播是選擇性的。', 'optional = 不影響證書', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'education', 2219);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7039', 0, 'By paying an extra fee', '付額外費用');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7039', 1, 'By attending all live sessions', '參加所有直播');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7039', 2, 'By completing every assignment', '完成所有作業');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7039', 3, 'By passing a final exam', '通過期末考');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7040', 'N7-10', 'reading', 'Part 7・細節', 'Who is eligible for a discount?', 0, '問：誰可以享有折扣？答：特定在地企業的員工。', '商會會員企業的員工打 85 折。', 'members of the Chamber of Commerce = certain local businesses', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'education', 2220);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7040', 0, 'Staff of certain local businesses', '特定在地企業的員工');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7040', 1, 'Students who register early', '提早報名的學生');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7040', 2, 'College employees', '學院員工');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7040', 3, 'Former students', '以前的學生');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7041', 'N7-11', 'reading', 'Part 7・細節', 'Who will be affected by the shut-off?', 1, '問：誰會受到停水影響？答：兩棟大樓的住戶。', 'Buildings B and C 停水，A 棟不受影響。', 'B and C = two buildings', 7, 'Part 7 閱讀理解・第 1/3 題', NULL, 3, 'daily', 2221);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7041', 0, 'Office staff', '辦公室員工');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7041', 1, 'Residents of two buildings', '兩棟大樓的住戶');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7041', 2, 'Only Building A residents', '只有 A 棟住戶');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7041', 3, 'All residents', '所有住戶');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7042', 'N7-11', 'reading', 'Part 7・細節', 'What does the notice say residents can get at the leasing office?', 3, '問：住戶可以在租賃辦公室拿到什麼？答：免費瓶裝水。', 'Bottled water will be available free of charge at the leasing office。', 'free of charge = free', 7, 'Part 7 閱讀理解・第 2/3 題', NULL, 4, 'daily', 2222);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7042', 0, 'A list of plumbers', '水電工名單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7042', 1, 'Water filters', '濾水器');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7042', 2, 'A rent discount', '房租折扣');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7042', 3, 'Free bottled water', '免費瓶裝水');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7043', 'N7-11', 'reading', 'Part 7・推論', 'Why might the water look cloudy?', 0, '問：水為什麼可能看起來混濁？答：管線進了空氣。', 'This is normal and is caused by air in the pipes。', 'caused by = 原因', 7, 'Part 7 閱讀理解・第 3/3 題', NULL, 4, 'daily', 2223);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7043', 0, 'Air entered the pipes.', '管線進了空氣。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7043', 1, 'The valve is still broken.', '閥門還沒修好。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7043', 2, 'The water is contaminated.', '水被污染了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7043', 3, 'The water is too hot.', '水太熱了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7044', 'N7-12', 'reading', 'Part 7・主旨', 'Why did Ms. Alvarez write the letter?', 2, '問：Alvarez 小姐為什麼寫這封信？答：應徵工作。', '第一句 I am writing to apply for the position。', '目的看第一句', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'business', 2224);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7044', 0, 'To book a conference room', '預訂會議室');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7044', 1, 'To recommend a colleague', '推薦同事');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7044', 2, 'To apply for a job', '應徵工作');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7044', 3, 'To complain about an event', '抱怨一場活動');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7045', 'N7-12', 'reading', 'Part 7・細節', 'What is mentioned about the Pacific Tech Summit?', 0, '問：關於 Pacific Tech Summit 提到什麼？答：參加者評價很高。', 'received the highest attendee satisfaction scores。它已辦了十年，不是第一次。', 'highest satisfaction scores = highly rated', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'business', 2225);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7045', 0, 'It was highly rated by attendees.', '參加者評價很高。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7045', 1, 'It took place at Northstar.', '在 Northstar 舉行。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7045', 2, 'It was held for the first time.', '是第一次舉辦。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7045', 3, 'It was canceled.', '被取消了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7046', 'N7-12', 'reading', 'Part 7・推論', 'Why does Ms. Alvarez mention her language skills?', 1, '問：她為什麼提到語言能力？答：有助於服務國際客戶。', '前一句說對 Northstar 舉辦國際活動有興趣，接著說會西葡語，暗示能服務國際客戶。', '推論題連結前後句', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'business', 2226);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7046', 0, 'She plans to move abroad.', '她打算移居國外。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7046', 1, 'They would help with international clients.', '有助於服務國際客戶。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7046', 2, 'They are required for the job.', '是職位要求。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7046', 3, 'She wants to teach languages.', '她想教語言。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7047', 'N7-12', 'reading', 'Part 7・句子插入', 'In which of the positions marked [1], [2], [3], and [4] does the following sentence best belong? "In each case, I am responsible for everything from vendor contracts to on-site logistics."', 0, '問：「每場活動，從廠商合約到現場安排都由我負責」最適合放在哪？答：[1]。', '[1] 前一句說她每月辦約八場活動，In each case 指的就是這些活動。', 'In each case 要接在列舉多個情況之後', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 5, 'business', 2227);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7047', 0, '[1]', '[1]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7047', 1, '[2]', '[2]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7047', 2, '[3]', '[3]');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7047', 3, '[4]', '[4]');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7048', 'N7-13', 'reading', 'Part 7・細節', 'Which lot is closest to the terminal?', 0, '問：哪一區離航廈最近？答：A 區。', 'Lot A 是 directly across from the terminal。', 'directly across from = 正對面', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'travel', 2228);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7048', 0, 'Lot A', 'A 區');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7048', 1, 'All are the same distance', '距離都一樣');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7048', 2, 'Lot C', 'C 區');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7048', 3, 'Lot E', 'E 區');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7049', 'N7-13', 'reading', 'Part 7・推論', 'Who would most likely choose Lot E?', 3, '問：誰最可能選 E 區？答：想要最低日費的旅客。', 'E 區一天 9 美元最便宜。但接駁車只到午夜，凌晨兩點沒有車；E 區也沒有充電站。', '推論題：比較各選項條件', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'travel', 2229);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7049', 0, 'A driver picking up a friend', '來接朋友的駕駛');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7049', 1, 'Someone with an electric car', '開電動車的人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7049', 2, 'Someone needing a shuttle at 2:00 a.m.', '凌晨兩點需要接駁車的人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7049', 3, 'A traveler who wants the lowest daily rate', '想要最低日費的旅客');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7050', 'N7-13', 'reading', 'Part 7・細節', 'How can drivers receive a discount?', 3, '問：駕駛怎樣能拿到折扣？答：提前上網預訂。', 'Reserve online at least 24 hours in advance and save 15%。', 'save 15% = discount', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'travel', 2230);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7050', 0, 'By parking for more than a week', '停超過一週');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7050', 1, 'By using a charging station', '使用充電站');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7050', 2, 'By parking in Lot A', '停 A 區');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7050', 3, 'By booking online in advance', '提前上網預訂');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7051', 'N7-13', 'reading', 'Part 7・字彙', 'The word "complete" in paragraph 6 is closest in meaning to', 0, '問：complete 意思最接近？答：finished。', 'once charging is complete 指「充電完成」，最接近 finished。', 'complete = finished（依上下文）', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'travel', 2231);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7051', 0, 'finished', '完成的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7051', 1, 'perfect', '完美的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7051', 2, 'whole', '整個的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7051', 3, 'correct', '正確的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7052', 'N7-14', 'reading', 'Part 7・細節', 'What do all members receive?', 2, '問：所有會員都能得到什麼？答：門票折扣。', '最基本的 Friend 就有 10% off，其他等級包含 Friend 的所有福利。', '「所有會員」看最低等級', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 3, 'entertainment', 2232);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7052', 0, 'Free drinks', '免費飲料');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7052', 1, 'Priority seating', '優先座位');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7052', 2, 'A discount on tickets', '門票折扣');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7052', 3, 'A reception invitation', '酒會邀請');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7053', 'N7-14', 'reading', 'Part 7・細節', 'What is the minimum level needed to attend a rehearsal?', 1, '問：參加彩排最低需要哪個等級？答：Supporter。', 'Supporter level and above may bring a guest to one rehearsal。', 'and above = 以上', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'entertainment', 2233);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7053', 0, 'Friend', 'Friend');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7053', 1, 'Supporter', 'Supporter');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7053', 2, 'Any level', '任何等級');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7053', 3, 'Patron', 'Patron');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7054', 'N7-14', 'reading', 'Part 7・字彙', 'The word "consult" in the last paragraph is closest in meaning to', 2, '問：consult 意思最接近？答：refer to。', 'consult our website 是「查閱網站」，不是「向人諮詢」。', 'consult a website/manual = refer to', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 4, 'entertainment', 2234);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7054', 0, 'discuss', '討論');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7054', 1, 'advise', '勸告');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7054', 2, 'refer to', '查閱');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7054', 3, 'employ', '雇用');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7055', 'N7-14', 'reading', 'Part 7・NOT 題', 'What is NOT a benefit for Patron members?', 1, '問：哪一項不是 Patron 會員的福利？答：免費停車。', 'Patron 有所有 Supporter 福利（換票、飲料券）加上優先座位，沒有提到停車。', 'NOT 題：注意「包含下一級全部福利」', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 4, 'entertainment', 2235);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7055', 0, 'Priority seating', '優先座位');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7055', 1, 'Free parking', '免費停車');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7055', 2, 'Drink vouchers', '飲料券');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7055', 3, 'Ticket exchanges', '換票');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7056', 'N7-15', 'reading', 'Part 7・細節', 'What is the smallest number of users for a Team plan?', 3, '問：Team 方案最少要幾個使用者？答：三人。', 'minimum 3 users。', 'minimum = 最少', 7, 'Part 7 閱讀理解・第 1/4 題', NULL, 4, 'technology', 2236);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7056', 0, 'Five', '五人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7056', 1, 'One', '一人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7056', 2, 'Two', '兩人');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7056', 3, 'Three', '三人');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7057', 'N7-15', 'reading', 'Part 7・推論', 'Which plan would best suit someone who wants to use notes without an Internet connection at the lowest cost?', 0, '問：想離線使用且花費最低的人適合哪個方案？答：Plus。', '離線功能從 Plus 開始，比 Team 便宜。', '推論：先找功能，再比價格', 7, 'Part 7 閱讀理解・第 2/4 題', NULL, 4, 'technology', 2237);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7057', 0, 'Plus', 'Plus');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7057', 1, 'Team', 'Team');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7057', 2, 'None of the plans', '沒有任何方案');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7057', 3, 'Basic', 'Basic');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7058', 'N7-15', 'reading', 'Part 7・細節', 'What is stated about all paid plans?', 3, '問：關於所有付費方案，文中說了什麼？答：可以免費試用。', 'All paid plans include a 14-day free trial。不需信用卡、可隨時取消；優先客服只有 Team 方案有。', 'free trial = 免費試用', 7, 'Part 7 閱讀理解・第 3/4 題', NULL, 3, 'technology', 2238);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7058', 0, 'They include priority support.', '包含優先客服。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7058', 1, 'They require a credit card.', '需要信用卡。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7058', 2, 'They cannot be canceled.', '不能取消。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7058', 3, 'They can be tried for free.', '可以免費試用。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7059', 'N7-15', 'reading', 'Part 7・細節', 'What happens to extra notebooks if a user switches to Basic?', 0, '問：使用者降級到 Basic 時，超出的筆記本會怎樣？答：可以看但不能編輯。', 'notebooks beyond the limit will become read-only but will not be deleted。', 'read-only = 唯讀', 7, 'Part 7 閱讀理解・第 4/4 題', NULL, 5, 'technology', 2239);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7059', 0, 'They can be viewed but not edited.', '可以看但不能編輯。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7059', 1, 'They are moved to a team account.', '被移到團隊帳號。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7059', 2, 'They are permanently deleted.', '被永久刪除。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7059', 3, 'They are e-mailed to the user.', '寄給使用者。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7060', 'N7-16', 'reading', 'Part 7・細節', 'What is included in all OfficeEase rentals?', 1, '問：OfficeEase 所有租賃都包含什麼？答：維修服務。', 'Maintenance and repairs are included at no extra charge。', 'included at no extra charge = 包含在內', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'business', 2240);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7060', 0, 'Free paper supplies', '免費紙張');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7060', 1, 'Repair service', '維修服務');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7060', 2, 'A free projector', '免費投影機');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7060', 3, 'Weekend delivery', '週末送貨');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7061', 'N7-16', 'reading', 'Part 7・細節', 'Why is Ms. Tanaka renting equipment?', 1, '問：Tanaka 小姐為什麼要租設備？答：公司要開新辦公室。', 'Our design firm is opening a second office in Carver Falls。', 'second office = new office', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 3, 'business', 2241);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7061', 0, 'Her current printer is broken.', '現有印表機壞了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7061', 1, 'Her company is opening a new office.', '公司要開新辦公室。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7061', 2, 'She is planning a conference.', '她在籌備研討會。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7061', 3, 'Her company is moving out of Denton.', '公司要搬離 Denton。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7062', 'N7-16', 'reading', 'Part 7・雙篇計算', 'What will Ms. Tanaka''s monthly rental cost most likely be?', 1, '問：Tanaka 小姐每月租金最可能是多少？答：189 美元。', '兩台印表機 45×2=90，加影印機 120，共 210；租一年以上打九折，210×0.9=189。', '雙篇計算：價目 + 折扣條件', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'business', 2242);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7062', 0, '$210', '210 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7062', 1, '$189', '189 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7062', 2, '$165', '165 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7062', 3, '$225', '225 美元');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7063', 'N7-16', 'reading', 'Part 7・雙篇推論', 'What is suggested about the delivery to Carver Falls?', 0, '問：送到 Carver Falls 可推知什麼？答：會收額外費用。', 'Carver Falls 距 Denton 約 45 公里，超過 30 公里免費範圍，要收 25 美元。', '雙篇推論：距離 vs 免運範圍', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'business', 2243);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7063', 0, 'An additional fee will be charged.', '會收額外費用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7063', 1, 'It cannot be arranged.', '無法安排。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7063', 2, 'It will be free of charge.', '免費。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7063', 3, 'It will take two days.', '需要兩天。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7064', 'N7-16', 'reading', 'Part 7・雙篇對照', 'Which service mentioned in the advertisement does Ms. Tanaka ask about?', 0, '問：Tanaka 小姐詢問廣告中的哪項服務？答：租購方案。', '她最後問 how your rent-to-own program works，廣告寫 Ask about our rent-to-own option。', '兩篇對照找相同關鍵字', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'business', 2244);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7064', 0, 'The rent-to-own option', '租購方案');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7064', 1, 'Maintenance service', '維修服務');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7064', 2, 'Projector rental', '投影機租賃');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7064', 3, 'The 10% discount', '九折優惠');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7065', 'N7-17', 'reading', 'Part 7・細節', 'How does the tour return to Edinburgh?', 0, '問：旅遊團怎麼回到愛丁堡？答：搭巴士。', 'Day 5: Return to Edinburgh by coach，coach 是長途巴士。', 'coach = 長途巴士', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'travel', 2245);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7065', 0, 'By bus', '搭巴士');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7065', 1, 'By plane', '搭飛機');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7065', 2, 'By boat', '搭船');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7065', 3, 'By train', '搭火車');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7066', 'N7-17', 'reading', 'Part 7・雙篇計算', 'How much will Mr. Hayes most likely pay for the tour?', 1, '問：Hayes 先生最可能付多少？答：2,170 美元。', '他要單人房，1,850 + 320 = 2,170。他 4 月 6 日才訂，已過 3 月 31 日的早鳥期，沒有折扣。', '雙篇計算：附加費 + 早鳥期限', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 5, 'travel', 2246);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7066', 0, '$1,665', '1,665 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7066', 1, '$2,170', '2,170 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7066', 2, '$1,953', '1,953 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7066', 3, '$1,850', '1,850 美元');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7067', 'N7-17', 'reading', 'Part 7・雙篇推論', 'On which day does Mr. Hayes want to do a guided activity?', 3, '問：Hayes 先生想在哪一天參加導覽活動？答：去斯開島那天。', '他問第四天斯開島的自由下午有沒有導覽健行；行程表上第四天是搭火車去斯開島。', '雙篇對照：Day 4 = Isle of Skye', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 4, 'travel', 2247);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7067', 0, 'The first day', '第一天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7067', 1, 'The day of the Loch Ness cruise', '尼斯湖遊船那天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7067', 2, 'The last day', '最後一天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7067', 3, 'The day the group travels to Skye', '去斯開島那天');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7068', 'N7-17', 'reading', 'Part 7・細節', 'What concern does Mr. Hayes mention?', 3, '問：Hayes 先生提到什麼顧慮？答：飲食限制。', 'I have a gluten allergy，問餐點能否配合。', 'allergy → dietary restriction', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 4, 'travel', 2248);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7068', 0, 'A late flight', '班機延誤');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7068', 1, 'The cost of lunches', '午餐費用');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7068', 2, 'Lost luggage', '行李遺失');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7068', 3, 'A dietary restriction', '飲食限制');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7069', 'N7-17', 'reading', 'Part 7・細節', 'What does Mr. Hayes ask to add?', 1, '問：Hayes 先生想加什麼？答：多住一晚。', 'add an extra night at the tour hotel。', 'extra night = additional night', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'travel', 2249);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7069', 0, 'A second traveler', '第二位旅客');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7069', 1, 'An additional night of accommodation', '多住一晚');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7069', 2, 'A rental car', '租車');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7069', 3, 'A guided castle tour', '城堡導覽');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7070', 'N7-18', 'reading', 'Part 7・細節', 'What kind of company is Sunridge Foods?', 1, '問：Sunridge Foods 是什麼樣的公司？答：食品製造商。', 'a producer of organic snacks，並且有工廠。', 'producer = manufacturer', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'business', 2250);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7070', 0, 'A restaurant chain', '連鎖餐廳');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7070', 1, 'A food manufacturer', '食品製造商');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7070', 2, 'A grocery store', '雜貨店');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7070', 3, 'A farm equipment supplier', '農機供應商');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7071', 'N7-18', 'reading', 'Part 7・雙篇對照', 'Which job requirement does Mr. Rivera currently NOT meet?', 2, '問：Rivera 先生目前不符合哪項條件？答：持有食品安全證照。', '他有生物學位、三年經驗、可上週末班，但還沒有證照，只報名了九月考試。', '雙篇對照：逐項比對要求與經歷', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 5, 'business', 2251);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7071', 0, 'Having two years of experience', '兩年經驗');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7071', 1, 'Working weekend shifts', '可上週末班');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7071', 2, 'Holding a food safety certification', '持有食品安全證照');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7071', 3, 'Having a relevant degree', '具備相關學位');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7072', 'N7-18', 'reading', 'Part 7・雙篇推論', 'What is suggested about Mr. Rivera''s certification?', 3, '問：關於 Rivera 先生的證照可推知什麼？答：他很可能在規定期限內取得。', '職缺說錄取後六個月內取得即可，他已報名九月的考試。', '雙篇推論：期限條件 + 已報名', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'business', 2252);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7072', 0, 'He failed the exam last year.', '他去年考試沒過。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7072', 1, 'He received it in September.', '他九月已取得。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7072', 2, 'It is not required for the job.', '這個職位不需要。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7072', 3, 'He is likely to obtain it within the required time.', '他很可能在規定期限內取得。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7073', 'N7-18', 'reading', 'Part 7・細節', 'When did Mr. Rivera submit his application?', 1, '問：Rivera 先生何時提交申請？答：截止日前。', '他 7 月 9 日寄信，截止日是 7 月 15 日。', '比較日期', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 4, 'business', 2253);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7073', 0, 'After the deadline', '截止日後');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7073', 1, 'Before the deadline', '截止日前');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7073', 2, 'It is not stated.', '沒有說明');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7073', 3, 'On the deadline', '截止日當天');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7074', 'N7-18', 'reading', 'Part 7・字彙', 'In the job posting, the word "occasional" is closest in meaning to', 2, '問：occasional 意思最接近？答：infrequent。', 'occasional weekend shifts 是「偶爾的週末班」，即不常有的。', 'occasional = sometimes, not often', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'business', 2254);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7074', 0, 'extended', '延長的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7074', 1, 'required', '必須的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7074', 2, 'infrequent', '不常的');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7074', 3, 'regular', '定期的');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7075', 'N7-19', 'reading', 'Part 7・細節', 'According to the policy, how long do customers have to return unused items?', 2, '問：未使用的商品可在多久內退貨？答：60 天。', 'Unused items ... within 60 days。', '細節題找數字', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'shopping', 2255);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7075', 0, '7 days', '7 天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7075', 1, '90 days', '90 天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7075', 2, '60 days', '60 天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7075', 3, '30 days', '30 天');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7076', 'N7-19', 'reading', 'Part 7・雙篇推論', 'Why is Ms. Park allowed to return the tent?', 1, '問：為什麼 Park 小姐可以退帳篷？答：有瑕疵且在 30 天內購買。', '帳篷用過但桿子斷了（瑕疵），購買約三週，符合「用過的瑕疵品 30 天內可退」。', '雙篇推論：把情況套到規定', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 5, 'shopping', 2256);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7076', 0, 'It is unused.', '沒用過。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7076', 1, 'It is defective and was bought within 30 days.', '有瑕疵且在 30 天內購買。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7076', 2, 'It was a Final Sale item.', '是最終特賣品。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7076', 3, 'She is a Rewards member.', '她是會員。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7077', 'N7-19', 'reading', 'Part 7・細節', 'Where will Ms. Park return the tent?', 1, '問：Park 小姐會在哪裡退帳篷？答：在門市。', 'I''ll bring it there，指辦公室附近的門市。', '注意干擾：office 只是位置參考', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 4, 'shopping', 2257);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7077', 0, 'At her office', '在她辦公室');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7077', 1, 'At a store', '在門市');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7077', 2, 'At a campsite', '在營地');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7077', 3, 'By mail', '郵寄');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7078', 'N7-19', 'reading', 'Part 7・雙篇推論', 'What would Ms. Park most likely have received if she had not asked for an exchange?', 1, '問：如果 Park 小姐沒有要求換貨，她最可能拿到什麼？答：購物金。', '用過的瑕疵品退貨給的是 store credit，不是退款。', '雙篇推論：用過 → store credit', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'shopping', 2258);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7078', 0, 'Nothing', '什麼都沒有');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7078', 1, 'Store credit', '購物金');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7078', 2, 'A full cash refund', '全額現金退款');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7078', 3, 'A discount coupon', '折價券');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7079', 'N7-19', 'reading', 'Part 7・細節', 'What does the agent ask Ms. Park to bring?', 2, '問：客服請 Park 小姐帶什麼？答：訂單證明。', 'Please bring your order confirmation。', 'order confirmation = proof of order', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 3, 'shopping', 2259);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7079', 0, 'Her membership card', '會員卡');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7079', 1, 'A photo ID', '附照片證件');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7079', 2, 'Proof of her order', '訂單證明');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7079', 3, 'The tent''s original box', '帳篷原包裝');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7080', 'N7-20', 'reading', 'Part 7・細節', 'Which class includes the cost of materials?', 1, '問：哪堂課包含材料費？答：家常料理入門。', '表格中 *Includes all ingredients 標在 Home Cooking Basics。', '星號註解', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'community', 2260);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7080', 0, 'Yoga for Beginners', '初級瑜伽');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7080', 1, 'Home Cooking Basics', '家常料理入門');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7080', 2, 'Beginner Watercolor', '水彩入門');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7080', 3, 'Introduction to Photography', '攝影入門');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7081', 'N7-20', 'reading', 'Part 7・雙篇對照', 'On which days does Mr. Walsh want to attend classes?', 3, '問：Walsh 先生想在哪幾天上課？答：週一與週三。', '他想學畫畫（水彩，週一）和西班牙語（週三）。', '雙篇對照：興趣 → 課程 → 日期', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 4, 'community', 2261);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7081', 0, 'Tuesday and Thursday', '週二與週四');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7081', 1, 'Monday and Tuesday', '週一與週二');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7081', 2, 'Wednesday and Saturday', '週三與週六');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7081', 3, 'Monday and Wednesday', '週一與週三');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7082', 'N7-20', 'reading', 'Part 7・雙篇推論', 'Why does Mr. Walsh expect to arrive late?', 0, '問：Walsh 先生為什麼預期會遲到？答：課程在他下班時開始。', '水彩課 6 點開始，他 6 點下班，還要 20 分鐘車程。', '雙篇推論：時間比對', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'community', 2262);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7082', 0, 'The class begins when he finishes work.', '課程在他下班時開始。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7082', 1, 'He lives far from Oakdale.', '他住得離 Oakdale 很遠。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7082', 2, 'He has another class first.', '他先有另一堂課。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7082', 3, 'He will be traveling.', '他要出差。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7083', 'N7-20', 'reading', 'Part 7・雙篇計算', 'How much will Mr. Walsh pay if he takes the two classes he wants most?', 3, '問：如果 Walsh 先生上最想上的兩堂課，要付多少？答：145 美元。', '水彩 90 + 西班牙語 85 = 175，他是居民每堂扣 15，共扣 30，175 − 30 = 145。', '雙篇計算：每堂課都有折扣', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'community', 2263);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7083', 0, '$195', '195 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7083', 1, '$175', '175 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7083', 2, '$160', '160 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7083', 3, '$145', '145 美元');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7084', 'N7-20', 'reading', 'Part 7・細節', 'What does Mr. Walsh say about the photography class?', 2, '問：Walsh 先生對攝影課說了什麼？答：是可能的替代選擇。', 'If that''s a problem, I''m also interested in the photography class instead。', 'instead = 替代', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'community', 2264);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7084', 0, 'It is too expensive.', '太貴了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7084', 1, 'He has taken it before.', '他上過。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7084', 2, 'It is a possible alternative.', '是可能的替代選擇。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7084', 3, 'It is full.', '已額滿。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7085', 'N7-21', 'reading', 'Part 7・細節', 'How long is the quote valid?', 2, '問：報價有效期多久？答：一個月。', 'Valid for 30 days，約一個月。', '30 days ≈ one month', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'business', 2265);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7085', 0, 'Five days', '五天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7085', 1, 'Ten days', '十天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7085', 2, 'One month', '一個月');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7085', 3, 'One week', '一週');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7086', 'N7-21', 'reading', 'Part 7・細節', 'Why is Mr. Cho removing an item from the order?', 3, '問：Cho 先生為什麼刪除一項商品？答：他要向別家公司買。', '名片要向已經合作的另一家供應商訂。', 'another supplier = a different company', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 4, 'business', 2266);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7086', 0, 'His client canceled it.', '客戶取消了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7086', 1, 'It was printed incorrectly.', '印錯了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7086', 2, 'It is too expensive.', '太貴了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7086', 3, 'He will buy it from a different company.', '他要向別家公司買。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7087', 'N7-21', 'reading', 'Part 7・雙篇計算', 'What will be the new total before delivery fees?', 1, '問：新的總額（不含運費）是多少？答：1,236 美元。', '去掉名片後 900 + 130 = 1,030，加急件加 20%：1,030 × 1.2 = 1,236。', '雙篇計算：先扣項目再加成', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'business', 2267);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7087', 0, '$1,110', '1,110 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7087', 1, '$1,236', '1,236 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7087', 2, '$1,332', '1,332 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7087', 3, '$1,030', '1,030 美元');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7088', 'N7-21', 'reading', 'Part 7・雙篇推論', 'Will the revised order qualify for free delivery?', 3, '問：修改後的訂單符合免運嗎？答：會，因為超過 1,000 美元。', '修改後總額 1,236 美元，超過 1,000 美元。', '雙篇推論：用計算結果對照條件', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'business', 2268);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7088', 0, 'It depends on the client''s location.', '看客戶地點而定。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7088', 1, 'No, because business cards were removed.', '不會，因為刪了名片。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7088', 2, 'No, because rush orders are excluded.', '不會，急件不適用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7088', 3, 'Yes, because it is over $1,000.', '會，因為超過 1,000 美元。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7089', 'N7-21', 'reading', 'Part 7・細節', 'Why does Ridgeway Marketing need the rush service?', 1, '問：Ridgeway 為什麼需要急件服務？答：上市日提前了。', 'our client moved their product launch up by a week。', 'move up = 提前', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'business', 2269);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7089', 0, 'A delivery was late.', '送貨遲了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7089', 1, 'A launch date was moved earlier.', '上市日提前了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7089', 2, 'The printer was busy.', '印刷廠很忙。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7089', 3, 'The banners were damaged.', '布條損壞了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7090', 'N7-22', 'reading', 'Part 7・細節', 'What is included in the registration fee?', 3, '問：報名費包含什麼？答：午餐。', 'Registration includes lunch and all sessions。', 'lunch = a midday meal', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'business', 2270);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7090', 0, 'A book by the keynote speaker', '主講人的書');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7090', 1, 'A hotel room', '飯店房間');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7090', 2, 'Parking', '停車');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7090', 3, 'A midday meal', '午餐');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7091', 'N7-22', 'reading', 'Part 7・三篇推論', 'What topic is Mr. Simmons most likely interested in?', 3, '問：Simmons 先生最可能對什麼主題有興趣？答：聘用員工。', '他選了 Workshop B：Hiring Your First Employee。', '三篇對照：確認單 → 議程', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 5, 'business', 2271);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7091', 0, 'Online advertising', '網路廣告');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7091', 1, 'Borrowing money', '借錢');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7091', 2, 'Opening a second store', '開第二家店');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7091', 3, 'Taking on staff', '聘用員工');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7092', 'N7-22', 'reading', 'Part 7・三篇整合', 'Where will Mr. Simmons most likely be at 1:30 p.m.?', 0, '問：Simmons 先生 1:30 最可能在哪裡？答：在主廳。', '他原選的 Workshop D 取消，可改上 Workshop C，而 C 已移到 Main Hall。', '三篇整合：確認單 + 異動信 + 議程', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'business', 2272);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7092', 0, 'In the Main Hall', '在主廳');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7092', 1, 'In Room 101', '在 101 室');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7092', 2, 'In the Atrium', '在中庭');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7092', 3, 'In Room 102', '在 102 室');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7093', 'N7-22', 'reading', 'Part 7・細節', 'Why was a session canceled?', 0, '問：為什麼取消一場研習？答：講者家裡有急事。', 'because of a family emergency。', 'family emergency = personal emergency', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 4, 'business', 2273);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7093', 0, 'A speaker had a personal emergency.', '講者家裡有急事。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7093', 1, 'A room was unavailable.', '會議室不能用。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7093', 2, 'The forum was postponed.', '論壇延期。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7093', 3, 'Too few people registered.', '報名人數太少。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7094', 'N7-22', 'reading', 'Part 7・三篇推論', 'What is suggested about Ms. Sandoval?', 0, '問：關於 Sandoval 小姐可推知什麼？答：她會在主廳發言。', '她會參加下午的座談，議程顯示 Panel Discussion 在 Main Hall。', '三篇推論：異動信 + 議程地點', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 5, 'business', 2274);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7094', 0, 'She will speak in the Main Hall.', '她會在主廳發言。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7094', 1, 'She founded Jensen Home Goods.', '她創辦了 Jensen Home Goods。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7094', 2, 'She will lead Workshop C.', '她會帶 Workshop C。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7094', 3, 'She organized the forum.', '她籌辦了論壇。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7095', 'N7-23', 'reading', 'Part 7・細節', 'What do all packages have in common?', 0, '問：所有方案的共同點是什麼？答：必須提前一週預訂。', 'must be booked at least seven days in advance。', 'seven days = a week', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'travel', 2275);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7095', 0, 'They must be reserved a week ahead.', '必須提前一週預訂。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7095', 1, 'They are for three nights.', '都是三晚。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7095', 2, 'They include dinner.', '都包含晚餐。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7095', 3, 'They include spa treatments.', '都包含 SPA。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7096', 'N7-23', 'reading', 'Part 7・三篇對照', 'How many nights did the Martins family stay?', 0, '問：Martins 一家住了幾晚？答：三晚。', '7 月 18 日入住、21 日退房，共三晚，也符合 Family Fun 的三晚方案。', '日期計算', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 4, 'travel', 2276);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7096', 0, 'Three', '三晚');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7096', 1, 'Five', '五晚');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7096', 2, 'Four', '四晚');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7096', 3, 'Two', '兩晚');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7097', 'N7-23', 'reading', 'Part 7・細節', 'What did Ms. Martins like about her stay?', 0, '問：Martins 小姐喜歡這次住宿的什麼？答：房間大小。', 'The suite was spacious，spacious 是寬敞。', 'spacious = large', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 4, 'travel', 2277);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7097', 0, 'The size of the room', '房間大小');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7097', 1, 'The aquarium', '水族館');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7097', 2, 'The dinner', '晚餐');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7097', 3, 'The spa', 'SPA');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7098', 'N7-23', 'reading', 'Part 7・三篇推論', 'Why does Ms. Martins believe she should receive a refund?', 3, '問：Martins 小姐為什麼認為應該退費？答：四人早餐包含在方案中。', 'Family Fun 包含最多四人的每日早餐，她們是兩大兩小，卻被收了小孩的早餐錢。', '三篇推論：方案內容 + 人數 + 客訴', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'travel', 2278);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7098', 0, 'She was charged twice for the room.', '房費被收了兩次。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7098', 1, 'The suite was not clean.', '套房不乾淨。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7098', 2, 'She canceled a meal.', '她取消了一餐。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7098', 3, 'Breakfast for four was part of her package.', '四人早餐包含在方案中。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7099', 'N7-23', 'reading', 'Part 7・細節', 'What does Ms. Martins say happened after she showed her confirmation?', 0, '問：她出示確認單後發生什麼事？答：沒人回覆這件事。', 'no one followed up with us。', 'follow up = 後續處理', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'travel', 2279);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7099', 0, 'Nobody contacted her about the issue.', '沒人回覆這件事。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7099', 1, 'She was given a refund immediately.', '立刻退費。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7099', 2, 'The manager apologized.', '經理道歉了。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7099', 3, 'She was moved to another room.', '她被換到別的房間。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7100', 'N7-24', 'reading', 'Part 7・細節', 'According to the policy, how far in advance must travel be approved?', 0, '問：出差必須提前多久核准？答：兩週。', 'at least 14 days before departure。', '14 days = two weeks', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'business', 2280);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7100', 0, 'Two weeks', '兩週');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7100', 1, 'One month', '一個月');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7100', 2, 'Five days', '五天');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7100', 3, 'One week', '一週');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7101', 'N7-24', 'reading', 'Part 7・三篇推論', 'Why was Ms. Lindgren allowed to fly business class?', 2, '問：為什麼 Lindgren 小姐可以坐商務艙？答：航程超過八小時。', '政策規定國際航班超過八小時可坐商務艙，她的航程約 16 小時。', '三篇推論：政策條件 + 申請表數據', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 5, 'business', 2281);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7101', 0, 'She paid the difference herself.', '她自付差額。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7101', 1, 'She is a department head.', '她是部門主管。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7101', 2, 'Her flight is longer than eight hours.', '航程超過八小時。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7101', 3, 'Economy class was full.', '經濟艙客滿。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7102', 'N7-24', 'reading', 'Part 7・三篇計算', 'What meal allowance will Ms. Lindgren most likely receive per day for the original trip?', 0, '問：原本的行程中，Lindgren 小姐每天的餐費津貼最可能是多少？答：50 美元。', '10 月 6 日到 12 日共七天，超過五天，每日津貼是 50 美元。', '三篇計算：日期 → 天數 → 適用級距', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'business', 2282);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7102', 0, '$50', '50 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7102', 1, '$200', '200 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7102', 2, '$245', '245 美元');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7102', 3, '$60', '60 美元');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7103', 'N7-24', 'reading', 'Part 7・細節', 'Why does Ms. Lindgren need to contact the Finance Department?', 2, '問：Lindgren 小姐為什麼要聯絡財務部？答：飯店超過上限。', '一晚 245 美元超過 200 美元上限，需要財務部事先核准。', '政策 4.4 + 申請表房價', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 4, 'business', 2283);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7103', 0, 'She is visiting a new supplier.', '她要拜訪新供應商。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7103', 1, 'Her flight was too expensive.', '機票太貴。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7103', 2, 'Her hotel costs more than the limit.', '飯店超過上限。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7103', 3, 'She submitted her form late.', '她太晚交表。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7104', 'N7-24', 'reading', 'Part 7・細節', 'What does Mr. Osei ask Ms. Lindgren to do?', 0, '問：Osei 先生請 Lindgren 小姐做什麼？答：考慮延長行程。', 'Could you look into adding a day to your trip?', 'look into = 考慮、研究', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'business', 2284);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7104', 0, 'Consider extending her trip', '考慮延長行程');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7104', 1, 'Cancel a meeting', '取消會議');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7104', 2, 'Choose a cheaper hotel', '選便宜的飯店');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7104', 3, 'Change her flight', '改機票');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7105', 'N7-25', 'reading', 'Part 7・主旨', 'What is the purpose of the press release?', 1, '問：新聞稿的目的是什麼？答：介紹新產品。', 'announced the AirDesk series, a new line of lightweight laptops。', 'unveil = 發表', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'technology', 2285);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7105', 0, 'To hire a product manager', '招聘產品經理');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7105', 1, 'To introduce new products', '介紹新產品');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7105', 2, 'To recall a laptop', '召回筆電');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7105', 3, 'To announce a price reduction', '宣布降價');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7106', 'N7-25', 'reading', 'Part 7・細節', 'What feature did customers most want, according to Mr. Mori?', 1, '問：根據 Mori 先生，客戶最想要什麼？答：續航力長。', 'a laptop that could last a full workday without being plugged in。', 'last without being plugged in = battery life', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 4, 'technology', 2286);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7106', 0, 'A lower price', '更低價格');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7106', 1, 'Long battery life', '續航力長');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7106', 2, 'Better security', '更好的安全性');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7106', 3, 'A larger screen', '更大螢幕');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7107', 'N7-25', 'reading', 'Part 7・三篇推論', 'Which model did Ms. Navarro buy?', 3, '問：Navarro 小姐買了哪一款？答：AirDesk 13。', '她選了較輕的那款，規格表顯示 13 吋重 1.1 公斤較輕；她也希望螢幕更大，符合 13 吋。', '三篇推論：評論描述 + 規格表', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'technology', 2287);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7107', 0, 'It is not possible to tell.', '無法判斷');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7107', 1, 'AirDesk 15', 'AirDesk 15');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7107', 2, 'Both models', '兩款都買');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7107', 3, 'AirDesk 13', 'AirDesk 13');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7108', 'N7-25', 'reading', 'Part 7・三篇推論', 'What can be concluded about Ms. Navarro''s purchase?', 3, '問：關於她的購買可以得出什麼結論？答：她在 3 月 20 日前訂購。', '她因為提早訂購拿到免費保護套，新聞稿說 3 月 20 日前預購才送保護套。', '三篇推論：評論 + 新聞稿條件', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'technology', 2288);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7108', 0, 'She paid $1,299.', '她付了 1,299 美元。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7108', 1, 'She received a two-year warranty.', '她拿到兩年保固。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7108', 2, 'She bought it in Seattle.', '她在西雅圖買的。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7108', 3, 'She ordered it before March 20.', '她在 3 月 20 日前訂購。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7109', 'N7-25', 'reading', 'Part 7・字彙', 'In the review, the word "trade-off" is closest in meaning to', 2, '問：trade-off 意思最接近？答：compromise。', '為了輕便而接受較小螢幕，是一種取捨、折衷。', 'trade-off = 取捨', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'technology', 2289);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7109', 0, 'exchange rate', '匯率');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7109', 1, 'bargain', '便宜貨');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7109', 2, 'compromise', '折衷');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7109', 3, 'delivery', '交貨');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7110', 'N7-26', 'reading', 'Part 7・細節', 'What is the purpose of the holiday drive?', 2, '問：這次假期募集活動的目的是什麼？答：為家庭提供食物。', 'provide holiday meals to more than 2,000 local families。', 'meals = food', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'community', 2290);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7110', 0, 'To collect clothing', '募集衣物');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7110', 1, 'To recruit paid staff', '招募正職員工');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7110', 2, 'To provide food to families', '為家庭提供食物');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7110', 3, 'To raise money for a school', '為學校募款');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7111', 'N7-26', 'reading', 'Part 7・三篇推論', 'Why was Owen not assigned to his first choice?', 2, '問：Owen 為什麼沒有被分到第一志願？答：他不符合年齡規定。', '司機必須年滿 21 歲，Owen 17 歲。', '三篇推論：表單年齡 + 信件規定', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 5, 'community', 2291);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7111', 0, 'The role was already filled.', '職位已滿。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7111', 1, 'He does not have a vehicle.', '他沒有車。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7111', 2, 'He does not meet an age requirement.', '他不符合年齡規定。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7111', 3, 'He is only available on weekends.', '他只有週末有空。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7112', 'N7-26', 'reading', 'Part 7・三篇整合', 'What time will Owen''s first shift most likely begin?', 3, '問：Owen 第一次值班最可能幾點開始？答：上午 10 點。', '他被分到第二志願包裝餐盒，傳單上週末班是 10 a.m. – 2 p.m.。', '三篇整合：表單第二志願 → 傳單時間', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'community', 2292);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7112', 0, '8 a.m.', '上午 8 點');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7112', 1, '2 p.m.', '下午 2 點');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7112', 2, '9 a.m.', '上午 9 點');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7112', 3, '10 a.m.', '上午 10 點');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7113', 'N7-26', 'reading', 'Part 7・三篇推論', 'What document does Ms. Medina ask Owen to send?', 3, '問：Medina 小姐請 Owen 寄什麼文件？答：家長同意書。', '傳單說未滿 18 歲需要家長簽同意書，Owen 17 歲。', '三篇推論：信件「傳單上提到的表格」→ 傳單', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'community', 2293);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7113', 0, 'A school transcript', '成績單');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7113', 1, 'A copy of his driver''s license', '駕照影本');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7113', 2, 'An insurance certificate', '保險證明');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7113', 3, 'A parental consent form', '家長同意書');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7114', 'N7-26', 'reading', 'Part 7・細節', 'What does Ms. Medina say about Owen''s friends?', 0, '問：Medina 小姐對 Owen 的朋友說了什麼？答：他們可以一起值班。', 'Your friends are welcome to join the same shift。', 'same shift = same time', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'community', 2294);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7114', 0, 'They can volunteer at the same time.', '他們可以一起值班。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7114', 1, 'They will drive Owen.', '他們會載 Owen。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7114', 2, 'They must be over 21.', '他們必須超過 21 歲。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7114', 3, 'They have already registered.', '他們已經報名了。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7115', 'N7-27', 'reading', 'Part 7・細節', 'What change is being made to Route 8?', 1, '問：8 號公車有什麼改變？答：將服務新區域。', 'Route 8 will be extended to serve the new Lakeside Business Park。月票價格不變。', 'extended to serve = 延伸服務', 7, 'Part 7 閱讀理解・第 1/5 題', NULL, 3, 'transport', 2295);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7115', 0, 'Its fare will increase.', '票價將上漲。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7115', 1, 'It will serve a new area.', '將服務新區域。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7115', 2, 'It will run on weekends.', '將在週末行駛。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7115', 3, 'It will be replaced by Route 3.', '將由 3 號公車取代。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7116', 'N7-27', 'reading', 'Part 7・三篇推論', 'What is suggested about Priya?', 1, '問：關於 Priya 可推知什麼？答：她在 Lakeside 商業園區上班。', '她說 8 號公車延伸到園區後她就不用轉車，表示她要去那裡。', '三篇推論：簡訊 + 公告', 7, 'Part 7 閱讀理解・第 2/5 題', NULL, 4, 'transport', 2296);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7116', 0, 'She works at Hillside Mall.', '她在 Hillside 購物中心上班。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7116', 1, 'She works at Lakeside Business Park.', '她在 Lakeside 商業園區上班。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7116', 2, 'She lives near Elm Street.', '她住在 Elm 街附近。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7116', 3, 'She drives to work.', '她開車上班。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7117', 'N7-27', 'reading', 'Part 7・三篇整合', 'What time will Priya most likely arrive at her destination if she takes the bus she mentions?', 2, '問：如果 Priya 搭她提到的那班車，最可能幾點到？答：8:25。', '7:45 從 Central Station 出發的車，8:25 到 Lakeside Business Park，剛好在 8:30 上班前。', '三篇整合：時刻表查詢', 7, 'Part 7 閱讀理解・第 3/5 題', NULL, 5, 'transport', 2297);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7117', 0, '7:45', '7:45');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7117', 1, '8:10', '8:10');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7117', 2, '8:25', '8:25');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7117', 3, '8:55', '8:55');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7118', 'N7-27', 'reading', 'Part 7・意圖', 'At 6:15 p.m., what does James mean when he writes, "Not so great for me"?', 1, '問：James 寫「對我不太好」是什麼意思？答：改變會讓他通勤更麻煩。', '他平常在 Elm 街上車，8 號公車不再停 Elm 街。', '意圖題：連結公告與下一則簡訊', 7, 'Part 7 閱讀理解・第 4/5 題', NULL, 5, 'transport', 2298);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7118', 0, 'He missed the bus.', '他錯過了公車。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7118', 1, 'The change will make his commute harder.', '改變會讓他通勤更麻煩。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7118', 2, 'He has to pay more.', '他要多付錢。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7118', 3, 'He does not like his job.', '他不喜歡工作。');
INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ('N7119', 'N7-27', 'reading', 'Part 7・細節', 'Why does James expect to leave home earlier?', 0, '問：James 為什麼預期要提早出門？答：公車班次較少。', 'it only runs every 30 minutes，指 3 號公車。', 'every 30 minutes = less frequently', 7, 'Part 7 閱讀理解・第 5/5 題', NULL, 4, 'transport', 2299);
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7119', 0, 'A bus runs less frequently.', '公車班次較少。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7119', 1, 'His office is moving.', '他辦公室要搬。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7119', 2, 'He must buy a new pass.', '他得買新月票。');
INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES ('N7119', 3, 'Traffic will be heavier.', '交通會更塞。');
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-001', 'N2-001', 'audio', 'N2-001.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:chip"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-002', 'N2-002', 'audio', 'N2-002.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-003', 'N2-003', 'audio', 'N2-003.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-004', 'N2-004', 'audio', 'N2-004.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-005', 'N2-005', 'audio', 'N2-005.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-006', 'N2-006', 'audio', 'N2-006.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-007', 'N2-007', 'audio', 'N2-007.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-008', 'N2-008', 'audio', 'N2-008.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-009', 'N2-009', 'audio', 'N2-009.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:magnus"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-010', 'N2-010', 'audio', 'N2-010.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-011', 'N2-011', 'audio', 'N2-011.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-012', 'N2-012', 'audio', 'N2-012.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-013', 'N2-013', 'audio', 'N2-013.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-014', 'N2-014', 'audio', 'N2-014.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-015', 'N2-015', 'audio', 'N2-015.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-016', 'N2-016', 'audio', 'N2-016.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-017', 'N2-017', 'audio', 'N2-017.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-018', 'N2-018', 'audio', 'N2-018.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}, {"label": "Woman", "voice": "avocado_v2:melody"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-019', 'N2-019', 'audio', 'N2-019.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-020', 'N2-020', 'audio', 'N2-020.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-021', 'N2-021', 'audio', 'N2-021.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-022', 'N2-022', 'audio', 'N2-022.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-023', 'N2-023', 'audio', 'N2-023.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-024', 'N2-024', 'audio', 'N2-024.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-025', 'N2-025', 'audio', 'N2-025.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-026', 'N2-026', 'audio', 'N2-026.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-027', 'N2-027', 'audio', 'N2-027.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-028', 'N2-028', 'audio', 'N2-028.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-029', 'N2-029', 'audio', 'N2-029.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-030', 'N2-030', 'audio', 'N2-030.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}, {"label": "Woman", "voice": "avocado_v2:melody"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-031', 'N2-031', 'audio', 'N2-031.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-032', 'N2-032', 'audio', 'N2-032.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:melody"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-033', 'N2-033', 'audio', 'N2-033.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-034', 'N2-034', 'audio', 'N2-034.mp3', '[{"label": "Man", "voice": "avocado_v2:conor"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-035', 'N2-035', 'audio', 'N2-035.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-036', 'N2-036', 'audio', 'N2-036.mp3', '[{"label": "Man", "voice": "avocado_v2:conor"}, {"label": "Woman", "voice": "avocado_v2:melody"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-037', 'N2-037', 'audio', 'N2-037.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-038', 'N2-038', 'audio', 'N2-038.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-039', 'N2-039', 'audio', 'N2-039.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-040', 'N2-040', 'audio', 'N2-040.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-041', 'N2-041', 'audio', 'N2-041.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-042', 'N2-042', 'audio', 'N2-042.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-043', 'N2-043', 'audio', 'N2-043.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-044', 'N2-044', 'audio', 'N2-044.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-045', 'N2-045', 'audio', 'N2-045.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:magnus"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-046', 'N2-046', 'audio', 'N2-046.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-047', 'N2-047', 'audio', 'N2-047.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:conor"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-048', 'N2-048', 'audio', 'N2-048.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-049', 'N2-049', 'audio', 'N2-049.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-050', 'N2-050', 'audio', 'N2-050.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:melody"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-051', 'N2-051', 'audio', 'N2-051.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-052', 'N2-052', 'audio', 'N2-052.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-053', 'N2-053', 'audio', 'N2-053.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:chip"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-054', 'N2-054', 'audio', 'N2-054.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-055', 'N2-055', 'audio', 'N2-055.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}, {"label": "Man", "voice": "avocado_v2:magnus"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-056', 'N2-056', 'audio', 'N2-056.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-057', 'N2-057', 'audio', 'N2-057.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-058', 'N2-058', 'audio', 'N2-058.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-059', 'N2-059', 'audio', 'N2-059.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-060', 'N2-060', 'audio', 'N2-060.mp3', '[{"label": "Man", "voice": "avocado_v2:conor"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-061', 'N2-061', 'audio', 'N2-061.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-062', 'N2-062', 'audio', 'N2-062.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N2-063', 'N2-063', 'audio', 'N2-063.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:chip"}]', 105, 850, 600, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-01', 'N3-01', 'audio', 'N3-01.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}, {"label": "Man", "voice": "avocado_v2:chip"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-02', 'N3-02', 'audio', 'N3-02.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-03', 'N3-03', 'audio', 'N3-03.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:chip"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-04', 'N3-04', 'audio', 'N3-04.mp3', '[{"label": "Mr. Novak", "voice": "avocado_v2:conor"}, {"label": "Ms. Shah", "voice": "avocado_v2:isabella"}, {"label": "Mr. Torres", "voice": "avocado_v2:chip"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-05', 'N3-05', 'audio', 'N3-05.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-06', 'N3-06', 'audio', 'N3-06.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:magnus"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-07', 'N3-07', 'audio', 'N3-07.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}, {"label": "Woman", "voice": "avocado_v2:melody"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-08', 'N3-08', 'audio', 'N3-08.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:magnus"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-09', 'N3-09', 'audio', 'N3-09.mp3', '[{"label": "Ms. Reed", "voice": "avocado_v2:MAI_01"}, {"label": "Mr. Ito", "voice": "avocado_v2:chip"}, {"label": "Ms. Brooks", "voice": "avocado_v2:isabella"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-10', 'N3-10', 'audio', 'N3-10.mp3', '[{"label": "Man", "voice": "avocado_v2:magnus"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-11', 'N3-11', 'audio', 'N3-11.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}, {"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-12', 'N3-12', 'audio', 'N3-12.mp3', '[{"label": "Man", "voice": "avocado_v2:conor"}, {"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N3-13', 'N3-13', 'audio', 'N3-13.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}, {"label": "Man", "voice": "avocado_v2:chip"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-01', 'N4-01', 'audio', 'N4-01.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-02', 'N4-02', 'audio', 'N4-02.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-03', 'N4-03', 'audio', 'N4-03.mp3', '[{"label": "Woman", "voice": "avocado_v2:vdc_5"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-04', 'N4-04', 'audio', 'N4-04.mp3', '[{"label": "Man", "voice": "avocado_v2:conor"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-05', 'N4-05', 'audio', 'N4-05.mp3', '[{"label": "Woman", "voice": "avocado_v2:melody"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-06', 'N4-06', 'audio', 'N4-06.mp3', '[{"label": "Man", "voice": "avocado_v2:chip"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-07', 'N4-07', 'audio', 'N4-07.mp3', '[{"label": "Woman", "voice": "avocado_v2:MAI_01"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-08', 'N4-08', 'audio', 'N4-08.mp3', '[{"label": "Man", "voice": "avocado_v2:MAI_03"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-09', 'N4-09', 'audio', 'N4-09.mp3', '[{"label": "Woman", "voice": "avocado_v2:isabella"}]', 105, 0, 0, 'pending', 0);
INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES ('audio:N4-10', 'N4-10', 'audio', 'N4-10.mp3', '[{"label": "Man", "voice": "avocado_v2:conor"}]', 105, 0, 0, 'pending', 0);
UPDATE bank_meta SET value = '3' WHERE key = 'seed_version';
UPDATE bank_meta SET value = CAST((SELECT count(*) FROM questions) AS TEXT) WHERE key = 'seeded_questions';
UPDATE bank_meta SET value = CAST((SELECT count(*) FROM question_groups) AS TEXT) WHERE key = 'seeded_groups';
COMMIT;
