import Link from "next/link";

const features = [
  { number: "01", title: "Learn by level", description: "Start at your current level and build your English skills step by step." },
  { number: "02", title: "Practice every day", description: "Short lessons and quizzes help you turn learning into a habit." },
  { number: "03", title: "Track your progress", description: "See what you have completed and keep moving toward your goals." },
];

export default function Home() {
  return (
    <main className="min-h-screen">
      <header className="mx-auto flex max-w-6xl items-center justify-between px-6 py-6">
        <Link href="/" className="text-xl font-bold tracking-tight text-indigo-700">LinguaApp<span className="text-slate-900">.</span></Link>
        <nav className="flex items-center gap-3 text-sm">
          <Link href="/courses/english-a1" className="rounded-full px-4 py-2 text-slate-600 transition hover:text-indigo-700">A1 Course</Link><Link href="/login" className="rounded-full px-4 py-2 text-slate-600 transition hover:text-indigo-700">Log in</Link>
          <Link href="/signup" className="rounded-full bg-indigo-600 px-5 py-2.5 font-semibold text-white transition hover:bg-indigo-700">Sign up</Link>
        </nav>
      </header>

      <section className="mx-auto grid max-w-6xl gap-12 px-6 pb-20 pt-12 md:grid-cols-[1.1fr_0.9fr] md:items-center md:pt-20">
        <div>
          <p className="mb-5 inline-flex rounded-full border border-indigo-100 bg-indigo-50 px-4 py-2 text-sm font-medium text-indigo-700">Your English journey starts here</p>
          <h1 className="max-w-2xl text-5xl font-bold leading-tight tracking-tight text-slate-950 sm:text-6xl">A little practice.<br /><span className="text-indigo-600">A lot of progress.</span></h1>
          <p className="mt-6 max-w-xl text-lg leading-8 text-slate-600">Build confidence in English with structured lessons, practical quizzes, and a learning path that moves at your pace.</p>
          <div className="mt-8 flex flex-wrap gap-3">
            <Link href="/courses/english-a1" className="rounded-full bg-indigo-600 px-6 py-3 font-semibold text-white shadow-sm transition hover:bg-indigo-700">Explore A1 course</Link>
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
              <div><p className="text-sm text-slate-500">Your learning space</p><h2 className="mt-1 text-xl font-bold text-slate-900">Weekly progress</h2></div>
              <span className="rounded-full bg-emerald-50 px-3 py-1 text-sm font-semibold text-emerald-700">On track</span>
            </div>
            <div className="mt-8 rounded-2xl bg-slate-50 p-5">
              <div className="flex items-end justify-between"><span className="text-sm font-medium text-slate-600">Lessons completed</span><span className="text-3xl font-bold text-slate-900">04<span className="text-lg text-slate-400">/08</span></span></div>
              <div className="mt-4 h-3 overflow-hidden rounded-full bg-slate-200"><div className="h-full w-1/2 rounded-full bg-indigo-600" /></div>
              <p className="mt-3 text-sm text-slate-500">You’re halfway through this week’s goal.</p>
            </div>
            <div className="mt-5 grid grid-cols-2 gap-4">
              <div className="rounded-2xl border border-slate-100 p-4"><p className="text-sm text-slate-500">Study streak</p><p className="mt-2 text-2xl font-bold text-slate-900">5 days <span className="text-lg">🔥</span></p></div>
              <div className="rounded-2xl border border-slate-100 p-4"><p className="text-sm text-slate-500">Quiz average</p><p className="mt-2 text-2xl font-bold text-slate-900">86%</p></div>
            </div>
            <div className="mt-5 flex items-center gap-3 rounded-2xl bg-indigo-600 p-4 text-white"><span className="grid size-10 place-items-center rounded-xl bg-white/15 text-xl">✦</span><div><p className="font-semibold">Ready for your next lesson?</p><p className="text-sm text-indigo-100">Keep your momentum going.</p></div></div>
          </div>
        </div>
      </section>

      <section id="courses" className="border-y border-slate-100 bg-white py-16"><div className="mx-auto mb-12 max-w-6xl px-6"><Link href="/courses/english-a1" className="group block rounded-3xl border border-indigo-100 bg-indigo-50 p-7 transition hover:border-indigo-300 hover:shadow-lg sm:p-9"><div className="flex flex-wrap items-center justify-between gap-4"><div><span className="rounded-full bg-white px-3 py-1 text-xs font-bold uppercase tracking-wider text-indigo-700">CEFR A1 • Beginner</span><h2 className="mt-3 text-2xl font-bold text-slate-950">English for Beginners</h2><p className="mt-2 text-slate-600">12 lessons, bilingual explanations and 240 practice questions.</p></div><span className="rounded-full bg-indigo-600 px-5 py-3 text-sm font-semibold text-white">Start learning →</span></div></Link></div>
        <div className="mx-auto max-w-6xl px-6">
          <p className="text-sm font-semibold uppercase tracking-[0.2em] text-indigo-600">Designed for progress</p>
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
