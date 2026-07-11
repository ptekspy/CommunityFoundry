import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "CommunityFoundry Ingestion API",
  description:
    "Receives signed, idempotent metadata events from approved community bridge integrations.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
