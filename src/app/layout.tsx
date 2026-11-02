import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "LinguaApp | Learn English at your pace",
  description: "A personal English-learning platform for every level and skill.",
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
