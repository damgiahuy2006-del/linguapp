import Link from "next/link";
import CourseCard from "@/components/course-card";
import { getPublishedCourses } from "@/lib/courses";

export const dynamic = "force-dynamic";

const features = [
  { number: "01", title: "Learn by level", description: "Start at your current level and build your English skills step by step." },
  { number: "02", title: "Practice every day", description: "Short lessons and quizzes help you turn learning into a habit." },
  { number: "03", title: "Track your progress", description: "See what you have completed and keep moving toward your goals." },
];

export default async function Home() {
  let courses: Awaited<ReturnType<typeof getPublishedCourses>> = [];
  let coursesUnavailable = false;

  try {
    courses = await getPublishedCourses();
  } catch (error) {
    coursesUnavailable = true;
    console.error("Could not load published courses:", error);
  }

  return (
    <main className="min-h-screen overflow-x-hidden">
      <header className="mx-auto flex max-w-6xl items-center justify-between px-4 py-6 sm:px-6">
        <Link href="/" className="text-xl font-bold tracking-tight text-indigo-700">LinguaApp<span className="text-slate-900">.</span></Link>
        <nav className="flex items-center gap-1 text-sm sm:gap-3">
          <Link href="#courses" className="hidden rounded-full px-4 py-2 text-slate-600 transition hover:text-indigo-700 sm:block">Courses</Link><Link href="/login" className="rounded-full px-3 py-2 text-slate-600 transition hover:text-indigo-700 sm:px-4">Log in</Link>
          <Link href="/signup" className="rounded-full bg-indigo-600 px-4 py-2.5 font-semibold text-white transition hover:bg-indigo-700 sm:px-5">Sign up</Link>
        </nav>
      </header>

      <section className="mx-auto grid max-w-6xl gap-12 px-6 pb-20 pt-12 md:grid-cols-[1.1fr_0.9fr] md:items-center md:pt-20">
        <div>
          <p className="mb-5 inline-flex rounded-full border border-indigo-100 bg-indigo-50 px-4 py-2 text-sm font-medium text-indigo-700">Your English journey starts here</p>
          <h1 className="max-w-2xl text-5xl font-bold leading-tight tracking-tight text-slate-950 sm:text-6xl">A little practice.<br /><span className="text-indigo-600">A lot of progress.</span></h1>
          <p className="mt-6 max-w-xl text-lg leading-8 text-slate-600">Build confidence in English with structured lessons, practical quizzes, and a learning path that moves at your pace.</p>
          <div className="mt-8 flex flex-wrap gap-3">
            <Link href="#courses" className="rounded-full bg-indigo-600 px-6 py-3 font-semibold text-white shadow-sm transition hover:bg-indigo-700">Explore courses</Link>
            <a href="#about" className="rounded-full border border-slate-200 bg-white px-6 py-3 font-semibold text-slate-700 transition hover:border-indigo-200 hover:text-indigo-700">How it works</a>
          </div>
          <div className="mt-10 flex items-center gap-6 text-sm text-slate-500">
            <span><strong className="text-slate-900">Flexible</strong> learning</span>
            <span className="h-1 w-1 rounded-full bg-slate-300" />
            <span><strong className="text-slate-900">Your pace</strong>, your goals</span>
          </div>
        </div>

        <div className="relative">
          <div className="absolute -inset-4 rounded-[2rem] bg-indigo-100/70 blur-2xl" />
          <div className="relative rounded-[2rem] border border-indigo-100 bg-white p-6 shadow-xl shadow-indigo-100/50 sm:p-8">
            <div className="flex items-center justify-between">
              <div><p className="text-sm text-slate-500">Your learning space</p><h2 className="mt-1 text-xl font-bold text-slate-900">Your learning path</h2></div>
              <span className="rounded-full bg-indigo-50 px-3 py-1 text-sm font-semibold text-indigo-700">A1 → B2</span>
            </div>
            <div className="mt-8 rounded-2xl bg-slate-50 p-5">
              <p className="text-sm font-semibold text-slate-900">Progress that reflects your learning</p>
              <p className="mt-2 text-sm leading-6 text-slate-600">Sign in and submit lesson quizzes to track completed lessons for each course on your dashboard.</p>
              <Link href="/signup" className="mt-4 inline-flex rounded-full bg-indigo-600 px-4 py-2 text-sm font-semibold text-white transition hover:bg-indigo-700">Create your account →</Link>
            </div>
            <div className="mt-5 grid grid-cols-2 gap-4">
              <div className="rounded-2xl border border-slate-100 p-4"><p className="text-sm text-slate-500">Course order</p><p className="mt-2 text-lg font-bold text-slate-900">A1 · A2 · B1 · B2</p></div>
              <div className="rounded-2xl border border-slate-100 p-4"><p className="text-sm text-slate-500">Progress updates</p><p className="mt-2 text-lg font-bold text-slate-900">After each quiz</p></div>
            </div>
            <div className="mt-5 flex items-center gap-3 rounded-2xl bg-indigo-600 p-4 text-white"><span className="grid size-10 place-items-center rounded-xl bg-white/15 text-xl">✦</span><div><p className="font-semibold">Ready for your next lesson?</p><p className="text-sm text-indigo-100">Choose a course and start learning at your pace.</p></div></div>
          </div>
        </div>
      </section>

      <section id="courses" className="border-y border-slate-100 bg-white py-16">
        <div className="mx-auto max-w-6xl px-6">
          <p className="text-sm font-semibold uppercase tracking-[0.2em] text-indigo-600">Learn at your level</p>
          <h2 className="mt-3 text-3xl font-bold tracking-tight text-slate-950">Explore our courses.</h2>
          {courses.length > 0 ? (
            <div className="mt-8 grid gap-5 md:grid-cols-2">
              {courses.map((course) => <CourseCard key={course.id} course={course} />)}
            </div>
          ) : coursesUnavailable ? (
            <p role="alert" className="mt-8 rounded-2xl border border-amber-200 bg-amber-50 p-6 text-amber-900">
              Danh sách khóa học đang tạm thời không khả dụng. Vui lòng thử lại sau ít phút.
            </p>
          ) : (
            <p className="mt-8 rounded-2xl border border-slate-200 bg-slate-50 p-6 text-slate-600">No published courses yet. Check back soon.</p>
          )}
          <p className="mt-16 text-sm font-semibold uppercase tracking-[0.2em] text-indigo-600">Designed for progress</p>
          <h2 className="mt-3 text-3xl font-bold tracking-tight text-slate-950">Make English part of your day.</h2>
          <div id="about" className="mt-8 grid gap-5 md:grid-cols-3">
            {features.map((feature) => <article key={feature.number} className="rounded-2xl border border-slate-100 p-6 transition hover:-translate-y-1 hover:shadow-lg"><span className="text-sm font-bold text-indigo-600">{feature.number}</span><h3 className="mt-4 text-xl font-bold text-slate-900">{feature.title}</h3><p className="mt-2 leading-7 text-slate-600">{feature.description}</p></article>)}
          </div>
        </div>
      </section>
      <footer className="mx-auto flex max-w-6xl items-center justify-between px-6 py-8 text-sm text-slate-500">
        <span>© 2026 LinguaApp. Built for your learning journey.</span>
        <nav className="flex gap-4">
          <Link href="/login" className="hover:text-indigo-700">Log in</Link>
          <Link href="/signup" className="hover:text-indigo-700">Sign up</Link>
        </nav>
      </footer>
    </main>
  );
}
