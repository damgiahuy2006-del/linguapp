import Link from "next/link";
import CourseCard from "@/components/course-card";
import { getPublishedCourses } from "@/lib/courses";

export const dynamic = "force-dynamic";

const features = [
  { number: "01", title: "Học theo trình độ", description: "Bắt đầu từ trình độ hiện tại và nâng cao tiếng Anh từng bước." },
  { number: "02", title: "Luyện tập mỗi ngày", description: "Bài học ngắn và bài kiểm tra giúp bạn duy trì thói quen học tập." },
  { number: "03", title: "Theo dõi tiến độ", description: "Xem những gì đã hoàn thành và tiếp tục tiến gần hơn đến mục tiêu." },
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
          <Link href="#courses" className="hidden rounded-full px-4 py-2 text-slate-600 transition hover:text-indigo-700 sm:block">Khóa học</Link><Link href="/login" className="rounded-full px-3 py-2 text-slate-600 transition hover:text-indigo-700 sm:px-4">Đăng nhập</Link>
          <Link href="/signup" className="rounded-full bg-indigo-600 px-4 py-2.5 font-semibold text-white transition hover:bg-indigo-700 sm:px-5">Đăng ký</Link>
        </nav>
      </header>

      <section className="mx-auto grid max-w-6xl gap-12 px-6 pb-20 pt-12 md:grid-cols-[1.1fr_0.9fr] md:items-center md:pt-20">
        <div>
          <p className="mb-5 inline-flex rounded-full border border-indigo-100 bg-indigo-50 px-4 py-2 text-sm font-medium text-indigo-700">Hành trình học tiếng Anh của bạn bắt đầu từ đây</p>
          <h1 className="max-w-2xl text-5xl font-bold leading-tight tracking-tight text-slate-950 sm:text-6xl">Luyện tập mỗi ngày.<br /><span className="text-indigo-600">Tiến bộ từng bước.</span></h1>
          <p className="mt-6 max-w-xl text-lg leading-8 text-slate-600">Tự tin sử dụng tiếng Anh với bài học có lộ trình, bài tập thực tế và nhịp độ phù hợp với bạn.</p>
          <div className="mt-8 flex flex-wrap gap-3">
            <Link href="#courses" className="rounded-full bg-indigo-600 px-6 py-3 font-semibold text-white shadow-sm transition hover:bg-indigo-700">Khám phá khóa học</Link>
            <a href="#about" className="rounded-full border border-slate-200 bg-white px-6 py-3 font-semibold text-slate-700 transition hover:border-indigo-200 hover:text-indigo-700">Cách học</a>
          </div>
          <div className="mt-10 flex items-center gap-6 text-sm text-slate-500">
            <span><strong className="text-slate-900">Linh hoạt</strong> trong học tập</span>
            <span className="h-1 w-1 rounded-full bg-slate-300" />
            <span><strong className="text-slate-900">Theo nhịp độ</strong> và mục tiêu của bạn</span>
          </div>
        </div>

        <div className="relative">
          <div className="absolute -inset-4 rounded-[2rem] bg-indigo-100/70 blur-2xl" />
          <div className="relative rounded-[2rem] border border-indigo-100 bg-white p-6 shadow-xl shadow-indigo-100/50 sm:p-8">
            <div className="flex items-center justify-between">
              <div><p className="text-sm text-slate-500">Không gian học tập</p><h2 className="mt-1 text-xl font-bold text-slate-900">Lộ trình học của bạn</h2></div>
              <span className="rounded-full bg-indigo-50 px-3 py-1 text-sm font-semibold text-indigo-700">A1 → B2</span>
            </div>
            <div className="mt-8 rounded-2xl bg-slate-50 p-5">
              <p className="text-sm font-semibold text-slate-900">Theo dõi kết quả học tập</p>
              <p className="mt-2 text-sm leading-6 text-slate-600">Đăng nhập và hoàn thành bài kiểm tra để theo dõi tiến độ từng khóa học trên trang cá nhân.</p>
              <Link href="/signup" className="mt-4 inline-flex rounded-full bg-indigo-600 px-4 py-2 text-sm font-semibold text-white transition hover:bg-indigo-700">Tạo tài khoản →</Link>
            </div>
            <div className="mt-5 grid grid-cols-2 gap-4">
              <div className="rounded-2xl border border-slate-100 p-4"><p className="text-sm text-slate-500">Trình tự khóa học</p><p className="mt-2 text-lg font-bold text-slate-900">A1 · A2 · B1 · B2</p></div>
              <div className="rounded-2xl border border-slate-100 p-4"><p className="text-sm text-slate-500">Cập nhật tiến độ</p><p className="mt-2 text-lg font-bold text-slate-900">Sau mỗi bài kiểm tra</p></div>
            </div>
            <div className="mt-5 flex items-center gap-3 rounded-2xl bg-indigo-600 p-4 text-white"><span className="grid size-10 place-items-center rounded-xl bg-white/15 text-xl">✦</span><div><p className="font-semibold">Sẵn sàng cho bài học tiếp theo?</p><p className="text-sm text-indigo-100">Chọn khóa học và bắt đầu theo nhịp độ của riêng bạn.</p></div></div>
          </div>
        </div>
      </section>

      <section id="courses" className="border-y border-slate-100 bg-white py-16">
        <div className="mx-auto max-w-6xl px-6">
          <p className="text-sm font-semibold uppercase tracking-[0.2em] text-indigo-600">Học theo trình độ của bạn</p>
          <h2 className="mt-3 text-3xl font-bold tracking-tight text-slate-950">Khám phá các khóa học</h2>
          {courses.length > 0 ? (
            <div className="mt-8 grid gap-5 md:grid-cols-2">
              {courses.map((course) => <CourseCard key={course.id} course={course} />)}
            </div>
          ) : coursesUnavailable ? (
            <p role="alert" className="mt-8 rounded-2xl border border-amber-200 bg-amber-50 p-6 text-amber-900">
              Danh sách khóa học đang tạm thời không khả dụng. Vui lòng thử lại sau ít phút.
            </p>
          ) : (
            <p className="mt-8 rounded-2xl border border-slate-200 bg-slate-50 p-6 text-slate-600">Chưa có khóa học nào được đăng tải. Vui lòng quay lại sau.</p>
          )}
          <p className="mt-16 text-sm font-semibold uppercase tracking-[0.2em] text-indigo-600">Thiết kế để bạn tiến bộ</p>
          <h2 className="mt-3 text-3xl font-bold tracking-tight text-slate-950">Đưa tiếng Anh vào cuộc sống mỗi ngày.</h2>
          <div id="about" className="mt-8 grid gap-5 md:grid-cols-3">
            {features.map((feature) => <article key={feature.number} className="rounded-2xl border border-slate-100 p-6 transition hover:-translate-y-1 hover:shadow-lg"><span className="text-sm font-bold text-indigo-600">{feature.number}</span><h3 className="mt-4 text-xl font-bold text-slate-900">{feature.title}</h3><p className="mt-2 leading-7 text-slate-600">{feature.description}</p></article>)}
          </div>
        </div>
      </section>
      <footer className="mx-auto flex max-w-6xl items-center justify-between px-6 py-8 text-sm text-slate-500">
        <span>© 2026 LinguaApp. Đồng hành cùng hành trình học tập của bạn.</span>
        <nav className="flex gap-4">
          <Link href="/login" className="hover:text-indigo-700">Đăng nhập</Link>
          <Link href="/signup" className="hover:text-indigo-700">Đăng ký</Link>
        </nav>
      </footer>
    </main>
  );
}
