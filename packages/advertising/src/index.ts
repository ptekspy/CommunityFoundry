export type MonetisationBasis =
  | "communityfoundry-original"
  | "creator-authorised"
  | "community-authorised"
  | "reddit-derived-unapproved"
  | "reddit-commercially-approved";

export type ContentRights = { monetisationBasis: MonetisationBasis };

export function canServeAds(rights: ContentRights): boolean {
  return rights.monetisationBasis !== "reddit-derived-unapproved";
}
