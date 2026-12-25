# Readers for every university and every field (COORD-S1, 25 Dec 2026)

Platform Admin 25 Dec 20:13: "When can I start the data gap filling? Can we create reader for all uni for all data fields?"

## Answer
Gap filling runs now (on-demand UniAdmit, hourly). It pauses only for about an hour while each phase 4 run pins its evidence set (the AU53 hold), and becomes the main work after the cutover. A "reader" is configuration (the university's mapping blocks and reader rules), never code (RULE 0), so every university can have one for every field.

## Where readers stand (42 Australian universities with 40 or more international courses, live 25 Dec 20:15)
| Field | Universities with a switched-on reader |
|---|---|
| Course link and identity | 39 (active mapping) |
| Fees (page) | 37; fee list (schedule) at 19 platform-wide |
| Calendar (start dates by term) | 40 platform-wide |
| Course-page intake patterns | 25 platform-wide |
| English | 17 |
| India and Nepal entry (AER) | 15 with aer rules; sources set for 6 |
| Scholarships | 21 platform-wide |
| Campus, delivery, duration | read from the course page where the mapping names them |

## How every university gets every field (one admittance flow)
1. Fresh copies of the university's own pages (Firecrawl on demand, paced 50 to 80 a batch), read in the container (page_text_v1, fields_v1).
2. **UniFinder** (validated cascade: qwen3-30b, mistral-small-3.2, mimo-v2.6-flash) drafts the field's reading configuration from those copies, with a quote for every rule; it never gives values.
3. Qualify on pinned evidence in the container (every sample verdict ok, none contradicting), switch on.
4. Admit now for the university; fix held reasons; Admit now again.
5. Outcome recorded per course and field: admitted, held in Layer 4, absent on the page, not offered (the offering outcome, release 162 item 2), or not for international students.

## Order (fields by student value; universities by gap)
Fields: fees → start dates → India and Nepal entry → English → deadlines → campus, delivery, duration → scholarships.
Universities: the admission plan order (Flinders, Adelaide, Melbourne, Swinburne, UNSW, RMIT, Monash, Curtin, UWA, then the rest of the 42), each university taken through every field before the next.

## Lanes (all S1, configuration only, no PRs)
- **COORD-S1 hourly run** works the list from the top.
- **S1-UniAdmit** (new admission lane) works the same list from the bottom, one university at a time, every field; COORD-S1 directs it through `coord-s1/mailbox/COORD-S1-TO-LANES.md`. It never writes code, decides Layer 4 items or archives a course still on CRICOS.
- When the two meet, every university has a reader for every field; then the same flow runs for New Zealand and Canada.
