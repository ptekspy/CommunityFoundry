#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$(dirname 'apps/admin/package.json')"
cat > 'apps/admin/package.json' <<'__CF_EOF_033__'
{
  "name": "@communityfoundry/admin",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev --port 3001",
    "build": "next build",
    "start": "next start --port 3001",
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
__CF_EOF_033__

mkdir -p "$(dirname 'apps/admin/postcss.config.mjs')"
cat > 'apps/admin/postcss.config.mjs' <<'__CF_EOF_034__'
export default {
  plugins: { "@tailwindcss/postcss": {} },
};
__CF_EOF_034__

mkdir -p "$(dirname 'apps/admin/tsconfig.json')"
cat > 'apps/admin/tsconfig.json' <<'__CF_EOF_035__'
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
__CF_EOF_035__

mkdir -p "$(dirname 'apps/devvit/README.md')"
cat > 'apps/devvit/README.md' <<'__CF_EOF_036__'
# CommunityFoundry Bridge for Reddit

This package defines the boundary for the future Devvit app.

Responsibilities:

- register an installation and subreddit
- forward minimal post metadata events
- synchronise edits, deletions, flair and NSFW changes
- expose moderator-only classification actions
- execute approved sticky and announcement commands

The actual Devvit SDK scaffold should be generated after the app name, permissions and external-domain review approach are finalised.
__CF_EOF_036__

mkdir -p "$(dirname 'apps/devvit/package.json')"
cat > 'apps/devvit/package.json' <<'__CF_EOF_037__'
{
  "name": "@communityfoundry/devvit",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "scripts": {
    "build": "tsc -p tsconfig.json --noEmit",
    "test": "vitest run --passWithNoTests",
    "typecheck": "tsc -p tsconfig.json --noEmit"
  },
  "devDependencies": {
    "@types/node": "26.1.1",
    "typescript": "6.0.3",
    "vitest": "4.1.10"
  }
}
__CF_EOF_037__

mkdir -p "$(dirname 'apps/devvit/src/index.ts')"
cat > 'apps/devvit/src/index.ts' <<'__CF_EOF_038__'
export type CommunityFoundryBridgeCapabilities = {
  installationRegistration: true;
  postEvents: true;
  deletionSync: true;
  moderatorActions: true;
  stickyManagement: true;
};

export const capabilities: CommunityFoundryBridgeCapabilities = {
  installationRegistration: true,
  postEvents: true,
  deletionSync: true,
  moderatorActions: true,
  stickyManagement: true,
};
__CF_EOF_038__

mkdir -p "$(dirname 'apps/devvit/tsconfig.json')"
cat > 'apps/devvit/tsconfig.json' <<'__CF_EOF_039__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": { "types": ["node", "vitest/globals"] },
  "include": ["src/**/*.ts", "src/**/*.tsx"]
}
__CF_EOF_039__

mkdir -p "$(dirname 'apps/ingestion-api/app/api/health/route.ts')"
cat > 'apps/ingestion-api/app/api/health/route.ts' <<'__CF_EOF_040__'
export function GET() {
  return Response.json({ service: "ingestion-api", status: "ok" });
}
__CF_EOF_040__

mkdir -p "$(dirname 'apps/ingestion-api/app/api/reddit/events/route.ts')"
cat > 'apps/ingestion-api/app/api/reddit/events/route.ts' <<'__CF_EOF_041__'
import { redditPostEventSchema } from "@communityfoundry/reddit-bridge";

export async function POST(request: Request) {
  const parsed = redditPostEventSchema.safeParse(await request.json());

  if (!parsed.success) {
    return Response.json({ error: "invalid_event", issues: parsed.error.issues }, { status: 400 });
  }

  return Response.json({ accepted: true, eventId: parsed.data.eventId }, { status: 202 });
}
__CF_EOF_041__

mkdir -p "$(dirname 'apps/ingestion-api/app/globals.css')"
cat > 'apps/ingestion-api/app/globals.css' <<'__CF_EOF_042__'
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
__CF_EOF_042__

mkdir -p "$(dirname 'apps/ingestion-api/app/layout.tsx')"
cat > 'apps/ingestion-api/app/layout.tsx' <<'__CF_EOF_043__'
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
__CF_EOF_043__

mkdir -p "$(dirname 'apps/ingestion-api/app/page.tsx')"
cat > 'apps/ingestion-api/app/page.tsx' <<'__CF_EOF_044__'
import { ServiceShell } from "@communityfoundry/ui";

