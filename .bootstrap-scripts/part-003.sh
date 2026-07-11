#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$(dirname 'packages/reddit-bridge/src/index.ts')"
cat > 'packages/reddit-bridge/src/index.ts' <<'__CF_EOF_083__'
import { z } from "zod";

export const redditPostEventSchema = z.object({
  eventId: z.string().min(1),
  installationId: z.string().min(1),
  subredditId: z.string().min(1),
  postId: z.string().min(1),
  permalink: z.string().min(1),
  title: z.string(),
  authorUsername: z.string().nullable().optional(),
  flair: z.string().nullable().optional(),
  isNsfw: z.boolean(),
  eventType: z.enum(["created", "updated", "deleted", "flair-changed", "nsfw-changed"]),
  occurredAt: z.iso.datetime(),
});

export type RedditPostEvent = z.infer<typeof redditPostEventSchema>;
__CF_EOF_083__

mkdir -p "$(dirname 'packages/reddit-bridge/tsconfig.json')"
cat > 'packages/reddit-bridge/tsconfig.json' <<'__CF_EOF_084__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": { "types": ["node", "vitest/globals"] },
  "include": ["src/**/*.ts", "src/**/*.tsx"]
}
__CF_EOF_084__

mkdir -p "$(dirname 'packages/safety/package.json')"
cat > 'packages/safety/package.json' <<'__CF_EOF_085__'
{
  "name": "@communityfoundry/safety",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "exports": {
    ".": "./src/index.ts"
  },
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
__CF_EOF_085__

mkdir -p "$(dirname 'packages/safety/src/index.test.ts')"
cat > 'packages/safety/src/index.test.ts' <<'__CF_EOF_086__'
import { describe, expect, it } from "vitest";
import { requiresHumanReview } from "./index";

describe("requiresHumanReview", () => {
  it("quarantines uncertain NSFW content", () => {
    expect(
      requiresHumanReview({
        contentRating: "explicit",
        creatorVerifiedAdult: true,
        consentConfirmed: true,
        classificationConfidence: 0.7,
      }),
    ).toBe(true);
  });
});
__CF_EOF_086__

mkdir -p "$(dirname 'packages/safety/src/index.ts')"
cat > 'packages/safety/src/index.ts' <<'__CF_EOF_087__'
export type ContentRating =
  | "safe"
  | "suggestive"
  | "nudity"
  | "explicit"
  | "restricted"
  | "blocked";

export type SafetyAssessment = {
  contentRating: ContentRating;
  creatorVerifiedAdult: boolean;
  consentConfirmed: boolean;
  classificationConfidence?: number;
};

export function requiresHumanReview(assessment: SafetyAssessment): boolean {
  if (!assessment.creatorVerifiedAdult || !assessment.consentConfirmed) return true;
  if (assessment.contentRating === "restricted" || assessment.contentRating === "blocked") {
    return true;
  }
  return (assessment.classificationConfidence ?? 0) < 0.9;
}
__CF_EOF_087__

mkdir -p "$(dirname 'packages/safety/tsconfig.json')"
cat > 'packages/safety/tsconfig.json' <<'__CF_EOF_088__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": { "types": ["node", "vitest/globals"] },
  "include": ["src/**/*.ts", "src/**/*.tsx"]
}
__CF_EOF_088__

mkdir -p "$(dirname 'packages/ui/package.json')"
cat > 'packages/ui/package.json' <<'__CF_EOF_089__'
{
  "name": "@communityfoundry/ui",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "exports": {
    ".": "./src/index.ts"
  },
  "scripts": {
    "build": "tsc -p tsconfig.json --noEmit",
    "test": "vitest run --passWithNoTests",
    "typecheck": "tsc -p tsconfig.json --noEmit"
  },
  "dependencies": {
    "react": "19.2.7"
  },
  "peerDependencies": {
    "react": "^19.2.0"
  },
  "devDependencies": {
    "@types/node": "26.1.1",
    "@types/react": "19.2.17",
    "typescript": "6.0.3",
    "vitest": "4.1.10"
  }
}
__CF_EOF_089__

mkdir -p "$(dirname 'packages/ui/src/index.ts')"
cat > 'packages/ui/src/index.ts' <<'__CF_EOF_090__'
export * from "./service-shell";
__CF_EOF_090__

mkdir -p "$(dirname 'packages/ui/src/service-shell.tsx')"
cat > 'packages/ui/src/service-shell.tsx' <<'__CF_EOF_091__'
import type { ReactNode } from "react";

type ServiceShellProps = {
  eyebrow: string;
  title: string;
  description: string;
  children?: ReactNode;
};

export function ServiceShell({ eyebrow, title, description, children }: ServiceShellProps) {
  return (
    <main className="mx-auto flex min-h-screen max-w-6xl flex-col justify-center px-6 py-20">
      <p className="mb-4 text-sm font-semibold uppercase tracking-[0.22em] text-zinc-500">
        {eyebrow}
      </p>
      <h1 className="max-w-4xl text-5xl font-semibold tracking-tight text-zinc-950 sm:text-7xl">
        {title}
      </h1>
      <p className="mt-6 max-w-2xl text-lg leading-8 text-zinc-600">{description}</p>
      {children ? <div className="mt-12">{children}</div> : null}
    </main>
  );
}
__CF_EOF_091__

mkdir -p "$(dirname 'packages/ui/tsconfig.json')"
cat > 'packages/ui/tsconfig.json' <<'__CF_EOF_092__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "jsx": "react-jsx",
    "types": ["node", "vitest/globals"]
  },
  "include": ["src/**/*.ts", "src/**/*.tsx"]
}
__CF_EOF_092__

mkdir -p "$(dirname 'pnpm-workspace.yaml')"
cat > 'pnpm-workspace.yaml' <<'__CF_EOF_093__'
packages:
  - apps/*
  - packages/*

allowBuilds:
  esbuild: true
  sharp: true

onlyBuiltDependencies:
  - esbuild
  - sharp
__CF_EOF_093__

mkdir -p "$(dirname 'tsconfig.base.json')"
cat > 'tsconfig.base.json' <<'__CF_EOF_094__'
{
  "$schema": "https://json.schemastore.org/tsconfig",
  "compilerOptions": {
    "allowJs": false,
    "esModuleInterop": true,
    "forceConsistentCasingInFileNames": true,
    "isolatedModules": true,
    "lib": ["ES2024", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "moduleResolution": "Bundler",
    "noEmit": true,
    "resolveJsonModule": true,
    "skipLibCheck": true,
    "strict": true,
    "target": "ES2024",
    "verbatimModuleSyntax": true
  }
}
__CF_EOF_094__

mkdir -p "$(dirname 'turbo.json')"
cat > 'turbo.json' <<'__CF_EOF_095__'
{
  "$schema": "https://turbo.build/schema.json",
  "ui": "tui",
  "tasks": {
    "build": {
      "dependsOn": ["^build"],
      "outputs": [".next/**", "!.next/cache/**", "dist/**"]
    },
    "dev": { "cache": false, "persistent": true },
    "test": { "dependsOn": ["^build"] },
    "typecheck": { "dependsOn": ["^typecheck"] }
  }
}
__CF_EOF_095__

