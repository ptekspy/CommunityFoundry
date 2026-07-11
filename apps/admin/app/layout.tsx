import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "CommunityFoundry Admin",
  description: "Moderator onboarding, community configuration, safety review and analytics.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
