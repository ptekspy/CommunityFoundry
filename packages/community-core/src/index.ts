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
