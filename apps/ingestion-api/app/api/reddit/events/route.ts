import { redditPostEventSchema } from "@communityfoundry/reddit-bridge";

export async function POST(request: Request) {
  const parsed = redditPostEventSchema.safeParse(await request.json());

  if (!parsed.success) {
    return Response.json({ error: "invalid_event", issues: parsed.error.issues }, { status: 400 });
  }

  return Response.json({ accepted: true, eventId: parsed.data.eventId }, { status: 202 });
}
