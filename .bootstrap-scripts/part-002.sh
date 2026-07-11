#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$(dirname 'biome.json')"
cat > 'biome.json' <<'__CF_EOF_064__'
{
  "$schema": "https://biomejs.dev/schemas/2.5.3/schema.json",
  "files": {
    "includes": [
      "**",
      "!!**/node_modules",
      "!!**/.next",
      "!!**/.turbo",
      "!!**/dist",
      "!!**/coverage",
      "!!**/*.tsbuildinfo"
    ]
  },
  "formatter": {
    "enabled": true,
    "indentStyle": "space",
    "indentWidth": 2,
    "lineWidth": 100
  },
  "linter": {
    "enabled": true,
    "rules": {
      "preset": "recommended"
    }
  },
  "assist": {
    "actions": {
      "source": {
        "organizeImports": "on"
      }
    }
  },
  "javascript": {
    "formatter": {
      "quoteStyle": "double",
      "semicolons": "always",
      "trailingCommas": "all"
    }
  },
  "css": {
    "parser": {
      "tailwindDirectives": true
    }
  }
}
__CF_EOF_064__

mkdir -p "$(dirname 'docs/architecture.md')"
cat > 'docs/architecture.md' <<'__CF_EOF_065__'
# Architecture

Applications own routes, presentation and community-specific composition. Shared packages own reusable platform capabilities and domain logic.

Each community has a separate Next.js application. `apps/rdaresgonewild` is the first implementation and can diverge freely while consuming shared packages.

`apps/accounts` will become the central identity authority. Users register once, set Reddit usernames and receive personalised leaderboards and completion history across community applications.

The Devvit app is a thin Reddit-side bridge. It forwards minimal metadata and deletion events, exposes moderator actions and executes Reddit-side commands. The external site links indexed records back to Reddit for media, voting and discussion.

NSFW classification, creator adult verification, consent state, age assurance and content rights are platform-level concerns.

CommunityFoundry owns its contextual ad service. Unapproved Reddit-derived records are blocked from advertising by the content-rights model.
__CF_EOF_065__

mkdir -p "$(dirname 'docs/github-and-netlify-publishing.md')"
cat > 'docs/github-and-netlify-publishing.md' <<'__CF_EOF_066__'
# GitHub and Netlify publishing

## 1. Create the public repository

Create an empty public repository named `ptekspy/community-foundry`. Do not initialise it with a README, licence, or `.gitignore`, because those files already exist in this scaffold.

From this directory, publish it with GitHub CLI:

```bash
gh repo create ptekspy/community-foundry --public --source=. --remote=origin --push
```

Alternatively, create the empty repository in GitHub, then run:

```bash
git remote add origin git@github.com:ptekspy/community-foundry.git
git push -u origin main
```

## 2. Connect the Netlify projects

Create five Netlify projects from the same GitHub repository. Leave **Base directory** unset and set **Package directory** as follows:

| Netlify project | Package directory |
| --- | --- |
| `communityfoundry-dgw` | `apps/rdaresgonewild` |
| `communityfoundry-admin` | `apps/admin` |
| `communityfoundry-accounts` | `apps/accounts` |
| `communityfoundry-ingestion` | `apps/ingestion-api` |
| `communityfoundry-ads` | `apps/ad-server` |

Each application contains a local `netlify.toml` with its build command and output directory.

## 3. Services not deployed as Netlify sites

- `apps/worker` needs a long-running worker or container platform.
- `apps/devvit` is published through Reddit Devvit after its review requirements are satisfied.

## 4. Validation

Before pushing significant changes:

```bash
pnpm install --frozen-lockfile
pnpm check
```
__CF_EOF_066__

mkdir -p "$(dirname 'docs/netlify-deployments.md')"
cat > 'docs/netlify-deployments.md' <<'__CF_EOF_067__'
# Netlify deployments

Create a separate Netlify project for each deployable application while connecting all projects to the same GitHub repository.

## Common settings

- Repository: `ptekspy/community-foundry`
- Production branch: `main`
- Base directory: leave unset
- Node: 22
- Package manager: pnpm 11.11.0

## Projects

| Suggested project | Package directory |
| --- | --- |
| `communityfoundry-dgw` | `apps/rdaresgonewild` |
| `communityfoundry-admin` | `apps/admin` |
| `communityfoundry-accounts` | `apps/accounts` |
| `communityfoundry-ingestion` | `apps/ingestion-api` |
| `communityfoundry-ads` | `apps/ad-server` |

Netlify should automatically detect the monorepo. Select the same repository again for each project and choose the relevant package directory. The app-local `netlify.toml` supplies the build command and publish path.

## Not normal Netlify sites

