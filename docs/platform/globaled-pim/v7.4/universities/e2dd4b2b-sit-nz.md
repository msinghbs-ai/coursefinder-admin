# Southern Institute of Technology, New Zealand (e2dd4b2b): record

S1-FieldConfig-NZCA, 31 Dec 2026, 08:15:39 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`SIT-SETTINGS-V4.csv`](../coord-s1/2026-12-31/SIT-SETTINGS-V4.csv) (107 rows, md5 16a02c43c12e881dd98b8e5257b57b21).

**Two things come first.** The provider type setting (as at Ara: `tafe_polytechnic` is not in `d74.proof_provider_types`), and the links: all our links point to the old site. The new campus page of each course is in the CSV.

## State by field (107 courses marked open to international students, 209 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 0 | **0** | The university's own list names no year |
| Start dates 2027 | 0 | **27 courses, 39 dates** | 74 not on the university's international list; 4 are two records of one name; 1 closed; 1 online only |
| English | 88 | **3** (2 empty today, 1 without its skills); 29 agree with their page | 17 have none and are not on the list, or print no score |
| Entry wording | 0 | **31 courses** | 74 not on the list; 2 not found |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v4 | starts and three English scores from the new campus pages; replaces the pilot draft v3, which reads the old site | md5 6d984175b4cc66588d5bb68d3a41f923 |
| Rule 344 | `intakes.year_sources`: the year heading under "Dates" proves the year | sha256 5708b37b25b4f418cf30e8a2014f68d13e37001f85f96acf7b95a292fae21854 |
| Rule 349 | `all.identity_title_ignore_patterns`: the new page titles add the campus (replaces draft 348) | sha256 0fb9c5699bb42f9178db3326f795caef1829dfc9eb82f7ac2a4b003677ebd5f4 |
| Rules 345, 346, 347 | entry: headings, fee lines, footnotes | sha256 of 345: d55b87cb34fa9e2d7917709d51796d55fab2b9243b081d1be443c6a7c29513de |

Without rule 349 no new page proves its course; with it 28 pages name one course and 6 more are decided by the level the page prints.

## Where the values are
- **International list**, `www.sit.ac.nz/international/begin/subjects-fees-scholarships` (copy 360d7451, 31 December): 48 programmes, each with level, length, start months, "Total fees" and a link to its campus page. This is what is open to international students. Every campus page sends the student there: "Check if this course is available to international students in our International section."
- **Campus page**, `sit.ac.nz/study-at-sit/subjects/courses/<name>/campus/<campus>/`: "Dates / 2027 / Year 1: 15 February to 19 November / Year 2: …". Only on-campus pages are read, only Year 1 (or Level 5 for a degree), "Intake" and "Semester". Under one year heading, so each date has its year.
- **Fees:** the list prints one amount "Total fees" for programmes of 18 weeks to 3 years and no year (the only 2026 on the page is the copyright line). Master of Applied Management prints "$33,700 (incl. GST)" on its own page, also without a year. **No 2027 fee.**

## Held, and why
- **Closed:** ST4803 Bachelor of Nursing, "Applications for Year 1 of the Bachelor of Nursing closed on 2 December 2026".
- **Two records of one name:** 5354 and 2889 (Enrolled Nursing, 22 February); 3959 and OT5066 (Engineering Technology, 22 February).
- **Dates the list does not name:** 3192 April, August and November (list: Feb, Jun, Oct); 3652 September (list: Feb, Apr, Jul). Hold those four dates.
- **Not on the list, 74 courses marked open in our record.** A lead for S1-Acceptance, not a decision.
- **On the list, not marked open or under another name (Layer 4 or S1-UniFinder-Pages):** 3244 Health and Wellbeing L5, ST5313 Screen Arts (Filmmaking), 3569 Visual Media, 2420 Construction (Quantity Surveying), 2612 Engineering (Mechanical), 2860 Study and Employment L4, 2992 Health and Wellbeing L4 (two strands), 3242 Screen Arts, 2539 Hospitality L5, 3423 Audio Engineering L6, 1884 English L5.
- **1884:** its page prints 19 April and 15 November, the list 3 May and 15 November. Do not take the dates.
- **Queenstown** has its own pages for some programmes; only the campus the list links to is stored.

## Test
- `fields_v1` with draft v4 on **every stored page of the new site: 179 copies**, reader 7f3a3edb9bc5, 0 failed (job 3b264cbc): 47 campus copies with starts, none from the 111 pages without a campus.
- The checks of the 60 dates on the 47 newest campus copies were run with rule 344 on a local copy of the proof: all pass. In the job itself the rule is not active yet.
- Captures: 48 pages and 20 second copies, about 70 credits, all windows closed.

## Tried and closed, do not repeat
- Eight campus pages came back with their introduction only, twice, by the plain and the paid capture. The page loads its lower part late. **With a declared wait of 4 seconds they came complete.**

- 31 Dec 2026, 22:57 AEDT · S2-FieldConfig · Delivery drafts 480, 481 from the page's "Study Modes" line; 2 courses can be filled (16d2ad03, 77f151ba). Eight courses live as "online" print "Onsite or Flexible Distance". Campus stands on the line before "Qualification:"; 2 ready, "Gore" is not on the campus list.
