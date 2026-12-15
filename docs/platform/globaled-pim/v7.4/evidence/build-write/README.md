# Build-Write evidence

Synthetic data only; no live rows, pages or credentials. Start with [`TRACE-2026-12-15.md`](TRACE-2026-12-15.md), then [`CORRECTION-2026-12-15.md`](CORRECTION-2026-12-15.md).

- `rebuild/`: how the disposable database is built. Create the role and schema prelude, load Pilot `supabase/live-capture/baseline/` (preamble, `schema.sql`), then replay `supabase/migrations/` with a savepoint per statement and triggers off. The three stubs stand in for hosted extensions.
- `baseline/`: the fixture, one file per case, and the output on main and on #2266. Each case runs in a fresh copy: `fixture.sql`, then the case file.
- `correction/`: the proposed migration and spec (not on a Pilot branch) and their outputs.
- `cases/`: the 500-record, failure, pause, interruption and two-worker cases.