- `apps/devvit`: deploy through Reddit Devvit after review.
- `apps/worker`: deploy to a long-running worker/container host. Only bounded scheduled jobs should become Netlify Async Workloads later.
__CF_EOF_067__

mkdir -p "$(dirname 'docs/product-scope.md')"
cat > 'docs/product-scope.md' <<'__CF_EOF_068__'
# Initial product scope

## CommunityFoundry core

- searchable Reddit-linked index
- categories, filters and archives
- creator and author pages
- moderator configuration and exclusions
- source attribution and deletion synchronisation
- first-party analytics
- content-rights and NSFW safety boundaries

## Dares Gone Wild extensions

- Community Dares and leaderboard
- Playbook Dares, completion progress and leaderboard
- Monthly Challenge Dares and challenge leaderboards
- transparent combined leaderboard
- one CommunityFoundry account with Reddit username personalisation

Reddit remains the source for media viewing, voting and discussion. Indexed records link to the original Reddit post.
__CF_EOF_068__

mkdir -p "$(dirname 'package.json')"
cat > 'package.json' <<'__CF_EOF_069__'
{
  "name": "community-foundry",
  "version": "0.1.0",
  "private": true,
  "packageManager": "pnpm@11.11.0",
  "engines": {
    "node": ">=22.0.0"
  },
  "scripts": {
    "dev": "turbo run dev --parallel",
    "build": "turbo run build --concurrency=1",
    "test": "turbo run test",
    "typecheck": "turbo run typecheck",
    "lint": "biome check .",
    "lint:fix": "biome check --write .",
    "format": "biome format --write .",
    "check": "pnpm lint && pnpm typecheck && pnpm test && pnpm build"
  },
  "devDependencies": {
    "@biomejs/biome": "2.5.3",
    "@types/node": "26.1.1",
    "turbo": "2.10.4",
    "typescript": "6.0.3",
    "vitest": "4.1.10"
  }
}
__CF_EOF_069__

mkdir -p "$(dirname 'packages/advertising/package.json')"
cat > 'packages/advertising/package.json' <<'__CF_EOF_070__'
{
  "name": "@communityfoundry/advertising",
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
__CF_EOF_070__

mkdir -p "$(dirname 'packages/advertising/src/index.test.ts')"
cat > 'packages/advertising/src/index.test.ts' <<'__CF_EOF_071__'
import { describe, expect, it } from "vitest";
import { canServeAds } from "./index";

describe("canServeAds", () => {
  it("blocks unapproved Reddit-derived records", () => {
    expect(canServeAds({ monetisationBasis: "reddit-derived-unapproved" })).toBe(false);
  });
});
__CF_EOF_071__

mkdir -p "$(dirname 'packages/advertising/src/index.ts')"
cat > 'packages/advertising/src/index.ts' <<'__CF_EOF_072__'
export type MonetisationBasis =
  | "communityfoundry-original"
  | "creator-authorised"
  | "community-authorised"
  | "reddit-derived-unapproved"
  | "reddit-commercially-approved";

export type ContentRights = { monetisationBasis: MonetisationBasis };

export function canServeAds(rights: ContentRights): boolean {
  return rights.monetisationBasis !== "reddit-derived-unapproved";
}
__CF_EOF_072__

mkdir -p "$(dirname 'packages/advertising/tsconfig.json')"
cat > 'packages/advertising/tsconfig.json' <<'__CF_EOF_073__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": { "types": ["node", "vitest/globals"] },
  "include": ["src/**/*.ts", "src/**/*.tsx"]
}
__CF_EOF_073__

mkdir -p "$(dirname 'packages/community-core/package.json')"
cat > 'packages/community-core/package.json' <<'__CF_EOF_074__'
{
  "name": "@communityfoundry/community-core",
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
__CF_EOF_074__

mkdir -p "$(dirname 'packages/community-core/src/index.ts')"
cat > 'packages/community-core/src/index.ts' <<'__CF_EOF_075__'
export type CommunityModule =
  | "index"
  | "creator-profiles"
  | "competitions"
  | "leaderboards"
  | "verification"
  | "advertising";

export type CommunityDefinition = {
  id: string;
  name: string;
  subreddit: string;
  domain: string;
  modules: readonly CommunityModule[];
  extensions: readonly string[];
};

export const daresGoneWild: CommunityDefinition = {
  id: "dgw",
  name: "Dares Gone Wild",
  subreddit: "daresgonewild",
  domain: "rdaresgonewild.com",
  modules: [
    "index",
    "creator-profiles",
    "competitions",
    "leaderboards",
    "verification",
    "advertising",
  ],
  extensions: ["community-dares", "playbook-dares", "monthly-challenges"],
};
__CF_EOF_075__

mkdir -p "$(dirname 'packages/community-core/tsconfig.json')"
cat > 'packages/community-core/tsconfig.json' <<'__CF_EOF_076__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": { "types": ["node", "vitest/globals"] },
  "include": ["src/**/*.ts", "src/**/*.tsx"]
}
__CF_EOF_076__

