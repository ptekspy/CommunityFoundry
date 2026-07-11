import { canServeAds, type MonetisationBasis } from "@communityfoundry/advertising";

export async function POST(request: Request) {
  const body = (await request.json()) as {
    placement?: string;
    monetisationBasis?: MonetisationBasis;
  };

  if (!body.placement || !body.monetisationBasis) {
    return Response.json({ error: "invalid_request" }, { status: 400 });
  }

  if (!canServeAds({ monetisationBasis: body.monetisationBasis })) {
    return Response.json({ decision: "no-fill", reason: "content-rights" });
  }

  return Response.json({ decision: "no-fill", reason: "no-active-campaign" });
}
