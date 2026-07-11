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
