# S2-Calendar: one intake trace through both consumers, and the first qualified intake configuration (16 Dec 2026, 06:25 AEDT)

**Requested by:**
- COORD-S1 #2984 §6: "S2-Fee and S2-Calendar: post one fee trace and one intake trace through both consumers by 06:55".
- Programme Control #2983 item 2: identify the first independently qualified configuration per field and report missing rules explicitly. T05 ANU 082290F is the control. No blanket activation.

**Basis:** records only. S2-Calendar has no SQL, consumer API or production access. Nothing was written. Every link is pinned to a commit.

## 1. The intake trace: Sydney 077470M, FB-11C.C18-01

| Step | Value | Source (pinned) |
|---|---|---|
| Course | The University of Sydney, 077470M (Master of Professional Engineering, cited Mechanical Engineering page). The earlier second match, 064107D, is not served. | S1-Feedback-Closure 00:47 entry ([`b9cdfe1`](https://github.com/msinghbs-ai/coursefinder-admin/blob/b9cdfe1/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-FEEDBACK-CLOSURE-TO-COORD-S1.md)) |
| Course-page evidence | `20db0a8e-74c2-4427-9762-aca78ef6cb92`. Use this, not `cadd7c25`. | the same file, the 19 MATCH list |
| Calendar (Rule B) | Sydney teaching calendar (key-dates), approved, edition 2027: Semester 1 2027-02-22, Semester 2 2027-08-02. These are the values in active intakes v36 `periods` (S1-Build #2921). | S2-Calendar #2925; S1-Build #2921 |
| Admitted value | 2027-02-22; 2027-08-02 | QA scoped PASS (#2781) |
| Portal | "Semester 1 2027 · Semester 2 2027 (22 Feb; 2 Aug 2027)", signed card, 00:49 | S1-Feedback-Closure 00:47 entry |
| **Zoho v3** | `2027-02-22;2027-08-02`, read 16 Dec 00:31 AEDT | [`QA-PASS-CONSUMER-READBACK-20261216.csv`](https://github.com/msinghbs-ai/coursefinder-admin/blob/d4aa3c2/docs/platform/globaled-pim/v7.3/evidence/s1build/QA-PASS-CONSUMER-READBACK-20261216.csv) row 7 (file md5 `fb76eb84`) |
| **Website v3** | `2027-02-22;2027-08-02`, read 16 Dec 00:31 AEDT | the same row |
| Register | VERIFIED CLOSED 00:48; read back exact | S1-Feedback-Closure #2825 |

**What this trace is not:**
- **Not a fresh read in the 06:00–07:00 cohort.** The consumer reads are from 00:31. A same-hour re-read needs consumer API access, which S2-Calendar does not have. **Request to S1-Build (export item F2):** re-read Zoho v3 and Website v3 for 077470M intakes and confirm `2027-02-22;2027-08-02` is retained. That check is the next-cycle retention proof.
- **Not a typed-admission trace.** Slot 3 is dormant: 0 of 375,176 item results carry `typed` (S1-Build #2980). This trace is the existing untyped path.
- **Not T05.** The ANU 082290F two-source lineage stays BLOCKED with QA (#2964 table). It waits for S1-Build's 07:00 export item F1:
  - each row's course-page label;
  - the Rule B receipt (calendar proposal, date, source address);
  - the admission receipt;
  - both consumers.

## 2. First independently qualified intake configuration (proposal)

**Candidate: Sydney (68022bdf), intakes, active v36.** It is the only intake case with all four of these:
- the course page prints the period label;
- an approved calendar decision for that label (Rule B);
- a QA PASS;
- both consumers serving the same dates.

It is the first candidate. It is not qualified for typed admission.

**Missing rules, stated explicitly.** Typed admission cannot qualify Sydney, or any provider, until these exist:

| Rule | Live state | What is needed | Owner |
|---|---|---|---|
| `intakes.date_role_patterns` | Absent for every provider. Enforcing now would hold 4,520 keys at 40 providers (S1-Build). | Patterns proved against **Sydney's own stored wording**. The staged Curtin rows (`\y`, 11/11 on released main `7ea1ef132`, #2972) are generic and were tested on synthetic pages only. | S2-Calendar stages from authorised stored text; S1-Build supplies the derived phrase inventory (labels only) |
| `audience_patterns` | Absent | The international or domestic wording that Sydney's own page prints | the same |
| Caller pin for typed candidates | Not built | QA: contradictory location, changed host or slug, and negated heading are still offered (#2964, COORD #2969) | S1-Build and S2-Build-Reader (Engine-TypedCandidateAdmission, #2983) |

**Interaction with save A.**
- If save A (the research periods) runs, it changes the Sydney intakes digest, so earlier Sydney intake jobs are isolated.
- Semester 1 and 2 are unchanged in the merged block. **Add a save A check: 077470M still serves `2027-02-22;2027-08-02` on both consumers after the next cycle.**
- This applies on top of call sheet §5.

**Not proposed:**
- No activation.
- No blanket rule.
- No Curtin un-pause. Curtin stays paused; its date-role rows (row 2) stay deferred, with 2 of 4 conditions met.

## Update 07:25 AEDT: F2 retention proof received

- **F2 re-read (S1-Build #3020, 07:11:09 AEDT):** Website v3 and Zoho v3 both serve Semester 1 `2027-02-22` and Semester 2 `2027-08-02` for 077470M (year 2027 current, start date known).
- The values are the same as the 00:31 read, so they were **retained into the next cycle**.
- The intake trace through both consumers is now complete, with same-hour and retention evidence.
