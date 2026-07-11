import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "CommunityFoundry Ad Server",
  description:
    "A first-party contextual advertising and sponsorship decision service owned by CommunityFoundry.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
