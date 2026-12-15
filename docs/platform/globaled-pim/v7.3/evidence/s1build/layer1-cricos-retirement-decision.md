# Layer 1 CRICOS retirement: first actionable decision and investigation (S1-Build, 15 Dec 2026 11:35 AEDT)

**Authority:** Platform Admin decision of 15 Dec 2026 (Layer 1 CRICOS retirement and CSU containment). Everything below was read live and read-only. S2-L1 owns reconciliation evidence; COORD-S1 verifies.

## Decision returned: approve run `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a` only

| | |
|---|---|
| Source | CRICOS Providers, Courses and Locations (`b5680d74`; authority Australian Government Department of Education / CRICOS; https://data.gov.au/data/dataset/cricos) |
| Edition read | **1 Dec 2026**: zip evidence `552206b9` (last modified 2026-12-01 00:18) and courses CSV evidence `abd3b6da` (last modified 2026-12-01 08:03, sha256 `abf00680…`) |
| Run | queued 2 Dec 06:34; completed 06:56 (`apply`). Expected 24,917; 0 failed, 0 rejected, 0 conflicted |
| Plan | register 24,917: 59 new, 2,124 changed, 22,734 unchanged, **1,042 departed keys** (md5 `3844fe1554aa6b1a3eca1c97a02cf0e3`) |
| Held because | 1,041 to retire, more than the automatic limit of 499 (2% of the register). The safety control works as designed |
| **Retires now** | **1,041 active Australian courses** (course id md5 `5c38b798eea9ba5872beed672842a3bc`) across **487 providers** |

**Courses retiring, by provider type:**

| Type | Courses |
|---|---:|
| Private VET | 590 |
| University (all open to international students) | 435 |
| TAFE | 9 |
| Higher-education institute | 5 |
| School | 2 |

**Largest providers:**

| Provider | Courses |
|---|---:|
| UTS | 126 |
| Macquarie | 75 |
| Murdoch | 73 |
| VU | 73 |
| Federation | 24 |
| Griffith | 22 |
| UNSW | 22 |
| Australian National Institute of Education | 19 |
| Deakin | 14 |
| Mid City College | 14 |
| Nexgen | 13 |
| Australasia International School | 11 |

**Data on the retiring courses:** all 1,041 hold active fees, 177 hold active intakes, and 3 have open admission keys. **None is Curtin.**

**Providers left with no active course: 11.** They are recorded automatically for review as a closure or merger: Pacific Islands Institute, Redlands College, Mid City College, Australian National Institute of Education, Avalon College Australia, Nexgen Institute, SAIBT/CELUSA, AISHE, Australian Educare College, Platinum Institute Australia, Australasia International School.

**What approval does** (`security.layer1_plan_finish_v1`, forced through `security.admin_layer1_approve_departures_v1`, which needs the signed-in Platform Admin, rank 6):
- **Records:** inserts `pipeline.layer1_course_retirements` (reason "Not in the register as of 02 Dec 2026", evidence, run, approver) and the providers left empty.
- **Marks inactive:** `courses.lifecycle_status` active → inactive, and active CRICOS registrations → inactive. Nothing is deleted.
- **Snapshots:** consumer API before and after, into `pipeline.consumer_api_baselines`.
- **Requests a search refresh.**
- It also reactivates any retired course that reappears as "new" in the same plan. There are none here.

**Exact action:** StudySearch admin › Layer 1 Register (`#layer-1-register`) › CRICOS source › latest run (2 Dec 2026, "1041 courses left the register…") › **Approve retirement**. Use a reason of 300 characters or fewer; the route stores only the first 300. SQL Editor cannot do this, because the route needs your signed-in identity.

**Do not approve the older held run `802d8928` (17 Nov, 701 keys).** All 701 of its keys are also departed in the 2 Dec plan, so none has returned in between. Approving the 2 Dec run covers them. The 17 Nov plan should then be closed as superseded (see D below), not approved.

## Answers to C1–C5

1. **Why the latest completed import is 2 Dec.** The CRICOS source runs on a 30-day verification and ingestion cadence. The last run on 2 Dec passed verification (active 24,917; expired 443; rows 25,360; variance −1.12%, a pass), and the next is scheduled for **1 Jan 2027 06:05 and 06:56**. The schedule status is completed, with 0 consecutive failures.
2. **Is a newer edition available?** It could not be confirmed from the S1-Build workspace: data.gov.au refused the metadata request, and the cached dataset page is out of date. The platform's latest is 1 Dec 2026, and CRICOS normally publishes monthly at the start of the month. **S2-L1:** confirm the current resource `48cacf69…` `last_modified` in a browser. If it is later than 2026-12-01 08:03, a new run supersedes this plan instead (see D below).
3. **Were later imports blocked by the hold?** No. No run for this source has been queued since 2 Dec; the 30-day cadence explains the gap. *Design point:* nothing in the plan or finish code stops a later run while a plan is held, but **nothing supersedes a held plan either**. That is why the 17 Nov plan is still held beside the 2 Dec plan.
4. **Have departed courses returned?**
   - In the authoritative data, nothing is newer than 1 Dec.
   - In the catalogue, no course was created after the plan for a departed code.
   - On providers' own pages, 129 departed codes still appear on 358 pages captured after 1 Dec, mostly private colleges, plus UTS and the Melbourne handbook. These pages are not authoritative and often lag the register. Under the standing requirement this is no reason to retain a course; it is listed for S2-L1's reconciliation.
5. **Full impact:** as above. The full list is reproducible exactly with the query below; its course-id md5 must equal `5c38b798…`.

```sql
with p as (select * from pipeline.layer1_run_plans where run_id='93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a')
select distinct c.id, c.course_code, c.provider_id, c.open_to_international
from catalogue.course_registrations cr join catalogue.courses c on c.id=cr.course_id join catalogue.providers pv on pv.id=c.provider_id
join ref.countries co on co.id=pv.country_id and co.iso_alpha2='AU'
where lower(cr.scheme)='cricos' and upper(cr.registration_code) in (select upper(x) from p, unnest(p.departed_keys) x) and c.lifecycle_status='active';
```

## D. Permanent synchronisation: first findings (design to follow)

- **A held plan does not block later runs. But a later complete edition does not supersede it either**, so stale held plans pile up (17 Nov and 2 Dec).
- **The required correction:** when a newer complete edition's plan is created for the same source, any earlier held plan is closed as `superseded` (recorded, never applied). The new plan computes departures against the current register. Its "new" items reactivate returned registrations through the existing reactivation step. The threshold stays a safety control on the newest plan only.
- **Still to do:** the scheduler and "Needs attention" source classification (required, failed or overdue, manual, paused, obsolete, awaiting configuration). This is next in S1-Build's queue, with S2-L1.
