import { createClient } from "@/lib/supabase/server";
import { signOut } from "@/app/auth/actions";
import { redirect } from "next/navigation";
import CourseCard from "@/components/course-card";
import { getPublishedCourses } from "@/lib/courses";

export default async function DashboardPage() {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();

  if (!user) redirect("/login");

  let courses: Awaited<ReturnType<typeof getPublishedCourses>> = [];
  let coursesUnavailable = false;

  try {
    courses = await getPublishedCourses();
  } catch (error) {
    coursesUnavailable = true;
    console.error("Could not load published courses:", error);
  }
  const lessonsByCourse = new Map<string, string[]>();
  const completedLessonIds = new Set<string>();
  const bestScoresByCourse = new Map<string, number>();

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

      const { data: quizzes, error: quizzesError } = await supabase
        .from("quizzes")
        .select("id,lesson_id")
        .in("lesson_id", lessonIds);

      if (quizzesError) {
        throw new Error(`Failed to load quiz progress: ${quizzesError.message}`);
      }

      const quizIds = (quizzes ?? []).map((quiz) => quiz.id);

      if (quizIds.length) {
        const { data: attempts, error: attemptsError } = await supabase
          .from("quiz_attempts")
          .select("score,quiz_id")
          .eq("user_id", user.id)
          .in("quiz_id", quizIds)
          .order("attempted_at", { ascending: false });

        if (attemptsError) {
          throw new Error(`Failed to load quiz attempts: ${attemptsError.message}`);
        }

        for (const attempt of attempts ?? []) {
          const quiz = (quizzes ?? []).find((item) => item.id === attempt.quiz_id);
          if (!quiz) continue;
          const courseLesson = (lessons ?? []).find((lesson) => lesson.id === quiz.lesson_id);
          if (!courseLesson) continue;
          const previous = bestScoresByCourse.get(courseLesson.course_id) ?? 0;
          bestScoresByCourse.set(courseLesson.course_id, Math.max(previous, attempt.score));
        }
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
        bestScore: bestScoresByCourse.get(course.id) ?? null,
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
        ) : coursesUnavailable ? (
          <p role="alert" className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-4 text-sm text-amber-900">
            Danh sách khóa học đang tạm thời không khả dụng. Vui lòng thử lại sau ít phút.
          </p>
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
