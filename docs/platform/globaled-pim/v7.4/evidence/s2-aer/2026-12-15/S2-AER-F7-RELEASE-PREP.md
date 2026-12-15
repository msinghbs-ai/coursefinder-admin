# F7 narrow release: evidence preparation for the 21 class A IDs (S2-AER)

Authority: Platform Admin "Approve narrow F7 release with checks" (Programme Control 22:38, #2733): only #2721 class A candidates La Trobe 12, Federation 5, CSU 2, VU 2; S1-Build counts active course-level academic entries across **all** courses of each provider; unknown or nonzero stays held; S2-AER prepares stored evidence and T08; provider-wide zero is rechecked immediately before each governed action; no write if the operator cannot recheck. **S2-AER holds no write, SQL, job or Layer 4 authority.** This file is preparation from records only.

## Gate per provider (all must hold before any governed action)

1. S1-Build's whole-provider count of active `catalogue.course_entry_requirements` rows (kind `minimum_grade`, `prior_qualification`, `subject_prerequisite`; audience international or all) is **0**.
2. The operator rechecks that count immediately before the action.
3. The row is evidence-backed from the provider's own stored entry page (source URL, evidence ID, hash).
4. T08 checks pass for the row (below).

## What records already show (no new read)

| Provider | IDs | Records | Governed action it points to |
|---|---:|---|---|
| Charles Sturt | 2 | S1-UniFinder-Recovery 14 Dec 10:54 (signed screens): **49 India rows proposed, none ever approved**; Nepal first appears 7 Dec; stored copy of the university's academic entry page `d228014c77ea7389` (11 Nov). The page's own India minimum: "Completion of the All India Senior School Certificates, where awarded by CBSE and metro state boards. Overall score of 60% in 4 Academic subjects". **Many India proposals are board names with no minimum** ("Higher Secondary Examination,", "India School Certificate (ISC)"); the 7 Dec Nepal proposal reads "a minimum score of 24 or above in the International Baccalaureate" | Layer 4 decision on existing proposals: approve only the row with the printed 60% minimum (T08-a pattern); decline name-only rows (F1 pattern); Nepal needs the page checked before any approval |
| Federation | 5 | COORD-S1 13 Dec: no entry rows; Website v3 India and Nepal resolve to "contact provider". S1-UniFinder-Recovery 14 Dec: source panel "Read / refresh entry requirements now · not asked"; earlier readings 28 Oct to 12 Nov (Zimbabwe, Albania) | Read of the stored entry page through the existing route (not S2-AER's to start), then Layer 4 |
| Victoria University | 2 | COORD-S1 13 Dec: no entry rows; India and Nepal resolve to "contact provider". v7.2 test set: "VU's own country table" | Same as Federation |
| La Trobe | 12 | No record found of an entry-matrix source or reading | Source state needed (AER-X1, S1-Build 07:00) before anything else |

## T08 checks for every candidate row

| Check | Pass condition | Harness case |
|---|---|---|
| Country | `country_code` IN or NP only from the row's own label or board words | T08-a, f, g |
| Qualification | as printed; never a board name standing alone with no minimum | T08-e (F1) |
| Scale and value | printed scale; value only where printed; "out of N" kept in `min_grade` text | T08-c, c2 (F2) |
| No guessed threshold | no number where the page prints none | T08-d |
| Audience | the source is the university's **international** entry page (row audience is not proven per row: F4, F6) | T08-i |
| No masking | provider-wide course-row count 0 at the moment of action | T08-p (F7) |

Receipts, retained values and consumer proof per affected ID are returned by the operator after any action (Programme Control 22:38).
