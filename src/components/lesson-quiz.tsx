"use client";

import { useMemo, useState } from "react";
import { submitLessonQuiz } from "@/app/courses/[courseSlug]/lessons/[lessonSlug]/actions";
import SpeechRecognitionControl from "@/components/speech-recognition-control";

type Option = { id: string; option_text: string; position: number };
export type QuizQuestion = {
  id: string;
  prompt: string;
  question_type: string;
  category: string;
  explanation: string | null;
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

export default function LessonQuiz({ quizId, questions }: { quizId: string; questions: QuizQuestion[] }) {
  const [answers, setAnswers] = useState<Record<string, { option_id?: string; answer_text?: string }>>({});
  const [result, setResult] = useState<Result | null>(null);
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const [showAll, setShowAll] = useState(false);
  const ordered = useMemo(() => [...questions].sort((a,b) => a.position-b.position), [questions]);
  const manualReviewCount = ordered.filter((question) => question.question_type === "short_answer").length;
  const autoGradedCount = ordered.length - manualReviewCount;
  const answeredCount = ordered.filter((q) => {
    const a = answers[q.id];
    return Boolean(a?.option_id || a?.answer_text?.trim());
  }).length;

  async function handleSubmit() {
    setBusy(true); setError("");
    const payload = ordered.map((q) => ({ question_id: q.id, ...answers[q.id] }));
    const response = await submitLessonQuiz(quizId, payload);
    if (response.error) setError(response.error);
    else setResult(response.data as Result);
    setBusy(false);
  }

  return (
    <section id="practice" className="mt-10 rounded-3xl border border-slate-200 bg-white p-5 shadow-sm sm:p-8">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div><p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Practice quiz</p><h2 className="mt-1 text-2xl font-bold text-slate-900">Check your understanding</h2><p className="mt-2 text-sm text-slate-500">{ordered.length} questions • {autoGradedCount} auto-graded • {manualReviewCount} for review</p></div>
        <span className="rounded-full bg-indigo-50 px-3 py-1.5 text-sm font-semibold text-indigo-700">{answeredCount}/{ordered.length} answered</span>
      </div>
      <div className="mt-5 h-2 overflow-hidden rounded-full bg-slate-100"><div className="h-full rounded-full bg-indigo-600 transition-all" style={{ width: `${ordered.length ? answeredCount / ordered.length * 100 : 0}%` }} /></div>
      <div className="mt-7 space-y-6">
        {ordered.map((q) => {
          const feedback = result?.feedback?.find((item) => item.question_id === q.id);
          const isOpen = q.question_type === "short_answer";
          const isFill = q.question_type === "fill_blank";
          return (
            <article key={q.id} className="border-b border-slate-100 pb-6 last:border-0">
              <div className="flex items-start gap-3">
                <span className="grid size-8 shrink-0 place-items-center rounded-lg bg-slate-100 text-sm font-bold text-slate-600">{q.position}</span>
                <div className="min-w-0 flex-1">
                  <div className="mb-2 flex flex-wrap gap-2"><span className="rounded-full bg-slate-100 px-2.5 py-1 text-xs font-medium capitalize text-slate-600">{q.category.replace("_"," ")}</span>{isOpen && <span className="rounded-full bg-amber-50 px-2.5 py-1 text-xs font-medium text-amber-700">{q.category === "speaking" ? "Speaking response" : "Written response"}</span>}</div>
                  <h3 className="font-semibold leading-7 text-slate-900">{q.prompt}</h3>
                  {isOpen ? (
                    <>
                      <textarea disabled={Boolean(result)} value={answers[q.id]?.answer_text ?? ""} onChange={(e) => setAnswers((prev) => ({ ...prev, [q.id]: { answer_text: e.target.value } }))} rows={4} placeholder={q.category === "speaking" ? "Speak or write your answer here..." : "Write your answer here..."} className="mt-3 w-full rounded-xl border border-slate-200 p-3 text-sm outline-none transition focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100 disabled:bg-slate-50" />
                      {q.category === "speaking" && !result && (
                        <SpeechRecognitionControl
                          onTranscript={(transcript) => setAnswers((prev) => ({ ...prev, [q.id]: { answer_text: transcript } }))}
                        />
                      )}
                    </>
                  ) : isFill ? (
                    <input disabled={Boolean(result)} value={answers[q.id]?.answer_text ?? ""} onChange={(e) => setAnswers((prev) => ({ ...prev, [q.id]: { answer_text: e.target.value } }))} placeholder="Type your answer..." className="mt-3 w-full rounded-xl border border-slate-200 px-4 py-3 text-sm outline-none transition focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100 disabled:bg-slate-50" />
                  ) : (
                    <div className="mt-3 grid gap-2 sm:grid-cols-2">
                      {[...(q.answer_options ?? [])].sort((a,b)=>a.position-b.position).map((option) => (
                        <label key={option.id} className={`flex cursor-pointer items-center gap-3 rounded-xl border p-3 text-sm transition ${answers[q.id]?.option_id === option.id ? "border-indigo-500 bg-indigo-50 text-indigo-900" : "border-slate-200 hover:border-indigo-200"} ${result ? "cursor-default" : ""}`}>
                          <input type="radio" name={q.id} value={option.id} checked={answers[q.id]?.option_id === option.id} disabled={Boolean(result)} onChange={() => setAnswers((prev) => ({ ...prev, [q.id]: { option_id: option.id } }))} className="accent-indigo-600" />
                          {option.option_text}
                        </label>
                      ))}
                    </div>
                  )}
                  {result && (
                    <div className={`mt-3 rounded-xl p-3 text-sm ${feedback?.correct === true ? "bg-emerald-50 text-emerald-800" : feedback?.correct === false ? "bg-rose-50 text-rose-800" : "bg-amber-50 text-amber-900"}`}>
                      <p className="font-semibold">{feedback?.correct === true ? "Correct" : feedback?.correct === false ? "Not quite" : "Saved for review"}</p>
                      <p className="mt-1">{feedback?.explanation ?? q.explanation}</p>{feedback?.correct === false && feedback.correct_answer && <p className="mt-2 font-semibold">Correct answer: {feedback.correct_answer}</p>}
                    </div>
                  )}
                </div>
              </div>
            </article>
          );
        })}
      </div>
      {error && <p role="alert" className="mt-4 rounded-xl bg-rose-50 p-3 text-sm text-rose-700">{error}</p>}
      {result ? (
        <div className="mt-6 rounded-2xl bg-indigo-50 p-5">
          <p className="text-sm font-semibold text-indigo-700">Your result</p>
          <p className="mt-1 text-3xl font-bold text-slate-900">{result.score}%</p>
          <p className="mt-2 text-sm text-slate-700">{result.correct_count}/{result.objective_count} objective questions correct. {result.manual_review_count} speaking/writing responses saved for review.</p>
          <p className="mt-1 text-sm font-medium text-indigo-800">{result.passed ? "You passed this quiz!" : "Keep practising and try again after reviewing the explanations."}</p>
        </div>
      ) : (
        <div className="mt-6 flex flex-wrap items-center justify-between gap-3">
          <p className="text-xs text-slate-500">Speaking and writing are saved separately and are not included in the automatic score.</p>
          <button type="button" disabled={busy || answeredCount === 0} onClick={handleSubmit} className="rounded-full bg-indigo-600 px-6 py-3 text-sm font-semibold text-white transition hover:bg-indigo-700 disabled:cursor-not-allowed disabled:opacity-50">{busy ? "Submitting..." : "Submit answers"}</button>
        </div>
      )}
    </section>
  );
}
