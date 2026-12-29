# James Cook February intake configuration check

30 Dec 2026, 06:36:48 AEDT · COORD-S1 06:14. Read-only. 13 exact active courses have a signed bound page that prints Townsville in February, and no active 2027 intake row. The module is v21. The reader's lone-February session pattern requires its own explicit trimester marker and rejects semester wording. None of the 12 exact international February-only pages prints the required mode. `086003G` is the separate negative: its bound copy prints February and July but the live reader reports non-international and no qualifying 2027 context.

Unsigned configuration preview retained the calendar and appended a month-only pattern for a standalone February line under `Commencing`, limited to Townsville and Cairns. Job `acfbf8d7-580e-4eb1-b33a-032ea8d75c72` completed 15/15 on `ab625ae58695`. It added 15 undated candidates across 12 courses. Existing outputs on 010441C and 121760J were unchanged and 086003G remained empty. The proof gate holds all 15 at `TARGET_YEAR_UNPROVED`. The governed undated writer checks the month followed by its year in the signed intake wording. A printed 2027 fee elsewhere is not sufficient for that writer. `wording_label_patterns` is an input to the planner for existing rows and cannot seed these missing rows.

| CRICOS | Bound evidence | Signed text job | New preview campus rows |
| --- | --- | --- | --- |
| 040166B | `c3407ec7-27ed-446a-a2dc-f6e31cac19ee` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville |
| 043052K | `2f0c7ce8-e79f-4450-b8c9-c1da2ff52225` | `3f2c1149-06a4-4c98-8e5b-c0139381d780` | Townsville, Cairns |
| 053801F | `d7d36149-291e-4fd6-a419-52f33acb1807` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville |
| 085452B | `7867d734-a966-4f88-a3ad-1f24c007b505` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville |
| 085453A | `e6680659-d46c-4f48-89e2-213e3746b17d` | `c48a004d-a143-4abb-839a-b810f7a7dc58` | Townsville |
| 086003G | `b095dbc4-ee60-44f6-9ae0-09615b9bb6a1` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | None |
| 086285D | `28a5b80f-5a45-428f-8c1b-a2a71e8abe03` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville |
| 094677K | `d4459043-be25-42a9-9f2e-d71b46ea8237` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville |
| 095676C | `760efeb2-4d9e-416b-a968-1f790a5e6648` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville, Cairns |
| 096262F | `9ab40b1a-bec2-404d-a009-549f271d0f09` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville |
| 113584J | `560273ce-9d67-43b8-b0ed-cbf81ddd38c3` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville, Cairns |
| 119970F | `77701c0a-294f-46f4-aa79-0e365e1de105` | `45eb953b-f892-4951-ae1c-ba2f56fcf596` | Townsville |
| 121154J | `164a5075-ed5f-49e4-bdd2-639a4aad298c` | `c48a004d-a143-4abb-839a-b810f7a7dc58` | Townsville |

## Period evidence

- Signed job `db21f204` reads the distinct 2027 [Trimester 1 calendar](https://www.jcu.edu.au/__data/assets/pdf_file/0006/2344803/Trimesters-2027-Academic-Calendars.pdf) (15 February, stored `83fa2990`) and [Semester 1 calendar](https://www.jcu.edu.au/__data/assets/pdf_file/0003/2344800/Semester-1-2027-Academic-Calendars.pdf) (22 February, stored `15af8427`). The approved-calendar lookup returned no rows for JCU in 2027 at this check.
- The university's [2027 course changes](https://www.jcu.edu.au/future-students/schools/2027-course-changes) is a discovery lead: Medicine is semester, and Physiotherapy, Psychological Science, Occupational Therapy and Pharmacy are trimester. The exact selected international page must still define the campus and offering. The central course-changes page was not found in stored evidence. The Physio [2027 Handbook](https://handbook.jcu.edu.au/course/2027/71310) names trimester groups in its structure, but stored copy `8c38ac52` is only the site shell and does not include them. The university's [MBBS calendar](https://www.jcu.edu.au/__data/assets/pdf_file/0008/2365748/2027-MBBS-Course-Calendar_-15.10.2026.pdf) distinguishes orientation from the first teaching week on 22 February; this is also a discovery lead pending governed storage and reading.
- Advance only the page-and-campus pairs with an exact 2027 teaching mode after the calendar review. Do not change the provider-wide February selection or extend it to Singapore, Online or a merely similar registration. No saved mapping, active setting, page binding or intake was changed.

The catalogue check found older yearless September rows still active on 094677K and 113584J, plus historical withdrawn January/May rows on eight of the 13 courses. “No row” in this test means no active 2027 row. The existing no-row reader fallback checks for any active intake, so the two September controls also need the separate existing-row path. The withdrawn rows were not replayed.
