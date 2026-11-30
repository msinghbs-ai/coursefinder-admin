# AER Layer 4 lineage evidence pack: 17 proposed intake items (1 Dec 2026)

S1-Build, PC-20261201-PROMPT-CLOSURE and the Platform Admin instruction of 1 Dec 2026 07:29 AEDT (Task 3). This was produced by one read-only query, run at 07:50 AEDT on project `fxcwkweaxjtknorudmwp`. Nothing was changed.

Every item is an AER (`domain = aer`) structured intake item with `status = proposed`.

- Each item links one canonical row in `catalogue.course_entry_requirements`. All 17 canonical rows are `active`.
- Each item links one Layer 4 item: `field_code = course_entry_first_read`, decided by the Platform Admin.
- `source_hash` is the SHA-256 of the stored evidence artifact (`pipeline.evidence_artifacts`) that the canonical row cites.
- `partial` means the admission gate `aer-course-partial-v1` (s983) found that the read dropped a printed requirement, so the read is incomplete. Approving it admits the read as it stands; rejecting it asks for a corrected read.

## Result

1 item is approved (Gordon 112035B; only its intake status still said `proposed`). 16 are pending. 3 of them (061294J, 084268K, 070333K) carry no partial-admission marker on their row. The approval gate still holds them as incomplete (E13), so all 16 stay held. See the decision record below.

