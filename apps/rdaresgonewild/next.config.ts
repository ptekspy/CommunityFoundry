import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  poweredByHeader: false,
  transpilePackages: [
    "@communityfoundry/ui",
    "@communityfoundry/community-core",
    "@communityfoundry/leaderboards",
    "@communityfoundry/safety",
  ],
};

export default nextConfig;
