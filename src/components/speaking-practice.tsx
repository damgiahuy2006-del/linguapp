"use client";

import { useState } from "react";
import SpeechRecognitionControl from "@/components/speech-recognition-control";

type ReferenceLine = { speaker: string; text: string };

function getTranscriptMatch(reference: string, transcript: string) {
  const normalize = (text: string) => text.toLowerCase().replace(/[^a-z0-9']+/g, " ").trim().split(/\s+/).filter(Boolean);
  const expected = normalize(reference);
  const spoken = normalize(transcript);
  if (!expected.length || !spoken.length) return null;

  let previous = Array.from({ length: spoken.length + 1 }, (_, index) => index);
  for (let row = 1; row <= expected.length; row += 1) {
    const current = [row];
    for (let column = 1; column <= spoken.length; column += 1) {
      const substitutionCost = expected[row - 1] === spoken[column - 1] ? 0 : 1;
      current[column] = Math.min(
        previous[column] + 1,
        current[column - 1] + 1,
        previous[column - 1] + substitutionCost,
      );
    }
    previous = current;
  }

  return Math.max(0, Math.round((1 - previous[spoken.length] / expected.length) * 100));
}

export default function SpeakingPractice({
  prompt,
  referenceLines,
}: {
  prompt: string;
  referenceLines: ReferenceLine[];
}) {
  const [freeResponse, setFreeResponse] = useState("");
  const [selectedLine, setSelectedLine] = useState(0);
  const [readAloudTranscript, setReadAloudTranscript] = useState("");
  const reference = referenceLines[selectedLine]?.text ?? "";
  const match = getTranscriptMatch(reference, readAloudTranscript);

  return (
    <section className="mt-7 rounded-3xl border border-indigo-100 bg-white p-6 shadow-sm sm:p-8">
      <p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Speaking practice</p>
      <h2 className="mt-1 text-2xl font-bold text-slate-900">Speak and get feedback</h2>
      <div className="mt-5 grid gap-5 lg:grid-cols-2">
        <div className="rounded-2xl bg-indigo-50 p-5">
          <h3 className="font-bold text-indigo-950">Answer the prompt</h3>
          <p className="mt-2 leading-7 text-slate-700">{prompt}</p>
          <SpeechRecognitionControl onTranscript={setFreeResponse} />
          <label className="mt-3 block text-sm font-medium text-slate-700">
            Your transcript
            <textarea
              value={freeResponse}
              onChange={(event) => setFreeResponse(event.target.value)}
              rows={4}
              placeholder="Your spoken answer will appear here. You can also type or edit it."
              className="mt-2 w-full rounded-xl border border-slate-200 bg-white p-3 text-sm outline-none transition focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100"
            />
          </label>
          <p className="mt-2 text-xs leading-5 text-slate-500">Open-ended answers are transcribed, not graded for pronunciation.</p>
        </div>

        {referenceLines.length > 0 && (
          <div className="rounded-2xl bg-slate-50 p-5">
            <h3 className="font-bold text-slate-900">Read a sample line</h3>
            <label className="mt-3 block text-sm font-medium text-slate-700">
              Choose a line to read aloud
              <select
                value={selectedLine}
                onChange={(event) => {
                  setSelectedLine(Number(event.target.value));
                  setReadAloudTranscript("");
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
            <SpeechRecognitionControl onTranscript={setReadAloudTranscript} />
            {readAloudTranscript && (
              <div aria-live="polite" className="mt-4 rounded-xl bg-white p-4">
                <p className="text-sm font-semibold text-slate-800">Heard: {readAloudTranscript}</p>
                <p className="mt-2 text-2xl font-bold text-indigo-700">{match}% transcript match</p>
                <div
                  role="progressbar"
                  aria-label="Approximate transcript match"
                  aria-valuemin={0}
                  aria-valuemax={100}
                  aria-valuenow={match ?? 0}
                  className="mt-2 h-2 overflow-hidden rounded-full bg-slate-200"
                >
                  <div className="h-full rounded-full bg-indigo-600" style={{ width: `${match ?? 0}%` }} />
                </div>
              </div>
            )}
            <p className="mt-3 text-xs leading-5 text-slate-500">This percentage compares the browser’s transcript with the sample text. It is an approximate speech-to-text match, not a pronunciation or accent score.</p>
          </div>
        )}
      </div>
    </section>
  );
}
