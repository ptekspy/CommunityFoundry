import type { ReactNode } from "react";

type ServiceShellProps = {
  eyebrow: string;
  title: string;
  description: string;
  children?: ReactNode;
};

export function ServiceShell({ eyebrow, title, description, children }: ServiceShellProps) {
  return (
    <main className="mx-auto flex min-h-screen max-w-6xl flex-col justify-center px-6 py-20">
      <p className="mb-4 text-sm font-semibold uppercase tracking-[0.22em] text-zinc-500">
        {eyebrow}
      </p>
      <h1 className="max-w-4xl text-5xl font-semibold tracking-tight text-zinc-950 sm:text-7xl">
        {title}
      </h1>
      <p className="mt-6 max-w-2xl text-lg leading-8 text-zinc-600">{description}</p>
      {children ? <div className="mt-12">{children}</div> : null}
    </main>
  );
}
