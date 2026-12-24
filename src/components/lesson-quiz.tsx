"use client";

import { useMemo, useRef, useState } from "react";
import { submitLessonQuiz } from "@/app/courses/[courseSlug]/lessons/[lessonSlug]/actions";
import SpeechRecognitionControl from "@/components/speech-recognition-control";
import SpeechSynthesisButton, { stopSpeechSynthesis } from "@/components/speech-synthesis-button";

type Option = { id: string; option_text: string; position: number };
type Answer = { option_id?: string; answer_text?: string };
export type QuizQuestion = {
  id: string;
  prompt: string;
  question_type: string;
  category: string;
  explanation: string | null;
  audio_text: string | null;
  position: number;
  answer_options: Option[];
};
type Feedback = { question_id: string; correct: boolean | null; correct_answer: string | null; explanation: string | null };
type Result = {
  score: number;
  passed: boolean;
  correct_count: number;
  objective_count: number;
  manual_review_count: number;
  feedback: Feedback[];
};
type SubmissionState = "answering" | "confirming" | "submitting" | "error" | "result";

function createSubmissionId() {
  if (typeof crypto.randomUUID === "function") return crypto.randomUUID();

  const bytes = crypto.getRandomValues(new Uint8Array(16));
  bytes[6] = (bytes[6] & 0x0f) | 0x40;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  const hex = [...bytes].map((byte) => byte.toString(16).padStart(2, "0")).join("");
  return `${hex.slice(0, 8)}-${hex.slice(8, 12)}-${hex.slice(12, 16)}-${hex.slice(16, 20)}-${hex.slice(20)}`;
}

function getSubmittedAnswer(question: QuizQuestion, answer: Answer | undefined) {
  if (answer?.option_id) {
    return question.answer_options.find((option) => option.id === answer.option_id)?.option_text ?? "Đáp án đã chọn";
  }
  return answer?.answer_text?.trim() || "Chưa có câu trả lời";
}

function getCategoryLabel(category: string) {
  const labels: Record<string, string> = {
    grammar: "Ngữ pháp",
    vocabulary: "Từ vựng",
    listening: "Nghe",
    speaking: "Nói",
    reading: "Đọc",
    writing: "Viết",
    pronunciation: "Phát âm",
  };
  return labels[category] ?? category.replaceAll("_", " ");
}

