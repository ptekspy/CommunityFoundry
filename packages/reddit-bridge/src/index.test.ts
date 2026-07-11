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
