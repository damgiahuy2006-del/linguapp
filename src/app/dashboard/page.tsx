import { createClient } from "@/lib/supabase/server";
import { signOut } from "@/app/auth/actions";
import { redirect } from "next/navigation";

export default async function DashboardPage() {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();

  if (!user) redirect("/login");

  const displayName = user.user_metadata?.display_name || user.email;

  return (
    <main className="mx-auto max-w-3xl px-6 py-16">
      <h1 className="text-3xl font-bold">Chào mừng đến LinguaApp!</h1>
      <p className="mt-3 text-gray-600">Xin chào {displayName}.</p>
      <p className="mt-1 text-sm text-gray-500">Tài khoản: {user.email}</p>
      <form action={signOut} className="mt-8">
        <button className="rounded-lg bg-red-600 px-5 py-3 font-medium text-white">Đăng xuất</button>
      </form>
    </main>
  );
}
