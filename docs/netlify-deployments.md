# Netlify deployments

Create a separate Netlify project for each deployable application while connecting all projects to the same GitHub repository.

## Common settings

- Repository: `ptekspy/CommunityFoundry`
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
