import Link from "next/link";
import { signIn } from "@/app/auth/actions";
import { PasswordInput } from "@/components/password-input";

export default async function LoginPage({
  searchParams,
}: {
  searchParams: Promise<{ error?: string; message?: string }>;
}) {
  const { error, message } = await searchParams;

  return (
    <main className="mx-auto max-w-md px-6 py-16">
      <h1 className="mb-2 text-3xl font-bold">Đăng nhập</h1>
      <p className="mb-8 text-sm text-gray-600">Tiếp tục học tập trên LinguaApp.</p>
      {message && <p className="mb-4 rounded bg-green-50 p-3 text-sm text-green-700">
        {message === "check_email" ? "Nếu Supabase bật xác nhận email, hãy kiểm tra hộp thư trước khi đăng nhập." : "Bạn đã đăng xuất."}
      </p>}
      {error && <p role="alert" className="mb-4 rounded bg-red-50 p-3 text-sm text-red-700">
        {error === "missing_fields" ? "Vui lòng nhập email và mật khẩu." : "Email hoặc mật khẩu không chính xác."}
      </p>}
      <form action={signIn} className="space-y-4">
        <label className="block text-sm">Email
          <input name="email" type="email" autoComplete="email" required className="mt-1 w-full rounded-lg border p-3" />
        </label>
        <div className="block text-sm">
          <label htmlFor="password">Mật khẩu</label>
          <PasswordInput id="password" name="password" autoComplete="current-password" required />
        </div>
        <button className="w-full rounded-lg bg-blue-600 p-3 font-medium text-white">Đăng nhập</button>
      </form>
      <p className="mt-6 text-sm">Chưa có tài khoản? <Link className="text-blue-700 underline" href="/signup">Đăng ký</Link></p>
    </main>
  );
}