mkdir -p "$(dirname 'packages/leaderboards/package.json')"
cat > 'packages/leaderboards/package.json' <<'__CF_EOF_077__'
{
  "name": "@communityfoundry/leaderboards",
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
__CF_EOF_077__

mkdir -p "$(dirname 'packages/leaderboards/src/index.test.ts')"
cat > 'packages/leaderboards/src/index.test.ts' <<'__CF_EOF_078__'
import { describe, expect, it } from "vitest";
import { buildLeaderboard, type ScoreEvent } from "./index";

describe("buildLeaderboard", () => {
  it("builds section totals and a combined ranking", () => {
    const now = new Date();
    const events: ScoreEvent[] = [
      {
        id: "1",
        communityId: "dgw",
        redditUsername: "alice",
        section: "playbook",
        points: 10,
        occurredAt: now,
        ruleSetVersion: 1,
      },
      {
        id: "2",
        communityId: "dgw",
        redditUsername: "bob",
        section: "monthly-challenges",
        points: 20,
        occurredAt: now,
        ruleSetVersion: 1,
      },
    ];

    expect(buildLeaderboard(events)[0]?.redditUsername).toBe("bob");
  });
});
__CF_EOF_078__

mkdir -p "$(dirname 'packages/leaderboards/src/index.ts')"
cat > 'packages/leaderboards/src/index.ts' <<'__CF_EOF_079__'
export type LeaderboardSection = "community-dares" | "playbook" | "monthly-challenges";

export type ScoreEvent = {
  id: string;
  communityId: string;
  redditUsername: string;
  section: LeaderboardSection;
  points: number;
  occurredAt: Date;
  ruleSetVersion: number;
};

export type LeaderboardEntry = {
  redditUsername: string;
  communityDares: number;
  playbook: number;
  monthlyChallenges: number;
  combined: number;
};

export type CombinedWeights = Record<LeaderboardSection, number>;

export const defaultCombinedWeights: CombinedWeights = {
  "community-dares": 1,
  playbook: 1,
  "monthly-challenges": 1,
};

export function buildLeaderboard(
  events: readonly ScoreEvent[],
  weights: CombinedWeights = defaultCombinedWeights,
): LeaderboardEntry[] {
  const entries = new Map<string, LeaderboardEntry>();

  for (const event of events) {
    const current = entries.get(event.redditUsername) ?? {
      redditUsername: event.redditUsername,
      communityDares: 0,
      playbook: 0,
      monthlyChallenges: 0,
      combined: 0,
    };

    if (event.section === "community-dares") current.communityDares += event.points;
    if (event.section === "playbook") current.playbook += event.points;
    if (event.section === "monthly-challenges") current.monthlyChallenges += event.points;

    current.combined =
      current.communityDares * weights["community-dares"] +
      current.playbook * weights.playbook +
      current.monthlyChallenges * weights["monthly-challenges"];

    entries.set(event.redditUsername, current);
  }

  return [...entries.values()].sort((left, right) => right.combined - left.combined);
}
__CF_EOF_079__

mkdir -p "$(dirname 'packages/leaderboards/tsconfig.json')"
cat > 'packages/leaderboards/tsconfig.json' <<'__CF_EOF_080__'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": { "types": ["node", "vitest/globals"] },
  "include": ["src/**/*.ts", "src/**/*.tsx"]
}
__CF_EOF_080__

mkdir -p "$(dirname 'packages/reddit-bridge/package.json')"
cat > 'packages/reddit-bridge/package.json' <<'__CF_EOF_081__'
{
  "name": "@communityfoundry/reddit-bridge",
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
  },
  "dependencies": {
    "zod": "4.4.3"
  }
}
__CF_EOF_081__

mkdir -p "$(dirname 'packages/reddit-bridge/src/index.test.ts')"
cat > 'packages/reddit-bridge/src/index.test.ts' <<'__CF_EOF_082__'
import { describe, expect, it } from "vitest";
import { redditPostEventSchema } from "./index";

describe("redditPostEventSchema", () => {
  it("accepts a valid bridge event", () => {
    const parsed = redditPostEventSchema.safeParse({
      eventId: "event-1",
      installationId: "install-1",
      subredditId: "t5_dgw",
      postId: "t3_post",
      permalink: "/r/daresgonewild/comments/post/example/",
      title: "Playbook #1",
      authorUsername: "creator",
      flair: "Playbook",
      isNsfw: true,
      eventType: "created",
      occurredAt: "2026-07-11T12:00:00.000Z",
    });

    expect(parsed.success).toBe(true);
  });
});
__CF_EOF_082__