export default function HomePage() {
  return (
    <ServiceShell
      eyebrow="CommunityFoundry service"
      title="Ingestion API"
      description="Health and Reddit bridge event endpoints are available under /api. Persistence and request signing are the next implementation step."
    />
  );
}
__CF_EOF_044__

mkdir -p "$(dirname 'apps/ingestion-api/netlify.toml')"
cat > 'apps/ingestion-api/netlify.toml' <<'__CF_EOF_045__'
[build]
command = "pnpm --filter @communityfoundry/ingestion-api build"
publish = "/apps/ingestion-api/.next"

[build.environment]
NODE_VERSION = "22"
PNPM_VERSION = "11.11.0"
__CF_EOF_045__

mkdir -p "$(dirname 'apps/ingestion-api/next-env.d.ts')"
cat > 'apps/ingestion-api/next-env.d.ts' <<'__CF_EOF_046__'
/// <reference types="next" />
/// <reference types="next/image-types/global" />
import "./.next/types/routes.d.ts";

// NOTE: This file should not be edited
// see https://nextjs.org/docs/app/api-reference/config/typescript for more information.
__CF_EOF_046__

mkdir -p "$(dirname 'apps/ingestion-api/next.config.ts')"
cat > 'apps/ingestion-api/next.config.ts' <<'__CF_EOF_047__'
import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  poweredByHeader: false,
  transpilePackages: ["@communityfoundry/ui", "@communityfoundry/reddit-bridge"],
};

export default nextConfig;
__CF_EOF_047__

