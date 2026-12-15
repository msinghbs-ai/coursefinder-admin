# Save sheet: tuition-scoped `fees.year_disclaimer_patterns` (COORD-S1 #2907 save 3)

PC-V74-PARALLEL-01 · S2-Fee · 16 Dec 2026. **Operator: S1-Build** (COORD-S1 #2907). Owner of the rows: S2-Fee. Records only.

## Why merge, not overwrite

`security.reader_rule_v1` returns the **provider row**, else the active mapping's `rules.fees.year_disclaimer_patterns`, else the global row (s1801). A new provider row therefore **replaces** any value the provider already gets from its mapping or the global row. The global row is `[]` (s1823 seed), and the only provider row seeded is UQ (`e55396d2…`), which is not in this list.

## Steps per provider (one save each, read back before the next)

1. **Read before:** `security.reader_rule_v1(<provider>, 'fees', 'year_disclaimer_patterns')` and the provider row, if any. Record both in the outbox.
2. **Value to set:** the union of the current effective list and the two patterns below. Order: existing first. No duplicates.
3. **Save:** `security.reader_rule_set_v1('provider', <provider>, 'fees', 'year_disclaimer_patterns', <value>, <reason>)`.
4. **Read back:** `reader_rule_v1` returns exactly `<value>`; the `admin_control_events` row exists with its reverse.
5. **Stop rule:** any mismatch stops the sequence (COORD-S1 #2907).

**Reason text:** `S2-Fee #2821/#2896 (PC-V74-PARALLEL-01, COORD-S1 #2907 save 3): tuition-scoped fee-year notice; refuses a fee year where the page says that year's tuition fees are not published; non-tuition notices kept`

## Providers

| Provider | provider_id | Source of id |
|---|---|---|
| RMIT University | `8e1adb6c-e069-43db-9584-bd054255e702` | S2-Fee worklist provider_id |
| University of the Sunshine Coast | `42ea5eb7-d243-4e4d-a780-22858a090377` | S2-Fee worklist provider_id |
| Griffith University | `36086f5e-9fe0-4878-aa40-1897a7d8cb24` | S2-Fee worklist provider_id |
| James Cook University | `fe6af182-f5ca-4a3c-bfb4-b0773ff1b113` | AER reader status register (most frequent); operator confirms |
| University of Southern Queensland | `551383f9-7732-4588-a843-dd2b97c13f6f` | S2-Fee worklist provider_id |
| USQ Sydney Education Centre | `(operator resolves by name)` | not in S2-Fee evidence |
| The University of Newcastle | `1822b40a-8b13-44dc-8c37-106ae31bb447` | S2-Fee worklist provider_id; optional row |

Newcastle is optional. Its year sources cannot match a notice (S1-Build #2848), so the row only adds a proof-level guard. Include it only if COORD-S1 agrees.

## The two patterns (JSON strings, exactly as tested)

```json
[
  "(?:\\n\\s*|[.:]\\s+|\\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\\s+)fees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y",
  "\\y{year}\\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\\s+){0,2}fees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y"
]
```

## Evidence

| Check | Result |
|---|---|
| Reader and proof at #2266 `183a7af81` | 17 expected, 2 known misses, 0 wrong (`FEE-YEAR-DISCLAIMER-SCOPED-TEST.mjs`) |
| Released Pilot main `8c01f29` | same result, in the same-line layout the reader still returns (`FEE-YEAR-DISCLAIMER-SCOPED-TEST-RELEASED.mjs`) |
| PostgreSQL 16 parity | 17/17 (`FEE-YEAR-DISCLAIMER-SCOPED-PG-PARITY.sql`) |

## Effect and rollback

| Item | Detail |
|---|---|
| Effect | At proof, a fee year whose page prints a "tuition fees for {year} not published" notice is held `TARGET_YEAR_UNPROVED`. Stored values are not changed. The rule changes no mapping module block, so earlier jobs are **not** isolated by this save (COORD-S1 #2907 §1) |
| Rollback | Set each provider row back to its read-before value, or `null` to retire a row that did not exist before |
