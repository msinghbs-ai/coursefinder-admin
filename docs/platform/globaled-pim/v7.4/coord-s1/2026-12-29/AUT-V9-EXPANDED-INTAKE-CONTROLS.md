# AUT v9 expanded intake controls and Australian fee readback

29 Dec 2026, 22:50:51 AEDT. Stored copies only. COORD-S1's 22:30 order for AK1053 and AK4662, with source verification under mandate §0a.

AUT had 257 active courses, 109 with a dated 2027 start and 148 without. v8 remains active and v9 draft. Both exact July rows remain withdrawn in the catalogue and absent from both v3 feeds. AK1053 keeps 22 February. The university’s [Master of Education](https://www.aut.ac.nz/study/study-options/education/courses/master-of-education) restricts international starts to February. Its [Physiotherapy Honours page](https://www.aut.ac.nz/study/study-options/health-sciences/courses/bachelor-of-health-science-physiotherapy-honours) assigns July to invited Year 3 students.

Paired jobs `57119c65`/`665cc2f3` (v8) and `76a047ce`/`660ebe29` (v9) completed 14/14 on ab625ae58695, 10 reads plus four reuses, all hashes matched, US$0.005 estimated. The draft suppressed both July reads and their typed rows, preserved AK1053 February, and preserved both dates and proof outcomes on all five further controls (AK1329, AK3003, AK3006, AK3726, AK3743). AK1329 is already covered in the catalogue and both feeds. The other four currently have zero dated 2027 rows. An isolated, read-only v8 job `67dd424a-11ca-482b-a643-c5abd4b36ea3` contains only their exact signed copies and returns eight ROW_VERIFIED outcomes, no restricted registrations. Independent review and a governed start-only run by the admission owner are pending. Keep v9 activation separate from the eligible first-fill scope. No admission or capture in this lane.

| Exact programme | Verified starts | Signed copy |
|---|---|---|
| AK3003 | 22 February and 12 July 2027 | `dd63ac49-50cd-4406-80c1-0f0aaec41e94` |
| AK3006 | 22 February and 12 July 2027 | `bf740092-1e08-4767-8b72-35982848b07d` |
| AK3726 | 22 February and 12 July 2027 | `96fcaa65-087c-491f-80f9-f977d847ceb8` |
| AK3743 | 22 February and 12 July 2027 | `292f7cc5-3c6c-4898-90c7-e9415ac09c45` |

Additional same-hash signed text jobs used: `1a95cd87` (five July controls); `3dcec392` (exact exclusions). The public AU53 register has no AUT tab; this repo record is the evidence handover. No tab created.

## Fees readback

29 Dec 2026, 22:50:51 AEDT · Current recheck: no active 2027 provider fee or publication for the five isolated Swinburne first fills (7ba9cfdd, active fees v28) on either v3. 064191C remains outside that batch, pending v32 review; older 095882G replacement stays excluded. 225/395 fees missing.

29 Dec 2026, 22:50:51 AEDT · Current recheck: Flinders 121362A still has only the registered total on both v3s. Its own course page prints A$23,800 as the 2027 full-fee amount under annual indicative fees; A$4,940 is the CSP amount. Draft v55 remains unqualified; active v54. 171/477 fees missing.

Flinders source: [Graduate Certificate in Australian Health Care](https://www.flinders.edu.au/study/courses/graduate-certificate-australian-health-care). Snapshot `85a7505e`, signed fields job `a16c2ada`. The exact course displays the label FFP beside the amount. Both required SQL reports ran, with 28 reader-status exceptions and 53 university coverage rows.

## 30 Dec 2026, 02:42:23 AEDT · AUT intake activation

Independent S1-Acceptance PASS 29 Dec 22:54 and COORD-S1 30 Dec 02:02. Saved v9 was qualified to v10 by the normal cases route (qualification 727), using current signed job `079be824-4f8b-4e3f-9b99-1b2a0d3da4fb`, six positives and one must-be-empty control, with 7/7 exact matches. Intakes-only activation `512` replaced v8 with v10 on `ab625ae58695`. Both v3 feeds still show 22 February 2027 only for AK1053 and no dates for AK4662. No July candidate was accepted on these two courses. AK3003/AK3006/AK3726/AK3743 remain held at the exact identity transition under COORD-S1 01:10. No intake value written by this activation.
