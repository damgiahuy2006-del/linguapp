import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import LessonQuiz, { type QuizQuestion } from "@/components/lesson-quiz";
import LessonMedia, { type LessonMediaData } from "@/components/lesson-media";
import SpeakingPractice from "@/components/speaking-practice";
import VocabularyPractice, { type VocabularyEntry } from "@/components/vocabulary-practice";

type Content = {
  unit_title?: string;
  objectives?: string[];
  vocabulary?: [string, string][];
  grammar?: { title: string; explanation: string; examples: string[] }[];
  dialogue?: { speaker: string; text: string; translation: string }[];
  reading?: string;
  speaking_prompt?: string;
  writing_prompt?: string;
  media?: LessonMediaData;
};

function escapeRegExp(text: string) {
  return text.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

function createVocabularyEntries(content: Content): VocabularyEntry[] {
  const sourceText = [
    ...(content.grammar ?? []).flatMap((item) => item.examples),
    ...(content.dialogue ?? []).map((line) => line.text),
    content.reading ?? "",
  ];
  const sentences = sourceText.flatMap((text) => text.match(/[^.!?]+[.!?]?/g) ?? []);

  return (content.vocabulary ?? []).map(([word, meaning]) => {
    const wordPattern = new RegExp(`(^|[^a-zA-Z])${escapeRegExp(word)}($|[^a-zA-Z])`, "i");
    const example = sentences.find((sentence) => sentence.length <= 240 && wordPattern.test(sentence.trim()));
    return {
      word,
      meaning,
      example: example?.trim() ?? `The word "${word}" means "${meaning}".`,
      exampleSource: example ? "lesson" : "meaning",
    };
  });
}

export default async function LessonPage({ params }: { params: Promise<{ courseSlug: string; lessonSlug: string }> }) {
  const { courseSlug, lessonSlug } = await params;
  const supabase = await createClient();
  const { data: lesson, error: lessonError } = await supabase
    .from("lessons")
    .select("id,title,slug,summary,position,content,courses!inner(title,slug)")
    .eq("slug", lessonSlug)
    .eq("courses.slug", courseSlug)
    .eq("published", true)
    .maybeSingle();

  if (lessonError) {
    throw new Error(`Failed to load lesson "${lessonSlug}": ${lessonError.message}`);
  }

  if (!lesson) notFound();
  const { data: quiz, error: quizError } = await supabase
    .from("quizzes")
    .select("id,title,instructions")
    .eq("lesson_id", lesson.id)
    .limit(1)
    .maybeSingle();
  if (quizError) {
    throw new Error(`Failed to load quiz for "${lesson.title}": ${quizError.message}`);
  }
  let questions: QuizQuestion[] = [];
  if (quiz) {
    const { data, error } = await supabase
      .from("questions")
      .select("id,prompt,question_type,category,explanation,audio_text,position,answer_options(id,option_text,position)")
      .eq("quiz_id", quiz.id)
      .order("position");

    if (error) {
      throw new Error(`Failed to load questions for "${quiz.title}": ${error.message}`);
    }

    questions = (data ?? []) as QuizQuestion[];
  }
  const content = (lesson.content ?? {}) as Content;
  const vocabularyEntries = createVocabularyEntries(content);
  const { data: { user: sessionUser }, error: authError } = await supabase.auth.getUser();
  if (authError && authError.name !== "AuthSessionMissingError") {
    throw new Error(`Failed to check learner session: ${authError.message}`);
  }
  const user = authError ? null : sessionUser;
  let initialLearnedWords: string[] = [];
  if (user && vocabularyEntries.length > 0) {
    const { data, error } = await supabase
      .from("vocabulary_progress")
      .select("word")
      .eq("lesson_id", lesson.id);
    if (error) {
      throw new Error(`Failed to load vocabulary progress for "${lesson.title}": ${error.message}`);
    }
    initialLearnedWords = (data ?? []).map((row) => row.word);
  }

  return (
    <main className="min-h-screen bg-slate-50">
      <header className="border-b border-slate-200 bg-white"><div className="mx-auto flex max-w-5xl items-center justify-between px-5 py-5"><Link href="/" className="text-xl font-bold text-indigo-700">LinguaApp.</Link><Link href="/dashboard" className="text-sm text-slate-600 hover:text-indigo-700">Dashboard</Link></div></header>
      <div className="mx-auto max-w-4xl px-5 py-9">
        <Link href={`/courses/${courseSlug}`} className="text-sm font-medium text-indigo-700 hover:underline">← Back to course</Link>
        <div className="mt-5 rounded-3xl bg-white p-6 shadow-sm sm:p-8">
          <p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">{content.unit_title ?? "English course"} • Lesson {lesson.position}</p>
          <h1 className="mt-2 text-3xl font-bold tracking-tight text-slate-950">{lesson.title}</h1>
          <p className="mt-3 leading-7 text-slate-600">{lesson.summary}</p>
          {content.objectives?.length ? <div className="mt-6 rounded-2xl bg-indigo-50 p-5"><h2 className="font-bold text-indigo-950">Learning objectives – Mục tiêu</h2><ul className="mt-3 list-disc space-y-2 pl-5 text-sm leading-6 text-indigo-950">{content.objectives.map((item) => <li key={item}>{item}</li>)}</ul></div> : null}
        </div>

        {vocabularyEntries.length > 0 && <VocabularyPractice lessonId={lesson.id} entries={vocabularyEntries} initialLearnedWords={initialLearnedWords} authenticated={Boolean(user)} />}

        {content.grammar?.length ? <section className="mt-7 rounded-3xl border border-slate-200 bg-white p-6 sm:p-8"><p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Part 2</p><h2 className="mt-1 text-2xl font-bold text-slate-900">Grammar – Ngữ pháp</h2><div className="mt-5 space-y-5">{content.grammar.map((item) => <article key={item.title} className="border-b border-slate-100 pb-5 last:border-0 last:pb-0"><h3 className="font-bold text-slate-900">{item.title}</h3><p className="mt-2 leading-7 text-slate-600">{item.explanation}</p><ul className="mt-3 space-y-2">{item.examples.map((example) => <li key={example} className="rounded-lg bg-slate-50 px-3 py-2 text-sm text-slate-800">{example}</li>)}</ul></article>)}</div></section> : null}

        <LessonMedia media={content.media} />

        {content.dialogue?.length ? <details className="mt-7 rounded-3xl border border-slate-200 bg-white p-6 sm:p-8"><summary className="cursor-pointer list-none"><p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Part 3</p><h2 className="mt-1 text-2xl font-bold text-slate-900">Dialogue – Hội thoại</h2><span className="mt-2 inline-block text-sm text-slate-500">Open transcript</span></summary><div className="mt-5 space-y-3">{content.dialogue.map((line, index) => <div key={index} className={`max-w-[90%] rounded-2xl p-4 ${index % 2 === 0 ? "bg-indigo-50" : "ml-auto bg-slate-100"}`}><p className="text-xs font-bold uppercase tracking-wider text-indigo-700">{line.speaker}</p><p className="mt-1 font-medium text-slate-900">{line.text}</p><p className="mt-1 text-sm text-slate-600">{line.translation}</p></div>)}</div></details> : null}

        {content.reading ? <section className="mt-7 rounded-3xl border border-slate-200 bg-white p-6 sm:p-8"><p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Reading passage</p><h2 className="mt-1 text-2xl font-bold text-slate-900">Read and understand</h2><p className="mt-4 rounded-2xl bg-slate-50 p-5 leading-8 text-slate-700">{content.reading}</p></section> : null}

        {quiz && questions.length ? <LessonQuiz quizId={quiz.id} questions={questions} /> : <p className="mt-8 rounded-xl bg-amber-50 p-4 text-sm text-amber-800">Practice quiz is not available for this lesson yet.</p>}

        {content.speaking_prompt && content.dialogue?.length ? <SpeakingPractice lessonId={lesson.id} referenceLines={content.dialogue} /> : null}

        <div className="mt-7 flex justify-between gap-4"><Link href={`/courses/${courseSlug}`} className="rounded-full border border-slate-300 bg-white px-5 py-3 text-sm font-semibold text-slate-700 hover:border-indigo-300">All lessons</Link><a href="#practice" className="rounded-full bg-indigo-600 px-5 py-3 text-sm font-semibold text-white hover:bg-indigo-700">Go to practice →</a></div>
      </div>
    </main>
  );
}
