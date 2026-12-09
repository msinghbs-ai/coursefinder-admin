# v7.2 alignment matrix

**Last updated:** 9 Dec 2026 16:45 AEDT (live reads 16:35). Status: LIVE = running by itself with evidence in the last 24 hours; PARTIAL = built but idle, stale, incomplete or waiting on a step; MISSING = planned in v7.2 and not running.

## Summary

| Area | Live | Partial | Missing |
|---|---|---|---|
| A. Engine and university workflow | 8 | 1 | 0 |
| B. Quality and safety controls | 8 | 1 | 0 |
| C. Self-improving loop | 1 | 3 | 1 |
| D. Country chain and maintenance | 1 | 4 | 2 |
| E. Consumers and service levels | 4 | 0 | 2 |
| F. Test cases | 0 | 3 | 0 |
| **Total (39)** | **22** | **12** | **5** |

Movement since 09:40: +2 live (B2/B3 golden pages and drift check, B8 OpenRouter account setting), E2 and E3 closed, D4 scheduled. Pilot main is green; migration head `20261214000100`; active cron jobs 21 of the 140 cap.

## A. Engine and university workflow

| # | Control | Status | Live evidence | Next step | Owner |
|---|---|---|---|---|---|
| A1 | Workflow templates and stages, one dispatcher (D61) | LIVE | 7 templates, 32 stages; workflow-start hourly, workflow-dispatch every 2 min | — | Engine |
| A2 | University settings (adapters) | LIVE | 46 universities with an active mapping version; median 11.5 versions each | 7 universities with none; 10 wrong intake selectors | S2-Dev-B |
| A3 | Autoswitch through the D56 gate | LIVE | Every minute; 53 attempts in 24 h | — | Engine |
| A4 | Requalify reads | LIVE | 364 reads, 76 requalifications in 24 h | — | Engine |
| A5 | D74 governed admission (fees, intakes, English) | LIVE | Every 2 min | Platform-wide items P3, P4, P6 | Engine |
| A6 | GDAM admit cycles with C23 acceptance | PARTIAL | University runs moving (187 done in 24 h), but no admit cycle record since 8 Dec 04:35; D74 admissions record no C23 receipt | Confirm where C23 is recorded for D74 admissions | COORD |
| A7 | Reconciler | LIVE | Every 5 min | — | Engine |
| A8 | Reader dispatch and silent-job sweep | LIVE | Every minute / 5 min | — | Engine |
| A9 | Engine pilot (D63) | LIVE | Hourly | — | Engine |

## B. Quality and safety controls

| # | Control | Status | Live evidence | Next step | Owner |
|---|---|---|---|---|---|
| B1 | Write validator (D44) | LIVE | 333 runs in 24 h; v13 qualified 44/44 | — | Engine |
| B2 | Golden pages | PARTIAL | 95 fee specimens across 21 universities (seeded 9 Dec on match); none for intakes; QUT and Divinity have no course-linked page yet | Intakes specimens; QUT and Divinity once linked | COORD |
| B3 | Weekly drift check | LIVE | Runs inside workflow-start (`module_canary_start_v1`), 3 at a time; 8 PASS; no holds | Repoint Divinity specimen `1072cbf8` before 16 Dec | COORD |
| B4 | Write fences, manual locks, Layer 4 holds win | LIVE | Fences on fees, intakes, AER, scholarships, descriptions | — | Engine |
| B5 | Consumer API guard (G3) | LIVE | Daily | — | Engine |
| B6 | Platform alerts | LIVE | On since 9 Dec 05:31, every 10 min | Owner and action per alert | COORD |
| B7 | Fee plausibility guard | LIVE | Daily | — | Engine |
| B8 | Model gateway: pinned model, no provider data use | LIVE | Per-call deny; OpenRouter account privacy, data policies and data trading off (Platform Admin, 9 Dec 12:56) | — | — |
| B9 | Untrusted page text fenced | LIVE | Spec s811 | — | Engine |

## C. Self-improving loop

| # | Control | Status | Live evidence | Next step | Owner |
|---|---|---|---|---|---|
| C1 | Gap register | LIVE | 1,891 open; 284 opened in 24 h | Triage by kind | COORD and lanes |
| C2 | Hold reasons to rule candidates | PARTIAL | 137 candidates; none since 6 Dec | Check lessons-hold input | COORD |
| C3 | Batch approval of lesson rules | PARTIAL | 0 decisions | Decision card 10 Dec 08:00 | Platform Admin |
| C4 | Recipe library | PARTIAL | 2,391 link and 332 fee recipes; 0 trials; site fingerprints empty on 64 of 65 | See P7 | Engine |
| C5 | AI improvement proposals (D63) | MISSING | 40 open (24 proposed, 16 evaluating), none decided | Decision card 10 Dec 08:00 | Platform Admin |

## D. Country chain and maintenance

| # | Control | Status | Live evidence | Next step | Owner |
|---|---|---|---|---|---|
| D1 | Country pack to Layer 1 to providers to workflows | PARTIAL | Fee profiles AU, NZ, CA; not chained | Template rows; NZ pilot | Engine lane |
| D2 | Entry tables by country and level | PARTIAL | VU, CSU matrix, Federation UG; CQU Nepal no rule key | Own-page tables per university | S1-English-Entry |
| D3 | Monitor-driven refresh (D66) | PARTIAL | 30 subscriptions; last event 6 Dec | Check subscriptions | COORD |
| D4 | Link, page and year-rollover check | PARTIAL | Scheduled daily 08:13 AEDT on the dispatcher (row `link-refresh-daily`, 9 Dec); first run 10 Dec | Read back first run | COORD |
| D5 | Course monitors (D74) | LIVE | 7,506 checked in 24 h | — | Engine |
| D6 | Yearly rollover runbook | MISSING | Not built as data | After D1 | Engine lane |
| D7 | Evidence retention and purge | MISSING | Plan written 7 Dec | Paste file to the Platform Admin, week of 14 Dec | COORD |

## E. Consumers and service levels

| # | Control | Status | Live evidence | Next step | Owner |
|---|---|---|---|---|---|
| E1 | Publish and read-back to Website v3 and Zoho v3 | LIVE | Sync checks every minute | — | Engine |
| E2 | Refresh revisions (change outbox) | LIVE | 443 unacknowledged all superseded by newer acknowledged revisions | — | — |
| E3 | Portal search vectors | LIVE | 34,837 of 34,840 current; 19 failed jobs re-queued and built | — | — |
| E4 | Website reference cache and bundle | LIVE | Every 15 min / hourly | — | Engine |
| E5 | Service and data SLOs with error-budget gates | MISSING | — | After Website v3 go-live (Platform Admin, 9 Dec) | Platform Admin |
| E6 | Change feed for consumers | MISSING | Consumers poll | After Website v3 go-live | Platform Admin |

## F. Test cases

See [TEST-CASES.md](TEST-CASES.md). F1 test set, F2 Graduate Diploma exceptions, F3 C23 acceptance: all PARTIAL.
