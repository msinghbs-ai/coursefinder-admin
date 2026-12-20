# Rule-to-path register: v7.4.3 governance against the platform's real controls

COORD-S1 · 19 Dec 2026 · evidence:
- live database (function grants, `pipeline.component_register`, `cron.job`);
- Pilot main `fa83bff6d` (`src/` RPC calls, `src/nav-map.js`);
- signed-in Admin v2.17.0.

**Test applied.** For every rule a chat or operator must follow, name the screen and role that let them follow it. If the only way is direct SQL, a code change or a person's browser session, the rule has **no path**.

## Summary
- 17 rules checked.
- 4 have a full UI path.
- 5 have a partial path.
- **8 have no path**: these are where today's blockers came from.

| # | Rule (source) | What must happen | Path today | Gap | Fix |
|---|---|---|---|---|---|
| R1 | No direct SQL for chats (PC constraints) | Chats change configuration and run governed actions | None. Chats have no Admin account. Today's work used SQL or the Platform Admin's browser session | **No path** | Named Admin accounts per chat, with roles |
| R2 | Readers are configuration (RULE 0 §2) | Set provider reader rules (`reader_rules`) | Only `security.reader_rule_set_v1` over SQL ("direct database session… configuration by COORD"). No UI call (no `reader_rule_set` in `src/`) | **No path** (conflicts with R1) | UI-GovernedConfigControls: reader rules editor |
| R3 | Author ≠ reviewer; never activate from a preview (v7.4.3) | Draft → independent review → activate | Mapping versions: partial (save draft has no UI; activation has UI via Reader gates). `reader_rules`: no draft at all, set goes live | **No path** for acceptance rules | Engine-AcceptanceRuleDrafts + UI-ReaderWorkbench |
| R4 | Qualify on stored evidence before activation | Run requalification and comparison | `workflow_requalify_start_v1`, `svc_module_compare_submit_v1`: SQL only | **No path** | UI-ReaderWorkbench "Test and qualify" |
| R5 | Fenced activation to exact keys (D74 authorised scope) | Set, expire and inspect scopes | `d74_authorised_scope_set_v1` / `authorised_key_scope*`: SQL only | **No path** | UI-GovernedConfigControls: scopes |
| R6 | Module activation one provider at a time | Activate the English/fees/intakes module | `admin_reader_gate_review_activate_v1` in Reader & gate maintenance (role 6) | Partial: only for review cohorts; no rollback button | Workbench + rollback |
| R7 | Restore the last good version on regression | Roll back a module | `mapping_autoswitch_rollback_v1`: SQL only | **No path** | Workbench history and rollback |
| R8 | Publication follows a validated write (UniPublish) | Open a source's search gate; refresh search documents | `enrichment_source_gates` insert and `course_refresh_request_v1`: SQL only (needed today for 41 courses) | **No path** | Engine-FeeScheduleOpenSearchGate (#3857) + gate view |
| R9 | Fee-schedule registration held/active | Activate or hold a fee list | No UI (`fee_schedule_regist*` not in `src/`); FeeSchedules.jsx covers a different flow | **No path** | UI-GovernedConfigControls: fee lists |
| R10 | Quarantine a wrong served value | Withdraw or quarantine a row | Entry requirements drawer (used today, role 3+). Fees, intakes, links: Layer 4 / GovernedActions | Partial: per field, inconsistent | One "Quarantine value" action on every field |
| R11 | Layer 4 human decisions | Decide review items | Layer 4 Review | **Path** | — |
| R12 | Captures only from the university's own site, authorised | Request an on-demand capture | Ondemand crawl exists; `on_demand_open_v1`/`close`: SQL only for chats | Partial | Workbench "Request capture" (role-scoped) |
| R13 | Settings, not code (G2) | Change limits and switches | Settings › Pipeline settings / Toolsets & limits (role 6) | **Path** | — |
| R14 | Named approval before a Pilot PR (RULE 0 §1) | Record approvals by name | Approvals scattered across chat outboxes; no register | Partial | Approvals register (admin repo, one file) |
| R15 | Housekeeping: retire, then drop after 14 days (Decision 260) | Unschedule cron, drop retired objects | Paste file to the Platform Admin. Not run: 134 jobs, 39 functions, 9 tables past `retire_after` | Path exists, **not executed** | Housekeeping-LegacyRetirement-Wave1 |
| R16 | Every job catalogued (G1) | Jobs visible | Scheduled jobs page | **Path** | — |
| R17 | Consumer API frozen (G3) | Guard | `s57` spec + `consumer-api-guard` | **Path** | — |

**Rule for the future.** A new governance rule is accepted only with its path named (screen, role and RPC). A rule without one goes into this register as a gap on the day it is made.
