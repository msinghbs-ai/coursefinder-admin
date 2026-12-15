# CSU 029254F: governed withdrawal of receipt 270308, and the staged offshore-campus correction (S1-Build, 15 Dec 2026)

**Authority:** Platform Admin decision of 15 Dec 2026, part D, limited to receipt 270308. The containment option was chosen at 11:2x: "Withdraw now, I monitor".

## Reconfirmed before execution (live, 11:19:19 AEDT; abort on any difference; none found)

| Check | Value |
|---|---|
| Receipt | 270308: `pilot_write_v1`, by D74, `insert`, table `catalogue.course_intakes` |
| Row identity | `89f5087a-b46c-4da6-a770-01e7e468f072`, active, course 029254F (`96b8d49b-ad5e-4b78-aabc-804636e5eb1a`) |
| Date and label | 2027-08-30, "August 30", `campus_id` null |
| Source evidence | `b56a8313`, which prints "Term 3 : August 30, 2027 On Campus Jilin Uni - Finance & Economics" (Jilin only) |
| Receipt payload active | true |
| Manual locks | 0 |
| Other 2027 rows | Session 1 (2027-03-01, active) and Session 2 (2027-07-12, active), kept |

## Execution (11:20:49 AEDT)

`security.d74_receipt_withdraw_v1(array[270308], <reason>, 'S1-Build on Platform Admin approval 15 Dec 2026 (part D, receipt 270308 only)')`, run as `postgres`. The governed route held its fence.

| | |
|---|---|
| Result | `{"ok":true,"asked":1,"withdrawn":1}`, audit event **273126** |
| Before → after | active → **withdrawn** |
| Search | republished: courses 1, `head_advanced` 1, revision 1797294049649 |
| Kept | Session 1 and Session 2 rows active; evidence `b56a8313`; all 10 proofs from that page; queue key 20474 |

## Consumer verification

Signed read-back run 49428220688 (`consumer-readback-uat.yml`, code 029254F, year 2027):

| | |
|---|---|
| Verdict | **PASS** |
| What it compares | The 2027 intake dates: canonical against Website v3 against Zoho v3. The withdrawn 30 Aug date appears on neither consumer |
| Revocation | `uat_keys_left_on` 0 |
| API usage coverage gaps | 0 |

## Readmission

- **Risk:** nothing in the engine yet blocks a later re-read of the page from producing the same unscoped candidate (engine priority 6). The page was re-read on 11, 12 and 14 Dec.
- **Monitoring:** S1-Build checks hourly (a scheduled check-in) and reports any recurrence at once, without withdrawing again unless told to.
- **The other two pages with the same Jilin-only line** (`14a8ce1f`, `8cfd9f85`) have produced no intake row.

## Staged correction (repository only; nothing written to the database)

- **The cause:** qualified **v15** (active is v11) added the generic pattern `(?<month>\w+)\s+(?<day>\d{1,2}),\s+(?<year>{year})`. It is the same class as Curtin's.
- **The correction:** **v16 = v15 `#- '{patterns,intakes,0}'`**. Checksums: v15 `5441d68c337f36d88c93e17773247d26`, v16 `2b2a91dd18351e5e80f595b024098b3e`.
  - v16's intake patterns equal the active v11's exactly.
  - Every other part of the mapping is unchanged.
- **Measured on CSU stored pages (live):** 77 pages carry 172 "Session/Term N : date, 2027" lines. Only 3 are Term lines, and all 3 name only the Jilin partner campus. v11 and v16 match none of them, because "Session N :" and February/July/November only.
- **Not applied** while the mapping-version selection defect remains.
- **The general rule** (a date line naming only offshore or partner campuses is never a general intake) belongs to the shared campus-applicability validation, engine priority 4.
