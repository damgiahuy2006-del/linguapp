import { createClient } from "@/lib/supabase/server";

export async function getPublishedCourses() {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("courses")
    .select("id,title,slug,description,level")
    .eq("published", true)
    .order("level")
    .order("title");

  if (error) {
    throw new Error(`Failed to load published courses: ${error.message}`);
  }

  return data ?? [];
}

export function formatCourseLevel(level: string) {
  const labels: Record<string, string> = {
    beginner: "CEFR A1 · Mới bắt đầu",
    elementary: "CEFR A2 · Sơ cấp",
    intermediate: "CEFR B1 · Trung cấp",
    upper_intermediate: "CEFR B2 · Trung cấp cao",
    advanced: "CEFR C1 · Nâng cao",
  };

  return labels[level] ?? `CEFR · ${level.replaceAll("_", " ")}`;
}

export function formatCourseTitle(slug: string, title: string) {
  const titles: Record<string, string> = {
    "english-a1": "Tiếng Anh cho người mới bắt đầu – A1",
    "english-a2": "Tiếng Anh sơ cấp – A2",
    "english-b1": "Tiếng Anh trung cấp – B1",
    "english-b2": "Tiếng Anh trung cấp cao – B2",
  };

  return titles[slug] ?? title;
}
