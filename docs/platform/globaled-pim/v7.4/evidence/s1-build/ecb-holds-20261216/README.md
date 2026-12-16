# S1-Build evidence for the ECB holds (SS-Programme-Control #3336), 16 Dec 2026

| File | What it shows |
|---|---|
| `s1974-check.mjs` | S2-Build-Reader's `d82/ecb-field-fingerprint-check.mjs`, unchanged, with section 5 added: fee and English proofs without the module's explicitly active version. Run: `node s1974-check.mjs <Pilot checkout without the s1974 migration> <fragment>` beside `d82/cases.mjs`, `equiv.mjs` and `live-bodies.mjs`. |
| `frag-s1974.sql` | The fragment as integrated in Pilot #2279 (S2-Build-Reader's, plus the fail-closed rule). |
| `s1974-check-with-fail-closed.log` | 109 ok, 0 failed. English with no module row is held `mapping_not_active`. Fees with a null active version, with no module row, or read on another version are held (`rules_changed`), never `candidates`. Intakes are unchanged. |
| `s1974-check-fragment-as-given.log` | The same checks on the fragment before the change: 108 ok, 1 failed. English with no module row fell through to equivalence (`equivalence_not_clean`). |
| `s1971-fixture-with-s1966.log` | Pilot #2275 fixture, 10/10 with #2271's part 1 migration applied. Two items are requested; both entries are re-pointed to the new job; both items' inputs are copied; the sibling's existing outcome under the old job is kept. |
| `s1971-fixture-without-s1966.log` | The same fixture, 10/10 without the `requested_fields` column. |

The local PostgreSQL holds the live schema with main's migrations to 20261217171800.

## Added 16 Dec 2026, 19:45 AEDT (SS-Programme-Control #3340)

| File | What it shows |
|---|---|
| `s1971-fixture-13-with-s1966.log`, `s1971-fixture-13-without-s1966.log` | Pilot #2275 fixture at `342f31cf0`: 13/13 each. Cases 11–13 are the failed sibling: its failed item and result (with its error) are kept under the old job; its field intent (`intakes`) and its input follow to the new job; after the lost-answer retry there is one new job, the sibling appears in it once, and no result is recorded under the new job. |
| `s1973-intake-rest-fixture.log` | Pilot #2278 fixture at `154b82cb5`: 8/8. Every "searched" case returns the search's own answer (`jobs`), never an early busy or held return. While rested, a pending intake batch created for the test is still read back (its id is in `checked`). |
| `s1976-extra-candidates-equivalence.log` | Pilot #2281 fixture at `18828a460`: 5/5. It compares the live search (md5 8ef0335e, as a temporary function) with the new one, as found and with duration patterns added. Duration rows are eligible, a completed job drops out alike, and a university without patterns has no duration row alike. The local data is small (52 `fields_v1` jobs). |
