# Curtin standing Perth intakes, draft v47

30 Dec 2026, 03:43:10 AEDT. COORD-S1 03:11. Existing v46 stays active. Copy scope is [CURTIN-INTERNATIONAL-COPIES-75.csv](CURTIN-INTERNATIONAL-COPIES-75.csv).

The draft adds a fallback for the exact line following “Intakes shown are for Curtin Perth and may vary by course, location, and year.” The signed line supplies the period. “2027 International indicative fees” supplies the proposed edition, subject to independent acceptance. The approved calendar decision `36217f39` supplies a day only for its listed periods. The 2027 application table and a year-headed Perth research outline take precedence. The fallback leaves unavailable applications and “No intakes available” blank.

Saved draft jobs `9b1e4ef2-443c-4a15-baed-9e96eaa72133` and `8ce0319e-02ea-4e35-9498-b0ad5920e5bb` finished all 82 inputs on `ab625ae58695`, with zero failures and 20 reused reads. The 75 selected copies returned **147 calendar-mapped candidate dates** with exact CRICOS and matching content hashes. Extended Delivery Periods 1 and 1A on 118283D have no approved date. The two retained controls, 072468A (year-headed research outline) and 118503H (application table), retained their two existing reader dates. The four intended empty controls, 110823A, 061514B, 120916B on its unselected copy, and 092978B, all stayed empty.

## Exact remaining conflict

121209K’s selected copy `439feecd` and bare copy `12538977` both print the international fee heading and the same standing line. Both return Semester 1 and Semester 2. Its older default-view page can therefore trigger this addition even without `?region=int`. The intake reader on the confirmed build matches each fallback against page text and exposes no per-pattern URL selector. Consider only the recorded 75 selected copies in any governed trial. Require a supported selected-copy gate and S1-Acceptance’s date-source verdict before switch-on. No canonical dates or binding rows were changed.
