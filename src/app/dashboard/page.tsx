import { createClient } from "@/lib/supabase/server";
import { signOut } from "@/app/auth/actions";
import { redirect } from "next/navigation";
import CourseCard from "@/components/course-card";
import { getPublishedCourses } from "@/lib/courses";

export default async function DashboardPage() {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();

  if (!user) redirect("/login");

  const courses = await getPublishedCourses();
  const displayName = user.user_metadata?.display_name || user.email;

  return (
    <main className="mx-auto max-w-3xl px-6 py-16">
      <h1 className="text-3xl font-bold">Chào mừng đến LinguaApp!</h1>
      <p className="mt-3 text-gray-600">Xin chào {displayName}.</p>
      <p className="mt-1 text-sm text-gray-500">Tài khoản: {user.email}</p>
      <section className="mt-8">
        <h2 className="text-xl font-bold text-slate-900">Choose a course</h2>
        {courses.length > 0 ? (
          <div className="mt-4 grid gap-5">
            {courses.map((course) => <CourseCard key={course.id} course={course} />)}
          </div>
        ) : (
          <p className="mt-4 rounded-xl bg-slate-50 p-4 text-sm text-slate-600">No published courses are available yet.</p>
        )}
      </section>
      <form action={signOut} className="mt-8">
        <button className="rounded-lg bg-red-600 px-5 py-3 font-medium text-white">Đăng xuất</button>
      </form>
    </main>
  );
}
