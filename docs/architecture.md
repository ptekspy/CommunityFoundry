# Architecture

Applications own routes, presentation and community-specific composition. Shared packages own reusable platform capabilities and domain logic.

Each community has a separate Next.js application. `apps/rdaresgonewild` is the first implementation and can diverge freely while consuming shared packages.

`apps/accounts` will become the central identity authority. Users register once, set Reddit usernames and receive personalised leaderboards and completion history across community applications.

The Devvit app is a thin Reddit-side bridge. It forwards minimal metadata and deletion events, exposes moderator actions and executes Reddit-side commands. The external site links indexed records back to Reddit for media, voting and discussion.

NSFW classification, creator adult verification, consent state, age assurance and content rights are platform-level concerns.

CommunityFoundry owns its contextual ad service. Unapproved Reddit-derived records are blocked from advertising by the content-rights model.
