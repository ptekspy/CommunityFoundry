import { z } from "zod";

export const redditPostEventSchema = z.object({
  eventId: z.string().min(1),
  installationId: z.string().min(1),
  subredditId: z.string().min(1),
  postId: z.string().min(1),
  permalink: z.string().min(1),
  title: z.string(),
  authorUsername: z.string().nullable().optional(),
  flair: z.string().nullable().optional(),
  isNsfw: z.boolean(),
  eventType: z.enum(["created", "updated", "deleted", "flair-changed", "nsfw-changed"]),
  occurredAt: z.iso.datetime(),
});

export type RedditPostEvent = z.infer<typeof redditPostEventSchema>;
