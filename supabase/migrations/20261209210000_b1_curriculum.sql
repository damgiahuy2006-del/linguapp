-- LinguaApp B1 curriculum: 12 practical lessons with 10 questions each.
-- Objective answers stay in private answer tables; written responses are reviewed manually.
do $seed$
declare
  v_data jsonb := $json$
[
  {
    "slug":"life-experiences",
    "title":"Life Experiences and Milestones",
    "summary":"Talk about memorable experiences, achievements and things you have or have not done yet.",
    "unit":"Experiences and Stories",
    "vocab":[["milestone","cột mốc"],["achievement","thành tựu"],["experience","trải nghiệm"],["take part","tham gia"],["manage to","xoay xở để"],["so far","cho đến nay"],["once","đã từng"],["recently","gần đây"]],
    "grammar_title":"Present perfect and past simple",
    "grammar_explanation":"Use the present perfect for experiences or changes connected to now when the exact time is not important. Use the past simple when you say when a finished event happened.",
    "grammar_examples":["I have taken part in two charity runs.","I took part in my first run last spring.","Have you ever learned a skill online?"],
    "dialogue":[{"speaker":"Mai","text":"Have you ever volunteered at a community event?","translation":"Bạn đã từng tình nguyện tại một sự kiện cộng đồng chưa?"},{"speaker":"Ben","text":"Yes. I helped at a book fair last year, and I have met some great people through it.","translation":"Rồi. Năm ngoái mình giúp ở hội chợ sách và nhờ đó mình đã gặp được vài người rất tuyệt."}],
    "reading":"Linh has tried several activities since she moved to the city. She joined a photography group two years ago and has visited many local markets with its members. Last month, she helped organize an exhibition. She was nervous at first, but the visitors enjoyed her pictures. She has not decided what to learn next, but she would like to try pottery.",
    "speaking_prompt":"Describe an experience that taught you something useful. Say when it happened and what you learned.",
    "writing_prompt":"Write 80–100 words about an achievement or new experience. Include when it happened and why it matters to you.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"I ___ three new colleagues since I started this job.","explanation":"Use the present perfect with 'since' for a period continuing to now.","options":["met","have met","was meeting","meet"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Which sentence gives a finished time for the event?","explanation":"'In 2023' is a finished time, so use the past simple.","options":["I have visited Hue in 2023.","I visited Hue in 2023.","I visit Hue in 2023.","I have been visiting Hue in 2023."],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A major event that marks progress in someone's life is a ___.","explanation":"'Milestone' means an important stage or event in development.","options":["milestone","routine","delay","receipt"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"Why was Linh nervous about the exhibition?","explanation":"The text says she felt nervous at first when she helped organize it.","options":["She had to organize an exhibition.","She had lost her photographs.","She did not know the visitors.","She had moved away."],"correct_index":0},
      {"type":"single_choice","category":"grammar","prompt":"Choose the natural question about someone's life experience.","explanation":"Use 'Have you ever + past participle' to ask about experience.","options":["Did you ever took part in a race?","Have you ever taken part in a race?","Do you ever took part in a race?","Were you ever take part in a race?"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"If you succeed in doing something difficult, you ___ do it.","explanation":"'Manage to do something' means succeed in doing it, often with effort.","options":["avoid to","manage to","suggest doing","mind doing"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: I have lived here ___ 2022.","explanation":"Use 'since' before the point when a continuing period began.","accepted_answers":["since"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: We have raised enough money ___ far.","explanation":"'So far' means up to the present time.","accepted_answers":["so"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe one thing you have achieved and explain how you did it.","explanation":"Give a clear example, use the present perfect for experience and past simple for a finished event."},
      {"type":"short_answer","category":"writing","prompt":"Write about something you have not tried yet but would like to do, and explain why.","explanation":"Use 'haven't ... yet' and give a reason and a realistic detail."}
    ]
  },
  {
    "slug":"travel-and-changes",
    "title":"Travel Plans and Unexpected Changes",
    "summary":"Explain travel problems, describe events in progress and make polite requests.",
    "unit":"Experiences and Stories",
    "vocab":[["platform","sân ga"],["delay","sự chậm trễ"],["connection","chuyến nối"],["refund","tiền hoàn lại"],["miss a flight","lỡ chuyến bay"],["make arrangements","sắp xếp"],["reliable","đáng tin cậy"],["destination","điểm đến"]],
    "grammar_title":"Past continuous and past simple",
    "grammar_explanation":"Use the past continuous for a longer action in progress when another event happened. Use the past simple for the shorter event. Polite requests often begin with 'Could you ...?'",
    "grammar_examples":["We were waiting when the train was cancelled.","I was checking the map when you called.","Could you tell me where the bus leaves?"],
    "dialogue":[{"speaker":"Passenger","text":"Could you tell me if this train stops at Da Nang?","translation":"Bạn có thể cho tôi biết chuyến tàu này có dừng ở Đà Nẵng không?"},{"speaker":"Staff","text":"It does, but it is running twenty minutes late. You can ask at the desk about a refund.","translation":"Có, nhưng tàu đang trễ hai mươi phút. Bạn có thể hỏi quầy về việc hoàn tiền."}],
    "reading":"When our bus broke down, we were travelling through the mountains during a heavy storm. The driver contacted the company while passengers waited at a small cafe. A replacement bus arrived an hour later. We missed our connection, but the company arranged a hotel and gave us new tickets for the morning. The delay was frustrating, yet the staff kept us informed.",
    "speaking_prompt":"Tell a travel story about a problem and explain how it was solved.",
    "writing_prompt":"Write a polite message to a travel company asking for help after a delay.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"We ___ for the bus when the storm started.","explanation":"The waiting was in progress when the shorter event began.","options":["waited","were waiting","have waited","are waiting"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Choose the most polite request for information.","explanation":"'Could you tell me ...?' is a polite indirect request.","options":["Tell me the platform now.","Could you tell me which platform it is?","You tell me which platform.","Do you telling me the platform?"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A journey you take after changing from one bus or train to another is a ___.","explanation":"'Connection' can mean a later service you change to during a journey.","options":["refund","connection","destination","platform"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"What did the company do after the bus broke down?","explanation":"It arranged a hotel and issued new tickets for the morning.","options":["It cancelled the whole trip.","It arranged a hotel and new tickets.","It asked passengers to walk.","It sent the bus back immediately."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"I ___ my ticket when the announcement came.","explanation":"The ticket-checking was in progress when the announcement came.","options":["checked","was checking","have checked","am checking"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"If a service usually arrives on time and works well, it is ___.","explanation":"'Reliable' describes something that can be trusted to work well.","options":["reliable","crowded","temporary","uncertain"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: They were travelling ___ the bus broke down.","explanation":"Use 'when' to introduce the shorter event that interrupts an action.","accepted_answers":["when"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The airline gave us a ___ for the cancelled ticket.","explanation":"A refund is money returned after a purchase or cancellation.","accepted_answers":["refund"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe a travel problem you have experienced or imagine one. What would you ask the staff to do?","explanation":"Explain what happened and make a polite request with 'Could you ...?'."},
      {"type":"short_answer","category":"writing","prompt":"Write a short complaint about a delayed journey and request a reasonable solution.","explanation":"State the facts clearly, describe the effect and make a polite request."}
    ]
  },
  {
    "slug":"study-and-career",
    "title":"Study and Career Decisions",
    "summary":"Discuss skills, learning choices, work experience and future career plans.",
    "unit":"Work and Wellbeing",
    "vocab":[["qualification","bằng cấp"],["application","đơn ứng tuyển"],["training","đào tạo"],["colleague","đồng nghiệp"],["deadline","hạn chót"],["strength","điểm mạnh"],["gain experience","tích lũy kinh nghiệm"],["career path","lộ trình nghề nghiệp"]],
    "grammar_title":"Verb patterns: gerunds and infinitives",
    "grammar_explanation":"Some verbs are followed by an -ing form, such as 'enjoy' and 'avoid'; others take 'to' plus a verb, such as 'decide' and 'hope'. Use 'would like to' for a polite future preference.",
    "grammar_examples":["I enjoy working with people.","She decided to apply for the course.","We hope to gain more experience."],
    "dialogue":[{"speaker":"Nora","text":"What do you enjoy most about your training?","translation":"Bạn thích nhất điều gì ở khóa đào tạo?"},{"speaker":"Tuan","text":"I enjoy solving problems, and I hope to work in customer support after I finish.","translation":"Mình thích giải quyết vấn đề và hy vọng làm hỗ trợ khách hàng sau khi hoàn thành khóa học."}],
    "reading":"After finishing college, Minh applied for a trainee position at a design studio. He had little experience, but he showed his online portfolio and explained his strengths. His manager encouraged him to ask questions and set clear goals. Minh now works with a small team and is learning to manage projects. He hopes to lead a project next year.",
    "speaking_prompt":"Talk about a skill you enjoy using and a job or course you hope to try.",
    "writing_prompt":"Write a short application paragraph describing your strengths and one career goal.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"I enjoy ___ new software with my team.","explanation":"'Enjoy' is followed by a gerund (-ing form).","options":["learn","to learn","learning","learned"],"correct_index":2},
      {"type":"single_choice","category":"grammar","prompt":"They decided ___ for the evening course.","explanation":"'Decide' is followed by an infinitive with 'to'.","options":["apply","applying","to apply","applied"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A date by which a task must be completed is a ___.","explanation":"'Deadline' means the latest time or date to finish a task.","options":["strength","deadline","colleague","qualification"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"How did Minh show his abilities despite having little experience?","explanation":"He shared his online portfolio and described his strengths.","options":["He asked to change the deadline.","He showed his online portfolio.","He hired a larger team.","He left college early."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"She hopes ___ a project manager in the future.","explanation":"'Hope' is followed by 'to' plus the base verb.","options":["become","becoming","to become","became"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A person you work with is your ___.","explanation":"'Colleague' means someone who works with you.","options":["applicant","colleague","customer","trainer"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: He avoided ___ late for the interview.","explanation":"'Avoid' is followed by a gerund.","accepted_answers":["being"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: A university degree is one kind of ___.","explanation":"A qualification is an official record of training or education.","accepted_answers":["qualification"]},
      {"type":"short_answer","category":"speaking","prompt":"What skill would you like to improve for your future career? Explain how you could practise it.","explanation":"Name a skill, use 'would like to' and describe a practical learning step."},
      {"type":"short_answer","category":"writing","prompt":"Write a short message applying for a course or position. Include one strength and one relevant experience.","explanation":"Use a polite opening and support your strength with a specific example."}
    ]
  },
  {
    "slug":"health-and-wellbeing",
    "title":"Healthy Routines and Wellbeing",
    "summary":"Describe healthy habits, give advice and talk about obligations and possibilities.",
    "unit":"Work and Wellbeing",
    "vocab":[["balanced diet","chế độ ăn cân bằng"],["workout","buổi tập"],["stress","căng thẳng"],["sleep routine","thói quen ngủ"],["appointment","cuộc hẹn"],["symptom","triệu chứng"],["regularly","thường xuyên"],["recover","hồi phục"]],
    "grammar_title":"Advice and obligation with modal verbs",
    "grammar_explanation":"Use 'should' for advice, 'have to' for an obligation and 'might' for a possibility. Use the base form of the verb after modal verbs.",
    "grammar_examples":["You should take a short break.","I have to make an appointment.","A daily walk might improve your sleep."],
    "dialogue":[{"speaker":"A","text":"I've been feeling stressed about work. What should I do?","translation":"Mình cảm thấy căng thẳng vì công việc. Mình nên làm gì?"},{"speaker":"B","text":"You should take regular breaks. You might also try a short walk after lunch.","translation":"Bạn nên nghỉ giải lao thường xuyên. Bạn cũng có thể thử đi bộ một chút sau bữa trưa."}],
    "reading":"A healthy routine does not need to be complicated. Bao used to skip breakfast and work late, so he often felt tired. He now prepares simple meals, takes a short walk each day and keeps a regular sleep routine. When he feels stressed, he writes down the tasks he can control. These small changes have helped him feel more energetic.",
    "speaking_prompt":"Describe one healthy habit you follow and give a practical piece of advice to a friend.",
    "writing_prompt":"Write a short note giving a friend two suggestions for improving their daily routine.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"You look tired. You ___ get some rest tonight.","explanation":"Use 'should' to give advice.","options":["should","have","must to","might to"],"correct_index":0},
      {"type":"single_choice","category":"grammar","prompt":"I ___ attend a check-up tomorrow; it is required by my workplace.","explanation":"'Have to' expresses an obligation.","options":["should to","have to","might","ought"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A set of signs that show someone may be ill is a ___.","explanation":"'Symptom' means a sign of an illness or health problem.","options":["workout","symptom","appointment","routine"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"What helped Bao feel more energetic?","explanation":"He made small changes such as preparing meals, walking and sleeping regularly.","options":["He started working later.","He made several small routine changes.","He stopped taking breaks.","He avoided preparing food."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"A short walk ___ help you relax after work.","explanation":"'Might' expresses a possibility.","options":["might","has","should to","is"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"A planned visit to a doctor at a particular time is an ___.","explanation":"'Appointment' means an arranged meeting at a set time.","options":["appointment","achievement","application","exercise"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: You should ___ water during the day.","explanation":"Use the base form after 'should'.","accepted_answers":["drink"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: Walking ___ is better than exercising only once a month.","explanation":"'Regularly' means often and at consistent times.","accepted_answers":["regularly"]},
      {"type":"short_answer","category":"speaking","prompt":"Give a friend two suggestions for reducing stress during a busy week.","explanation":"Use 'should' or 'could' and make the suggestions specific."},
      {"type":"short_answer","category":"writing","prompt":"Describe one change you made or could make to support your wellbeing.","explanation":"Explain the habit, when you do it and how it may help."}
    ]
  },
  {
    "slug":"digital-communication",
    "title":"Digital Communication and Media",
    "summary":"Discuss online habits, evaluate information and report what other people have said.",
    "unit":"Technology and Society",
    "vocab":[["source","nguồn"],["account","tài khoản"],["privacy","quyền riêng tư"],["reliable","đáng tin cậy"],["share","chia sẻ"],["misleading","gây hiểu lầm"],["update","cập nhật"],["audience","độc giả"]],
    "grammar_title":"Reported speech: say and tell",
    "grammar_explanation":"Use reported speech to explain what someone said without repeating the exact words. 'Tell' usually needs an object; 'say' does not. Pronouns and verb tenses may change.",
    "grammar_examples":["Nhi said that the article was useful.","He told me he had changed his password.","They said they would share the link later."],
    "dialogue":[{"speaker":"Editor","text":"The reporter said the source was reliable.","translation":"Phóng viên nói rằng nguồn tin đáng tin cậy."},{"speaker":"Writer","text":"Did she tell you where she found it?","translation":"Cô ấy có cho bạn biết đã tìm thấy nó ở đâu không?"}],
    "reading":"Before sharing a surprising post, check who published it and when. A photo may be real but used without its original context. Compare the claim with another reliable source and look for the full article rather than a short headline. Protect your privacy by reviewing account settings and avoiding personal details in public comments.",
    "speaking_prompt":"Explain how you decide whether an online story is reliable.",
    "writing_prompt":"Write a short message reporting advice a friend gave you about online privacy.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"Mina said, 'I check the source.' Choose the correct report.","explanation":"Reported speech commonly shifts present simple to past simple after a past reporting verb.","options":["Mina said that she checked the source.","Mina told that she checks the source.","Mina said me she checked the source.","Mina said she check the source."],"correct_index":0},
      {"type":"single_choice","category":"grammar","prompt":"Which sentence uses 'tell' correctly?","explanation":"'Tell' is normally followed by a person or object.","options":["He told that the post was false.","He told me that the post was false.","He told to me the post was false.","He said me the post was false."],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"Information that can be trusted is ___.","explanation":"'Reliable' means dependable or trustworthy.","options":["misleading","reliable","private","recent"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why should readers look for the full article?","explanation":"A short headline or an image may leave out the original context.","options":["The full article always has fewer details.","A headline may not show the full context.","It changes the account password.","It makes a post more popular."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The teacher said, 'I will update the page.' Choose the correct report.","explanation":"In reported speech, 'will' often changes to 'would'.","options":["The teacher said she would update the page.","The teacher told she will update the page.","The teacher said she updates the page.","The teacher said she has update the page."],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"Personal information that should be protected online relates to ___.","explanation":"'Privacy' is the right to keep personal information protected.","options":["audience","privacy","source","update"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: He ___ me that he had changed his password.","explanation":"Use 'told' before a person/object in reported speech.","accepted_answers":["told"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: Check the ___ of a claim before you share it.","explanation":"A source is where information comes from.","accepted_answers":["source"]},
      {"type":"short_answer","category":"speaking","prompt":"Report one useful piece of advice someone has given you about using the internet.","explanation":"Use a reporting verb such as 'said' or 'told me'."},
      {"type":"short_answer","category":"writing","prompt":"Write three sentences explaining how you check an online story before sharing it.","explanation":"Mention the source, context and a second reliable source."}
    ]
  },
  {
    "slug":"environmental-action",
    "title":"Environment and Local Action",
    "summary":"Describe environmental issues and suggest practical ways a community can respond.",
    "unit":"Technology and Society",
    "vocab":[["waste","rác thải"],["recycle","tái chế"],["public transport","phương tiện công cộng"],["conserve","tiết kiệm"],["pollution","ô nhiễm"],["single-use","dùng một lần"],["neighbourhood","khu dân cư"],["volunteer","tình nguyện"]],
    "grammar_title":"First conditional and passive voice",
    "grammar_explanation":"Use the first conditional for a realistic future result: 'if + present simple, will + base verb'. Use the passive when the action is more important than who does it.",
    "grammar_examples":["If residents recycle more, less waste will go to landfill.","Plastic bottles are collected every Friday.","More trees will be planted next spring."],
    "dialogue":[{"speaker":"A","text":"What will happen if more people take the bus?","translation":"Điều gì sẽ xảy ra nếu nhiều người đi xe buýt hơn?"},{"speaker":"B","text":"There will be fewer cars on the road, and the air may become cleaner.","translation":"Sẽ có ít ô tô trên đường hơn và không khí có thể sạch hơn."}],
    "reading":"Residents of Green Street started a monthly clean-up after rubbish began collecting near the river. The local council provided gloves and bins, and a nearby school invited students to take part. After three months, less plastic was found along the riverbank. The group now plans to add recycling points. If more neighbours join, the project will cover the whole area.",
    "speaking_prompt":"Suggest one environmental improvement for your neighbourhood and explain its likely result.",
    "writing_prompt":"Write a short proposal for a local environmental activity, including who could help.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"If we ___ reusable bags, we will produce less plastic waste.","explanation":"Use the present simple in the if-clause of the first conditional.","options":["use","will use","used","are use"],"correct_index":0},
      {"type":"single_choice","category":"grammar","prompt":"Choose the correct passive sentence.","explanation":"The passive uses 'be' plus a past participle: 'are collected'.","options":["Volunteers collect the bottles every week.","The bottles are collected every week.","The bottles collected every week.","The bottles are collect every week."],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"Using something again instead of throwing it away can help reduce ___.","explanation":"'Waste' means unwanted material that is thrown away.","options":["waste","neighbourhood","transport","volunteer"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"What changed after the clean-up project began?","explanation":"The reading says less plastic was found along the riverbank after three months.","options":["The river was closed to residents.","Less plastic was found by the river.","The school stopped helping.","The council removed all the bins."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"More trees ___ near the school next year.","explanation":"Use 'will be' plus a past participle for a future passive.","options":["plant","will plant","will be planted","are planting"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A bus or train used by many members of the public is ___.","explanation":"'Public transport' includes shared services such as buses and trains.","options":["single-use","public transport","pollution","recycling"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: If the council adds more bins, residents ___ recycle more easily.","explanation":"Use 'will' plus the base verb in the result clause.","accepted_answers":["will"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: We can ___ water by fixing leaking taps.","explanation":"'Conserve' means protect or use less of a resource.","accepted_answers":["conserve"]},
      {"type":"short_answer","category":"speaking","prompt":"What could people in your area do to reduce pollution? Give one realistic suggestion.","explanation":"Describe an action and explain the likely effect."},
      {"type":"short_answer","category":"writing","prompt":"Write a first-conditional sentence about an environmental action and its result, then explain it.","explanation":"Use 'if + present simple' and 'will + base verb'."}
    ]
  },
  {
    "slug":"relationships-and-conflict",
    "title":"Relationships and Resolving Conflict",
    "summary":"Describe people clearly, express feelings and find constructive ways to resolve disagreements.",
    "unit":"People and Culture",
    "vocab":[["disagreement","bất đồng"],["apologize","xin lỗi"],["compromise","thỏa hiệp"],["supportive","hay hỗ trợ"],["misunderstanding","hiểu lầm"],["calm down","bình tĩnh lại"],["point of view","quan điểm"],["respectful","tôn trọng"]],
    "grammar_title":"Defining relative clauses",
    "grammar_explanation":"Use 'who' for people, 'which' for things and 'where' for places to add information that identifies a person, thing or place.",
    "grammar_examples":["A mediator is someone who helps people talk.","This is the message which caused the misunderstanding.","We met in the cafe where we first became friends."],
    "dialogue":[{"speaker":"A","text":"I think we misunderstood each other about the meeting time.","translation":"Mình nghĩ chúng ta đã hiểu lầm nhau về giờ họp."},{"speaker":"B","text":"You may be right. Let's explain our point of view and find a compromise.","translation":"Có thể bạn đúng. Hãy giải thích quan điểm của mình và tìm cách thỏa hiệp."}],
    "reading":"When An and Jo disagreed about a group project, they stopped replying to each other's messages. Their classmate, who was leading the project, invited them to talk. Each person explained what they needed, and they realized that both had misunderstood the deadline. They apologized and divided the work again. The conversation was uncomfortable, but it helped the group move forward.",
    "speaking_prompt":"Describe a misunderstanding and explain how people could resolve it respectfully.",
    "writing_prompt":"Write a calm message to someone after a small disagreement. Explain your view and suggest a next step.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"A mentor is someone ___ gives advice and support.","explanation":"Use 'who' to refer to a person in a relative clause.","options":["which","who","where","when"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"This is the place ___ we had our first meeting.","explanation":"Use 'where' to refer to a place.","options":["who","which","where","whose"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"An agreement where each person gives up something is a ___.","explanation":"'Compromise' means an agreement reached by each side making a concession.","options":["disagreement","compromise","misunderstanding","deadline"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why did An and Jo divide the work again?","explanation":"They discovered they had misunderstood the deadline and then agreed to reorganize the work.","options":["Their classmate cancelled the project.","They wanted to avoid speaking again.","They understood the deadline differently.","They had finished all the work."],"correct_index":2},
      {"type":"single_choice","category":"grammar","prompt":"Choose the sentence with the correct relative pronoun.","explanation":"Use 'which' to refer to a thing such as a message.","options":["The message who caused the problem was unclear.","The message which caused the problem was unclear.","The message where caused the problem was unclear.","The message when caused the problem was unclear."],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A person who listens and helps you when you have a problem is ___.","explanation":"'Supportive' describes someone who provides help and encouragement.","options":["supportive","single-use","reliable","temporary"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: A mediator is a person ___ helps two sides communicate.","explanation":"Use 'who' for a person.","accepted_answers":["who"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: I didn't hear the full explanation, so there was a ___.","explanation":"A misunderstanding is a failure to understand someone correctly.","accepted_answers":["misunderstanding"]},
      {"type":"short_answer","category":"speaking","prompt":"What would you say to apologize for a misunderstanding?","explanation":"Acknowledge the misunderstanding, apologize and offer a way forward."},
      {"type":"short_answer","category":"writing","prompt":"Write two respectful sentences explaining a different point of view.","explanation":"Use calm language and show that you understand the other person's perspective."}
    ]
  },
  {
    "slug":"culture-and-events",
    "title":"Culture, Events and Traditions",
    "summary":"Describe cultural events, explain how they are organized and compare traditions.",
    "unit":"People and Culture",
    "vocab":[["tradition","truyền thống"],["celebrate","kỷ niệm"],["performance","buổi biểu diễn"],["costume","trang phục"],["custom","phong tục"],["local craft","đồ thủ công địa phương"],["annual","hằng năm"],["take place","diễn ra"]],
    "grammar_title":"Present and past passive",
    "grammar_explanation":"Use the passive when the activity or result matters more than the person doing it. Form it with a suitable form of 'be' and a past participle.",
    "grammar_examples":["The festival is held every autumn.","Traditional songs were performed in the square.","The costumes are made by local artists."],
    "dialogue":[{"speaker":"Visitor","text":"When is the lantern festival held?","translation":"Lễ hội đèn lồng được tổ chức khi nào?"},{"speaker":"Resident","text":"It takes place in October. Local crafts are displayed, and music is performed in the old square.","translation":"Lễ hội diễn ra vào tháng Mười. Đồ thủ công địa phương được trưng bày và âm nhạc được biểu diễn ở quảng trường cổ."}],
    "reading":"The town's harvest festival has been celebrated for generations. In the morning, local food is prepared in the market, and traditional dances are performed near the river. Visitors can watch crafts being made and speak with local artists. The event is organized by volunteers, so residents are encouraged to help with cleaning and set-up.",
    "speaking_prompt":"Describe a celebration or tradition in your area and explain what visitors can see.",
    "writing_prompt":"Write a short description of a cultural event using at least two passive sentences.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"The annual music festival ___ in the central park.","explanation":"Use present simple passive for a regular event: 'is held'.","options":["holds","is held","held","is holding"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Traditional dances ___ near the river last year.","explanation":"Use past simple passive: 'were' plus the past participle.","options":["performed","were performed","are performing","was perform"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A way of behaving that a community has followed for a long time is a ___.","explanation":"'Tradition' is a belief or custom passed through generations.","options":["tradition","performance","costume","market"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"Who organizes the harvest festival?","explanation":"The reading states that volunteers organize the event.","options":["Local artists only","Visitors from other towns","Volunteers","The market manager"],"correct_index":2},
      {"type":"single_choice","category":"grammar","prompt":"The costumes ___ by artists from the area.","explanation":"The subject receives the action, so use the passive 'are made'.","options":["make","are made","made","are making"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"If an event happens once each year, it is ___.","explanation":"'Annual' means happening every year.","options":["annual","daily","temporary","private"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: The concert was ___ by hundreds of people.","explanation":"Use the past participle 'watched' in the passive.","accepted_answers":["watched"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The event will ___ in the old town square.","explanation":"'Take place' means happen or occur.","accepted_answers":["take place"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe one tradition you would like a visitor to experience.","explanation":"Say when it happens, what people do and why it is meaningful."},
      {"type":"short_answer","category":"writing","prompt":"Write a short event notice describing what is prepared or performed at a celebration.","explanation":"Use the passive to focus on activities and results."}
    ]
  },
  {
    "slug":"money-and-services",
    "title":"Money, Shopping and Services",
    "summary":"Compare products, ask indirect questions and handle common service problems.",
    "unit":"Everyday Decisions",
    "vocab":[["receipt","hóa đơn"],["exchange","đổi hàng"],["refund","hoàn tiền"],["reasonable","hợp lý"],["warranty","bảo hành"],["customer service","dịch vụ khách hàng"],["charge","tính phí"],["delivery","giao hàng"]],
    "grammar_title":"Indirect questions",
    "grammar_explanation":"Use an opening phrase such as 'Could you tell me ...?' followed by statement word order. Do not add do/does/did after the opening phrase.",
    "grammar_examples":["Could you tell me where the shop is?","Do you know if delivery is included?","I'd like to ask how long the warranty lasts."],
    "dialogue":[{"speaker":"Customer","text":"Could you tell me how long the warranty lasts?","translation":"Bạn có thể cho tôi biết thời hạn bảo hành là bao lâu không?"},{"speaker":"Assistant","text":"It lasts for one year. If the item stops working, please bring the receipt.","translation":"Bảo hành có thời hạn một năm. Nếu sản phẩm ngừng hoạt động, vui lòng mang theo hóa đơn."}],
    "reading":"When the headphones stopped working, Vy returned to the shop with her receipt. She asked whether she could exchange them. The assistant explained that the warranty covered repairs, but the product had to be checked first. Vy left her contact details and received an update two days later. The shop repaired the headphones without charging her.",
    "speaking_prompt":"Describe a service problem and ask politely for the information or solution you need.",
    "writing_prompt":"Write a polite email asking a shop about a delivery or warranty issue.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"Choose the correct indirect question.","explanation":"After 'Could you tell me', use statement word order: 'where the bank is'.","options":["Could you tell me where is the bank?","Could you tell me where the bank is?","Could you tell me where does the bank be?","Could you tell me the bank where is?"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Do you know ___ delivery is included in the price?","explanation":"Use 'if' to introduce an indirect yes/no question.","options":["is","does","if","that is"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A paper or digital record showing what you bought is a ___.","explanation":"'Receipt' is proof of a purchase.","options":["receipt","warranty","charge","delivery"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"Why did the assistant ask Vy to leave her contact details?","explanation":"The shop needed to check the headphones and update her later.","options":["To charge her for delivery","To contact her after checking the product","To cancel the warranty","To issue a new receipt"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Which sentence has correct word order?","explanation":"An indirect question uses statement word order after 'Do you know'.","options":["Do you know when does the shop close?","Do you know when the shop closes?","Do you know when closes the shop?","Do you know the shop when close?"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A written promise to repair or replace a product within a period is a ___.","explanation":"'Warranty' is a guarantee for a product.","options":["delivery","warranty","exchange","receipt"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: Could you tell me ___ the order will arrive?","explanation":"Use 'when' to ask indirectly about a time.","accepted_answers":["when"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The shop offered a full ___ because the item was faulty.","explanation":"A refund is money returned to a customer.","accepted_answers":["refund"]},
      {"type":"short_answer","category":"speaking","prompt":"Ask a shop assistant politely how you can exchange a damaged item.","explanation":"Use an indirect question such as 'Could you tell me how ...?'."},
      {"type":"short_answer","category":"writing","prompt":"Write a short message asking customer service for an update on a delayed delivery.","explanation":"Include the order, a polite request and the information you need."}
    ]
  },
  {
    "slug":"future-possibilities",
    "title":"Future Plans and Possibilities",
    "summary":"Talk about hopes, likely plans and imaginary situations using future forms and conditionals.",
    "unit":"Everyday Decisions",
    "vocab":[["goal","mục tiêu"],["option","lựa chọn"],["opportunity","cơ hội"],["likely","có khả năng"],["save up","tiết kiệm tiền"],["consider","cân nhắc"],["eventually","cuối cùng"],["take a chance","nắm lấy cơ hội"]],
    "grammar_title":"Future forms and second conditional",
    "grammar_explanation":"Use 'will' for decisions or predictions, 'going to' for plans and the present continuous for arrangements. Use the second conditional for an imagined or unlikely situation.",
    "grammar_examples":["I am going to take an evening course.","We are meeting the adviser on Friday.","If I had more time, I would learn Japanese."],
    "dialogue":[{"speaker":"A","text":"What are you going to do after this course?","translation":"Bạn định làm gì sau khóa học này?"},{"speaker":"B","text":"I'm meeting a career adviser next week. If I found the right opportunity, I would apply straight away.","translation":"Tuần tới mình sẽ gặp chuyên viên hướng nghiệp. Nếu tìm được cơ hội phù hợp, mình sẽ ứng tuyển ngay."}],
    "reading":"Thao is saving up for a short course in graphic design. She has compared several options and is going to visit the college this Saturday. The course may help her find new work. If she had a larger budget, she would also buy a new laptop, but she plans to use the computer room for now.",
    "speaking_prompt":"Talk about a goal you are working towards and what you would do if you had more time or money.",
    "writing_prompt":"Write a paragraph about a future plan, one arrangement and an imagined opportunity.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"Look at those dark clouds. It ___ rain soon.","explanation":"Use 'going to' for a prediction based on present evidence.","options":["is going to","will to","is","would"],"correct_index":0},
      {"type":"single_choice","category":"grammar","prompt":"If I ___ a year off, I would travel around Asia.","explanation":"The second conditional uses past simple in the if-clause.","options":["have","had","will have","would have"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A chance to do something useful or successful is an ___.","explanation":"'Opportunity' means a favourable chance.","options":["option","opportunity","goal","budget"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why is Thao using the college computer room?","explanation":"She cannot yet afford a new laptop, so she plans to use the computer room.","options":["The course has been cancelled.","She plans to save money on a laptop for now.","She already owns a new laptop.","The college is moving."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"We ___ the adviser at 10 a.m. on Friday; the appointment is confirmed.","explanation":"Use the present continuous for a fixed future arrangement.","options":["meet","are meeting","will meeting","would meet"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"If something is expected to happen, it is ___.","explanation":"'Likely' means probable or expected.","options":["eventually","likely","temporary","reasonable"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: If she had more free time, she ___ (learn) to cook.","explanation":"The result clause of the second conditional uses 'would' plus the base verb.","accepted_answers":["would learn"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: I'm going to ___ for a new laptop by saving a little each month.","explanation":"'Save up' means gradually save money for something.","accepted_answers":["save up"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe a goal you hope to achieve and one step you are going to take.","explanation":"Separate a future intention from a confirmed arrangement where possible."},
      {"type":"short_answer","category":"writing","prompt":"Imagine you had an extra month of free time. What would you do and why?","explanation":"Use the second conditional: 'If I had ..., I would ...'."}
    ]
  },
  {
    "slug":"news-and-opinions",
    "title":"News, Stories and Opinions",
    "summary":"Summarize events, distinguish facts from opinions and explain your point of view.",
    "unit":"Communication and Community",
    "vocab":[["headline","tiêu đề"],["report","bản tin"],["evidence","bằng chứng"],["claim","khẳng định"],["in my view","theo quan điểm của tôi"],["however","tuy nhiên"],["as a result","kết quả là"],["according to","theo như"]],
    "grammar_title":"Narrative tenses and linking ideas",
    "grammar_explanation":"Use past simple for completed events, past continuous for background actions and past perfect for an earlier event. Link contrasting or resulting ideas with words such as 'however' and 'as a result'.",
    "grammar_examples":["The reporter arrived while residents were leaving.","The road had flooded before the team arrived.","The claim was not supported; however, it was widely shared."],
    "dialogue":[{"speaker":"A","text":"According to the report, what caused the delay?","translation":"Theo bản tin, điều gì đã gây ra sự chậm trễ?"},{"speaker":"B","text":"A fallen tree blocked the road. However, the team had already found another route.","translation":"Một cái cây đổ chắn đường. Tuy nhiên, nhóm đã tìm được tuyến đường khác từ trước."}],
    "reading":"A community website reported that a new footbridge had opened on Monday. Some residents welcomed it because the old route was unsafe. Others questioned the cost. The council said the project had been delayed by heavy rain, but the bridge was completed before the school term began. The report included photographs and a link to the public budget.",
    "speaking_prompt":"Summarize a news story you recently read and explain whether you trust it.",
    "writing_prompt":"Write a short balanced opinion about a local change. Include one reason for and one concern about it.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"The reporter ___ notes when the interview began.","explanation":"Use past continuous for an action in progress when another event happened.","options":["took","was taking","has taken","takes"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"By the time we arrived, the meeting ___.","explanation":"Use past perfect for an event completed before another past event.","options":["started","has started","had started","was start"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A large title at the top of a news story is a ___.","explanation":"'Headline' is the title that introduces a news article.","options":["headline","evidence","claim","result"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"Why did some residents welcome the footbridge?","explanation":"They thought it provided a safer route than the old one.","options":["It reduced the school term.","The previous route was unsafe.","It removed the public budget.","The opening was delayed."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Choose the best connector: The claim was popular. ___, the report gave no evidence.","explanation":"'However' introduces a contrast.","options":["As a result","However","For example","Because"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"Information that helps show whether a claim is true is ___.","explanation":"'Evidence' is information supporting or disproving a claim.","options":["evidence","headline","opinion","audience"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: ___ my view, the project was worth the cost.","explanation":"The fixed expression is 'in my view'.","accepted_answers":["in"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The report included a link to the budget, so readers could check the ___.","explanation":"A public budget can provide evidence about costs.","accepted_answers":["evidence"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe a local news story and give one reason to believe or question it.","explanation":"Summarize the event and distinguish evidence from opinion."},
      {"type":"short_answer","category":"writing","prompt":"Write a balanced opinion about a community decision using 'however' or 'as a result'.","explanation":"Give a clear view and connect ideas logically."}
    ]
  },
  {
    "slug":"community-solutions",
    "title":"Community Projects and Problem Solving",
    "summary":"Describe community needs, suggest solutions and agree on practical next steps.",
    "unit":"Communication and Community",
    "vocab":[["facility","cơ sở vật chất"],["access","quyền tiếp cận"],["funding","nguồn kinh phí"],["proposal","đề xuất"],["improve","cải thiện"],["available","có sẵn"],["take responsibility","chịu trách nhiệm"],["involve","bao gồm, thu hút tham gia"]],
    "grammar_title":"Modals and conditionals for proposals",
    "grammar_explanation":"Use 'could' to suggest a possible solution, 'should' to recommend one and 'have to' for a necessary requirement. Use a first conditional to explain a likely result.",
    "grammar_examples":["The centre could open later twice a week.","The council should provide better lighting.","If volunteers join, we will be able to run another class."],
    "dialogue":[{"speaker":"A","text":"How could we make the library easier to use?","translation":"Chúng ta có thể làm gì để thư viện dễ sử dụng hơn?"},{"speaker":"B","text":"We could add signs in more languages. The proposal should also involve local students.","translation":"Chúng ta có thể thêm biển chỉ dẫn bằng nhiều ngôn ngữ. Đề xuất cũng nên thu hút học sinh địa phương tham gia."}],
    "reading":"A group of residents proposed a weekly homework club at the community centre. The building was available, but the group needed funding for books and internet access. They asked local businesses to donate supplies and invited university students to volunteer. If enough helpers join, the club will open two evenings each week. The group will review attendance after the first month.",
    "speaking_prompt":"Identify a need in your community and suggest one realistic project to address it.",
    "writing_prompt":"Write a short proposal describing a community need, a solution and what support is required.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"The community centre ___ offer a free class on Saturdays.","explanation":"'Could' introduces a possible suggestion.","options":["could","has","is","does to"],"correct_index":0},
      {"type":"single_choice","category":"grammar","prompt":"If more students volunteer, the club ___ open twice a week.","explanation":"Use 'will' plus the base verb in the result clause of the first conditional.","options":["would","will","had","is"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"Money provided to support a project is ___.","explanation":"'Funding' means money for a particular purpose or project.","options":["access","funding","facility","proposal"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"What did the homework club need funding for?","explanation":"The group needed money for books and internet access.","options":["A new building and buses","Books and internet access","University tuition","A sports team"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The proposal ___ include feedback from local residents.","explanation":"'Should' expresses a recommendation.","options":["should","would to","has","is"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"A plan that suggests what should be done is a ___.","explanation":"'Proposal' is a formal suggestion or plan.","options":["proposal","facility","access","routine"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: We have ___ ask the council for permission before using the hall.","explanation":"'Have to' expresses a requirement.","accepted_answers":["to"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The community centre is ___ on weekday evenings.","explanation":"'Available' means ready to be used or accessible.","accepted_answers":["available"]},
      {"type":"short_answer","category":"speaking","prompt":"Suggest a project that could improve access or services in your community.","explanation":"Describe a need, suggest a solution and identify who could help."},
      {"type":"short_answer","category":"writing","prompt":"Write a proposal with one practical action and explain what would happen if people supported it.","explanation":"Use a modal to make a suggestion and a conditional to describe the result."}
    ]
  }
]
  $json$::jsonb;
  v_course_id uuid;
  v_lesson_id uuid;
  v_quiz_id uuid;
  v_question_id uuid;
  v_option_id uuid;
  v_lesson jsonb;
  v_question jsonb;
  v_option text;
  v_lesson_count integer := 0;
  v_question_count integer := 0;
  v_option_pos integer;
begin
  insert into public.courses(title, slug, description, level, language_code, published)
  values (
    'English – B1 Intermediate',
    'english-b1',
    'Khóa học giúp bạn giao tiếp tự tin hơn trong học tập, công việc, du lịch và đời sống cộng đồng. Gồm 12 bài học thực hành song ngữ cùng 120 câu hỏi luyện tập.',
    'intermediate',
    'en',
    true
  )
  on conflict (slug) do update
  set title = excluded.title,
      description = excluded.description,
      level = excluded.level,
      language_code = excluded.language_code,
      published = excluded.published,
      updated_at = now()
  returning id into v_course_id;

  -- Keep prior lesson, progress, and quiz history while freeing positions for the replacement curriculum.
  update public.lessons
  set published = false,
      position = position + 1000,
      updated_at = now()
  where course_id = v_course_id and position < 1000;

  for v_lesson in select value from jsonb_array_elements(v_data)
  loop
    insert into public.lessons(course_id, title, slug, summary, skill, content, position, published)
    values (
      v_course_id,
      v_lesson->>'title',
      v_lesson->>'slug',
      v_lesson->>'summary',
      'vocabulary',
      jsonb_build_object(
        'unit_title', v_lesson->>'unit',
        'objectives', jsonb_build_array(
          'Use B1 vocabulary related to ' || lower(v_lesson->>'title'),
          'Use ' || lower(v_lesson->>'grammar_title') || ' in practical communication',
          'Read a short text and identify its key information',
          'Share an experience, opinion or practical suggestion'
        ),
        'vocabulary', v_lesson->'vocab',
        'grammar', jsonb_build_array(jsonb_build_object(
          'title', v_lesson->>'grammar_title',
          'explanation', v_lesson->>'grammar_explanation',
          'examples', v_lesson->'grammar_examples'
        )),
        'dialogue', v_lesson->'dialogue',
        'reading', v_lesson->>'reading',
        'speaking_prompt', v_lesson->>'speaking_prompt',
        'writing_prompt', v_lesson->>'writing_prompt'
      ),
      v_lesson_count + 1,
      true
    )
    returning id into v_lesson_id;

    insert into public.quizzes(lesson_id, title, instructions, passing_score)
    values (
      v_lesson_id,
      'B1 Practice – ' || (v_lesson->>'title'),
      'Complete all 10 questions. Questions 1–8 are auto-graded. The final two written responses are saved for review.',
      70
    )
    returning id into v_quiz_id;

    for v_question in select value from jsonb_array_elements(v_lesson->'questions')
    loop
      insert into public.questions(quiz_id, prompt, question_type, explanation, position, category)
      values (
        v_quiz_id,
        v_question->>'prompt',
        v_question->>'type',
        v_question->>'explanation',
        (select count(*) + 1 from public.questions where quiz_id = v_quiz_id),
        v_question->>'category'
      )
      returning id into v_question_id;

      if v_question->>'type' = 'single_choice' then
        v_option_pos := 0;
        for v_option in select value #>> '{}' from jsonb_array_elements(v_question->'options')
        loop
          v_option_pos := v_option_pos + 1;
          insert into public.answer_options(question_id, option_text, position)
          values (v_question_id, v_option, v_option_pos)
          returning id into v_option_id;

          if v_option_pos - 1 = (v_question->>'correct_index')::integer then
            insert into public.question_answers(question_id, option_id)
            values (v_question_id, v_option_id);
          end if;
        end loop;
      elsif v_question->>'type' = 'fill_blank' then
        insert into public.question_text_answers(question_id, accepted_answer)
        select v_question_id, value
        from jsonb_array_elements_text(v_question->'accepted_answers');
      end if;
    end loop;

    v_lesson_count := v_lesson_count + 1;
  end loop;

  select count(*) into v_question_count
  from public.questions q
  join public.quizzes z on z.id = q.quiz_id
  join public.lessons l on l.id = z.lesson_id
  where l.course_id = v_course_id;

  if v_lesson_count <> 12 or v_question_count <> 120 then
    raise exception 'B1 curriculum seed incomplete: % lessons and % questions', v_lesson_count, v_question_count;
  end if;
end;
$seed$;
