import { ServiceShell } from "@communityfoundry/ui";

export default function HomePage() {
  return (
    <ServiceShell
      eyebrow="CommunityFoundry service"
      title="Ingestion API"
      description="Health and Reddit bridge event endpoints are available under /api. Persistence and request signing are the next implementation step."
    />
  );
}