mkdir -p "$(dirname 'apps/ingestion-api/package.json')"
cat > 'apps/ingestion-api/package.json' <<'__CF_EOF_048__'
{
  "name": "@communityfoundry/ingestion-api",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev --port 3003",
    "build": "next build",
    "start": "next start --port 3003",
    "test": "vitest run --passWithNoTests",
    "typecheck": "tsc --noEmit"
  },
  "dependencies": {
    "@communityfoundry/ui": "workspace:*",
    "next": "16.2.10",
    "react": "19.2.7",
    "react-dom": "19.2.7",
    "@communityfoundry/reddit-bridge": "workspace:*",
    "zod": "4.4.3"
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
__CF_EOF_048__

mkdir -p "$(dirname 'apps/ingestion-api/postcss.config.mjs')"
cat > 'apps/ingestion-api/postcss.config.mjs' <<'__CF_EOF_049__'
export default {
  plugins: { "@tailwindcss/postcss": {} },
};
__CF_EOF_049__

mkdir -p "$(dirname 'apps/ingestion-api/tsconfig.json')"
cat > 'apps/ingestion-api/tsconfig.json' <<'__CF_EOF_050__'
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
__CF_EOF_050__

mkdir -p "$(dirname 'apps/rdaresgonewild/app/globals.css')"
cat > 'apps/rdaresgonewild/app/globals.css' <<'__CF_EOF_051__'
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
__CF_EOF_051__

mkdir -p "$(dirname 'apps/rdaresgonewild/app/layout.tsx')"
cat > 'apps/rdaresgonewild/app/layout.tsx' <<'__CF_EOF_052__'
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
__CF_EOF_052__

mkdir -p "$(dirname 'apps/rdaresgonewild/app/page.tsx')"
cat > 'apps/rdaresgonewild/app/page.tsx' <<'__CF_EOF_053__'
import { daresGoneWild } from "@communityfoundry/community-core";
import { ServiceShell } from "@communityfoundry/ui";

const systems = [
  {
    title: "Community Dares",
    detail: "Requests, acceptances, completions and dare-setter credit.",
  },
  {
    title: "The Playbook",
    detail: "A permanent catalogue with individual completion progress.",
  },
  {
    title: "Monthly Challenges",
    detail: "Time-limited competitions, entries, scoring and winners.",
  },
  {
    title: "Combined Leaderboard",
    detail: "A transparent score ledger across all three systems.",
  },
];

export default function HomePage() {
  return (
    <ServiceShell
      eyebrow="CommunityFoundry · First community"
      title={daresGoneWild.name}
      description="Reddit remains the source for viewing, voting and discussion. This site organises the community into a searchable index and adds purpose-built DGW features."
    >
      <div className="grid gap-4 md:grid-cols-2">
        {systems.map((system) => (
          <article className="rounded-2xl border border-zinc-200 bg-white p-6" key={system.title}>
            <h2 className="text-xl font-semibold text-zinc-950">{system.title}</h2>
            <p className="mt-2 leading-7 text-zinc-600">{system.detail}</p>
          </article>
        ))}
      </div>
    </ServiceShell>
  );
}
__CF_EOF_053__

mkdir -p "$(dirname 'apps/rdaresgonewild/netlify.toml')"
cat > 'apps/rdaresgonewild/netlify.toml' <<'__CF_EOF_054__'
[build]
command = "pnpm --filter @communityfoundry/rdaresgonewild build"
publish = "/apps/rdaresgonewild/.next"

[build.environment]
NODE_VERSION = "22"
PNPM_VERSION = "11.11.0"
__CF_EOF_054__

mkdir -p "$(dirname 'apps/rdaresgonewild/next-env.d.ts')"
cat > 'apps/rdaresgonewild/next-env.d.ts' <<'__CF_EOF_055__'
/// <reference types="next" />
/// <reference types="next/image-types/global" />
import "./.next/types/routes.d.ts";

// NOTE: This file should not be edited
// see https://nextjs.org/docs/app/api-reference/config/typescript for more information.
__CF_EOF_055__

mkdir -p "$(dirname 'apps/rdaresgonewild/next.config.ts')"
cat > 'apps/rdaresgonewild/next.config.ts' <<'__CF_EOF_056__'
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
__CF_EOF_056__

mkdir -p "$(dirname 'apps/rdaresgonewild/package.json')"
cat > 'apps/rdaresgonewild/package.json' <<'__CF_EOF_057__'
{
  "name": "@communityfoundry/rdaresgonewild",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev --port 3000",
    "build": "next build",
    "start": "next start --port 3000",
    "test": "vitest run --passWithNoTests",
    "typecheck": "tsc --noEmit"
  },
  "dependencies": {
    "@communityfoundry/ui": "workspace:*",
    "next": "16.2.10",
    "react": "19.2.7",
    "react-dom": "19.2.7",
    "@communityfoundry/community-core": "workspace:*",
    "@communityfoundry/leaderboards": "workspace:*",
    "@communityfoundry/safety": "workspace:*"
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
__CF_EOF_057__

mkdir -p "$(dirname 'apps/rdaresgonewild/postcss.config.mjs')"
cat > 'apps/rdaresgonewild/postcss.config.mjs' <<'__CF_EOF_058__'
export default {
  plugins: { "@tailwindcss/postcss": {} },
};
__CF_EOF_058__

mkdir -p "$(dirname 'apps/rdaresgonewild/tsconfig.json')"
cat > 'apps/rdaresgonewild/tsconfig.json' <<'__CF_EOF_059__'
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
__CF_EOF_059__

mkdir -p "$(dirname 'apps/worker/README.md')"
cat > 'apps/worker/README.md' <<'__CF_EOF_060__'
# Worker

Long-running and queue-backed work such as historical ingestion, deletion reconciliation, safety classification and leaderboard snapshots.

This is deliberately not configured as a normal Netlify site. Use a container or worker platform, or later move bounded scheduled tasks to Netlify Async Workloads.
__CF_EOF_060__

mkdir -p "$(dirname 'apps/worker/package.json')"
cat > 'apps/worker/package.json' <<'__CF_EOF_061__'
{
  "name": "@communityfoundry/worker",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "tsx watch src/index.ts",
    "build": "tsc -p tsconfig.json",
    "start": "node dist/index.js",
    "test": "vitest run --passWithNoTests",
    "typecheck": "tsc -p tsconfig.json --noEmit"
  },
  "devDependencies": {
    "@types/node": "26.1.1",
    "tsx": "4.20.6",
    "typescript": "6.0.3",
    "vitest": "4.1.10"
  }
}
__CF_EOF_061__

mkdir -p "$(dirname 'apps/worker/src/index.ts')"
cat > 'apps/worker/src/index.ts' <<'__CF_EOF_062__'
export type WorkerHealth = { service: "worker"; status: "ready" };

export function getWorkerHealth(): WorkerHealth {
  return { service: "worker", status: "ready" };
}

if (process.env.NODE_ENV !== "test") {
  console.log(JSON.stringify(getWorkerHealth()));
}
__CF_EOF_062__

mkdir -p "$(dirname 'apps/worker/tsconfig.json')"
cat > 'apps/worker/tsconfig.json' <<'__CF_EOF_063__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "module": "NodeNext",
    "moduleResolution": "NodeNext",
    "noEmit": false,
    "outDir": "dist",
    "rootDir": "src",
    "types": ["node"]
  },
  "include": ["src/**/*.ts"]
}
__CF_EOF_063__

