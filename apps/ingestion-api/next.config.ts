import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  poweredByHeader: false,
  transpilePackages: ["@communityfoundry/ui", "@communityfoundry/reddit-bridge"],
};

export default nextConfig;
