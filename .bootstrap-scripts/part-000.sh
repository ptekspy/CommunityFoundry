#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$(dirname '.editorconfig')"
cat > '.editorconfig' <<'__CF_EOF_000__'
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
indent_style = space
indent_size = 2
trim_trailing_whitespace = true
__CF_EOF_000__

mkdir -p "$(dirname '.github/workflows/ci.yml')"
cat > '.github/workflows/ci.yml' <<'__CF_EOF_001__'
name: CI

on:
  pull_request:
  push:
    branches: [main]

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v4
        with:
          version: 11.11.0
      - uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: pnpm
      - run: pnpm install --frozen-lockfile
      - run: pnpm check
__CF_EOF_001__

mkdir -p "$(dirname '.gitignore')"
cat > '.gitignore' <<'__CF_EOF_002__'
node_modules
.pnpm-store
.next
dist
coverage
.turbo
.netlify
.env
.env.*
!.env.example
*.log
.DS_Store
__CF_EOF_002__

mkdir -p "$(dirname '.npmrc')"
cat > '.npmrc' <<'__CF_EOF_003__'
auto-install-peers=true
link-workspace-packages=true
strict-peer-dependencies=false
__CF_EOF_003__

mkdir -p "$(dirname '.nvmrc')"
cat > '.nvmrc' <<'__CF_EOF_004__'
22
__CF_EOF_004__

mkdir -p "$(dirname 'LICENSE')"
cat > 'LICENSE' <<'__CF_EOF_005__'
MIT License

Copyright (c) 2026 Patrick Kenneally

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
__CF_EOF_005__

mkdir -p "$(dirname 'README.md')"
cat > 'README.md' <<'__CF_EOF_006__'
# CommunityFoundry

CommunityFoundry gives established online communities an independent, searchable and extensible web presence while keeping Reddit as the source conversation, voting and participation layer.

`rdaresgonewild` is the first community application and flagship implementation.

## Stack

- pnpm workspaces and Turborepo
- Next.js App Router and React
- Tailwind CSS v4
- Biome
- Vitest
- TypeScript
- Independent Netlify deployments per public service

## Applications

| Application | Purpose | Deployment |
| --- | --- | --- |
| `apps/rdaresgonewild` | DGW public index and specialised dare systems | Netlify |
| `apps/admin` | Moderator and platform administration | Netlify |
| `apps/accounts` | Global CommunityFoundry identity | Netlify |
| `apps/ingestion-api` | Approved bridge event ingestion | Netlify |
| `apps/ad-server` | Owned contextual ad decision service | Netlify |
| `apps/worker` | Queue and historical processing | Worker/container host |
| `apps/devvit` | Reddit-side CommunityFoundry Bridge boundary | Reddit Devvit |

## Commands

```bash
pnpm install
pnpm dev
pnpm check
```

Run one application:

```bash
pnpm --filter @communityfoundry/rdaresgonewild dev
```

## Netlify

Connect this repository as five separate Netlify projects. Leave the Base directory unset and set the Package directory to the relevant app. Each deployable app includes its own `netlify.toml`.

See [`docs/netlify-deployments.md`](docs/netlify-deployments.md).

For the first GitHub push and all five Netlify project settings, see [`docs/github-and-netlify-publishing.md`](docs/github-and-netlify-publishing.md).
__CF_EOF_006__

mkdir -p "$(dirname 'apps/accounts/app/globals.css')"
cat > 'apps/accounts/app/globals.css' <<'__CF_EOF_007__'
@import "tailwindcss";
@source "../../../packages/ui/src";

:root {
  color-scheme: light;
  font-family: Arial, Helvetica, sans-serif;
}

body {
  margin: 0;
  background: #fafafa;
}
__CF_EOF_007__

mkdir -p "$(dirname 'apps/accounts/app/layout.tsx')"
cat > 'apps/accounts/app/layout.tsx' <<'__CF_EOF_008__'
import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "CommunityFoundry Accounts",
  description:
    "One identity across every CommunityFoundry community, with Reddit username personalisation.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
__CF_EOF_008__

mkdir -p "$(dirname 'apps/accounts/app/page.tsx')"
cat > 'apps/accounts/app/page.tsx' <<'__CF_EOF_009__'
import { ServiceShell } from "@communityfoundry/ui";

export default function HomePage() {
  return (
    <ServiceShell
      eyebrow="CommunityFoundry"
      title="CommunityFoundry Accounts"
      description="One identity across every CommunityFoundry community, with Reddit username personalisation."
    />
  );
}
__CF_EOF_009__

mkdir -p "$(dirname 'apps/accounts/netlify.toml')"
cat > 'apps/accounts/netlify.toml' <<'__CF_EOF_010__'
[build]
command = "pnpm --filter @communityfoundry/accounts build"
publish = "/apps/accounts/.next"

