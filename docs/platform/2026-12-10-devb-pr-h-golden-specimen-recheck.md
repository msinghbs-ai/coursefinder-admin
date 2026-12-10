# PR H: Golden page specimen re-check, refresh or retire (design note)

- **Lane:** S2-Dev-B.
- **Approval:** APPROVED BY NAME, Platform Admin, 10 Dec 2026 15:28 AEDT (RULE 0), relayed in COORD-20261210-1530-APPROVED-E2.
- **Order:** after PR J (both parts merged, #2177 and #2179). PR K was cancelled.
- **Scope:** my recommended option (A) in DEVB-20261210-019. COORD-S1 did not answer the scope question. This note also covers the points S2 COORD asked me to fold in (S2-20261210-1545-DEVB).

## 1. Why

- A held golden specimen (`pipeline.module_golden_pages`) blocks every fee or intake write of its university.
  - The block is the fence trigger `security.mdg_write_fence_trg_v1`: `GOLDEN_PAGE_HOLD`.
  - A hold clears only when the weekly canary re-reads the specimen and it passes (`security.module_canary_stage_v1`).
- `security.module_canary_start_v1` re-reads a specimen only after `canary.cadence_days` (7, minimum 1) since its last run. So after a configuration fix there is no way to re-read one specimen now.
- There is also no route to replace a specimen's stored copy, or to retire a specimen, and force-release is ruled out.
- What it costs today:
  - **USyd:** 3 held fee specimens. The cause was the fee pattern, which is configuration (DEVB-019 and DEVB-020; draft v24 widens it). They cannot be re-read for up to a week.
  - **UQ:** 3 held specimens wait the same way after their v20 fix (S2 COORD 17:05).

## 2. Three routes, each logged with a reason

Each route writes one `pipeline.admin_control_events` row: area `module_canary`, the action, the specimen, the reason and the actor. The routes are definer functions callable by the service role or the Platform Admin. Holds still clear only on PASS: no route sets `held` false.

1. **Re-check now:** `security.golden_specimen_recheck_v1(specimen, reason, actor)`.
   - Opens one canary run for the named specimen at once, ignoring the cadence. The run and check row are the same as `module_canary_start_v1` makes.
   - Refused when a run for the specimen is still open, or when the specimen is retired.
   - The run is staged by the existing workflow, so the verdict and any hold release come from `module_canary_stage_v1`, unchanged.
2. **Refresh:** `security.golden_specimen_refresh_v1(specimen, evidence, reason, actor)`.
   - Replaces the specimen's copy with a newer stored copy of the same course page, then re-checks it at once (route 1).
   - Refused unless the new copy meets all of these:
     - it is stored (storage path and content hash);
     - it belongs to the same university (`pipeline.evidence_provider_v1`);
     - it is on the university's own host (`security.provider_page_host_v1` = own);
     - it is the same course page as the specimen's copy (`security.d74_same_course_page_v1`);
     - it was captured later;
     - it is not already enrolled for the module and year.
   - The expected values and `held` are not changed. The event records the copy before and after.
   - The reader decides the international view at the re-check. A copy that does not show it fails and stays held.
3. **Retire:** `security.golden_specimen_retire_v1(specimen, reason, actor)`.
   - Allowed only when the specimen's latest completed check failed because its copy is not the international view: actual status `not_international_view`.
   - Sets three new columns on `pipeline.module_golden_pages`: `retired_at`, `retired_reason` and `retired_by`. The row is kept, never deleted.
   - A retired specimen no longer holds writes (the fence trigger reads unretired rows) and is not re-read (canary start and stage skip it).
   - Its raised flag stays as it is. The event records the last check.
   - Re-enrolling the same copy through `public.svc_module_golden_page_v1` clears the retirement and keeps `held`, so a new pass is still needed.

## 3. Engine edits (guarded, exact)

| Function | Change |
|---|---|
| `security.mdg_write_fence_trg_v1` | the golden-hold loop reads only unretired specimens |
| `security.module_canary_start_v1` | skips retired specimens |
| `security.module_canary_stage_v1` | a retired specimen ends its run as `SPECIMEN_RETIRED`, with `held` unchanged and no flag change |
| `public.svc_module_golden_page_v1` | a re-enrolment clears the retirement |

- Each edit is md5-guarded and found exactly once.
- G1: no new job. G2: no new number; the cadence stays a setting. G3: no consumer object.
- Manual locks are untouched, and nothing is dropped.

## 4. The USyd v24 sample gap (S2 COORD)

- **What was reported:** the v24 requalification read fees on 19 of 20 pages but scored 0 pages, because the sample is filed under the provider and not under courses (the same for v19, v21 and v23).
- **Scope:** that is mapping qualification, not golden specimens. H does not change it.
- **What H does:** it records the gap with the evidence. Once v24 is qualified and switched on, S2 COORD can re-check the 3 USyd specimens at once through route 1.
- **If no qualification route can score a provider-filed sample:** the missing route goes to COORD-S1 as one line.

## 5. Tests and release

- Spec `cf-247-s1885-golden-specimen-recheck-contract`: three routes, logged; no route sets `held` false; retire only on a not-international-view check; the four guarded edits.
- Process: rehearsal with a probe that re-checks one USyd specimen (rolled back), then the `live-dry-run` label. Admin first, then Pilot, with automerge.
- After merge, S2 COORD re-checks the USyd and UQ specimens.
