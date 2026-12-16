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
  const lessonsByCourse = new Map<string, string[]>();
  const completedLessonIds = new Set<string>();

  if (courses.length) {
    const { data: lessons, error: lessonsError } = await supabase
      .from("lessons")
      .select("id,course_id")
      .in("course_id", courses.map((course) => course.id))
      .eq("published", true);

    if (lessonsError) {
      throw new Error(`Failed to load course lessons for progress: ${lessonsError.message}`);
    }

    for (const lesson of lessons ?? []) {
      const courseLessons = lessonsByCourse.get(lesson.course_id) ?? [];
      courseLessons.push(lesson.id);
      lessonsByCourse.set(lesson.course_id, courseLessons);
    }

    const lessonIds = (lessons ?? []).map((lesson) => lesson.id);
    if (lessonIds.length) {
      const { data: progress, error: progressError } = await supabase
        .from("lesson_progress")
        .select("lesson_id")
        .eq("user_id", user.id)
        .eq("completed", true)
        .in("lesson_id", lessonIds);

      if (progressError) {
        throw new Error(`Failed to load learner progress: ${progressError.message}`);
      }

      for (const item of progress ?? []) {
        completedLessonIds.add(item.lesson_id);
      }
    }
  }

  const coursesWithProgress = courses.map((course) => {
    const lessonIds = lessonsByCourse.get(course.id) ?? [];
    return {
      ...course,
      progress: {
        completedLessons: lessonIds.filter((lessonId) => completedLessonIds.has(lessonId)).length,
        totalLessons: lessonIds.length,
      },
    };
  });
  const displayName = user.user_metadata?.display_name || user.email;

  return (
    <main className="mx-auto max-w-3xl px-6 py-16">
      <h1 className="text-3xl font-bold">Chào mừng đến LinguaApp!</h1>
      <p className="mt-3 text-gray-600">Xin chào {displayName}.</p>
      <p className="mt-1 text-sm text-gray-500">Tài khoản: {user.email}</p>
      <section className="mt-8">
        <h2 className="text-xl font-bold text-slate-900">Choose a course</h2>
        {coursesWithProgress.length > 0 ? (
          <div className="mt-4 grid gap-5">
            {coursesWithProgress.map((course) => <CourseCard key={course.id} course={course} progress={course.progress} />)}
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
