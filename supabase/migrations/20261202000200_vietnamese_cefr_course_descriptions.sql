update public.courses
set
  description = case slug
    when 'english-a1' then 'Khóa học tiếng Anh trình độ A1 theo Khung tham chiếu trình độ ngôn ngữ chung châu Âu (CEFR), dành cho người mới bắt đầu. Gồm 12 bài học song ngữ và 240 câu hỏi luyện tập.'
    when 'english-a2' then 'Khóa học tiếng Anh trình độ A2 theo Khung tham chiếu trình độ ngôn ngữ chung châu Âu (CEFR), giúp người học giao tiếp trong các tình huống quen thuộc. Gồm 12 bài học thực hành song ngữ và 240 câu hỏi luyện tập.'
  end,
  updated_at = now()
where slug in ('english-a1', 'english-a2');
