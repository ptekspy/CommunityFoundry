import { daresGoneWild } from "@communityfoundry/community-core";
import { ServiceShell } from "@communityfoundry/ui";

const systems = [
  {
    title: "Community Dares",
    detail: "Requests, acceptances, completions and dare-setter credit.",
  },
  {
    title: "The Playbook",
    detail: "A permanent catalogue with individual completion progress.",
  },
  {
    title: "Monthly Challenges",
    detail: "Time-limited competitions, entries, scoring and winners.",
  },
  {
    title: "Combined Leaderboard",
    detail: "A transparent score ledger across all three systems.",
  },
];

export default function HomePage() {
  return (
    <ServiceShell
      eyebrow="CommunityFoundry · First community"
      title={daresGoneWild.name}
      description="Reddit remains the source for viewing, voting and discussion. This site organises the community into a searchable index and adds purpose-built DGW features."
    >
      <div className="grid gap-4 md:grid-cols-2">
        {systems.map((system) => (
          <article className="rounded-2xl border border-zinc-200 bg-white p-6" key={system.title}>
            <h2 className="text-xl font-semibold text-zinc-950">{system.title}</h2>
            <p className="mt-2 leading-7 text-zinc-600">{system.detail}</p>
          </article>
        ))}
      </div>
    </ServiceShell>
  );
}
