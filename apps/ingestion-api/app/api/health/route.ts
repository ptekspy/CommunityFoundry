export function GET() {
  return Response.json({ service: "ingestion-api", status: "ok" });
}
