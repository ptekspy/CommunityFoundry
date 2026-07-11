export type ContentRating =
  | "safe"
  | "suggestive"
  | "nudity"
  | "explicit"
  | "restricted"
  | "blocked";

export type SafetyAssessment = {
  contentRating: ContentRating;
  creatorVerifiedAdult: boolean;
  consentConfirmed: boolean;
  classificationConfidence?: number;
};

export function requiresHumanReview(assessment: SafetyAssessment): boolean {
  if (!assessment.creatorVerifiedAdult || !assessment.consentConfirmed) return true;
  if (assessment.contentRating === "restricted" || assessment.contentRating === "blocked") {
    return true;
  }
  return (assessment.classificationConfidence ?? 0) < 0.9;
}
