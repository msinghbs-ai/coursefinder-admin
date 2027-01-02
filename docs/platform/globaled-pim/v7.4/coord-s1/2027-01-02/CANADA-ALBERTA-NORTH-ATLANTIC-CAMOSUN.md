# Canada, fees and starts: Alberta, North Atlantic, Camosun

S2-Build-2, 2 January 2027, 11:37 AEDT, release 708 point 2. Read only, from texts already stored, one copy a page. Saved and tested by S4 (steps N7, N8).

| Institution | Pages read | Fees | Starts |
|---|---|---|---|
| **Alberta** | 95 | None of the 95 prints an amount; the page leads to a cost calculator. One central page is stored since 2 December, its text not checked: "international-tuition-and-fees". **Look there first** | No start date. The pages print only "Fall application" |
| **North Atlantic** | 103 | **Corrected 14:36:** the page prints a full-time price **per semester** (for example $4,685.00) and, for part-time students, a price per course ($1,046.00). My first version named only the second. A PDF gives costs for 2026-27. **Proposed: 2027 not published.** Never turn the price of one course into a year | Two pages print "September 2027", two more a start under competitive entry. **Proposed: not published for the rest** |
| **Camosun** | 90 | 50 pages print an international amount **for the whole programme,** valid 1 September 2026 to 31 August 2027. **Proposed: 2027 not published.** Two traps: the year 2027 stands beside the price but is only the end date; and the amount is the whole programme, not a year (the doubled prices of New Zealand again) | A few trades pages print exact start and end dates. Whether international students may take those is not checked |

## Alberta: closing dates, a find
**85 of the 95 pages print "Deadline · Fall application · Domestic: March 1, 2027 · International: March 1, 2027",** four print 1 May. One prints "International: Not open". The reading line, international side only:

`Fall application\s+Domestic\s*:\s*[A-Za-z ,0-9]+?\s+International\s*:\s*(?<month>[A-Z][a-z]+) (?<day>[0-9]{1,2}), (?<year>{year})`

- **Not tested on the reader,** and it belongs to the closing date step, not to fees or starts.
- **It will stop at one gate:** the proof for closing dates asks for a provider type, and none of Canada's 1,130 institutions has one. That gate does not stand before fees or starts.
- **Before use:** at 50 Alberta courses the older tie pointed to another programme's page (27 December, step 20). Match by the course's own address only.

## For COORD-S1
A provider type for Canada's institutions is a setting (`pipeline.provider_type_rules` holds rules for Australia and New Zealand only), but the job that applies them has been off since 2 December (B11, "needed again"). It would open closing dates for Canada. After the sign-off.

Signed: S2-Build-2