| # | Course | intake_id | canonical_row_id | source_hash (SHA-256, first 16) | l4_id | l4_status | partial | created_at (UTC) | writer_actor | batch |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 112035B Gordon | 21e6fb4e-b94a-4813-bcb2-a01898432b47 | 2b3b3c5d-72a1-41dc-998f-5d9d4946b1d9 | 3c396deaf187609 | 4704ab20-76fc-4aa7-a2a3-7a35e4c8cb7b | approved | no | 2026-11-29 00:45:59 | s2-aer via structured_intake | S2-AER-AU29-GORDON-112035B-AER-R3 |
| 2 | 059850D | 72ac0f11-06ed-44e2-ad87-1d1dbbaecfd1 | 37f04693-4efa-437a-b40a-68a3c4365086 | 0093f44d12d2278b | 73b04bed-b62d-48b2-9a58-620189f26bf0 | pending | yes | 2026-11-27 11:38:06 | dot via structured_intake | batch01-20261127 |
| 3 | 061294J | 5ff15d3e-8cdf-4f2e-a8fb-664e2f05bb04 | 53d0e5f8-fdd2-4b60-8be5-87ddab441ae1 | 3ace44e7af9af080 | 857bcc77-b7f7-455f-b9b1-97d09402e35f | pending | no | 2026-11-27 12:49:33 | dot via structured_intake | dot-au-02-05-aer-ready-20261127 |
| 4 | 084268K | 5783b9d5-0668-496e-9506-a73ce1ed14fa | cd2bfede-bc32-4775-ac5e-d0841f643d93 | 5f9f8d2dd309bbf2 | 19f93110-be5e-45b0-883d-a5ab3560d049 | pending | no | 2026-11-27 12:51:23 | dot via structured_intake | dot-au-06-uts-aer-ready-20261127 |
| 5 | 080056K | 50e0edde-e2f8-4b0d-9f05-ee0e1401d8ce | 8bef2acc-1936-4905-82de-6c9174d735c7 | b7739f91172c0dae | 5608bcee-e1b9-430b-b277-1558528c3a2a | pending | yes | 2026-11-27 19:39:36 | dot via structured_intake | dot-au-07-aer-ready |
| 6 | 070333K | 97645bc6-98dc-414b-aeb6-a83c833eb7e8 | 255a1dfc-0840-497d-bf1e-a4464de25814 | 745088b1b7e6ecec | 4ef82ae5-00ce-498f-96ed-9ed80f16e0a3 | pending | no | 2026-11-27 19:39:36 | dot via structured_intake | dot-au-07-aer-ready |
| 7 | 107049E | fd0d2336-145e-44a7-8820-dba255183466 | fddd81b4-6b95-4b40-b83c-bccb68bda8e3 | a7fea7ff554406c1 | 62ffc877-eacc-4e91-ac32-6d2fbb081e18 | pending | yes | 2026-11-28 00:22:31 | dot via structured_intake | au15-107049e-r2-20261128 |
| 8 | 107870J | b8d7e218-5934-45bd-bade-b4b916e3bdb5 | 2219450d-c463-47f7-a7b9-7c346f6f3f2f | 313e63757e2a9b5b | 77d45308-fd20-40fe-b07b-85d8cfc8cadf | pending | yes | 2026-11-28 05:39:28 | dot via structured_intake | DOT-UTS-00099F-107870J-AER |
| 9 | 119256K Chisholm | ae97e0af-24f4-4d5f-851f-53dfc2fbc248 | 63721cb8-6943-423a-99da-70cb253d6a96 | 01841aaa641fb9ea | 0b4a5d80-63f6-462a-9b12-6a70721bee1a | pending | yes | 2026-11-28 18:29:56 | dot via structured_intake | DOT-AU23-CHISHOLM-00881F-AER |
| 10 | 112257K Chisholm | c2df793a-9ef5-4088-93cc-eeab41aaae01 | 6f97c37c-9212-416f-a2c3-b8d47a0878e6 | 997de6cb7b2e2645 | 42ccec08-b34e-4c04-86c4-d987bb860942 | pending | yes | 2026-11-28 18:29:57 | dot via structured_intake | DOT-AU23-CHISHOLM-00881F-AER |
| 11 | 118876A Mercury | 0b1e8c5e-ede2-45b4-94bc-df89932d7e13 | c0351a60-0d25-4cfd-9792-42551133b04b | 6b0594def0482ee6 | 10f9036b-961d-4c13-8cd3-2d695470c5fc | pending | yes | 2026-11-29 01:36:16 | s2-aer via structured_intake | S2-AER-DASH-RECOVERY-MERCURY-AECOLLEGE |
| 12 | 115219C Mercury | 40e639d4-d545-4daf-9f91-e57b3c53c9e2 | c57cce64-6578-48a5-9fdd-f475768d92b7 | e1bc3cfb05a47261 | 6445ebb9-cd41-4411-8c3f-8c0b0514f5e8 | pending | yes | 2026-11-29 01:36:18 | s2-aer via structured_intake | S2-AER-DASH-RECOVERY-MERCURY-AECOLLEGE |
| 13 | 112435H Aust. Engineering College | 7b6e21d1-bb4d-43ef-af4b-12f61c37cab5 | a581ca6f-f6d4-4bb8-a964-34e9fd5a3565 | 784cec26f70ceef9 | 953336a2-5de6-49b8-99c3-9fbf425c999e | pending | yes | 2026-11-29 01:36:18 | s2-aer via structured_intake | S2-AER-DASH-RECOVERY-MERCURY-AECOLLEGE |
| 14 | 103525C ACAP | b16ede34-7bf4-49d5-8cff-03714fd8f9dc | bf721850-bf47-4314-8af4-3a104d535d60 | 5f54119065946a8f | ee8f201b-75c6-4bef-ba1e-6556d1e1158f | pending | yes | 2026-11-29 05:18:00 | s2-aer via structured_intake | S2-AER-DW09-DW10-ACAP-APC |
| 15 | 103524D ACAP | bb4e8058-d7f3-4801-bfba-72642de511e8 | 341559e4-20ad-41fd-b3ae-63a8bc7d9a23 | fdb3ae74b5a5d0d0 | 68042849-66e0-4dc5-afdf-f4766f51bdb3 | pending | yes | 2026-11-29 05:18:05 | s2-aer via structured_intake | S2-AER-DW09-DW10-ACAP-APC |
| 16 | 121244G Aust. Polytechnic | d0116a6d-bf23-4689-8130-ac4714674cf9 | ebc5ca67-1517-4d30-8017-2a5b71cd3436 | 5cc73948e934cc86 | 4a51a1ad-1cb0-45c4-84b4-eb2e22a9a321 | pending | yes | 2026-11-29 05:18:07 | s2-aer via structured_intake | S2-AER-DW09-DW10-ACAP-APC |
| 17 | 109462J Le Cordon Bleu | 2eb0f2b6-9cc7-4508-9158-6b47a99e66c8 | 266e3ca5-b2c9-4f99-a3dd-379614cba5ef | 1b4a985bbed991d1 | d12a32a6-0297-456a-804e-e9bac2f54a33 | pending | yes | 2026-11-29 10:07:12 | s3-aer via structured_intake | au-alloc-20261129-b01 |

