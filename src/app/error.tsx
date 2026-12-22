"use client";

export default function ErrorPage({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  console.error("LinguaApp route error:", error);

  return (
    <main className="mx-auto flex min-h-screen max-w-xl items-center px-6">
      <section className="w-full rounded-2xl border border-amber-200 bg-amber-50 p-6 text-center">
        <h1 className="text-2xl font-bold text-slate-950">Tạm thời không thể tải trang</h1>
        <p className="mt-3 leading-7 text-slate-700">
          Dịch vụ cơ sở dữ liệu có thể đang khởi động hoặc tạm gián đoạn. Vui lòng thử lại sau vài phút.
        </p>
        <button
          type="button"
          onClick={reset}
          className="mt-5 rounded-full bg-indigo-600 px-5 py-2.5 text-sm font-semibold text-white hover:bg-indigo-700"
        >
          Thử lại
        </button>
      </section>
    </main>
  );
}