export default function LessonQuiz({ quizId, questions }: { quizId: string; questions: QuizQuestion[] }) {
  const [answers, setAnswers] = useState<Record<string, Answer>>({});
  const [result, setResult] = useState<Result | null>(null);
  const [submissionError, setSubmissionError] = useState("");
  const [submissionState, setSubmissionState] = useState<SubmissionState>("answering");
  const [showReview, setShowReview] = useState(false);
  const submissionInFlight = useRef(false);
  const submissionId = useRef<string | null>(null);
  const ordered = useMemo(() => [...questions].sort((a, b) => a.position - b.position), [questions]);
  const manualReviewCount = ordered.filter((question) => question.question_type === "short_answer").length;
  const autoGradedCount = ordered.length - manualReviewCount;
  const answeredCount = ordered.filter((question) => {
    const answer = answers[question.id];
    if (question.question_type === "single_choice") {
      return question.answer_options.some((option) => option.id === answer?.option_id);
    }
    return Boolean(answer?.answer_text?.trim());
  }).length;
  const allAnswered = ordered.length > 0 && answeredCount === ordered.length;
  const answersLocked = ["confirming", "submitting", "error", "result"].includes(submissionState);

  function requestConfirmation() {
    if (submissionInFlight.current || result) return;
    if (!allAnswered) {
      setSubmissionState("answering");
      setSubmissionError(`Vui lòng trả lời đủ ${ordered.length} câu trước khi nộp bài.`);
      return;
    }
    if (!submissionId.current) submissionId.current = createSubmissionId();
    setSubmissionError("");
    setSubmissionState("confirming");
  }

  async function submitConfirmedAnswers() {
    if (submissionInFlight.current || !allAnswered) return;
    submissionInFlight.current = true;
    setSubmissionState("submitting");
    setSubmissionError("");
    stopSpeechSynthesis();
    let timeoutId: ReturnType<typeof setTimeout> | undefined;

    try {
      const payload = ordered.map((question) => ({
        question_id: question.id,
        ...answers[question.id],
      }));
      const request = submitLessonQuiz(quizId, submissionId.current ?? createSubmissionId(), payload);
      const timeout = new Promise<never>((_, reject) => {
        timeoutId = setTimeout(
          () => reject(new Error("Máy chủ chưa phản hồi trong 30 giây. Hãy kiểm tra kết nối rồi thử lại.")),
          30_000,
        );
      });
      const response = await Promise.race([request, timeout]);
      if (response.error) {
        setSubmissionError(response.error);
        setSubmissionState("error");
        return;
      }

      const submittedResult = response.data as Result | null;
      if (
        !submittedResult
        || typeof submittedResult.score !== "number"
        || !Array.isArray(submittedResult.feedback)
      ) {
        throw new Error("Máy chủ trả về kết quả không hợp lệ. Câu trả lời của bạn vẫn được giữ lại.");
      }

      setResult(submittedResult);
      setShowReview(false);
      setSubmissionState("result");
    } catch (error) {
      console.error("Could not submit quiz:", error);
      setSubmissionError(error instanceof Error && error.message.startsWith("Máy chủ chưa phản hồi")
        ? error.message
        : "Không thể nộp bài. Câu trả lời của bạn vẫn được giữ lại; hãy kiểm tra kết nối rồi thử lại.");
      setSubmissionState("error");
    } finally {
      if (timeoutId) clearTimeout(timeoutId);
      submissionInFlight.current = false;
    }
  }

  function startOver() {
    if (submissionInFlight.current) return;
    setAnswers({});
    setResult(null);
    setSubmissionError("");
    setSubmissionState("answering");
    setShowReview(false);
    submissionId.current = null;
  }

  function updateAnswer(questionId: string, answer: Answer) {
    setAnswers((current) => ({ ...current, [questionId]: answer }));
    setSubmissionError("");
    submissionId.current = null;
  }

  return (
    <section id="practice" className="mt-10 rounded-3xl border border-slate-200 bg-white p-5 shadow-sm sm:p-8">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div>
          <p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Bài luyện tập</p>
          <h2 className="mt-1 text-2xl font-bold text-slate-900">Kiểm tra mức độ hiểu bài</h2>
          <p className="mt-2 text-sm text-slate-500">
            {ordered.length} câu hỏi • {autoGradedCount} câu chấm tự động • {manualReviewCount} câu cần xem xét
          </p>
        </div>
        <span className="rounded-full bg-indigo-50 px-3 py-1.5 text-sm font-semibold text-indigo-700">
          {answeredCount}/{ordered.length} câu đã trả lời
        </span>
      </div>
      <div className="mt-5 h-2 overflow-hidden rounded-full bg-slate-100">
        <div
          className="h-full rounded-full bg-indigo-600 transition-all"
          style={{ width: `${ordered.length ? (answeredCount / ordered.length) * 100 : 0}%` }}
        />
      </div>
      <div className="mt-7 space-y-6">
        {ordered.map((question) => {
          const feedback = result?.feedback?.find((item) => item.question_id === question.id);
          const isOpen = question.question_type === "short_answer";
          const isFill = question.question_type === "fill_blank";
          const explanation = feedback?.explanation ?? question.explanation;
          return (
            <article key={question.id} className="border-b border-slate-100 pb-6 last:border-0">
              <div className="flex items-start gap-3">
                <span className="grid size-8 shrink-0 place-items-center rounded-lg bg-slate-100 text-sm font-bold text-slate-600">
                  {question.position}
                </span>
                <div className="min-w-0 flex-1">
                  <div className="mb-2 flex flex-wrap gap-2">
                    <span className="rounded-full bg-slate-100 px-2.5 py-1 text-xs font-medium capitalize text-slate-600">
                      {getCategoryLabel(question.category)}
                    </span>
                    {isOpen && (
                      <span className="rounded-full bg-amber-50 px-2.5 py-1 text-xs font-medium text-amber-700">
                        {question.category === "speaking" ? "Câu trả lời nói" : "Câu trả lời viết"}
                      </span>
                    )}
                  </div>
                  <h3 className="font-semibold leading-7 text-slate-900">{question.prompt}</h3>
                  {question.category === "listening" && question.audio_text && (
                    <div className="mt-3">
                      <SpeechSynthesisButton
                        text={question.audio_text}
                        label="▶ Nghe câu hỏi"
                        playingLabel="Dừng phát"
                        disabled={submissionState === "submitting"}
                      />
                    </div>
                  )}
                  {isOpen ? (
                    <>
                      <textarea
                        disabled={answersLocked}
                        value={answers[question.id]?.answer_text ?? ""}
                        onChange={(event) => updateAnswer(question.id, { answer_text: event.target.value })}
                        rows={4}
                        placeholder={question.category === "speaking" ? "Nói hoặc nhập câu trả lời tại đây..." : "Nhập câu trả lời tại đây..."}
                        className="mt-3 w-full rounded-xl border border-slate-200 p-3 text-sm outline-none transition focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100 disabled:bg-slate-50"
                      />
                      {question.category === "speaking" && !answersLocked && (
                        <SpeechRecognitionControl
                          onTranscript={(transcript) => updateAnswer(question.id, { answer_text: transcript })}
                        />
                      )}
                    </>
                  ) : isFill ? (
                    <input
                      disabled={answersLocked}
                      value={answers[question.id]?.answer_text ?? ""}
                      onChange={(event) => updateAnswer(question.id, { answer_text: event.target.value })}
                      placeholder="Nhập câu trả lời..."
                      className="mt-3 w-full rounded-xl border border-slate-200 px-4 py-3 text-sm outline-none transition focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100 disabled:bg-slate-50"
                    />
                  ) : (
                    <div className="mt-3 grid gap-2 sm:grid-cols-2">
                      {[...(question.answer_options ?? [])]
                        .sort((a, b) => a.position - b.position)
                        .map((option) => (
                          <label
                            key={option.id}
                            className={`flex cursor-pointer items-center gap-3 rounded-xl border p-3 text-sm transition ${
                              answers[question.id]?.option_id === option.id
                                ? "border-indigo-500 bg-indigo-50 text-indigo-900"
                                : "border-slate-200 hover:border-indigo-200"
                            } ${answersLocked ? "cursor-default" : ""}`}
                          >
                            <input
                              type="radio"
                              name={question.id}
                              value={option.id}
                              checked={answers[question.id]?.option_id === option.id}
                              disabled={answersLocked}
                              onChange={() => updateAnswer(question.id, { option_id: option.id })}
                              className="accent-indigo-600"
                            />
                            {option.option_text}
                          </label>
                        ))}
                    </div>
                  )}
                  {result && showReview && feedback && (
                    <div
                      className={`mt-3 rounded-xl p-4 text-sm ${
                        feedback.correct === true
                          ? "bg-emerald-50 text-emerald-900"
                          : feedback.correct === false
                            ? "bg-rose-50 text-rose-900"
                            : "bg-amber-50 text-amber-950"
                      }`}
                    >
                      <p className="font-semibold">
                        {feedback.correct === true
                          ? "Chính xác"
                          : feedback.correct === false
                            ? "Chưa chính xác"
                            : "Đã lưu để xem xét"}
                      </p>
                      <p className="mt-2">
                        <span className="font-semibold">Câu trả lời của bạn: </span>
                        {getSubmittedAnswer(question, answers[question.id])}
                      </p>
                      {feedback.correct === false && feedback.correct_answer && (
                        <p className="mt-1">
                          <span className="font-semibold">Đáp án đúng: </span>
                          {feedback.correct_answer}
                        </p>
                      )}
                      <p className="mt-2 font-semibold">Giải thích</p>
                      <p className="mt-1 leading-6">
                        {explanation || "Hãy đối chiếu câu trả lời của bạn với đáp án đúng và quy tắc được kiểm tra trong câu hỏi này."}
                      </p>
                    </div>
                  )}
                </div>
              </div>
            </article>
          );
        })}
      </div>

      {submissionState === "answering" && (
        <div className="mt-6 flex flex-wrap items-center justify-between gap-3">
          <div>
            <p className="text-xs text-slate-500">
              Câu trả lời nói và viết được lưu riêng, không tính vào điểm tự động.
            </p>
            {!allAnswered && (
              <p className="mt-1 text-xs text-amber-700">Hãy trả lời tất cả câu hỏi để có thể nộp bài.</p>
            )}
          </div>
          <button
            type="button"
            disabled={!allAnswered}
            onClick={requestConfirmation}
            className="rounded-full bg-indigo-600 px-6 py-3 text-sm font-semibold text-white transition hover:bg-indigo-700 disabled:cursor-not-allowed disabled:opacity-50"
          >
            Xem lại và nộp bài
          </button>
        </div>
      )}

      {submissionState === "confirming" && (
        <div role="group" aria-label="Xác nhận nộp bài kiểm tra" className="mt-6 rounded-2xl border border-indigo-200 bg-indigo-50 p-5">
          <p className="font-semibold text-indigo-950">Bạn đã sẵn sàng nộp bài chưa?</p>
          <p className="mt-1 text-sm text-indigo-900">
            Bạn đã trả lời đủ {ordered.length} câu. Sau khi nộp, bạn sẽ không thể thay đổi câu trả lời.
          </p>
          <div className="mt-4 flex flex-wrap gap-3">
            <button
              type="button"
              onClick={() => setSubmissionState("answering")}
              className="rounded-full border border-indigo-300 bg-white px-5 py-2.5 text-sm font-semibold text-indigo-900"
            >
              Quay lại
            </button>
            <button
              type="button"
              onClick={submitConfirmedAnswers}
              className="rounded-full bg-indigo-700 px-5 py-2.5 text-sm font-semibold text-white hover:bg-indigo-800"
            >
              Xác nhận nộp bài
            </button>
          </div>
        </div>
      )}

      {submissionState === "submitting" && (
        <p role="status" className="mt-6 rounded-xl bg-indigo-50 p-4 text-sm font-medium text-indigo-900">
          Đang nộp bài và chấm điểm…
        </p>
      )}

      {submissionState === "error" && (
        <div className="mt-6 rounded-2xl border border-rose-200 bg-rose-50 p-5">
          <p role="alert" className="text-sm font-medium text-rose-800">{submissionError}</p>
          <div className="mt-4 flex flex-wrap gap-3">
            <button
              type="button"
              onClick={requestConfirmation}
              className="rounded-full bg-rose-700 px-5 py-2.5 text-sm font-semibold text-white hover:bg-rose-800"
            >
              Thử lại
            </button>
            <button
              type="button"
              onClick={() => {
                setSubmissionError("");
                setSubmissionState("answering");
                submissionId.current = null;
              }}
              className="rounded-full border border-rose-300 bg-white px-5 py-2.5 text-sm font-semibold text-rose-900"
            >
              Sửa câu trả lời
            </button>
          </div>
        </div>
      )}

      {submissionState === "result" && result && (
        <div aria-live="polite" className="mt-6 rounded-2xl bg-indigo-50 p-5">
          <p className="text-sm font-semibold text-indigo-700">Kết quả của bạn</p>
          <p className="mt-1 text-3xl font-bold text-slate-900">{result.score}%</p>
          <p className="mt-2 text-sm text-slate-700">
            Đúng {result.correct_count}/{result.objective_count} câu hỏi chấm tự động. Đã lưu {result.manual_review_count} câu trả lời nói/viết để xem xét.
          </p>
          <p className="mt-1 text-sm font-medium text-indigo-800">
            {result.passed ? "Bạn đã vượt qua bài kiểm tra!" : "Hãy xem phần giải thích và thử lại nhé."}
          </p>
          <div className="mt-4 flex flex-wrap gap-3">
            <button
              type="button"
              onClick={() => setShowReview((current) => !current)}
              className="rounded-full border border-indigo-300 bg-white px-5 py-2.5 text-sm font-semibold text-indigo-900"
            >
              {showReview ? "Ẩn phần xem lại" : "Xem lại đáp án"}
            </button>
            <button
              type="button"
              onClick={startOver}
              className="rounded-full bg-indigo-700 px-5 py-2.5 text-sm font-semibold text-white hover:bg-indigo-800"
            >
              Làm lại bài
            </button>
          </div>
        </div>
      )}
    </section>
  );
}
