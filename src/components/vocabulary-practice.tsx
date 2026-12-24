"use client";

import { useEffect, useState } from "react";
import { setVocabularyLearned } from "@/app/courses/[courseSlug]/lessons/[lessonSlug]/actions";
import SpeechSynthesisButton from "@/components/speech-synthesis-button";

export type VocabularyEntry = {
  word: string;
  meaning: string;
  example: string;
  exampleSource: "lesson" | "meaning";
};

const illustrations: Array<[RegExp, string]> = [
  [/\b(family|mother|father|parent|sister|brother|cousin|friend)\b|gia đình|mẹ|bố|bạn bè/i, "👪"],
  [/\b(food|drink|meal|fruit|vegetable|restaurant|recipe)\b|đồ ăn|thức ăn|đồ uống/i, "🍽️"],
  [/\b(travel|holiday|trip|flight|train|station|ticket|destination)\b|du lịch|tàu|chuyến bay/i, "🧳"],
  [/\b(job|career|work|colleague|office|salary|interview)\b|công việc|nghề nghiệp|đồng nghiệp/i, "💼"],
  [/\b(home|house|room|kitchen|bedroom|apartment)\b|nhà|phòng/i, "🏠"],
  [/\b(time|date|morning|evening|week|month|year|schedule)\b|thời gian|ngày|tháng/i, "🕒"],
  [/\b(study|school|course|class|lesson|education|exam)\b|học|trường|bài học/i, "📚"],
  [/\b(technology|computer|online|digital|device|software|data)\b|công nghệ|máy tính/i, "💻"],
  [/\b(environment|climate|energy|emission|nature|recycle)\b|môi trường|khí hậu/i, "🌍"],
  [/\b(health|doctor|hospital|medicine|exercise|patient)\b|sức khỏe|bác sĩ/i, "🩺"],
  [/\b(community|volunteer|neighbour|neighborhood|society)\b|cộng đồng|tình nguyện/i, "🤝"],
];

function getIllustration(word: string, meaning: string) {
  const text = `${word} ${meaning}`;
  return illustrations.find(([pattern]) => pattern.test(text))?.[1] ?? "🔤";
}

