import { describe, expect, it } from "vitest";
import { canServeAds } from "./index";

describe("canServeAds", () => {
  it("blocks unapproved Reddit-derived records", () => {
    expect(canServeAds({ monetisationBasis: "reddit-derived-unapproved" })).toBe(false);
  });
});
