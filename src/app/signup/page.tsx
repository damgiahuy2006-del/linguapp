import Link from "next/link";
import { signUp } from "@/app/auth/actions";
import { PasswordInput } from "@/components/password-input";

export default async function SignupPage({
  searchParams,
}: {
  searchParams: Promise<{ error?: string }>;
}) {
  const { error } = await searchParams;

  return (
    <main className="mx-auto max-w-md px-6 py-16">
      <h1 className="mb-2 text-3xl font-bold">Tạo tài khoản</h1>
      <p className="mb-8 text-sm text-gray-600">Bắt đầu hành trình học tiếng Anh cùng LinguaApp.</p>
      {error && <p role="alert" className="mb-4 rounded bg-red-50 p-3 text-sm text-red-700">
        {error === "invalid_input" ? "Vui lòng nhập email hợp lệ và mật khẩu từ 6 ký tự." : "Không thể tạo tài khoản. Hãy kiểm tra thông tin và thử lại."}
      </p>}
      <form action={signUp} className="space-y-4">
        <label className="block text-sm">Tên hiển thị
          <input name="displayName" autoComplete="name" className="mt-1 w-full rounded-lg border p-3" />
        </label>
        <label className="block text-sm">Email
          <input name="email" type="email" autoComplete="email" required className="mt-1 w-full rounded-lg border p-3" />
        </label>
        <div className="block text-sm">
          <label htmlFor="password">Mật khẩu (ít nhất 6 ký tự)</label>
          <PasswordInput id="password" name="password" autoComplete="new-password" minLength={6} required />
        </div>
        <button className="w-full rounded-lg bg-blue-600 p-3 font-medium text-white">Đăng ký</button>
      </form>
      <p className="mt-6 text-sm">Đã có tài khoản? <Link className="text-blue-700 underline" href="/login">Đăng nhập</Link></p>
    </main>
  );
}
