import Link from "next/link";
import { formatCourseLevel, formatCourseTitle } from "@/lib/courses";

type CourseCardProps = {
  course: {
    title: string;
    slug: string;
    description: string | null;
    level: string;
  };
  progress?: {
    completedLessons: number;
    totalLessons: number;
    bestScore: number | null;
  };
};

export default function CourseCard({ course, progress }: CourseCardProps) {
  const title = formatCourseTitle(course.slug, course.title);
  const progressPercent = progress && progress.totalLessons > 0
    ? Math.round((progress.completedLessons / progress.totalLessons) * 100)
    : 0;

  return (
    <Link
      href={`/courses/${course.slug}`}
      className="group block rounded-3xl border border-indigo-100 bg-indigo-50 p-7 transition hover:border-indigo-300 hover:shadow-lg sm:p-9"
    >
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <span className="rounded-full bg-white px-3 py-1 text-xs font-bold uppercase tracking-wider text-indigo-700">
            {formatCourseLevel(course.level)}
          </span>
          <h2 className="mt-3 text-2xl font-bold text-slate-950">{title}</h2>
          {course.description && <p className="mt-2 text-slate-600">{course.description}</p>}
        </div>
        <div className="flex items-center gap-3">
          {progress && (
            <span className="rounded-full bg-white px-3 py-1 text-xs font-semibold text-indigo-700">
              {progress.completedLessons > 0 ? "Đang học" : "Chưa bắt đầu"}
            </span>
          )}
          <span className="rounded-full bg-indigo-600 px-5 py-3 text-sm font-semibold text-white">
            {progress?.completedLessons ? "Tiếp tục học →" : "Khám phá khóa học →"}
          </span>
        </div>
      </div>
      {progress && (
        <div className="mt-6">
          <div className="flex items-center justify-between text-sm">
            <span className="font-medium text-slate-700">Tiến độ khóa học</span>
            <div className="flex items-center gap-2">
              {progress.bestScore !== null && (
                <span className="rounded-full bg-white px-2.5 py-1 text-xs font-semibold text-slate-700">
                  Điểm cao nhất: {progress.bestScore}%
                </span>
              )}
              <span className="font-semibold text-indigo-700">
                {progress.completedLessons}/{progress.totalLessons} bài học · {progressPercent}%
              </span>
            </div>
          </div>
          <div
            role="progressbar"
            aria-label={`Tiến độ khóa học ${title}`}
            aria-valuemin={0}
            aria-valuemax={100}
            aria-valuenow={progressPercent}
            className="mt-2 h-2 overflow-hidden rounded-full bg-white"
          >
            <div className="h-full rounded-full bg-indigo-600 transition-all" style={{ width: `${progressPercent}%` }} />
          </div>
        </div>
      )}
    </Link>
  );
}