[build.environment]
NODE_VERSION = "22"
PNPM_VERSION = "11.11.0"
__CF_EOF_010__

mkdir -p "$(dirname 'apps/accounts/next-env.d.ts')"
cat > 'apps/accounts/next-env.d.ts' <<'__CF_EOF_011__'
/// <reference types="next" />
/// <reference types="next/image-types/global" />
import "./.next/types/routes.d.ts";

// NOTE: This file should not be edited
// see https://nextjs.org/docs/app/api-reference/config/typescript for more information.
__CF_EOF_011__

mkdir -p "$(dirname 'apps/accounts/next.config.ts')"
cat > 'apps/accounts/next.config.ts' <<'__CF_EOF_012__'
import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  poweredByHeader: false,
  transpilePackages: ["@communityfoundry/ui"],
};

export default nextConfig;
__CF_EOF_012__

mkdir -p "$(dirname 'apps/accounts/package.json')"
cat > 'apps/accounts/package.json' <<'__CF_EOF_013__'
{
  "name": "@communityfoundry/accounts",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev --port 3002",
    "build": "next build",
    "start": "next start --port 3002",
    "test": "vitest run --passWithNoTests",
    "typecheck": "tsc --noEmit"
  },
  "dependencies": {
    "@communityfoundry/ui": "workspace:*",
    "next": "16.2.10",
    "react": "19.2.7",
    "react-dom": "19.2.7"
  },
  "devDependencies": {
    "@tailwindcss/postcss": "4.3.2",
    "@types/node": "26.1.1",
    "@types/react": "19.2.17",
    "@types/react-dom": "19.2.3",
    "tailwindcss": "4.3.2",
    "typescript": "6.0.3",
    "vitest": "4.1.10"
  }
}
__CF_EOF_013__

mkdir -p "$(dirname 'apps/accounts/postcss.config.mjs')"
cat > 'apps/accounts/postcss.config.mjs' <<'__CF_EOF_014__'
export default {
  plugins: { "@tailwindcss/postcss": {} },
};
__CF_EOF_014__

mkdir -p "$(dirname 'apps/accounts/tsconfig.json')"
cat > 'apps/accounts/tsconfig.json' <<'__CF_EOF_015__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "incremental": true,
    "jsx": "react-jsx",
    "plugins": [{ "name": "next" }],
    "types": ["node"]
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
__CF_EOF_015__

mkdir -p "$(dirname 'apps/ad-server/app/api/ads/decision/route.ts')"
cat > 'apps/ad-server/app/api/ads/decision/route.ts' <<'__CF_EOF_016__'
import { canServeAds, type MonetisationBasis } from "@communityfoundry/advertising";

export async function POST(request: Request) {
  const body = (await request.json()) as {
    placement?: string;
    monetisationBasis?: MonetisationBasis;
  };

  if (!body.placement || !body.monetisationBasis) {
    return Response.json({ error: "invalid_request" }, { status: 400 });
  }

  if (!canServeAds({ monetisationBasis: body.monetisationBasis })) {
    return Response.json({ decision: "no-fill", reason: "content-rights" });
  }

  return Response.json({ decision: "no-fill", reason: "no-active-campaign" });
}
__CF_EOF_016__

mkdir -p "$(dirname 'apps/ad-server/app/api/health/route.ts')"
cat > 'apps/ad-server/app/api/health/route.ts' <<'__CF_EOF_017__'
export function GET() {
  return Response.json({ service: "ad-server", status: "ok" });
}
__CF_EOF_017__

mkdir -p "$(dirname 'apps/ad-server/app/globals.css')"
cat > 'apps/ad-server/app/globals.css' <<'__CF_EOF_018__'
@import "tailwindcss";
@source "../../../packages/ui/src";

:root {
  color-scheme: light;
  font-family: Arial, Helvetica, sans-serif;
}

body {
  margin: 0;
  background: #fafafa;
}
__CF_EOF_018__

mkdir -p "$(dirname 'apps/ad-server/app/layout.tsx')"
cat > 'apps/ad-server/app/layout.tsx' <<'__CF_EOF_019__'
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
__CF_EOF_019__

mkdir -p "$(dirname 'apps/ad-server/app/page.tsx')"
cat > 'apps/ad-server/app/page.tsx' <<'__CF_EOF_020__'
import { ServiceShell } from "@communityfoundry/ui";

export default function HomePage() {
  return (
    <ServiceShell
      eyebrow="CommunityFoundry service"
      title="Ad Server"
      description="Direct campaigns, fixed sponsorships and contextual placements without behavioural targeting."
    />
  );
}
__CF_EOF_020__

mkdir -p "$(dirname 'apps/ad-server/netlify.toml')"
cat > 'apps/ad-server/netlify.toml' <<'__CF_EOF_021__'
[build]
command = "pnpm --filter @communityfoundry/ad-server build"
publish = "/apps/ad-server/.next"

