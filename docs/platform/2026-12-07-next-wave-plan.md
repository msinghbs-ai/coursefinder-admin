# Next-wave plan v1.0: the roadblocks after the gap plan lands

COORD, 07 Dec 2026 00:10 AEDT. It follows `claude/gap-closure-plan-v1.0-2026-12-07.md`. It is a pre-mortem: for each problem we can expect, the signal that it has started, the response already designed, and who owns it. Live checks behind it were run at 00:05.

## How to read this

The gap plan gets rows flowing. Each wave below is what will break next as volume rises. Every response is assigned now, so no lane waits for a new decision when the signal appears.

## Wave 2: rows start flowing (next 24 to 48 hours)

| # | What will break | Signal | Designed response | Owner |
|---|---|---|---|---|
| W2-1 | **Intakes held because there is no calendar.** Rule B never infers a day from a month, so month-only intakes need the university's 2027 international calendar. Live: only 5 of the 15 target providers checked have a 2027 calendar decision. | D74 intake holds with reason calendar or day missing | A brain class `calendar_missing` with steps official_source_lookup → stored_read → calendar read → qualify. International courses inherit the calendar (charter 4). | BUILD (after B-3) |
| W2-2 | **The 2% field stop trips at scale** and pauses a whole field | The write checker stops a field above 2% invalid | The stop holds only the university and field batch that crossed 2%, not the whole field. The brain opens `hold_rate` with hold_cohort_read to find the shared cause. | DEVC (D-6) |
| W2-3 | **A new value conflicts with an existing admitted value or a manual lock** | A row-level conflict: same course, field and year, different value | Never overwrite a lock. A different value with a newer official page becomes a change event: the old row is kept, the new one is held as "changed on source" with both quotes, and Layer 4 decides when the difference is material. | DEVC (D-7) |
| W2-4 | **Fee units and basis are wrong**: per year, per credit point, per unit or per course, and domestic pages mistaken for international | Fee holds; amounts outside the plausibility range | Plausibility layer 1 bands per level; a unit word must appear in the quote; international_view stays mandatory. | DEVC (inside D-2) |
| W2-5 | **Admitted rows don't reach the website.** The provider's Published switch is off, or the downstream queue doesn't fire | Admitted rows with no consumer receipt | Downstream enqueue on admission (charter 3: Descriptions, AER, Intakes, Scholarships). A daily "admitted but not served" count by provider; publishing stays the Platform Admin's switch. | DEVC (D-8), UI shows the count |
| W2-6 | **Descriptions still fail** ("insufficient verified course facts", 510 of 902) | Description runs fail after facts are admitted | Re-queue descriptions automatically when a course gains a fee, intake or English row. | BUILD (B-6) |
| W2-7 | **New and discontinued courses.** Site maps show 2027 courses not in the catalogue, and catalogue courses no longer offered | Map URLs with no course; courses whose page is gone or not offered in 2027 | New: CRICOS-bound draft to Layer 4. Gone: a held "not offered 2027" flag, never a bulk withdrawal (escalation rule e). | BUILD (B-7) |

## Wave 3: keeping 25,000 courses correct (this week, to 12 Dec)

| # | What will break | Signal | Designed response | Owner |
|---|---|---|---|---|
| W3-1 | **Freshness.** Pages change after admission; only 22 monitors and 55 URLs are watched today | Monitor coverage below the admitted course count | Monitor every admitted course's official page on a cadence setting (G2). A change opens a re-read and a row-level re-check. Cron stays at or below 140 (21 active now) by riding the dispatcher. | DEVC (D-9) |
| W3-2 | **Proof of correctness.** "Correct with evidence" needs an independent check, not the same reader marking its own work | No audit figure on the dashboard | A daily random sample per university and field, re-read fresh and compared with the admitted value. The accuracy rate is published on the Overview; a field under target opens `hold_rate`. | BUILD (B-8), UI shows it |
| W3-3 | **Layer 4 floods** with expanded-title matches, conflicts and new courses | Layer 4 queue grows faster than it is cleared | Group by cause and approve in batches with the evidence shown; phone screens (s121); age alerts. Machine-proven rows never enter Layer 4. | UI (U-4) |
| W3-4 | **Spend drops on 12 Dec** when the cap returns to US$25 and S3 Codex ends | Paid fetch and AI read volume falls | By 11 Dec, a cost-per-admitted-row report. Tier 1 first; Tier 2 only where Tier 1 failed. The Platform Admin decides the post-12 Dec cap with the numbers in front of them. | COORD |
| W3-5 | **The brain doesn't learn.** Lesson candidates pile up and are never promoted | brain_lesson_candidates grows; the same class re-opens | A weekly promotion: a fix that worked 3 or more times becomes a playbook step version with its success test, recorded in the register. | BUILD (B-9) |
| W3-6 | **Old jobs fight new executors** (single-writer domains) | Two writers for the same field; legacy v1 jobs still active | Register each executor's field domain; retire the legacy writer in the same PR (housekeeping, retire_after 14 days). | DEVC (D-10) |
| W3-7 | **Records lag the releases.** CURRENT-STATE, test register and D71 to D75 not recorded | The admin repo's live head differs from the real live head | COORD records each release within the hour; nightly read-back. | COORD |

## Wave 4: beyond Australia and into production (12 Dec onwards)

| # | What will break | Signal | Designed response | Owner |
|---|---|---|---|---|
| W4-1 | **NZ (8 universities) and the 8 Australian university colleges have no modules** | No modules active | The same chain the gap plan builds (website → map → draft → row admit), run as onboarding with no person in the loop | Lane after 12 Dec |
| W4-2 | **Canada can't be scoped.** Provider types are unclassified | Universities can't be counted | Classify from the official provincial and federal registers (registration_row) before onboarding | Lane after 12 Dec |
| W4-3 | **Country rules differ**: currency, intake calendars, English tests, grade scales | Holds on unknown refs | Reference rows added from ref tables (s930), never typed lists | Lane after 12 Dec |
| W4-4 | **Production cut-over** carries the half-built state | Production plan v2.0 gates fail | Freeze the gap-plan executors into the production baseline only when each shows Live on the honest Flow page | COORD with the Platform Admin |
| W4-5 | **S3 ends on 12 Dec** with work open | Open PRs and lanes mid-item | 11 Dec: handover pack per lane (open items, branch, next step); the Platform Admin chooses the next build lanes | COORD |

## Sequencing

1. Each lane finishes its gap-plan items first.
2. Wave 2 items are appended to each lane's list now, in the order above, so they start without waiting.
3. COORD watches for each signal every 30 minutes. When a signal fires early, that item moves to the front of its lane.
4. Wave 3 starts as Wave 2 items close. Wave 4 is planned now and starts after 12 Dec with the Platform Admin's decisions.

7 December 2026, BUILD. B-3a s1719, Pilot #2039. Four calendar_missing steps look up the owned calendar, read its retained bytes, extract edition-specific teaching starts and verify the native Rule B decision. The receipt must match provider, year, approved proposal, source URL and hash. Gaps wait for native approval. Daily discovery and a five-minute mapping and calendar work target share the existing rollup dispatchers. Rehearsal 47658544250 rolled back the migration, and behavioural rehearsal 47658826709 recorded the source lookup and refused conflicting dates and scope. Two local guards passed. Production decisions and costs require a live read-back after deployment.
