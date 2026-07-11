import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  poweredByHeader: false,
  transpilePackages: ["@communityfoundry/ui"],
};

export default nextConfig;
