-- LinguaApp B2 curriculum: 15 practical lessons with 10 questions each.
-- Objective answers stay in private answer tables; written responses are reviewed manually.
do $seed$
declare
  v_data jsonb := $json$
[
  {
    "slug":"complex-opinions",
    "title":"Expressing and Supporting Complex Opinions",
    "summary":"Develop a balanced argument, qualify claims and respond thoughtfully to different views.",
    "unit":"Ideas and Arguments",
    "vocab":[["compelling","thuyết phục"],["counterargument","lý lẽ phản biện"],["outweigh","vượt trội hơn"],["drawback","điểm bất lợi"],["nuanced","có nhiều sắc thái"],["acknowledge","thừa nhận"],["evidence","bằng chứng"],["ultimately","suy cho cùng"]],
    "grammar_title":"Concession and contrast clauses",
    "grammar_explanation":"Use 'although' or 'even though' before a clause to concede a point. Use 'despite' or 'in spite of' before a noun or -ing form. 'However' links contrasting sentences.",
    "grammar_examples":["Although the proposal is expensive, it could save money later.","Despite the initial cost, the plan is worthwhile.","The idea is promising. However, it needs more evidence."],
    "dialogue":[{"speaker":"Linh","text":"I acknowledge that the plan is costly. Even so, the long-term benefits may outweigh the drawbacks.","translation":"Mình thừa nhận kế hoạch này tốn kém. Dù vậy, lợi ích lâu dài có thể lớn hơn những bất lợi."},{"speaker":"Alex","text":"That's a fair point. However, we should consider the evidence before making a decision.","translation":"Ý kiến hợp lý đấy. Tuy nhiên, chúng ta nên xem xét bằng chứng trước khi quyết định."}],
    "reading":"A four-day working week is often presented as a simple way to improve wellbeing. Some trials report higher satisfaction and unchanged productivity. However, results differ between industries, and compressed schedules may increase pressure on customer-facing teams. A careful evaluation should acknowledge these limitations rather than assuming that one policy suits every workplace.",
    "speaking_prompt":"Present an opinion on a workplace or education policy, acknowledge a counterargument and explain your conclusion.",
    "writing_prompt":"Write a balanced paragraph about a proposed change. Include a concession, evidence and a qualified conclusion.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"___ the schedule was demanding, the team completed the project on time.","explanation":"'Although' introduces a contrasting clause with a subject and verb.","options":["Despite","Although","However","In spite"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"___ the initial cost, the new system could save money over time.","explanation":"'Despite' is followed by a noun phrase, not a full clause.","options":["Although","Despite","However","Even"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"An argument that responds to an opposing view is a ___.","explanation":"'Counterargument' is an argument against another argument.","options":["counterargument","drawback","schedule","assumption"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"What limitation of a four-day week does the passage mention?","explanation":"The effect may differ across industries and could add pressure for customer-facing teams.","options":["It always reduces productivity.","It may increase pressure in some teams.","It prevents employees from taking leave.","It is only useful for managers."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The proposal is promising. ___, it needs further testing.","explanation":"'However' connects two contrasting sentences.","options":["Although","Despite","However","Even though"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A detailed opinion that recognizes different aspects is ___.","explanation":"'Nuanced' describes a view that considers complexity.","options":["compelling","nuanced","ultimate","obvious"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: In spite ___ the delay, the event was successful.","explanation":"The fixed phrase is 'in spite of'.","accepted_answers":["of"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The benefits may ___ the disadvantages in the long term.","explanation":"'Outweigh' means to be more important or valuable than something else.","accepted_answers":["outweigh"]},
      {"type":"short_answer","category":"speaking","prompt":"Give a balanced opinion on whether schools should limit homework. Include one counterargument.","explanation":"State a clear view, acknowledge an opposing point and support your conclusion."},
      {"type":"short_answer","category":"writing","prompt":"Write a short argument for or against a four-day working week, using one concession.","explanation":"Use a concession clause accurately and avoid making claims that are too absolute."}
    ]
  },
  {
    "slug":"technology-and-ethics",
    "title":"Technology, Innovation and Ethics",
    "summary":"Evaluate emerging technologies, discuss uncertainty and consider their wider consequences.",
    "unit":"Ideas and Arguments",
    "vocab":[["automation","tự động hóa"],["accountability","trách nhiệm giải trình"],["bias","thiên kiến"],["privacy","quyền riêng tư"],["implement","triển khai"],["unintended","không lường trước"],["reliable","đáng tin cậy"],["trade-off","sự đánh đổi"]],
    "grammar_title":"Modals of deduction and speculation",
    "grammar_explanation":"Use 'must' for a strong logical conclusion, 'may/might/could' for possibility and 'can't' when something seems impossible. For past speculation, use a modal plus 'have' and a past participle.",
    "grammar_examples":["The figures must be incomplete.","The system might produce biased results.","The company may have underestimated the risks."],
    "dialogue":[{"speaker":"Ravi","text":"The system has rejected several qualified applicants. It might be using biased data.","translation":"Hệ thống đã từ chối một số ứng viên đủ năng lực. Có thể hệ thống đang sử dụng dữ liệu thiên lệch."},{"speaker":"Mia","text":"That could be the case. The team must investigate before deploying it more widely.","translation":"Có thể là vậy. Nhóm cần điều tra trước khi triển khai rộng hơn."}],
    "reading":"Automated tools can process large amounts of information quickly, but their results depend on the data and goals chosen by their designers. A tool that appears neutral may reproduce patterns in historical records. Organizations should test systems with varied users, explain important decisions and provide a way to challenge errors. Efficiency matters, but it does not remove the need for accountability.",
    "speaking_prompt":"Discuss a technology that could benefit society and one ethical risk it may create.",
    "writing_prompt":"Write a balanced recommendation on how an organization should introduce an automated decision system.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"The file is missing, so the latest figures ___ be complete.","explanation":"'Can't' expresses a logical conclusion that something is impossible.","options":["must","might","can't","should have"],"correct_index":2},
      {"type":"single_choice","category":"grammar","prompt":"The unusual results ___ have been caused by a data error.","explanation":"'May have been' expresses a possible explanation for a past event.","options":["must to","may","may have","can't to"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"Unfair preferences built into a process or decision are called ___.","explanation":"'Bias' is a tendency that unfairly influences decisions.","options":["accountability","bias","automation","privacy"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why can an automated tool produce unfair results?","explanation":"It may repeat patterns found in the historical data used to create it.","options":["It always processes too little information.","It may reproduce patterns in historical records.","It cannot be tested with users.","It removes the need for explanations."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The team has checked the calculations twice. They ___ be accurate.","explanation":"'Must' signals a strong conclusion based on available evidence.","options":["must","can't","might have","shouldn't have"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"The duty to explain and take responsibility for decisions is ___.","explanation":"'Accountability' means being answerable for actions or decisions.","options":["trade-off","accountability","automation","implementation"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: The company might ___ overlooked an important privacy risk.","explanation":"Use 'might have' plus the past participle for past possibility.","accepted_answers":["have"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: Faster service is useful, but privacy is an important ___ to consider.","explanation":"'Trade-off' describes balancing competing benefits and costs.","accepted_answers":["trade-off","tradeoff"]},
      {"type":"short_answer","category":"speaking","prompt":"What checks should happen before an automated system is used to make important decisions?","explanation":"Discuss testing, transparency, accountability or a way to appeal decisions."},
      {"type":"short_answer","category":"writing","prompt":"Write a short recommendation about protecting privacy when introducing a new technology.","explanation":"Give a clear recommendation and explain the risks it addresses."}
    ]
  },
  {
    "slug":"climate-and-policy",
    "title":"Climate, Evidence and Public Policy",
    "summary":"Interpret environmental evidence, discuss policy choices and explain hypothetical consequences.",
    "unit":"Society and Change",
    "vocab":[["emissions","khí thải"],["mitigate","giảm thiểu"],["renewable","có thể tái tạo"],["incentive","động lực"],["infrastructure","cơ sở hạ tầng"],["long-term","dài hạn"],["carbon footprint","lượng khí thải carbon"],["feasible","khả thi"]],
    "grammar_title":"Mixed conditionals",
    "grammar_explanation":"Mixed conditionals connect an unreal past condition to a present result, or a present condition to a past result. Use 'if + past perfect' with 'would + base verb' for a present consequence of a past event.",
    "grammar_examples":["If the city had invested earlier, public transport would be more reliable now.","If I lived nearer, I would have joined the clean-up yesterday.","If more energy came from renewables, emissions would fall."],
    "dialogue":[{"speaker":"An","text":"If the council had improved the bus network earlier, fewer people would drive now.","translation":"Nếu hội đồng thành phố cải thiện mạng lưới xe buýt sớm hơn, hiện tại sẽ có ít người lái xe hơn."},{"speaker":"Sam","text":"True, although the investment would have required long-term planning.","translation":"Đúng, mặc dù khoản đầu tư đó sẽ đòi hỏi kế hoạch dài hạn."}],
    "reading":"A city can reduce transport emissions by combining reliable public transport with safe routes for walking and cycling. Small incentives may encourage people to change their routines, but they work best when alternatives are practical. If planners had consulted residents earlier, some routes might have been designed differently. Future projects can still use local feedback to improve access.",
    "speaking_prompt":"Recommend a feasible action your city could take to reduce emissions, and discuss a possible drawback.",
    "writing_prompt":"Write a short policy suggestion about transport or energy, including a conditional sentence.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"If the city had built safer cycle lanes, more people ___ to work now.","explanation":"A past unreal condition with a present result takes 'would' plus the base verb.","options":["cycle","would cycle","would have cycled","had cycled"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"If I lived closer to the station, I ___ the train yesterday.","explanation":"A present unreal condition with a past result uses 'would have' plus a past participle.","options":["would take","will take","would have taken","had taken"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"An energy source that is naturally replaced is ___.","explanation":"'Renewable' describes a resource that can be replenished naturally.","options":["feasible","renewable","long-term","emotional"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"When are incentives most likely to help people change routines?","explanation":"The passage says they work best when practical alternatives are available.","options":["When no transport alternatives exist.","When practical alternatives are available.","When routes are kept secret.","When residents cannot provide feedback."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"If the council had listened to residents, the project ___ more popular now.","explanation":"Use 'would be' for a present result of an unreal past condition.","options":["will be","would be","would have been","had been"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"Possible to achieve or carry out in practice means ___.","explanation":"'Feasible' means practical and possible.","options":["renewable","feasible","long-term","incentive"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: If they had planned ahead, they ___ (avoid) the delay.","explanation":"Use 'would have' plus a past participle for an unreal past result.","accepted_answers":["would have avoided"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: Public transport can help lower a city's carbon ___.","explanation":"The fixed expression is 'carbon footprint'.","accepted_answers":["footprint"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe one climate-related change you would make in your community and explain why it is feasible.","explanation":"Identify a practical action, who could support it and a likely outcome."},
      {"type":"short_answer","category":"writing","prompt":"Write a mixed conditional about how an earlier decision affects life today, then explain the situation.","explanation":"Connect an unreal past condition with a present consequence."}
    ]
  },
  {
    "slug":"leadership-and-work",
    "title":"Leadership, Collaboration and Change",
    "summary":"Discuss leadership styles, workplace change and how teams manage competing priorities.",
    "unit":"Society and Change",
    "vocab":[["delegate","phân công"],["consensus","đồng thuận"],["initiative","tính chủ động"],["morale","tinh thần"],["conflict","xung đột"],["accountable","chịu trách nhiệm"],["adapt","thích nghi"],["stakeholder","bên liên quan"]],
    "grammar_title":"Cleft sentences for emphasis",
    "grammar_explanation":"Use 'It is/was ... that/who ...' or 'What ... is/was ...' to emphasize one part of a sentence. Keep the remaining clause grammatically complete.",
    "grammar_examples":["It was the clear deadline that helped the team focus.","What the group needs is more time.","It was Dana who suggested the compromise."],
    "dialogue":[{"speaker":"Manager","text":"What we need is a clearer way to share updates.","translation":"Điều chúng ta cần là một cách chia sẻ cập nhật rõ ràng hơn."},{"speaker":"Colleague","text":"It was the project leads who asked for a weekly check-in, so let's try that first.","translation":"Chính các trưởng dự án đã đề nghị họp cập nhật hằng tuần, vậy hãy thử cách đó trước."}],
    "reading":"When a company merged two departments, staff were concerned about unclear responsibilities. The new director held short listening sessions before assigning roles. What employees valued most was being consulted early. Some decisions still had to be made quickly, but the director explained the reasons and invited feedback. Over time, the process improved trust and helped teams adapt.",
    "speaking_prompt":"Describe a team change that could be managed more effectively and explain what matters most.",
    "writing_prompt":"Write a short message explaining one change your team needs and who should take responsibility.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"Choose the sentence that emphasizes the deadline.","explanation":"A cleft sentence places the emphasized information after 'It was'.","options":["The team finished the work yesterday.","It was the deadline that helped the team focus.","The deadline that helped the team focus it was.","What was the deadline helped the team."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"___ the staff needed was a clear explanation.","explanation":"'What ... needed' is a cleft structure that emphasizes the needed thing.","options":["It","What","That","Which"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"To give a task or responsibility to another person is to ___.","explanation":"'Delegate' means assign responsibility to another person.","options":["adapt","delegate","account","consensus"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"What did employees value most during the department merger?","explanation":"The passage says employees valued being consulted early.","options":["Having no new responsibilities.","Being consulted early.","Ending all feedback sessions.","Keeping the merger secret."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Choose the correct cleft sentence emphasizing Dana.","explanation":"Use 'It was + person + who + clause' to emphasize a person.","options":["It was Dana who suggested a compromise.","It Dana was who suggested a compromise.","Dana was it suggested a compromise.","It was suggested Dana a compromise."],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"A general agreement reached by a group is ___.","explanation":"'Consensus' means broad agreement among a group.","options":["initiative","morale","consensus","stakeholder"],"correct_index":2},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: What the team needs ___ a realistic schedule.","explanation":"The subject clause 'What the team needs' takes the singular verb 'is'.","accepted_answers":["is"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: A person or group affected by a decision is a ___.","explanation":"'Stakeholder' means someone with an interest in a project or decision.","accepted_answers":["stakeholder"]},
      {"type":"short_answer","category":"speaking","prompt":"What makes someone an effective team leader? Emphasize one quality using a cleft sentence.","explanation":"Use a structure such as 'What a good leader needs is ...'."},
      {"type":"short_answer","category":"writing","prompt":"Write a brief proposal for improving communication in a team and identify who should be accountable.","explanation":"State the change, who is responsible and how the team would benefit."}
    ]
  },
  {
    "slug":"research-and-education",
    "title":"Research, Education and Evidence",
    "summary":"Evaluate research claims, describe processes and distinguish findings from assumptions.",
    "unit":"Knowledge and Culture",
    "vocab":[["hypothesis","giả thuyết"],["sample","mẫu khảo sát"],["findings","kết quả nghiên cứu"],["bias","thiên lệch"],["peer review","đánh giá đồng cấp"],["measure","đo lường"],["significant","đáng kể"],["draw a conclusion","rút ra kết luận"]],
    "grammar_title":"Reporting verbs and passive reporting structures",
    "grammar_explanation":"Reporting verbs such as 'claim', 'suggest' and 'demonstrate' can introduce evidence. Use 'It is believed that ...' or 'X is thought to ...' when the source is general or less important.",
    "grammar_examples":["The researchers concluded that practice improved recall.","It is widely believed that sleep supports learning.","The findings are thought to apply to adult learners."],
    "dialogue":[{"speaker":"Student","text":"The article claims that short breaks improve concentration. Was the study peer-reviewed?","translation":"Bài báo khẳng định nghỉ ngắn giúp cải thiện sự tập trung. Nghiên cứu đã được đánh giá đồng cấp chưa?"},{"speaker":"Tutor","text":"It was reviewed, but the sample was small, so the findings should be interpreted cautiously.","translation":"Nghiên cứu đã được đánh giá, nhưng mẫu khảo sát nhỏ nên cần diễn giải kết quả thận trọng."}],
    "reading":"A study examined whether short retrieval exercises helped students remember new vocabulary. The researchers worked with two classes over six weeks and compared test results. The findings suggest a modest improvement, although the sample was small and came from one school. The authors recommend further research before drawing broad conclusions.",
    "speaking_prompt":"Explain how you would decide whether a research finding is convincing.",
    "writing_prompt":"Summarize a study or report, mention one limitation and avoid overstating its findings.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"___ is generally believed that regular practice improves fluency.","explanation":"The impersonal reporting structure is 'It is believed that ...'.","options":["There","It","That","What"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The results ___ to show a modest improvement.","explanation":"Use 'are thought to' for a passive reporting structure.","options":["think","are thought","are thinking","thought"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A proposed explanation that can be tested is a ___.","explanation":"'Hypothesis' is a testable proposed explanation.","options":["sample","hypothesis","finding","measure"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why do the authors recommend further research?","explanation":"The sample was small and drawn from only one school.","options":["The exercises were not tested.","The sample was small and from one school.","The study lasted several years.","The results showed no change."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The report ___ that a larger trial is needed.","explanation":"'Suggests' is a suitable reporting verb for a cautious recommendation.","options":["suggests","is suggesting to","suggested that to","is suggested"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"A group selected to represent a larger population is a ___.","explanation":"'Sample' is the subset of people or items studied.","options":["hypothesis","sample","conclusion","review"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: The findings are believed ___ be relevant to adult learners.","explanation":"The passive reporting structure uses 'believed to be'.","accepted_answers":["to"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: Independent experts examine a paper during peer ___.","explanation":"The fixed expression is 'peer review'.","accepted_answers":["review"]},
      {"type":"short_answer","category":"speaking","prompt":"Name two questions you would ask before trusting a surprising research claim.","explanation":"Consider sample size, methods, peer review, limitations or independent confirmation."},
      {"type":"short_answer","category":"writing","prompt":"Summarize a hypothetical study and include a cautious statement about what it does not prove.","explanation":"Report a finding without claiming that limited evidence proves more than it does."}
    ]
  },
  {
    "slug":"culture-and-identity",
    "title":"Culture, Identity and the Arts",
    "summary":"Explore how art reflects identity, compare cultural perspectives and describe creative work precisely.",
    "unit":"Knowledge and Culture",
    "vocab":[["heritage","di sản"],["identity","bản sắc"],["interpretation","cách diễn giải"],["contemporary","đương đại"],["preserve","bảo tồn"],["influence","ảnh hưởng"],["perspective","góc nhìn"],["commission","đặt làm tác phẩm"]],
    "grammar_title":"Participle clauses",
    "grammar_explanation":"A participle clause can add background or explain a result concisely. Use an -ing clause when its subject performs the action, and a past participle when the subject receives it. The implied subject should match the main clause.",
    "grammar_examples":["Walking through the gallery, I noticed a series of portraits.","Created by local artists, the mural tells a family story.","Having grown up nearby, the sculptor knows the community well."],
    "dialogue":[{"speaker":"Curator","text":"Created by three generations of artists, this collection reflects the city's changing identity.","translation":"Được sáng tác bởi ba thế hệ nghệ sĩ, bộ sưu tập này phản ánh bản sắc đang thay đổi của thành phố."},{"speaker":"Visitor","text":"Looking at the portraits, I can see how each generation interpreted the same tradition differently.","translation":"Khi ngắm các bức chân dung, tôi có thể thấy mỗi thế hệ diễn giải cùng một truyền thống theo cách khác nhau."}],
    "reading":"The riverside mural was commissioned to celebrate the neighbourhood's history. Drawing on family photographs and oral stories, the artists created scenes of everyday life across several decades. Some residents viewed the work as a welcome tribute, while others questioned which stories had been left out. A public discussion was later organized, giving local people a chance to share additional perspectives.",
    "speaking_prompt":"Describe a work of art, music or writing that represents a community or personal identity.",
    "writing_prompt":"Write a short description of a cultural work using one participle clause and at least one contrasting viewpoint.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"___ through the exhibition, we discovered several local artists.","explanation":"The visitors perform the action, so use the present participle 'Walking'.","options":["Walked","Walking","Having walk","To walking"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"___ by local residents, the photographs show the town's history.","explanation":"The photographs receive the action, so use the past participle 'Collected'.","options":["Collecting","Collected","Having collect","To collect"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A community's traditions and history passed between generations are its ___.","explanation":"'Heritage' refers to traditions, history and cultural inheritance.","options":["heritage","commission","interpretation","influence"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"Why was a public discussion organized after the mural was made?","explanation":"Some residents felt certain stories had been left out and wanted to share perspectives.","options":["To select a new neighbourhood.","To hear additional local perspectives.","To remove the family photographs.","To commission another artist immediately."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Choose the sentence with a logical participle clause.","explanation":"The person who grew up nearby is also the subject of the main clause.","options":["Having grown up nearby, the area was familiar to the artist.","Having grown up nearby, the artist knew the area well.","Having grow nearby, the artist knew the area.","Grown up nearby, the artist was knowing the area."],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A way of understanding or explaining a work is an ___.","explanation":"'Interpretation' means a particular explanation or understanding.","options":["identity","interpretation","heritage","influence"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: ___ (inspire) by old letters, the composer wrote a new song.","explanation":"Use 'Inspired' as a past participle because the composer received inspiration.","accepted_answers":["inspired"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The museum works to ___ historic objects for future generations.","explanation":"'Preserve' means protect something from damage or loss.","accepted_answers":["preserve"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe a creative work and explain how different people might interpret it.","explanation":"Mention a detail from the work and explain how perspectives may differ."},
      {"type":"short_answer","category":"writing","prompt":"Write two sentences about a cultural work, including one correctly matched participle clause.","explanation":"Make sure the implied subject of the participle clause matches the main clause."}
    ]
  },
  {
    "slug":"cities-and-travel",
    "title":"Cities, Travel and Sustainable Futures",
    "summary":"Compare urban choices, evaluate tourism and discuss how cities may develop over time.",
    "unit":"Places and Possibilities",
    "vocab":[["resilient","có khả năng thích ứng"],["congestion","tắc nghẽn"],["pedestrian","người đi bộ"],["accessible","dễ tiếp cận"],["infrastructure","cơ sở hạ tầng"],["overcrowding","quá tải"],["accommodation","chỗ ở"],["sustainable","bền vững"]],
    "grammar_title":"Future perfect and future continuous",
    "grammar_explanation":"Use the future continuous for an activity in progress at a future time. Use the future perfect for an action completed before a future point, often with 'by'.",
    "grammar_examples":["This time next year, the city will be building a new station.","By 2035, the council will have added several cycle routes.","At noon, visitors will be exploring the old quarter."],
    "dialogue":[{"speaker":"Planner","text":"By next summer, we will have completed the pedestrian route along the river.","translation":"Đến mùa hè tới, chúng tôi sẽ hoàn thành tuyến đường đi bộ dọc bờ sông."},{"speaker":"Resident","text":"That should help. Will you also be improving access for people with mobility needs?","translation":"Như vậy sẽ có ích. Các bạn cũng sẽ cải thiện lối đi cho người hạn chế khả năng di chuyển chứ?"}],
    "reading":"Tourism can support local businesses, but overcrowding may make daily life difficult for residents. Cities are experimenting with better public transport, limits on short-term accommodation and routes that encourage visitors to explore less busy areas. By the end of the decade, some destinations will have introduced new visitor policies. Their success will depend on whether local communities are included in planning.",
    "speaking_prompt":"Describe how a city could welcome visitors while protecting residents' quality of life.",
    "writing_prompt":"Write a proposal for a more sustainable city, using one future perfect or future continuous form.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"By 2030, the city ___ three new tram lines.","explanation":"Use the future perfect for an action completed by a future time.","options":["will build","will have built","will be building","has built"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"At this time tomorrow, we ___ through the historic district.","explanation":"Use the future continuous for an activity in progress at a future time.","options":["will walk","will have walked","will be walking","walked"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A city able to recover and adapt after difficulties is ___.","explanation":"'Resilient' describes the ability to withstand or recover from challenges.","options":["accessible","resilient","overcrowded","pedestrian"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"What will determine whether new visitor policies succeed?","explanation":"The passage says success depends on including local communities in planning.","options":["The number of hotel advertisements.","Whether local communities are included.","Whether residents leave the city.","The length of every visitor's stay."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"By the time the festival begins, workers ___ the new station.","explanation":"The station work is expected to be completed before the festival, so use future perfect.","options":["will finish","will have finished","will be finishing","finished"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"When a place has more visitors than it can comfortably manage, it may experience ___.","explanation":"'Overcrowding' means excessive numbers of people in a place.","options":["resilience","overcrowding","accessibility","infrastructure"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: At 8 p.m. tonight, the guides ___ (lead) a night tour.","explanation":"Use 'will be' plus an -ing form for an activity in progress at a future time.","accepted_answers":["will be leading"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: A design that meets present needs without harming the future is ___.","explanation":"'Sustainable' describes something that can continue without exhausting resources.","accepted_answers":["sustainable"]},
      {"type":"short_answer","category":"speaking","prompt":"What should a city improve before it attracts more visitors? Give a reason.","explanation":"Consider transport, public spaces, housing, accessibility or resident involvement."},
      {"type":"short_answer","category":"writing","prompt":"Write a sentence describing what your city will have achieved by a future year, then explain why it matters.","explanation":"Use 'will have' plus a past participle for a completed future result."}
    ]
  },
  {
    "slug":"health-and-behaviour",
    "title":"Health, Behaviour and Wellbeing",
    "summary":"Discuss habits, psychological wellbeing and evidence-based ways to support healthy routines.",
    "unit":"People and Decisions",
    "vocab":[["wellbeing","sức khỏe tinh thần"],["relapse","tái diễn"],["intervention","sự can thiệp"],["consistent","nhất quán"],["trigger","yếu tố kích hoạt"],["cope with","đối phó với"],["awareness","nhận thức"],["sustainable","bền vững"]],
    "grammar_title":"Advanced relative clauses",
    "grammar_explanation":"Use non-defining relative clauses to add extra information, separated by commas. Use 'whose' for possession and preposition + 'which/whom' in more formal styles.",
    "grammar_examples":["The programme, which began in spring, supports new parents.","She spoke with a counsellor, whose advice was practical.","The method on which the team relied was later revised."],
    "dialogue":[{"speaker":"Coach","text":"The routine, which you have followed consistently, seems to be helping.","translation":"Thói quen mà bạn duy trì đều đặn dường như đang có ích."},{"speaker":"Client","text":"Yes. I have also identified the situations in which I tend to lose motivation.","translation":"Đúng vậy. Tôi cũng đã xác định những tình huống mà mình thường mất động lực."}],
    "reading":"Changing a habit is rarely a straight line. People may make progress, face a setback and then begin again. A supportive plan, which accounts for busy periods, is often more useful than an unrealistic target. Identifying triggers can help people prepare alternative responses. If a setback occurs, it can be treated as information rather than proof of failure.",
    "speaking_prompt":"Describe a habit that is difficult to maintain and suggest a realistic way to support it.",
    "writing_prompt":"Write advice for someone trying to build a healthy routine. Include one non-defining relative clause.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"The wellbeing programme, ___ began in April, is open to all staff.","explanation":"Use 'which' in a non-defining clause referring to a thing.","options":["that","which","what","whose"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"She met a mentor, ___ experience helped her plan realistic goals.","explanation":"Use 'whose' to show possession in a relative clause.","options":["who","which","whose","whom"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"A situation or event that causes a particular reaction is a ___.","explanation":"'Trigger' is something that causes a response or change.","options":["trigger","intervention","relapse","awareness"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"How should a setback be viewed, according to the passage?","explanation":"It can provide information for adjusting a plan rather than proving failure.","options":["As proof that change is impossible.","As information that can guide adjustments.","As a reason to set a harder target.","As a sign that support is unnecessary."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The strategy ___ we relied on has now been updated.","explanation":"In formal usage, a preposition can precede 'which' for a thing.","options":["on which","which on","that on","what"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"To manage a difficult feeling or situation is to ___ it.","explanation":"'Cope with' means deal effectively with a difficult situation.","options":["cope with","relapse","trigger","intervene"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: My colleague, ___ advice I value, suggested taking regular breaks.","explanation":"Use 'whose' to show that the advice belongs to the colleague.","accepted_answers":["whose"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: A routine is easier to maintain when it is realistic and ___.","explanation":"'Consistent' describes something done regularly in a stable way.","accepted_answers":["consistent"]},
      {"type":"short_answer","category":"speaking","prompt":"What makes advice about wellbeing practical rather than unrealistic?","explanation":"Mention individual needs, manageable steps and support for setbacks."},
      {"type":"short_answer","category":"writing","prompt":"Write a supportive message to someone who has experienced a setback while changing a habit.","explanation":"Use an encouraging tone and suggest one manageable next step."}
    ]
  },
  {
    "slug":"media-and-persuasion",
    "title":"Media, Persuasion and Public Debate",
    "summary":"Recognize persuasive techniques, assess claims and communicate uncertainty responsibly.",
    "unit":"People and Decisions",
    "vocab":[["misleading","gây hiểu lầm"],["credible","đáng tin"],["exaggerate","phóng đại"],["assumption","giả định"],["biased","thiên lệch"],["distinguish","phân biệt"],["persuasive","có sức thuyết phục"],["verify","xác minh"]],
    "grammar_title":"Hedging and cautious claims",
    "grammar_explanation":"Use expressions such as 'appears to', 'is likely to', 'may suggest' and 'to some extent' to show the strength and limits of a claim. Avoid presenting uncertain evidence as certainty.",
    "grammar_examples":["The figures appear to show a gradual change.","This may suggest that the campaign had an effect.","The claim is likely to be true in some cases."],
    "dialogue":[{"speaker":"Editor","text":"The headline says the new policy will solve the problem. Does the evidence support that?","translation":"Tiêu đề nói chính sách mới sẽ giải quyết vấn đề. Bằng chứng có ủng hộ điều đó không?"},{"speaker":"Reporter","text":"Not entirely. The early results appear promising, but it is too soon to draw a firm conclusion.","translation":"Không hoàn toàn. Kết quả ban đầu có vẻ khả quan, nhưng còn quá sớm để đưa ra kết luận chắc chắn."}],
    "reading":"A viral post claimed that a single food could dramatically improve concentration. The article cited a small survey but did not explain how participants were selected. Experts said the result might be worth investigating, although it did not establish cause and effect. Readers were encouraged to check the original research and compare it with broader evidence before sharing the claim.",
    "speaking_prompt":"Explain how you would assess a persuasive online claim without dismissing it automatically.",
    "writing_prompt":"Rewrite an exaggerated headline as a cautious, evidence-based statement.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"The early results ___ indicate a possible improvement, but more evidence is needed.","explanation":"'May indicate' expresses a cautious possibility rather than certainty.","options":["must indicate","may indicate","will definitely indicate","can't indicate"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Choose the most cautious conclusion.","explanation":"'Appears to' signals that the conclusion is based on available but limited evidence.","options":["The survey proves the policy always works.","The policy appears to have helped some participants.","The policy has solved every problem.","The results are certainly true for everyone."],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A statement that gives the wrong impression, even if some details are true, is ___.","explanation":"'Misleading' means likely to cause someone to believe something incorrect.","options":["credible","misleading","verified","balanced"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why did experts say the survey did not prove cause and effect?","explanation":"The small survey was not enough to establish that the food caused the change.","options":["It included every possible participant.","The evidence was limited and did not establish causation.","The post did not mention any food.","The original research was widely shared."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The campaign is ___ to have reached a wider audience this year.","explanation":"'Likely to' expresses probability with a cautious level of certainty.","options":["likely","certain","must","impossible"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"To confirm that information is accurate is to ___ it.","explanation":"'Verify' means check or establish that something is true.","options":["exaggerate","verify","assume","persuade"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: The findings may ___ that attitudes are changing.","explanation":"Use the base form after the modal 'may'.","accepted_answers":["suggest"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: Check whether the source is ___ before relying on its claims.","explanation":"'Credible' means trustworthy and believable.","accepted_answers":["credible"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe one question you would ask before sharing a surprising online headline.","explanation":"Ask about the source, evidence, context or whether other reliable sources agree."},
      {"type":"short_answer","category":"writing","prompt":"Write a cautious two-sentence summary of a claim based on limited evidence.","explanation":"Use hedging and state at least one limitation of the evidence."}
    ]
  },
  {
    "slug":"business-and-consumption",
    "title":"Business, Consumption and Responsibility",
    "summary":"Evaluate consumer choices, business practices and the balance between convenience and responsibility.",
    "unit":"Work and Responsibility",
    "vocab":[["supply chain","chuỗi cung ứng"],["transparent","minh bạch"],["ethical","có đạo đức"],["consumer","người tiêu dùng"],["durable","bền"],["wasteful","lãng phí"],["incentive","động cơ"],["account for","chiếm, giải thích"]],
    "grammar_title":"Wish and if only for regret and change",
    "grammar_explanation":"Use 'wish/if only + past simple' for a present situation you want to change. Use 'wish/if only + past perfect' to express regret about the past. Use 'wish + would' to complain about or request a change in behaviour.",
    "grammar_examples":["I wish products lasted longer.","If only the company had published its supply-chain data.","I wish retailers would reduce unnecessary packaging."],
    "dialogue":[{"speaker":"Customer","text":"I wish it were easier to compare how products are made.","translation":"Ước gì việc so sánh cách sản phẩm được làm ra dễ dàng hơn."},{"speaker":"Designer","text":"If only more companies published clear information about their supply chains.","translation":"Giá mà có nhiều công ty công bố thông tin rõ ràng về chuỗi cung ứng của họ."}],
    "reading":"Consumers are increasingly asking companies to explain where materials come from and how products are made. Clear information can help people make choices, although it does not guarantee that every impact is easy to measure. Some firms are improving traceability, while others focus on making products more durable and repairable. Meaningful change also depends on regulations and realistic options for customers.",
    "speaking_prompt":"Discuss one change businesses could make to help customers make more responsible choices.",
    "writing_prompt":"Write a short consumer recommendation and explain what information a company should provide.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"I wish more companies ___ clear information about their suppliers.","explanation":"Use the past simple after 'wish' to describe a desired present situation.","options":["publish","published","will publish","had publish"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"If only we ___ the repair option before replacing the product.","explanation":"Use past perfect after 'if only' to express regret about a past decision.","options":["consider","considered","had considered","would consider"],"correct_index":2},
      {"type":"single_choice","category":"vocabulary","prompt":"The sequence of organizations involved in making and delivering goods is the ___.","explanation":"'Supply chain' describes the connected steps from materials to delivery.","options":["supply chain","consumer choice","incentive","account"],"correct_index":0},
      {"type":"single_choice","category":"reading","prompt":"What does clear product information help consumers do?","explanation":"It can help people make informed choices but does not measure every impact automatically.","options":["Measure every impact with certainty.","Make more informed choices.","Avoid all regulations.","Guarantee every product is ethical."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"I wish retailers ___ so much unnecessary packaging.","explanation":"'Wish + would' can express a request or complaint about behaviour.","options":["stop using","would stop using","had stop using","will stop using"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A product designed to last a long time is ___.","explanation":"'Durable' means able to last without breaking or wearing out quickly.","options":["wasteful","durable","transparent","ethical"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: If only I ___ (buy) a more durable bag last year.","explanation":"Use past perfect to express regret about a past choice.","accepted_answers":["had bought"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: A responsible company should be ___ about where its materials come from.","explanation":"'Transparent' means open and clear about information.","accepted_answers":["transparent"]},
      {"type":"short_answer","category":"speaking","prompt":"What information would help you decide whether a product was responsibly made?","explanation":"Consider materials, working conditions, durability, repairs and supply-chain transparency."},
      {"type":"short_answer","category":"writing","prompt":"Write about one consumer habit you wish you could change and explain a practical first step.","explanation":"Use 'wish + past simple' for the present situation and give a realistic action."}
    ]
  },
  {
    "slug":"negotiation-and-conflict",
    "title":"Negotiation, Diplomacy and Conflict",
    "summary":"Manage disagreement tactfully, make proposals and find solutions that recognize different interests.",
    "unit":"Work and Responsibility",
    "vocab":[["mediate","hòa giải"],["concession","sự nhượng bộ"],["prioritize","ưu tiên"],["mutual","lẫn nhau"],["diplomatic","khéo léo"],["resolve","giải quyết"],["perspective","góc nhìn"],["in principle","về nguyên tắc"]],
    "grammar_title":"Diplomatic language and modal forms",
    "grammar_explanation":"Use 'could', 'might' and 'would' to soften suggestions. In formal negotiations, 'Would you be willing to ...?' and 'I was wondering if ...' sound less direct than commands.",
    "grammar_examples":["Could we consider a later deadline?","Would you be willing to review the proposal?","I was wondering if we could divide the tasks differently."],
    "dialogue":[{"speaker":"Maya","text":"I understand the deadline is important. Would you be willing to prioritize the first two sections?","translation":"Tôi hiểu thời hạn này quan trọng. Bạn có sẵn lòng ưu tiên hai phần đầu không?"},{"speaker":"Noah","text":"In principle, yes. Could we agree to review the remaining work on Friday?","translation":"Về nguyên tắc thì được. Chúng ta có thể thống nhất xem lại phần việc còn lại vào thứ Sáu không?"}],
    "reading":"Two project teams disagreed about which feature to deliver first. Instead of repeating their positions, a facilitator asked each side what outcome mattered most. One team prioritized reliability; the other needed an early release for testing. They agreed to deliver a smaller, stable version first and schedule the remaining features for the next update. Both sides accepted the compromise because their main interests were addressed.",
    "speaking_prompt":"Role-play a polite negotiation about a shared deadline or group responsibility.",
    "writing_prompt":"Write a diplomatic message proposing a compromise after a disagreement.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"Choose the most diplomatic request.","explanation":"'Would you be willing to ...?' is a softened, polite request.","options":["Change the deadline.","You must change the deadline.","Would you be willing to review the deadline?","Why don't you change it now?"],"correct_index":2},
      {"type":"single_choice","category":"grammar","prompt":"I was wondering if we ___ divide the work more evenly.","explanation":"Use 'could' in a polite indirect suggestion.","options":["can to","could","will to","must to"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"Something given up to reach an agreement is a ___.","explanation":"'Concession' is something accepted or surrendered during negotiation.","options":["perspective","concession","priority","conflict"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why did both teams accept the compromise?","explanation":"The smaller release and later update addressed each team's main interest.","options":["One team abandoned every goal.","Their main interests were both addressed.","The facilitator chose a winner.","The project was cancelled."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Which phrase softens a suggestion?","explanation":"'Could we consider ...?' presents an idea less directly than a command.","options":["You have to","Could we consider","Do this now","You are wrong"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"To help two sides reach an agreement is to ___.","explanation":"'Mediate' means help people in conflict find an agreement.","options":["prioritize","mediate","concede","insist"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: Would you be willing ___ discuss another option?","explanation":"'Willing' is followed by an infinitive with 'to'.","accepted_answers":["to"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The teams reached a ___ agreement that both could accept.","explanation":"'Mutual' means shared or agreed by both sides.","accepted_answers":["mutual"]},
      {"type":"short_answer","category":"speaking","prompt":"Suggest a compromise when two colleagues disagree about which task should come first.","explanation":"Recognize both priorities and propose a practical next step."},
      {"type":"short_answer","category":"writing","prompt":"Write a diplomatic message asking someone to reconsider a plan, without blaming them.","explanation":"Use a softened request, acknowledge their perspective and offer a reason."}
    ]
  },
  {
    "slug":"innovation-and-design",
    "title":"Innovation, Design and Problem Solving",
    "summary":"Explain design choices, evaluate prototypes and propose improvements based on user feedback.",
    "unit":"Future Skills",
    "vocab":[["prototype","mẫu thử"],["iterate","lặp lại để cải tiến"],["constraint","giới hạn"],["intuitive","dễ sử dụng"],["feasibility","tính khả thi"],["feedback","phản hồi"],["refine","tinh chỉnh"],["user-centred","lấy người dùng làm trung tâm"]],
    "grammar_title":"Passive reporting verbs and causative structures",
    "grammar_explanation":"Use 'is considered to be' or 'is believed to have' to report general views. Use 'have/get something done' when you arrange for someone else to do a task.",
    "grammar_examples":["The prototype is considered to be user-friendly.","The design is believed to have reduced errors.","We had the interface tested by new users."],
    "dialogue":[{"speaker":"Designer","text":"We had the prototype tested by people who had never used the app.","translation":"Chúng tôi đã nhờ người chưa từng dùng ứng dụng thử mẫu thiết kế."},{"speaker":"Researcher","text":"What did they find difficult? The navigation is considered to be intuitive.","translation":"Họ thấy điều gì khó? Cách điều hướng được cho là dễ sử dụng."}],
    "reading":"The team created an early prototype to test a new booking process. Several users found the confirmation screen unclear, so the designers refined the wording and changed the button layout. The revised version was tested again with a different group. Iteration takes time, but it can reveal practical problems before a product is released widely.",
    "speaking_prompt":"Describe a product or service you would improve and explain how you would test your design.",
    "writing_prompt":"Write a short design recommendation based on user feedback and one practical constraint.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"The prototype ___ to be easier to use after the redesign.","explanation":"Use 'is considered to be' for a passive reporting structure.","options":["considers","is considered","is considering","has considered"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"We ___ the new interface tested by a group of first-time users.","explanation":"The causative structure is 'have + object + past participle'.","options":["had","did","made","were"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"An early model used to test an idea is a ___.","explanation":"'Prototype' is an initial version used for testing or development.","options":["constraint","prototype","iteration","feedback"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why did the designers change the confirmation screen?","explanation":"Users found it unclear during testing, so the designers refined it.","options":["The product had already been discontinued.","Users found the screen unclear.","The team wanted to avoid testing.","The button had been removed by users."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"The new method is believed ___ reduced the number of errors.","explanation":"Use 'to have' plus a past participle for an earlier action in passive reporting.","options":["to","to have","having","have"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A limit that affects what can be designed or achieved is a ___.","explanation":"'Constraint' means a restriction or limiting condition.","options":["prototype","constraint","feedback","feasibility"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: We got the instructions ___ (translate) before the launch.","explanation":"Use 'get + object + past participle' in the causative structure.","accepted_answers":["translated"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The team used customer ___ to refine the service.","explanation":"'Feedback' is information or responses used to improve something.","accepted_answers":["feedback"]},
      {"type":"short_answer","category":"speaking","prompt":"How would you test whether a new design is intuitive for its intended users?","explanation":"Describe who would test it, what they would do and how feedback would be used."},
      {"type":"short_answer","category":"writing","prompt":"Recommend one improvement to a familiar service and explain a constraint the designers should consider.","explanation":"Connect a user need with a feasible design change."}
    ]
  },
  {
    "slug":"careers-and-communication",
    "title":"Careers, Communication and Professional Growth",
    "summary":"Reflect on professional strengths, communicate achievements and plan future development.",
    "unit":"Future Skills",
    "vocab":[["transferable","có thể chuyển đổi"],["initiative","sự chủ động"],["mentor","người cố vấn"],["accomplishment","thành tựu"],["setback","trở ngại"],["network","mạng lưới quan hệ"],["progress","tiến bộ"],["articulate","diễn đạt rõ"]],
    "grammar_title":"Inversion for emphasis",
    "grammar_explanation":"In formal or emphatic language, negative or limiting expressions at the beginning of a sentence require subject-auxiliary inversion: 'Not only did ...', 'Rarely have ...', 'Under no circumstances should ...'.",
    "grammar_examples":["Not only did she lead the project, but she also trained new staff.","Rarely have I seen such a thoughtful presentation.","Under no circumstances should private data be shared."],
    "dialogue":[{"speaker":"Mentor","text":"Not only have you improved your presentation skills, but you have also become more confident answering questions.","translation":"Bạn không chỉ cải thiện kỹ năng thuyết trình mà còn tự tin hơn khi trả lời câu hỏi."},{"speaker":"Learner","text":"I did have a setback last month, but it helped me identify what I need to practise.","translation":"Tháng trước mình đã gặp trở ngại, nhưng điều đó giúp mình xác định điều cần luyện tập."}],
    "reading":"Professional growth often comes from combining new responsibilities with reflection. A mentor can help someone recognize transferable skills that are not obvious from a job title. Not only do regular conversations build confidence, but they can also reveal opportunities to learn. When a setback occurs, reviewing what happened may help turn the experience into a useful next step.",
    "speaking_prompt":"Describe a professional accomplishment and explain which skill you would like to develop next.",
    "writing_prompt":"Write a short professional profile describing an accomplishment, a transferable skill and a future goal.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"Not only ___ he meet the deadline, but he also helped a colleague.","explanation":"After fronted 'Not only', invert the auxiliary and subject: 'did he meet'.","options":["he did meet","did he meet","he met","met he"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Rarely ___ such a supportive mentor.","explanation":"'Rarely' at the beginning requires subject-auxiliary inversion.","options":["I have met","have I met","I met have","met I have"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A skill that can be used in different jobs is ___.","explanation":"'Transferable' describes a skill that applies in different contexts.","options":["articulate","transferable","temporary","setback"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"How can a mentor support professional growth?","explanation":"A mentor can help someone recognize useful skills and learning opportunities.","options":["By choosing every career decision.","By helping identify transferable skills and learning opportunities.","By preventing all setbacks.","By replacing regular reflection."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Under no circumstances ___ confidential client information be shared.","explanation":"The negative phrase at the beginning requires inversion: 'should information be shared'.","options":["confidential information should","should confidential information","confidential should information","should be confidential information"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A successful result achieved through effort is an ___.","explanation":"'Accomplishment' means something successfully completed or achieved.","options":["accomplishment","setback","network","initiative"],"correct_index":0},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: Not until the interview ended ___ I realize how much I had learned.","explanation":"After fronted 'Not until', invert the auxiliary and subject: 'did I realize'.","accepted_answers":["did"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: A trusted guide who supports your development can be a ___.","explanation":"'Mentor' is an experienced adviser who supports someone's development.","accepted_answers":["mentor"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe a setback that could teach someone a useful professional skill.","explanation":"Explain what happened, what was learned and how the learning could be applied."},
      {"type":"short_answer","category":"writing","prompt":"Write a concise professional introduction emphasizing one achievement and one future goal.","explanation":"Use specific evidence for an achievement and a realistic goal."}
    ]
  },
  {
    "slug":"global-challenges",
    "title":"Global Challenges and Shared Responsibility",
    "summary":"Discuss interconnected global issues, weigh shared responsibilities and propose practical cooperation.",
    "unit":"Global Perspectives",
    "vocab":[["interconnected","có mối liên hệ"],["displacement","sự di dời"],["inequality","bất bình đẳng"],["coordinate","phối hợp"],["resource","nguồn lực"],["humanitarian","nhân đạo"],["long-standing","kéo dài lâu năm"],["collective","tập thể"]],
    "grammar_title":"Participle clauses and complex cause",
    "grammar_explanation":"Use participle clauses to add concise background or cause information. Use 'having + past participle' for an action completed earlier, and passive participles when the subject receives the action.",
    "grammar_examples":["Having lost access to the river, the village changed its farming methods.","Affected by rising costs, families sought additional support.","Working together, local groups coordinated food deliveries."],
    "dialogue":[{"speaker":"Coordinator","text":"Having compared the needs in each district, we can direct resources more effectively.","translation":"Sau khi so sánh nhu cầu ở từng quận, chúng ta có thể phân bổ nguồn lực hiệu quả hơn."},{"speaker":"Volunteer","text":"Agreed. Working with local groups should also help us reach families who need support.","translation":"Đồng ý. Phối hợp với các nhóm địa phương cũng giúp chúng ta tiếp cận những gia đình cần hỗ trợ."}],
    "reading":"Global challenges rarely have a single cause or a single solution. When a region experiences prolonged drought, families may lose income, move elsewhere and place additional pressure on services. Having listened to local organizations, aid groups can coordinate support more effectively. Long-term progress also depends on policies that address underlying inequality rather than responding only to immediate emergencies.",
    "speaking_prompt":"Choose a global challenge and explain why cooperation between different groups matters.",
    "writing_prompt":"Write a short proposal for responding to a community problem with both immediate and long-term actions.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"___ the needs of local groups, the team revised its plan.","explanation":"Use 'Having + past participle' for an action completed before the main action.","options":["Having considered","Considered having","To considered","Having consider"],"correct_index":0},
      {"type":"single_choice","category":"grammar","prompt":"___ by rising costs, some families needed additional assistance.","explanation":"Use a past participle clause when families are affected by the costs.","options":["Affecting","Affected","Having affect","To affecting"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"When different problems influence one another, they are ___.","explanation":"'Interconnected' means linked and affecting one another.","options":["collective","interconnected","humanitarian","long-standing"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"Why should long-term policies address inequality?","explanation":"The passage distinguishes underlying causes from immediate emergency needs.","options":["To replace every local organization.","To address underlying causes, not only emergencies.","To prevent services from changing.","To focus only on short-term movement."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Which sentence uses a participle clause with a clear subject?","explanation":"The main-clause subject 'the volunteers' are also the people working together.","options":["Working together, the volunteers coordinated deliveries.","Working together, deliveries were coordinated by volunteers.","Having work together, deliveries arrived.","The volunteers, working together were deliveries."],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"The forced movement of people away from their homes is ___.","explanation":"'Displacement' refers to people being forced to leave their homes or region.","options":["inequality","displacement","coordination","resource"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: ___ (finish) the assessment, the team shared its recommendations.","explanation":"Use 'Having finished' for an action completed before the main clause.","accepted_answers":["having finished"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: The organizations need to ___ their schedules to avoid repeating work.","explanation":"'Coordinate' means organize activities so they work together effectively.","accepted_answers":["coordinate"]},
      {"type":"short_answer","category":"speaking","prompt":"Why might local organizations be important when responding to a global challenge?","explanation":"Discuss local knowledge, access, trust and coordination of support."},
      {"type":"short_answer","category":"writing","prompt":"Suggest one immediate and one long-term response to a complex community challenge.","explanation":"Distinguish urgent support from actions addressing underlying causes."}
    ]
  },
  {
    "slug":"future-and-personal-choices",
    "title":"Personal Choices, Goals and the Future",
    "summary":"Reflect on decisions, discuss hypothetical opportunities and explain how priorities may change.",
    "unit":"Global Perspectives",
    "vocab":[["aspiration","khát vọng"],["priority","ưu tiên"],["commitment","cam kết"],["reflect","suy ngẫm"],["alternative","phương án thay thế"],["fulfil","đáp ứng"],["trade-off","sự đánh đổi"],["long-term","dài hạn"]],
    "grammar_title":"Advanced conditionals and alternatives",
    "grammar_explanation":"Use conditional forms to explore alternatives: third conditional for unreal past situations, second conditional for imagined present/future situations, and 'unless' to mean 'if not'. 'Were to' makes a hypothetical situation more formal.",
    "grammar_examples":["If I had taken that opportunity, I might have moved abroad.","If I were to change careers, I would retrain first.","Unless we adjust our priorities, the plan will remain difficult."],
    "dialogue":[{"speaker":"Nia","text":"If you were to take a year off, what would you do?","translation":"Nếu bạn nghỉ một năm, bạn sẽ làm gì?"},{"speaker":"Omar","text":"I would volunteer abroad, although I might have chosen differently if I had planned earlier.","translation":"Mình sẽ tình nguyện ở nước ngoài, dù có thể đã chọn khác nếu lên kế hoạch sớm hơn."}],
    "reading":"People often describe major decisions as if there were one perfect choice. In reality, each option involves trade-offs. Someone who changes careers may gain meaningful work but need to adjust their budget. If they had discussed their priorities earlier, they might have made the transition with less stress. Reflection can help clarify what matters most, even when it cannot change the past.",
    "speaking_prompt":"Describe a decision that could affect your future and compare it with one alternative.",
    "writing_prompt":"Write about a future goal, one possible obstacle and what you would do if your plans changed.",
    "questions":[
      {"type":"single_choice","category":"grammar","prompt":"If I ___ more carefully, I might have avoided that mistake.","explanation":"The third conditional uses past perfect in the if-clause.","options":["planned","had planned","would plan","have planned"],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"If she were to change careers, she ___ additional training first.","explanation":"'Were to' describes a hypothetical situation; use 'would' in the result clause.","options":["takes","would take","will have taken","had taken"],"correct_index":1},
      {"type":"single_choice","category":"vocabulary","prompt":"A goal or ambition someone hopes to achieve is an ___.","explanation":"'Aspiration' means a strong hope or ambition.","options":["alternative","aspiration","commitment","trade-off"],"correct_index":1},
      {"type":"single_choice","category":"reading","prompt":"What can reflection help people do, according to the passage?","explanation":"Reflection can clarify priorities even though it cannot change the past.","options":["Guarantee a perfect decision.","Clarify what matters most.","Remove every trade-off.","Avoid adjusting a budget."],"correct_index":1},
      {"type":"single_choice","category":"grammar","prompt":"Unless we ___ our priorities, the plan will remain difficult.","explanation":"'Unless' means 'if not', so it is followed by present simple here.","options":["adjust","will adjust","adjusted","would adjust"],"correct_index":0},
      {"type":"single_choice","category":"vocabulary","prompt":"A difficult choice between two benefits or costs is a ___.","explanation":"'Trade-off' describes a situation where gaining one thing involves giving up another.","options":["aspiration","trade-off","commitment","priority"],"correct_index":1},
      {"type":"fill_blank","category":"grammar","prompt":"Complete: If we ___ (know) about the change, we would have prepared.","explanation":"Use past perfect in the if-clause of a third conditional.","accepted_answers":["had known"]},
      {"type":"fill_blank","category":"vocabulary","prompt":"Complete: She made a long-term ___ to continue her studies while working.","explanation":"'Commitment' describes a firm promise or dedication to an action.","accepted_answers":["commitment"]},
      {"type":"short_answer","category":"speaking","prompt":"Describe a future goal and one trade-off you may need to consider.","explanation":"Explain the goal, an alternative and what you may need to prioritize."},
      {"type":"short_answer","category":"writing","prompt":"Write about a past decision using a third conditional to describe a possible alternative.","explanation":"Use 'if + past perfect' and 'would/might have + past participle'."}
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
    'English – B2 Upper-Intermediate',
    'english-b2',
    'Khóa học giúp bạn diễn đạt ý kiến phức tạp, làm việc và giao tiếp tự tin hơn, đồng thời phân tích thông tin và giải quyết các tình huống thực tế. Gồm 15 bài học song ngữ và 150 câu hỏi luyện tập.',
    'upper_intermediate',
    'en',
    true
  )
  returning id into v_course_id;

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
          'Use upper-intermediate vocabulary related to ' || lower(v_lesson->>'title'),
          'Use ' || lower(v_lesson->>'grammar_title') || ' in practical communication',
          'Read a short text and evaluate its key ideas',
          'Present a reasoned opinion or practical recommendation'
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
      'B2 Practice – ' || (v_lesson->>'title'),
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

  if v_lesson_count <> 15 or v_question_count <> 150 then
    raise exception 'B2 curriculum seed incomplete: % lessons and % questions', v_lesson_count, v_question_count;
  end if;
end;
$seed$;
