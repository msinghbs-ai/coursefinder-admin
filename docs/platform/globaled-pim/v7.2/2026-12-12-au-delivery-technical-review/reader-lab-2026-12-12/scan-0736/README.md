Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 (configured) / Not exposed  
Assignment: Reconcile the 07:36 report and identify the fastest evidenced route to three fields for every active Australian course.

# AU course delivery · 13 December 2026

**First measure the number of courses with an official link, a 2027 international fee and a dated 2027 intake together.** Report exceptions separately. [Claude handover](COORD-S1.md) · [All-course work list](course-list.sql) · [98 provider and field priorities](provider-priorities.csv).

## The ten-minute scan undercounts delivery

The reported 12 equals one bulk fee route. The 07:25 [COORD-S1 result](../au-2027-readers/batch-03/COORD-S1-RESULT.md) describes the admission restriction. No observed receipt here is attributed to the monitor. The recurring prompt itself was unavailable. The scheduled writers continue independently.

Between midnight and 07:36 AEDT, the two routes produced **109 receipts on 101 courses**, all matched against active rows at recheck. There were 105 distinct course and field combinations. The [query](receipts.sql) checks the actual D74 write events and the bulk admissions separately. It uses a fixed time window. [Observed results](receipts.csv).

| Route | 2027 fees | Dated intakes | English |
|---|---:|---:|---:|
| Bulk admission | 12 | — | — |
| D74 inserts | 37 | 37 | 0 |
| D74 replacements | 2 | 18 | 3 |

Of the 51 fee receipts, 45 had no earlier 2027 international provider tuition row before midnight. This is a history check, not proof of fee correctness. Four bulk fees had prior records including the two [ANU repeats](../au-2027-readers/batch-04/anu/README.md). The D74 fee replacements include SAE 105478M. Neither the gross 109 nor the 45 measures newly completed courses. The 37 intake inserts cover 33 courses.

**The last 15 minutes contained three Curtin intake writes at 07:27:19.** Inserts on 0100027 and 118499K for 21 January 2027, plus a replacement on 107625M for 1 July 2027. Receipts 217231–217233. All three dates, evidence references and campus values matched active records. A field ledger can update its last check time while retaining an older result. Count by receipt time, then read back. This review did not test Website or Zoho.

## AU delivery baseline at 07:49:57 AEDT

[Single-snapshot SELECT](coverage.sql) · [Cohorts](coverage.csv) · [One missing](one-missing.csv) · [Mapping coverage](modules.csv)

| Active Australian registrations | Present | Missing |
|---|---:|---:|
| Official course link | 18,204 | 7,545 |
| 2027 provider tuition | 6,233 | 19,516 |
| Dated 2027 start | 6,480 | 19,269 |
| All three together | 4,832 | 20,917 |

All 25,749 active Australian course IDs across 1,550 providers remain in the denominator. This includes 71 without confirmed international availability and 18 at providers outside active status. Check those scopes separately, with no domestic substitution. One field is missing on 2,914 courses, two on 10,593 and all three on 7,410. Counts are a snapshot while the engine runs.

- **Link** means a current active official course URL with international or unspecified audience. A bound coverage page alone is insufficient. An unspecified link audience never proves a fee or intake applies internationally.
- **Tuition** means active positive international provider tuition in AUD for 2027 with basis and evidence reference. Preserve all other editions. No CRICOS total substitution.
- **Intake** means at least one active, evidence-linked start date in 2027 with matching intake year. One start does not prove all terms or campuses are covered.
- **Presence is provisional.** The 4,832 include 29 SAE cases and three ANU cases under review. The stricter diagnostic leaves 4,168 after additionally requiring exact link and bound URL equality, a stored pointer with hash, active provider, international course scope and no known Batch 04 fee dispute. Neither measure certifies correctness or publication. Equivalent URLs can differ. Check the registration and current source before release.

## Where to work first

1. Of the 2,914 with one gap, 1,637 need fees, 1,272 need dates and five need links. **2,880 have stored evidence pointers and hashes**. 2,083 already have a field hold and 103 are protected or pending. These overlap. A stored page does not prove it has the field.
2. **UNSW fees 442, Melbourne dates 241, Flinders dates 155 and ECU fees 149** are the largest groups. [Stored results](fee-readers.csv) show 429 UNSW no-matches and 13 without a matching successful read. All 149 ECU results lack a fee pattern. [Previous review](../au-2027-readers/batch-02/README.md) found no usable year-specific amount on the tested pages. Require a changed input, especially an applicable official fee schedule or better source view. Avoid repeating the existing reads.
3. The [narrow screen](screen.sql) found 416 with stored evidence, no row in the 2027 field ledger, no matching lock or pending item and suitable provider and course scope. [First blocking reasons](screen.csv) include 260 without an active module on that path, 61 without exact primary code, 42 with version drift or missing build, 27 requiring link comparison, 12 with earlier decisions, 12 with unknown or different rules and two requiring individual link review. No automatic release is supported. This is a conservative planning filter. Existing alternate proof routes still need individual assessment.
4. [Five missing links](link-cases.csv) include Federation 104808F with returned code 118376K and Macquarie 021498F with no primary code. Three have no bound copy. No link transfer from a sibling course.
5. Beyond universities and university colleges, 13,673 active courses have no provider fee or intake version in this mapping table. Other sources and pathways exist. Use provider-level schedules, explicit applicability and individual exceptions for scale. Keep providers without a usable stored source visible.

[Inspect in groups of 25](inspect.sql) · [Link query](link-cases.sql) · [Fee query](fee-readers.sql). Both cursor queries returned 25 rows on the first page. Each query sees current state. Resume using the final tuple and reconcile changes separately. Build confirmed at review was `8932310b5ecc`. No live job or setting changed, no new acquisition, no admission by this review, no CI. Master Plan §3b. RM0. 

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 (configured) / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Reconcile the two routes and review the one-field priorities using stored evidence only.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 13 Dec 2026, 07:52 AEDT