export default function VocabularyPractice({
  lessonId,
  entries,
  initialLearnedWords,
  authenticated,
}: {
  lessonId: string;
  entries: VocabularyEntry[];
  initialLearnedWords: string[];
  authenticated: boolean;
}) {
  const [learnedWords, setLearnedWords] = useState(initialLearnedWords);
  const [pendingWord, setPendingWord] = useState<string | null>(null);
  const [error, setError] = useState("");
  const storageKey = `linguapp:vocabulary-progress:${lessonId}`;

  useEffect(() => {
    if (authenticated) return;

    try {
      const saved = window.localStorage.getItem(storageKey);
      if (!saved) return;
      const parsed: unknown = JSON.parse(saved);
      if (!Array.isArray(parsed) || !parsed.every((word) => typeof word === "string")) {
        throw new Error("Dữ liệu tiến độ từ vựng đã lưu không đúng định dạng.");
      }
      const validWords = new Set(entries.map((entry) => entry.word.toLocaleLowerCase()));
      setLearnedWords(parsed.filter((word: string) => validWords.has(word.toLocaleLowerCase())));
    } catch (loadError) {
      console.error("Could not load saved vocabulary progress:", loadError);
      setError("Không thể tải tiến độ từ vựng đã lưu. Vui lòng tải lại trang để thử lại.");
    }
  }, [authenticated, entries, storageKey]);

  async function toggleLearned(word: string) {
    const alreadyLearned = learnedWords.some((savedWord) => savedWord.toLocaleLowerCase() === word.toLocaleLowerCase());
    const shouldLearn = !alreadyLearned;
    setPendingWord(word);
    setError("");

    try {
      if (authenticated) {
        const result = await setVocabularyLearned(lessonId, word, shouldLearn);
        if ("error" in result && result.error) {
          setError(result.error);
          return;
        }
      } else {
        const nextWords = new Set(learnedWords.map((savedWord) => savedWord.toLocaleLowerCase()));
        if (shouldLearn) nextWords.add(word.toLocaleLowerCase());
        else nextWords.delete(word.toLocaleLowerCase());
        window.localStorage.setItem(storageKey, JSON.stringify([...nextWords]));
      }

      setLearnedWords((current) => alreadyLearned
        ? current.filter((savedWord) => savedWord.toLocaleLowerCase() !== word.toLocaleLowerCase())
        : [...current.filter((savedWord) => savedWord.toLocaleLowerCase() !== word.toLocaleLowerCase()), word]);
    } catch (saveError) {
      console.error("Could not save vocabulary progress:", saveError);
      setError("Không thể lưu tiến độ từ vựng. Vui lòng thử lại.");
    } finally {
      setPendingWord(null);
    }
  }

  const learnedCount = entries.filter((entry) => learnedWords.some(
    (word) => word.toLocaleLowerCase() === entry.word.toLocaleLowerCase(),
  )).length;

  return (
    <section className="mt-7 rounded-3xl border border-slate-200 bg-white p-6 sm:p-8">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Phần 1</p>
          <h2 className="mt-1 text-2xl font-bold text-slate-900">Từ vựng</h2>
        </div>
        <p className="text-sm font-medium text-slate-600">{learnedCount}/{entries.length} từ đã học</p>
      </div>
      <div className="mt-5 grid gap-3 sm:grid-cols-2">
        {entries.map((entry) => {
          const learned = learnedWords.some((word) => word.toLocaleLowerCase() === entry.word.toLocaleLowerCase());
          return (
            <article key={entry.word} className="rounded-2xl border border-slate-200 bg-slate-50 p-4">
              <div className="flex items-start gap-3">
                <span aria-hidden="true" className="grid size-12 shrink-0 place-items-center rounded-xl bg-white text-2xl shadow-sm">
                  {getIllustration(entry.word, entry.meaning)}
                </span>
                <div className="min-w-0 flex-1">
                  <h3 className="font-bold text-slate-900">{entry.word}</h3>
                  <p className="mt-1 text-sm text-slate-600">{entry.meaning}</p>
                  <div className="mt-2">
                    <SpeechSynthesisButton text={entry.word} label="🔊 Phát âm" playingLabel="Đang phát…" rate={0.82} />
                  </div>
                </div>
              </div>
              <div className="mt-4 rounded-xl bg-white p-3">
                <p className="text-xs font-semibold uppercase tracking-wide text-slate-500">
                  {entry.exampleSource === "lesson" ? "Ví dụ trong bài học" : "Ví dụ minh họa nghĩa"}
                </p>
                <p className="mt-1 text-sm leading-6 text-slate-700">{entry.example}</p>
              </div>
              <button
                type="button"
                onClick={() => toggleLearned(entry.word)}
                disabled={pendingWord !== null}
                aria-pressed={learned}
                className={`mt-4 rounded-full px-4 py-2 text-sm font-semibold transition disabled:cursor-wait disabled:opacity-60 ${learned ? "bg-emerald-100 text-emerald-800 hover:bg-emerald-200" : "bg-indigo-100 text-indigo-800 hover:bg-indigo-200"}`}
              >
                {pendingWord === entry.word ? "Đang lưu…" : learned ? "✓ Đã học" : "Đánh dấu đã học"}
              </button>
            </article>
          );
        })}
      </div>
      {error && <p role="alert" className="mt-4 rounded-xl bg-rose-50 p-3 text-sm text-rose-700">{error}</p>}
      <p className="mt-4 text-xs leading-5 text-slate-500">
        {authenticated ? "Tiến độ được lưu vào tài khoản của bạn." : "Tiến độ học được lưu trên trình duyệt này."}
      </p>
    </section>
  );
}
