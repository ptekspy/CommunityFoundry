import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Dares Gone Wild",
  description:
    "A searchable Reddit-linked community index with Community Dares, Playbook progress and Monthly Challenges.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
