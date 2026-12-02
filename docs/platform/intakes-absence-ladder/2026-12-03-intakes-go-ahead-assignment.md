# S1-Build: intakes go ahead (no Platform Admin calendar approvals needed; fetch, read and fill)

**Calling chat:** SS-Pilot (Platform Admin, Mandeep) · **Agent:** Claude Opus 5.5 (effort not exposed) · **Issued:** 03 Dec 2026, 06:45 AEDT
**Passing to:** S1-Build (sole engineering and release writer) · **Return to:** SS-Pilot / SS-Programme-Control (M3)
All mandates and guardrails of `2026-12-03-overnight-fees-intakes-build.md` apply (Firecrawl uncapped until 8 Dec under D1; AI US$30/day under D2).

## 1. Platform Admin direction (3 Dec 06:31)

- **Calendar holds are not Platform Admin decisions.** Go ahead: where a calendar is missing, wrong or old, **find and fetch the provider's official calendar** (page or PDF), read it, re-qualify it and fill the dates.
- **The intake jobs are already on.** They run but don't fill. Nothing needs "switching on". The task is to make them **produce**.
- **D6 (v7.1 capability switches) must not block or delay the existing intake and fee lanes.** It applies only to the new Governor admission path.

## 2. Live facts (SS-Pilot read-only, 06:35)

**Filled in the last 24 h:** 32 events across 13 courses (calendar-v3 10, page-date 12, nearest-start 10), all **before 11:26 on 2 Dec**. Since then there have been zero fills: 1,272 skipped and 373 nothing-new runs of `calendar-v3`.

**Why the date planner skipped (24 h, distinct courses):**

| Skip reason | Courses | What fixes it |
|---|---|---|
| Course page names no study period (month only) | **498** | Capture the course page's intake section (Track C), **and** run the existing provider-specific Rule B qualification for every provider with an approved current or next calendar |
| Named period does not start in this month | 126 | Re-check against the right edition or campus calendar; capture the course page |
| Page not proved to be the course's own (E16 refuse or unproven) / page refused | 49 | Identity gate on fresh capture; Layer 4 only if it still fails |
| Course page prints a **past** date (page date not admitted) | about 26 | Fresh 2027 capture of the course page |
| No stored reading of the intake wording | 19 | Capture and read |
| Later-year start in another month, research degree, no main-teaching start, other | about 30 | Correct hold. Keep it unless new evidence arrives |

**Calendar decisions held (2026/2027, not withdrawn):**

| Reason | Decisions / providers | Action (no Platform Admin approval needed) |
|---|---|---|
| too_few_starts | 29 / 18 | Wrong or partial page: **find and fetch the full official academic calendar / key dates (2027)**, read, re-qualify |
| blocked_word | 20 / 12 | Rule hit: check each against its quote. A false positive is fixed in the rule, with a regression test (no blanket relaxation). A true hit becomes terminal with a reason |
| scope_check_families / series | 17 / 9 | Resolve scope from the calendar's own headings (level, campus, study mode); fix the reader where it misses scope |
| excluded_by_calendar_scope | 14 / 8 | Keep if correctly out of scope; otherwise find the main-teaching calendar |
| adds_no_new_value | 24 / 18 | **Terminal, nothing to do** (it adds nothing) |
| platform_admin_rejected_address | 16 / 10 | **Respect the rejection.** Find another official source on the provider's own site |
| non_main_period, not_a_calendar_page, host_not_provider_website | 11 / about 7 | Find and fetch the provider's own main-teaching calendar |
| contradicts_approved / hand_set calendar, rejected_or_withdrawn_value | 6 / 4 | **Only these** go on the Platform Admin list (genuine conflict with a person's decision) |

## 3. Work (start now; one bundled PR where code is needed; merge on green; production verdict within 10 minutes)

**3.1 Calendar recovery run.** Platform-run, through existing lanes, with a Run now from Scheduled jobs. For every provider with a held calendar (above) **and** every provider with undated active intakes but no approved current or next calendar:
1. **Find:** the provider's own "academic calendar / key dates / term dates / teaching periods" page or PDF for **2027** (and 2026 where still current). Use the existing calendar discovery (`provider_fact_sources kind='intake_calendar'`, central-find / provider-facts lanes); Firecrawl map or search on the provider's domain is allowed under D1.
2. **Fetch:** Firecrawl (PDFs parsed by Firecrawl; container only for binary PDFs Firecrawl can't read, which is a decision). Store the evidence with its hash; reuse any unchanged copy.
3. **Read and qualify** with the existing calendar reader and qualifier (current rules). Approval by rule is **already on**, so a passing calendar is approved automatically. A failing calendar gets its typed reason, and the next source is tried (at most 3 sources per provider per cycle, then held with reason and owner).
4. **Plan and apply:** `intake_dates_plan_v3` → `intake_dates_apply_v1`. New dates are new dated rows; nothing is overwritten; same-month rule; no next-start guessing.

**3.2 Month-only intakes (498 courses).** Run the **existing** provider-specific Rule B qualification test for every provider that now has an approved current or next main-teaching calendar. Admit dates only for providers that pass it unchanged. `intake_dates.month_unique_match` stays **0** (no global month inference). Report the providers added to the Rule B register.

**3.3 Course pages for intake wording and past dates.** In the Track C capture order, put **intake-gap courses first** (the 498 month-only, the 126 period mismatches, the about 26 past-date pages, the 19 without stored wording). The intake section is read from the fresh capture: named period, start date, campus, year.

**3.4 Make the jobs prove they produce.** Add to Data Delivery › Intakes and Lane funnels, for each intake lane:
- runs
- items examined
- **filled**
- skipped by reason
- last productive run

A lane with due work and **zero fills over 2 cycles** raises a DR-19 alert with its top skip reason. No more "succeeded" with nothing filled shown as healthy.

## 4. Acceptance and reporting

- **Governed Run now** on a bounded cohort of providers with held `too_few_starts` / `not_a_calendar_page` calendars → **PASS** when at least one provider's 2027 calendar is fetched, approved by rule and fills dated intakes for its courses (before/after course IDs, evidence ID and hash, Website/Zoho/Portal read-back).
- **Baseline:** exact-date courses 3,408 / 36,163 (international-open 3,385 / 31,679). Report net new, the Rule B providers added, calendars recovered by reason, and holds left by reason.
- **Platform Admin list contains ONLY:** contradictions with approved or hand-set calendars, rejected-value conflicts, and container (binary PDF) runs. Everything else is resolved or held with a typed reason and owner, without asking.
- Records: release entry, the four runsheet files appended identically, TEST-REGISTER.md, design decisions ("calendar holds are engineering, not Platform Admin decisions; only conflicts with a person's decision escalate"; "D6 does not gate existing lanes"), component register, M3 checkpoint.

**HANDOVER**
- **Calling chat:** Platform Admin, SS-Pilot
- **Responding chat:** SS-Pilot
- **Actual agent/model/effort:** Claude / Opus 5.5 / not exposed
- **Next destination:** S1-Build
- **Required action:** §3.1–3.4 now; first verdict within the hour
- **Return to:** SS-Pilot / SS-Programme-Control
- **Finished:** 03 Dec 2026, 06:45 AEDT

**Next Actions**
- Check my M3 Chats document for the latest instructions, execute them, record outcomes and continue eligible work.
- Post the first calendar recovery verdict (providers fetched, approved by rule, courses dated).
- Post the per-lane "filled vs skipped" figures once they're in Data Delivery.
