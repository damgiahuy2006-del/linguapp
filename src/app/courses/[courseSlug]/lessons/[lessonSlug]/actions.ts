"use server";

import { createClient } from "@/lib/supabase/server";

export async function submitLessonQuiz(quizId: string, answers: Array<{ question_id: string; option_id?: string; answer_text?: string }>) {
  const supabase = await createClient();
  const { data: { user }, error: authError } = await supabase.auth.getUser();
  if (authError || !user) return { error: "Vui lòng đăng nhập để nộp bài và lưu kết quả." };

  const { data, error } = await supabase.rpc("submit_quiz", {
    p_quiz_id: quizId,
    p_answers: answers,
  });

  if (error) return { error: error.message };
  return { data };
}
