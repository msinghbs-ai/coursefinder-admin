# Data gap reporting and Pilot Admin continuity

PC-V73-20261214-03 · 14 Dec 2026 · Design v7.3.1 · [Interactive mockup](reports-catalogue-v7.3.1.html) with fictional data only. The mockup demonstrates states and navigation. It has no production connection. Scope and release decisions are recorded in the Programme Control outbox.

## What exists at Pilot #2244

- [Counsellor reports](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/src/ui-v1/FeedbackReport.jsx) submit course feedback and list own reports with All, Open, Fixed and Not changed. [Layer 4](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/src/ReportedIssues.jsx) has a separate reported issues panel. [s1281](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/supabase/migrations/20261130054500_cf247_s1281_reported_issues_r1_backend.sql) provides reporter reads, retry and open-report checks, and catalogue plus consumer verification. [s1285](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/supabase/migrations/20261130060000_cf247_s1285_reported_issues_r3_layer4_view.sql) brings origins into a read view. Preserve separate origin decision authority.
- [New Admin Requests](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/admin/src/screens/Requests.jsx) expects C15 admin_inbox_v1 and admin_inbox_act_v1. [Actions](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/admin/src/lib/inboxView.js) include manual duplicate, decline and reopen. No Hold option. Repository search found no definitions for these two names. Verify authorised deployment evidence before implementing any missing adapter. Comments do not prove notifications work.
- [Screen list](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/admin/src/lib/screens.js) compared with [component routing](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/admin/src/screens/Shell.jsx) yields 20 of 39 registered destinations with a component. None of the eight Catalogue destinations has one. This is broader than the prior twelve journeys. No signed-in production acceptance claimed.

## UI-ReportedDataGapsInbox

Extend the existing reports and Layer 4 workflow. Preserve report IDs, history and unresolved decisions. No parallel ticket store, polling cron or bulk closure of the separate feedback spreadsheet.

1. Provide Report a data gap beside each permitted field and from search, details and empty results across Portal, Pilot Admin and new Admin. Provide My reports and unread counts in each shell. Preserve existing Website and Zoho contracts. Identify external client integration gaps separately before changes. Capture origin, displayed revision, record identity, audience, year, campus, field, missing/wrong/outdated, optional source and note. Support course, provider and scholarship contexts. Unbound items require triage.
2. Notify Platform Admin in-app on receipt with a link, count and age. Distinguish reports, unique users, distinct cases and unread updates. Filter by status, user, owner, origin, field and age. Show Open, In progress, Hold with reason and review date, and Closed with outcome. Record assignment, public reply, private note, reporter follow-up and reopen. Preserve awaiting-input, declined and duplicate meanings. Enforce permissions server-side. Reporters see only their messages and safe case updates, never other reporters or internal notes.
3. Separate retry idempotency from shared cases. Under concurrency link identical issue, entity, field, campus, audience, edition, relevant qualification, affected surface and observed fault within authorised visibility boundaries. Retain each distinct reporter subscription. Never group conflicting corrections or unknown identities automatically. Allow audited split and merge. A changed revision requires re-evaluation.
4. Publish a single durable event per transition to each entitled recipient through existing notification mechanisms. Send email only under existing preference and authority. Recover missed updates on reconnect and retry without duplication. A repeated report of a verified fix returns that outcome only after current evidence and the reporter's own display still pass. Otherwise reopen or triage it.
5. Resolve linked reports automatically only when the correction is supported, canonical data matches where applicable and each affected user-facing surface shows the correction. Partial success leaves other reports open. A job launch, elapsed time, duplicate count, unrelated change or new value alone cannot close a case. Honour locks, protected holds and Layer 4.
6. Signed tests with two reporters, an unrelated user and an administrator must cover concurrent repeats, distinct years and campuses, private notes, Hold, reply, reconnect, failed verification, regression and successful closure. Use row 52 as the card/detail mismatch test and 359/707 as unsupported-source negatives. Do not edit those records for a test.

## UI-AdminCatalogueOperationsParity

Keep Pilot Admin maintained and available. Preserve existing URLs, permissions, actions, audit and saved views. First provide working role-checked links back to matching current screens while building native replacements. Clearly identify any unavailable destination. A link is interim access only. Do not retire Pilot Admin.

| Group | Destinations without a component |
|---|---|
| Catalogue | Courses, Providers, Provider contacts, Scholarships, Entry requirements, Rankings & statistics, Destination data, Reference data |
| Other | Sources & editions, Routes & builds, Countries, Evidence, Human edits, Consumers & API, AI routes, Owners & approvals, Settings, Go-live checklist, Guides |

For every destination compare the current Pilot route, roles, list and detail, filters, paging, actions, source evidence, audit, report links, deep links and recovery from errors against the replacement. Record missing operations on the other 20 mounted screens too. Reuse existing services and permission checks. Verify C6 against deployed contracts before proposing shared changes. Never expose privileged controls via a fallback.

## Release and return

S1-Build owns implementation and governed deployment under Pilot rule 0 and Master Plan §3b. Keep the existing release and independent QA gates. Return exact PR, deployed revision, role and route matrix, 1440 and 412 px signed tests, case timeline and notification receipts with sensitive data removed, regressions, rollback proof and residual holds. COORD-S1 reconciles dependencies. Feedback Closure independently verifies original requirements. No new spending, jobs, permission grants, external communications or altered publication policy.
