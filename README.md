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
