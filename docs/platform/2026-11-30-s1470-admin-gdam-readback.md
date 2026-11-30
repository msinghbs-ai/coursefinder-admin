# s1470: the s1406 admission read-back in the Data Delivery governed-intake panel

**Lane:** S1-API-Frontend-Delivery. **Instruction:** PC-20261130-1621-ORDERED-OUTCOME (Platform Admin, 30 Nov 2026 16:21 AEDT): "Integrate authorised s1406 readback into existing Admin visibility after confirming the read contract. Distinguish registered modules, receipts, admissions and publication."
**Recorded:** 30 Nov 2026 16:52 AEDT, before merge. **Pilot:** #1813, migration `20261203061000`. **Release state:** in release; the live figures below are read-only reads taken at 16:39 to 16:50 AEDT.

## 1. Read contract (confirmed live, read only)

| Object | Who can run it | Shape |
|---|---|---|
| `security.gdam_admission_readback_v1(p_since, p_native_only)` | Owner only. `anon`, `authenticated` and `service_role` have no execute right. | `jsonb`: `since`, `checked_at`, `native_only`, `receipts`, `stages` (keys `submitter/domain/stage`), `modules` (key, layer, domains, enabled), `traces` (the newest receipts, at most `gdam.readback_sample_rows`, 20). |
| `security.gdam_l1_lineage_check_v1()` | Owner only. | `jsonb`: `ok`, `observations` (current, superseded), `faults`, `duplicate_current`, `sample`. |
| `public.admin_data_intake_status_v1()` | Rank 3 and above, service role. | The existing Admin read of the governed-intake panel. |

A screen cannot call the read-back directly, so the integration goes through the existing Admin read. Held and rejected receipts carry a JSON null `entry_rows` (not an array); the projection counts it as 0.

## 2. What changed

- `public.admin_data_intake_status_v1()` gains one key, `readback`, from the new closed helper `security.gdam_readback_admin_v1()`. The edit is guarded on the live definition (md5 `9d00ff6d…`) and made at one anchor that must occur once. Every earlier key and figure is unchanged.
- `src/GovernedIntake.jsx` draws the key inside the same panel, below the producer line and above the most recent records. It adds no screen, tab, queue, API, setting, job or table, and no consumer API object changes (G3, 75 functions and 48 relations, is checked in the migration post-check).
- The four facts are shown apart:

| Fact | Meaning on screen | Live read, 30 Nov 2026 |
|---|---|---|
| Registered module | A native module the platform has registered | 1: `native-l4-decision` (Layer 4, enabled) |
| Receipt | A submission the platform logged | 31 in all; 0 from a registered native module; 31 structured producer submissions |
| Admission | An active record exists; it can still wait for a Layer 4 decision | 17 (DOT 9, S2-AER 7, S3-AER 1); 16 wait for Layer 4 and 1 has a decision |
| Publication | The provider switch, the course and the consumer document, each with its own status | 0 receipts published: provider switch published, course and document unpublished on all 31 |

## 3. Findings for the owners (read only, no change made)

1. **"Admitted" is an active record, not a decision.** The existing "Admitted" column and the read-back stage both count a machine-proposed row that is active. Sixteen of the 17 still have a pending Layer 4 item. The new block shows the Layer 4 split beside the admitted count; the existing columns were left as they are. Owner for any wording change: S1-Build.
2. **Which layer counts as "published".** The panel's existing column tests the course and the provider; the read-back tests the consumer document (`search.course_documents`). On all 44,743 courses the course status and the document status agree (10 are published in all three places; every other course is unpublished in both), so the two tests give the same answer today. The new block shows the three statuses separately and does not choose. Decision owners: S1-Build and S3.
3. **Collarts publication granularity.** The provider switch is published, and all 139 Collarts courses are unpublished at both course and document level, so none is served. The provider switch is necessary, not sufficient.
4. **Newcastle0100472 (University of Newcastle, Bachelor of Mathematics (Advanced), `4bfb0074`, unpublished).** Row `e40af1f6` (`course_entry_requirements`, kind `general_note`, audience domestic, active) carries `min_entry_score` 95 with basis "base ATAR of 95+". Its quote is a $5,000 scholarship offer ("Starting an eligible undergraduate bachelor degree with a base ATAR of 95+? You could be eligible for a $5,000 scholarship."). The course's own selection ranks (77 and 90) are inactive. When the course is published, `entry.min_scores` would show 95 for domestic students as an entry score. Seven active `general_note` rows hold a `min_entry_score`; all sit on unpublished courses, so no consumer sees them today. The protected correction and the consumer retest stay with S1 and S2-AER, and the separate owner-reported case 095149D is reconciled first.

## 4. Verification

- Rolled-back rehearsal on the live database (Pilot run 46362043621): passed. Probe: 31 receipts, 0 native, 20 listed, Layer 4 16 pending and 1 decided.
- Spec `cf-247-s1470-admin-gdam-readback-contract.spec.mjs` (4 source-contract tests); s1388, s1406, s557, s930 and s42 pass locally. The block was also server-rendered with live-shaped data (all figures and words present; a missing key draws nothing).
- Not done: an authenticated browser check of the new block at 1440 px and 412 px after deploy; it follows the merge. The mocked-browser tests cannot launch a browser in the build sandbox and run in CI.

Replaces: `public.admin_data_intake_status_v1` (one added key). Retires: nothing.
