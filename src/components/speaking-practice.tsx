"use client";

import { useState } from "react";
import SpeechRecognitionControl from "@/components/speech-recognition-control";
import { submitPronunciationAttempt } from "@/app/courses/[courseSlug]/lessons/[lessonSlug]/actions";

type ReferenceLine = { speaker: string; text: string };

export default function SpeakingPractice({
  lessonId,
  referenceLines,
}: {
  lessonId: string;
  referenceLines: ReferenceLine[];
}) {
  const [selectedLine, setSelectedLine] = useState(0);
  const [readAloudTranscript, setReadAloudTranscript] = useState("");
  const [transcriptResult, setTranscriptResult] = useState<{ score: number; saved: boolean } | null>(null);
  const [savingScore, setSavingScore] = useState(false);
  const [scoreError, setScoreError] = useState("");
  const reference = referenceLines[selectedLine]?.text ?? "";

  async function savePronunciationAttempt(transcript: string) {
    setReadAloudTranscript(transcript);
    setTranscriptResult(null);
    setScoreError("");
    setSavingScore(true);

    try {
      const result = await submitPronunciationAttempt(lessonId, reference, transcript);
      if ("error" in result && result.error) {
        setScoreError(result.error);
      } else if (typeof result.score === "number") {
        setTranscriptResult({ score: result.score, saved: result.saved === true });
      } else {
        setScoreError("Không nhận được kết quả chấm transcript.");
      }
    } catch (error) {
      setScoreError(error instanceof Error ? error.message : "Không thể chấm transcript lúc này.");
    } finally {
      setSavingScore(false);
    }
  }

  return (
    <section className="mt-7 rounded-3xl border border-indigo-100 bg-white p-6 shadow-sm sm:p-8">
      <p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Speaking practice</p>
      <h2 className="mt-1 text-2xl font-bold text-slate-900">Speak and get feedback</h2>
      <div className="mt-5">
        <div className="rounded-2xl bg-slate-50 p-5">
          <h3 className="font-bold text-slate-900">Read a sample line</h3>
          <label className="mt-3 block text-sm font-medium text-slate-700">
            Choose a line to read aloud
            <select
              value={selectedLine}
              onChange={(event) => {
                setSelectedLine(Number(event.target.value));
                setReadAloudTranscript("");
                setTranscriptResult(null);
                setScoreError("");
              }}
              className="mt-2 w-full rounded-xl border border-slate-200 bg-white px-3 py-2 text-sm"
            >
              {referenceLines.map((line, index) => (
                <option key={`${line.speaker}-${index}`} value={index}>{line.speaker}: {line.text}</option>
              ))}
            </select>
          </label>
          <blockquote className="mt-4 rounded-xl border-l-4 border-indigo-400 bg-white p-4 leading-7 text-slate-800">
            “{reference}”
          </blockquote>
          <SpeechRecognitionControl onTranscript={savePronunciationAttempt} />
          {savingScore && <p role="status" className="mt-3 text-sm text-slate-600">Đang chấm độ khớp transcript…</p>}
          {scoreError && <p role="alert" className="mt-3 text-sm text-rose-700">{scoreError}</p>}
          {readAloudTranscript && transcriptResult !== null && (
            <div aria-live="polite" className="mt-4 rounded-xl bg-white p-4">
              <p className="text-sm font-semibold text-slate-800">Heard: {readAloudTranscript}</p>
              <p className="mt-2 text-2xl font-bold text-indigo-700">{transcriptResult.score}% transcript match</p>
              <div
                role="progressbar"
                aria-label="Approximate transcript match"
                aria-valuemin={0}
                aria-valuemax={100}
                aria-valuenow={transcriptResult.score}
                className="mt-2 h-2 overflow-hidden rounded-full bg-slate-200"
              >
                <div className="h-full rounded-full bg-indigo-600" style={{ width: `${transcriptResult.score}%` }} />
              </div>
              <p className="mt-2 text-sm text-slate-600">
                {transcriptResult.score >= 90 ? "Transcript khớp rất tốt với câu mẫu." : transcriptResult.score >= 70 ? "Transcript khá gần câu mẫu; hãy thử đọc lại rõ từng từ." : "Transcript còn khác câu mẫu; hãy nghe và đọc lại chậm hơn."}
              </p>
              <p className="mt-2 text-xs text-slate-500">
                {transcriptResult.saved ? "Đã lưu kết quả vào tài khoản." : "Bạn có thể đăng nhập để lưu kết quả luyện đọc."}
              </p>
            </div>
          )}
          <p className="mt-3 text-xs leading-5 text-slate-500">Điểm đo độ giống giữa transcript do trình duyệt nhận diện và câu mẫu; không phân tích âm thanh, âm vị hay giọng.</p>
        </div>
      </div>
    </section>
  );
}
