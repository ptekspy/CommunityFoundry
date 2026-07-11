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
