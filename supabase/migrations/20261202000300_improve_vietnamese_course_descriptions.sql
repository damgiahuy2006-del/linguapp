update public.courses
set
  description = case slug
    when 'english-a1' then 'Khóa học giúp người mới bắt đầu giao tiếp trong các tình huống quen thuộc: chào hỏi, giới thiệu bản thân, nói về gia đình, công việc, thói quen hằng ngày, nhà cửa, đồ ăn và địa điểm trong thành phố. Gồm 12 bài học song ngữ và 240 câu hỏi luyện tập.'
    when 'english-a2' then 'Rèn luyện khả năng giao tiếp trong những tình huống đa dạng hơn, từ du lịch, kể lại trải nghiệm, hỏi đường đến sức khỏe, học tập, công việc và công nghệ. 12 bài học song ngữ cùng 240 câu hỏi giúp bạn mở rộng vốn từ và sử dụng các cấu trúc tiếng Anh thông dụng.'
  end,
  updated_at = now()
where slug in ('english-a1', 'english-a2');
