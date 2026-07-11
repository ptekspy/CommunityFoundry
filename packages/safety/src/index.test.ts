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
