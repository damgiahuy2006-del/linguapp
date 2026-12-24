import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { formatCourseLevel, formatCourseTitle } from "@/lib/courses";

type Lesson = {
  id: string;
  title: string;
  slug: string;
  summary: string | null;
  position: number;
  content: { unit_title?: string };
};

export default async function CoursePage({ params }: { params: Promise<{ courseSlug: string }> }) {
  const { courseSlug } = await params;
  const supabase = await createClient();
  const { data: course, error: courseError } = await supabase
    .from("courses")
    .select("id,title,description,level")
    .eq("slug", courseSlug)
    .eq("published", true)
    .maybeSingle();

  if (courseError) {
    throw new Error(`Failed to load course "${courseSlug}": ${courseError.message}`);
  }

  if (!course) notFound();
  const courseTitle = formatCourseTitle(courseSlug, course.title);

  const { data: lessonRows, error: lessonsError } = await supabase
    .from("lessons")
    .select("id,title,slug,summary,position,content")
    .eq("course_id", course.id)
    .eq("published", true)
    .order("position");

  if (lessonsError) {
    throw new Error(`Failed to load lessons for "${course.title}": ${lessonsError.message}`);
  }

  const lessons = (lessonRows ?? []) as Lesson[];
  const groups = lessons.reduce<Record<string, Lesson[]>>((acc, lesson) => {
    const unit = lesson.content?.unit_title || "Các bài học trong khóa";
    (acc[unit] ??= []).push(lesson);
    return acc;
  }, {});

  return (
    <main className="min-h-screen bg-slate-50">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-5xl items-center justify-between px-5 py-5">
          <Link href="/" className="text-xl font-bold text-indigo-700">LinguaApp.</Link>
          <Link href="/dashboard" className="text-sm font-medium text-slate-600 hover:text-indigo-700">Trang cá nhân</Link>
        </div>
      </header>
      <div className="mx-auto max-w-5xl px-5 py-10">
        <Link href="/" className="text-sm text-indigo-700 hover:underline">← Trang chủ</Link>
        <section className="mt-5 rounded-3xl bg-indigo-700 p-7 text-white sm:p-10">
          <p className="text-sm font-semibold uppercase tracking-[0.2em] text-indigo-200">{formatCourseLevel(course.level)}</p>
          <h1 className="mt-3 text-3xl font-bold sm:text-4xl">{courseTitle}</h1>
          {course.description && <p className="mt-3 max-w-2xl leading-7 text-indigo-100">{course.description}</p>}
          <div className="mt-6 flex flex-wrap gap-3 text-sm">
            <span className="rounded-full bg-white/15 px-4 py-2">{lessons.length} bài học</span>
            <span className="rounded-full bg-white/15 px-4 py-2">{Object.keys(groups).length} chủ đề</span>
          </div>
        </section>
        <div className="mt-9 flex items-end justify-between gap-4">
          <div><p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Lộ trình học</p><h2 className="mt-1 text-2xl font-bold text-slate-900">Bài học: {courseTitle}</h2></div>
          <span className="text-sm text-slate-500">{lessons.length} bài học</span>
        </div>
        <div className="mt-6 space-y-7">
          {Object.entries(groups).map(([unit, unitLessons], groupIndex) => (
            <section key={unit} className="rounded-2xl border border-slate-200 bg-white p-5 shadow-sm sm:p-6">
              <div className="flex items-center gap-3">
                <span className="grid size-10 place-items-center rounded-xl bg-indigo-50 font-bold text-indigo-700">{String(groupIndex + 1).padStart(2, "0")}</span>
                <div><h3 className="font-bold text-slate-900">{unit}</h3><p className="text-sm text-slate-500">{unitLessons.length} bài học</p></div>
              </div>
              <div className="mt-4 divide-y divide-slate-100">
                {unitLessons.map((lesson) => (
                  <Link key={lesson.id} href={`/courses/${courseSlug}/lessons/${lesson.slug}`} className="group flex items-center gap-4 py-4 first:pt-2 last:pb-1">
                    <span className="grid size-9 shrink-0 place-items-center rounded-full bg-slate-100 text-sm font-semibold text-slate-600 group-hover:bg-indigo-600 group-hover:text-white">{lesson.position}</span>
                    <span className="min-w-0 flex-1"><span className="block font-semibold text-slate-900 group-hover:text-indigo-700">{lesson.title}</span><span className="mt-1 block text-sm text-slate-500">{lesson.summary}</span></span>
                    <span className="text-indigo-600 transition group-hover:translate-x-1">→</span>
                  </Link>
                ))}
              </div>
            </section>
          ))}
        </div>
      </div>
    </main>
  );
}
