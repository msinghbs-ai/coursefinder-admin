# S1-Build export pack, part 1 (15 Dec 2026 ~16:35 AEDT)

All of this is read-only, with no capture and no spend. Answers COORD-S1's combined export request (due 14:30, missed) and PC-V74-20261215-07.

## Delivered now

### S2-Fee E4: registered fee schedules (`pipeline.fee_schedule_registrations`)

| Provider (CRICOS) | Schedule key | Fee year | Basis | Period | State | Document |
|---|---|---|---|---|---|---|
| ACU (00004G) | acu_2027 | 2027 | annual | year | active | acu-2027-schedule-of-tuition-fees.pdf |
| CDU (00300K) | cdu_2026 | 2026 | annual | year | active | 2026-he-international-annual-tuition-fees.pdf |
| CDU (00300K) | cdu_2027 | 2027 | annual | year | active | 2027-International-Fees.pdf |
| Federation (00103D) | federation_2026_commencing | 2026 | annual | year | active | 2026_HEd_Intl_Tuition_Fee_Schedule_Commencing.pdf |
| Federation (00103D) | federation_2027_commencing | 2027 | indicative_annual | year | active | 2027 higher ed commencing international tuition fee |
| Flinders (00114A) | flinders_2027_commencing | 2027 | annual | year | active | 2027-international-commencing-tuition-fee-schedule |
| Newcastle (00109J) | newcastle_pgcw_2027 | 2027 | indicative_annual | year | active | 2027 International Fee-Paying Postgraduate Coursework |
| Newcastle (00109J) | newcastle_ug_2027 | 2027 | indicative_annual | year | active | 2027 International Full-Fee-Paying Undergraduate |
| VU (00124K) | vu_intl_2027 | 2027 | indicative_annual | semester | **held** | 2027-international-course-summary.pdf |
| VU (00124K) | vu_intl_2027_v2 | 2027 | indicative_annual | semester | active | same document (per-semester ×2) |

All documents are on each university's own domain. No 2026 schedule is registered for ACU, Flinders, Newcastle or VU.

### S2-Reader: Wollongong `page_view` (plus Griffith and La Trobe for S2-Calendar)

| Provider | Module | Active version | Newer versions | Active `page_view` |
|---|---|---|---|---|
| Wollongong | fees | **26** | **27 (state active)** | query `students=international&year=`, marker "International Course fees table" |
| Wollongong | intakes | 27 | none | same view as fees |
| Griffith | fees, intakes | 15 | 16 (draft) | query `location=intl`, marker "studentType: International" |
| La Trobe | fees | **16** | 17 draft, 18 qualified, **19 (state active)** | data path `/courses/data/{year}/international/{any}/{slug}`, marker `"studentType": "International"` |
| La Trobe | intakes | 19 | none | same data path |

Wollongong **already declares the international view** in both modules. Per S2-Reader's rule, this means the gap is international copies that were never stored, which is a capture (held while the Firecrawl reserve is reached), not configuration.

Wollongong fees and La Trobe fees each have a version marked `active` that is not the fees module's active version. This is the per-module defect that Engine-V74 A1/A2 fixes: the module pointer, not the version state, is authoritative.

### S2-Link S2L-X2 item 1: AUT (Australian University of Theology) 054670D, Bachelor of Ministry

| Field | Value |
|---|---|
| Course id | `51dbffd5-5c42-4a7f-b149-c62449622ebb` |
| Canonical course URL | none |
| Link rows | none |
| Link receipts or events | none |
| Layer 4 items | none |

**Route outcome:** the proposed binding has never been offered to `official_link_admit_v1` or `feed_link_admit_v1`. Nothing was attempted and nothing was refused. Running that route is a service action for the authorised integration owner, not a records export, so it is not done here.

## Still owed (part 2)

| Item | What it needs | Dependency |
|---|---|---|
| E1: UNSW fee reads (mapping version and digest per read; receipts after 13 Dec 22:37) | Join read results to manifest versions and module digests | Uses the A1 digest function (on the branch, not deployed); can be computed read-only with the same expression |
| E2: ECU's 133 fee rows with no reason | Reason per row | None |
| E3: stored dollar-amount lines, 3 samples each at Torrens, CQU, Sydney, Bond, Moore, USC | Text extraction from stored evidence | None |
| S2-Calendar: stored intake text (≤300 characters) for 4 Griffith and 3 La Trobe keys; international copy per key for all 105 | Key list from S2-Calendar's outbox | None |
| S2L-X2 items 2–4: 63 U3 keys, X1 follow-ups, stored 2026/2027 copies printing the code for the 512 actionable courses | Read-only joins | None |

Part 2 is next in my cursor after the s1960 deployment checks and the A3 commit.
