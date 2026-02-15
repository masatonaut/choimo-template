export default function Home() {
  return (
    <main className="min-h-screen bg-[var(--bg-primary)] text-[var(--text-primary)]">
      <div className="max-w-md mx-auto px-5 py-16 text-center">
        <h1 className="text-4xl font-bold tracking-tight font-[var(--font-outfit)]">
          [APP_NAME]
        </h1>
        <p className="mt-4 text-[var(--text-secondary)]">
          choimo micro-tool template
        </p>
        <p className="mt-8 text-sm text-[var(--text-tertiary)]">
          Edit CLAUDE.md and start building.
        </p>
      </div>
    </main>
  );
}
