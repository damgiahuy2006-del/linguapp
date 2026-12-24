"use server";

import { createClient } from "@/lib/supabase/server";

type PronunciationAttemptResult =
  | { error: string; score?: never; saved?: never }
  | { score: number; saved: boolean; error?: never };

export async function submitLessonQuiz(
  quizId: string,
  submissionId: string,
  answers: Array<{ question_id: string; option_id?: string; answer_text?: string }>,
) {
  const supabase = await createClient();
  const { data: { user }, error: authError } = await supabase.auth.getUser();
  if (authError || !user) return { error: "Vui lòng đăng nhập để nộp bài và lưu kết quả." };

  const { data, error } = await supabase.rpc("submit_quiz_once", {
    p_quiz_id: quizId,
    p_submission_id: submissionId,
    p_answers: answers,
  });

  if (error) {
    console.error("Could not submit lesson quiz:", error);
    return { error: "Không thể chấm và lưu kết quả bài kiểm tra. Vui lòng thử lại." };
  }
  return { data };
}

export async function submitPronunciationAttempt(
  lessonId: string,
  referenceText: string,
  transcript: string,
): Promise<PronunciationAttemptResult> {
  const supabase = await createClient();
  const { data, error } = await supabase.rpc("submit_pronunciation_attempt", {
    p_lesson_id: lessonId,
    p_reference_text: referenceText,
    p_transcript: transcript,
  });

  if (error) {
    console.error("Could not save pronunciation attempt:", error);
    return { error: "Không thể lưu kết quả luyện phát âm. Vui lòng thử lại." };
  }

  const result = data as { transcript_match?: number; saved_to_account?: boolean } | null;
  if (typeof result?.transcript_match !== "number") {
    return { error: "Không nhận được kết quả chấm transcript." };
  }

  return { score: result.transcript_match, saved: Boolean(result.saved_to_account) };
}

export async function setVocabularyLearned(lessonId: string, word: string, learned: boolean) {
  const supabase = await createClient();
  const { error } = await supabase.rpc("set_vocabulary_learned", {
    p_lesson_id: lessonId,
    p_word: word,
    p_learned: learned,
  });

  if (error) {
    console.error("Could not update vocabulary progress:", error);
    return { error: "Không thể cập nhật tiến độ từ vựng. Vui lòng thử lại." };
  }
  return { success: true };
}
