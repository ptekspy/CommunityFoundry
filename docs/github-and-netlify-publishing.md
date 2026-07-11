# GitHub and Netlify publishing

## 1. Create the public repository

Create an empty public repository named `ptekspy/CommunityFoundry`. Do not initialise it with a README, licence, or `.gitignore`, because those files already exist in this scaffold.

From this directory, publish it with GitHub CLI:

```bash
gh repo create ptekspy/CommunityFoundry --public --source=. --remote=origin --push
```

Alternatively, create the empty repository in GitHub, then run:

```bash
git remote add origin git@github.com:ptekspy/CommunityFoundry.git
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
pnpm install --no-frozen-lockfile
pnpm check
```
