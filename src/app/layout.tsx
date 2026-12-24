import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "LinguaApp | Học tiếng Anh theo nhịp độ của bạn",
  description: "Nền tảng học tiếng Anh với lộ trình, bài tập và theo dõi tiến độ dành cho mọi trình độ.",
};

export default function RootLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="vi">
      <body>{children}</body>
    </html>
  );
}