[build.environment]
NODE_VERSION = "22"
PNPM_VERSION = "11.11.0"
__CF_EOF_021__

mkdir -p "$(dirname 'apps/ad-server/next-env.d.ts')"
cat > 'apps/ad-server/next-env.d.ts' <<'__CF_EOF_022__'
/// <reference types="next" />
/// <reference types="next/image-types/global" />
import "./.next/types/routes.d.ts";

// NOTE: This file should not be edited
// see https://nextjs.org/docs/app/api-reference/config/typescript for more information.
__CF_EOF_022__

mkdir -p "$(dirname 'apps/ad-server/next.config.ts')"
cat > 'apps/ad-server/next.config.ts' <<'__CF_EOF_023__'
import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  poweredByHeader: false,
  transpilePackages: ["@communityfoundry/ui", "@communityfoundry/advertising"],
};

export default nextConfig;
__CF_EOF_023__

mkdir -p "$(dirname 'apps/ad-server/package.json')"
cat > 'apps/ad-server/package.json' <<'__CF_EOF_024__'
{
  "name": "@communityfoundry/ad-server",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev --port 3004",
    "build": "next build",
    "start": "next start --port 3004",
    "test": "vitest run --passWithNoTests",
    "typecheck": "tsc --noEmit"
  },
  "dependencies": {
    "@communityfoundry/ui": "workspace:*",
    "next": "16.2.10",
    "react": "19.2.7",
    "react-dom": "19.2.7",
    "@communityfoundry/advertising": "workspace:*"
  },
  "devDependencies": {
    "@tailwindcss/postcss": "4.3.2",
    "@types/node": "26.1.1",
    "@types/react": "19.2.17",
    "@types/react-dom": "19.2.3",
    "tailwindcss": "4.3.2",
    "typescript": "6.0.3",
    "vitest": "4.1.10"
  }
}
__CF_EOF_024__

mkdir -p "$(dirname 'apps/ad-server/postcss.config.mjs')"
cat > 'apps/ad-server/postcss.config.mjs' <<'__CF_EOF_025__'
export default {
  plugins: { "@tailwindcss/postcss": {} },
};
__CF_EOF_025__

mkdir -p "$(dirname 'apps/ad-server/tsconfig.json')"
cat > 'apps/ad-server/tsconfig.json' <<'__CF_EOF_026__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "incremental": true,
    "jsx": "react-jsx",
    "plugins": [{ "name": "next" }],
    "types": ["node"]
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
__CF_EOF_026__

mkdir -p "$(dirname 'apps/admin/app/globals.css')"
cat > 'apps/admin/app/globals.css' <<'__CF_EOF_027__'
@import "tailwindcss";
@source "../../../packages/ui/src";

:root {
  color-scheme: light;
  font-family: Arial, Helvetica, sans-serif;
}

body {
  margin: 0;
  background: #fafafa;
}
__CF_EOF_027__

mkdir -p "$(dirname 'apps/admin/app/layout.tsx')"
cat > 'apps/admin/app/layout.tsx' <<'__CF_EOF_028__'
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
__CF_EOF_028__

mkdir -p "$(dirname 'apps/admin/app/page.tsx')"
cat > 'apps/admin/app/page.tsx' <<'__CF_EOF_029__'
import { ServiceShell } from "@communityfoundry/ui";

export default function HomePage() {
  return (
    <ServiceShell
      eyebrow="CommunityFoundry"
      title="CommunityFoundry Admin"
      description="Moderator onboarding, community configuration, safety review and analytics."
    />
  );
}
__CF_EOF_029__

mkdir -p "$(dirname 'apps/admin/netlify.toml')"
cat > 'apps/admin/netlify.toml' <<'__CF_EOF_030__'
[build]
command = "pnpm --filter @communityfoundry/admin build"
publish = "/apps/admin/.next"

[build.environment]
NODE_VERSION = "22"
PNPM_VERSION = "11.11.0"
__CF_EOF_030__

mkdir -p "$(dirname 'apps/admin/next-env.d.ts')"
cat > 'apps/admin/next-env.d.ts' <<'__CF_EOF_031__'
/// <reference types="next" />
/// <reference types="next/image-types/global" />
import "./.next/types/routes.d.ts";

// NOTE: This file should not be edited
// see https://nextjs.org/docs/app/api-reference/config/typescript for more information.
__CF_EOF_031__

mkdir -p "$(dirname 'apps/admin/next.config.ts')"
cat > 'apps/admin/next.config.ts' <<'__CF_EOF_032__'
import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  poweredByHeader: false,
  transpilePackages: ["@communityfoundry/ui"],
};

export default nextConfig;
__CF_EOF_032__