Notes:

- Row 1 (Gordon) is already approved in Layer 4. Only its intake item still says `proposed`. That status should follow the decision, and the intake status sync is queued for S1-Build.
- Rows 3, 4 and 6 (061294J, 084268K, 070333K) have no `partial_admission` marker on their canonical row. The Layer 4 completeness check still finds one printed requirement the reader dropped (`det_other_requirement`), so they cannot be approved as they stand. See the decision record below.
- The other 13 pending items are marked partial (rows 2, 5 and 7 to 17). Each has dropped at least one printed requirement. Rejecting one asks the reader for a corrected read.
- Full hashes are in `pipeline.evidence_artifacts`. Look one up with the query below and the canonical row's `evidence_id`.

## Decision record

**Platform Admin, 1 Dec 2026 09:15 AEDT:** approve the 3 complete reads (061294J, 084268K, 070333K), bring Gordon's intake status in line with its approval, and leave the 13 partial reads held.

**Applied by S1-Build, 09:25 AEDT.**

- **The 3 approvals.** They were sent through the Layer 4 Inbox (`admin_layer4_inbox` decide, kind `aer_review`, choice `approve`, as the Platform Admin). The approval gate refused all three with E13, incomplete read: "the reader dropped 1 printed requirement(s) that no waiting row covers (det_other_requirement 1), so the read is incomplete: replace it with a corrected read, or reject it. Nothing was changed". The gate was not bypassed and nothing changed.
  - The earlier classification as "complete" rested on the row marker, which the gate does not use.
  - The 3 items are held with the other 13.
  - The way forward is a corrected read (AER lane) or a rejection: the Platform Admin's choice.
- **Gordon.** Pilot s1498 makes an intake item follow its Layer 4 decision and brings Gordon in line (`proposed` to `admitted`).
- **The 13 partial reads.** Held, unchanged.

## BL-6 triage: re-read or reject (S1-Build, 1 Dec 2026 11:25 AEDT)

Source: `security.aer_review_packet_v1` for each item, read only. Every item is held for the same check (`drops_uncovered`: one printed requirement that no row covers), and every packet says "Do not approve". They differ in what the corrected-read recovery found. All 16 stay held until the Platform Admin decides.

| Recommendation | Items | Why |
|---|---|---|
| **AER lane re-read (E13 recovery from the stored copy)** | 112435H Aust. Engineering College, 121244G Aust. Polytechnic | A corrected read has not been tried yet. |
| **A person adds the dropped row (`aer_read_rows_missing`), otherwise reject as incomplete** | 059850D, 061294J, 084268K, 070333K, 107049E, 118876A, 115219C, 103524D | The corrected read was refused on the same stored copy: it still drops 1 or 2 printed requirements, and the reader repeats itself on unchanged evidence, so another machine read will not help. |
| **Reject (audience wrong), then re-read** | 080056K Alphacrucis, 103525C ACAP | A domestic row was stored for everyone; 103525C also drops 2 requirements. |
| **Reject as unsupported by source evidence** | 107870J UTS, 119256K and 112257K Chisholm | No proven course page: the page found is not proved to be this course. |
| **Reject as unsupported by source evidence** | 109462J Le Cordon Bleu | The corrected read states no requirement. |

## Query (read-only)

```sql
select si.id intake_id, si.submitter, si.batch_ref, cer.id canonical_row_id, cer.status canonical_status,
  coalesce(ea.to_j->>'content_sha256', ea.to_j->>'sha256', ea.to_j->>'content_hash', ea.to_j->>'hash') source_hash,
  l4.id l4_id, l4.status l4_status, l4.created_at l4_created_at, cer.created_at row_created_at,
  coalesce(cer.provenance->>'submitter', si.submitter) || ' via ' || coalesce(cer.provenance->>'reader', '?') writer_actor,
  (cer.provenance ? 'partial_admission') partial, cer.course_id
from pipeline.structured_intake_items si
join lateral unnest(si.row_ids) r(id) on true
join catalogue.course_entry_requirements cer on cer.id = r.id
left join pipeline.layer4_review_items l4 on l4.id = si.review_item_id
left join lateral (select to_jsonb(e) to_j from pipeline.evidence_artifacts e where e.id = cer.evidence_id) ea on true
where si.status = 'proposed'
order by l4.status, si.created_at;
```
