import Link from "next/link";
import { formatCourseLevel } from "@/lib/courses";

type CourseCardProps = {
  course: {
    title: string;
    slug: string;
    description: string | null;
    level: string;
  };
};

export default function CourseCard({ course }: CourseCardProps) {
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
          <h2 className="mt-3 text-2xl font-bold text-slate-950">{course.title}</h2>
          {course.description && <p className="mt-2 text-slate-600">{course.description}</p>}
        </div>
        <span className="rounded-full bg-indigo-600 px-5 py-3 text-sm font-semibold text-white">
          Explore course →
        </span>
      </div>
    </Link>
  );
}
