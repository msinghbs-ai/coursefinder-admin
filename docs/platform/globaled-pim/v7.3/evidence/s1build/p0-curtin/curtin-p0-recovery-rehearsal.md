# P0 Curtin intake recovery: manifest and rehearsal (S1-Build, 15 Dec 2026, 10:0x AEDT)

Preparation and rehearsal only, under the Platform Admin's P0 recovery approval (escalation e). Nothing has been changed in production.
The Platform Admin runs the paste.

## Files

| File | md5 | What it is |
|---|---|---|
| `docs/paste/PASTE-CURTIN-P0-INTAKE-RECOVERY.sql` | 3205ac6502e5f285a3df418fe156eb72 | Governed withdrawal and restoration, one transaction |
| `docs/paste/PASTE-CURTIN-P0-INTAKE-RECOVERY-ROLLBACK.sql` | cc033d96301eac6a31edd7d77f52b649 | Exact reversal from the recovery's own audit events |
| `curtin-p0-recovery-manifest.csv` | 9a70e4743d5dab01bae376d2d1fd17b4 | 485 rows: course, CRICOS, row id, receipt, incorrect date, reason, evidence id and URL, restore row, consumer visibility |

## Scope (485 rows across 238 courses; all are active Curtin 2027 intake rows)

| Class | Rows | How the date was located in the course's own stored page text |
|---|---:|---|
| Application window | 299 | Inside the table "Intake / Applications open / Applications close" |
| Event carousel | 185 | An "Upcoming events … Register now" item (for example, 21 January 2027, Undergrad Discovery Day) |
| Other printed | 1 | 088215B, an application-round date |

- **By write type:** 379 D74 inserts and 106 D74 supersedes.
- **Restores:** 104 supersedes replaced the valid row "Semester 2, 19 Jul 2027" (2 of them through a chain of two supersedes), and that row is restored. The other 2 supersedes replaced rows that were themselves wrong (28 Jan, 14 Jan); nothing is restored for them.
- **Out of scope and kept:** 146 active rows whose date is not printed on the page (the valid calendar-derived Semester dates).
- **Visible to consumers today:** Curtin is published. The daily read-back of 14 Dec shows 259 of 259 admitted courses served on Website v3 and Zoho v3, so these rows are served now.
- **Pre-release rows:** of the 485, 273 were written before the 08:30 release (12 Dec 16:37 onwards) and 212 after it. The manifest covers both, because all were written by the same mapping-v29–v31 `dated` pattern. This is broader than the "1 July rows" wording, and needs the Platform Admin's confirmation.

## Live precondition check (read-only, 15 Dec 2026 ~10:00 AEDT)

- 485 rows, id md5 `455f064f2b0fb7ebe3815f9a9e083a0e`. Every row has its D74 receipt (379 insert, 106 supersede).
- 0 manual intake locks on the 238 courses.
- 102 direct restore targets are inactive "Semester 2" 2027-07-19; the 2 chain targets were confirmed separately.
- Curtin is paused. There are 631 active 2027 rows now, and 250 are expected after the paste.

## Rehearsal on the canonical local database

The rehearsal used a disposable copy of `canon_curtin`: the canonical schema plus the Curtin slice from export run 49408947992. The slice holds no audit events, so each of the 485 D74 receipts was reconstructed from the manifest on the disposable copy only, carrying the fields the governed routes read.

| Test | Result |
|---|---|
| Apply | Passed in 1.5 s: 485 withdrawn (379 through `security.d74_receipt_withdraw_v1` in batches of 50; 106 under the governed fence), 104 restored, Curtin active 2027 rows 631 → 250 |
| Independent row diff (all 1,557 intake rows against the untouched copy) | 589 rows changed: exactly the 485 manifest rows and the 104 restores. 0 rows changed outside them. 0 rows deleted, 0 added |
| Audit | 485 withdrawal events and 104 restore events, one per row. 0 fence claims left. 3,098 Curtin proofs kept |
| Rerun | `P0_ALREADY_APPLIED`, nothing changed |
| N1 Curtin not paused | `P0_ABORT`, nothing changed |
| N2 a row's date changed | `P0_ABORT`, nothing changed |
| N3 a row no longer active | `P0_ABORT`, nothing changed |
| N4 manual intake lock added | `P0_ABORT`, nothing changed |
| N5 restore target already active | `P0_ABORT`, nothing changed |
| N6 a receipt missing | `P0_ABORT`, nothing changed |
| N7 one row already withdrawn | `P0_PARTIAL_STATE`, nothing changed |
| First draft (a plpgsql alias defect, now fixed) | Failed mid-paste; the transaction left 0 rows and 0 events changed. This confirms that atomic rollback works |
| Rollback paste on the recovered copy | Passed in 1.2 s. The intake table is byte-identical to the canonical copy (1,557 rows). A rerun gives `P0_RB_ALREADY_APPLIED` |

## After execution

S1-Build reads back:

- canonical rows (250 active and 485 withdrawn);
- the audit counts;
- signed consumer read-back (Website v3 and Zoho v3) for affected courses, with revocation checked after each run;
- the diagnostics.

Curtin stays paused, and its 312 queued keys and proofs stay untouched, until the mapping is corrected and qualified (configuration), the negative regression tests pass, and recovery is verified.
