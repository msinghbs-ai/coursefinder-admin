# University of Auckland: whole-university hand-in

S2-FieldConfig, 2 January 2027, 20:20 AEDT. Steps 1 to 5. Nothing switched on, nothing tied, nothing written. No page fetched, no cost.
List, one line for each course: [`S2-FIELDCONFIG-AUCKLAND-HANDIN.csv`](S2-FIELDCONFIG-AUCKLAND-HANDIN.csv), 232 lines, md5 `fa8886ed487604a20fb28e96ea860a69`.

## Why Auckland stood still: one missing setting
- The fees, starts and entry rules stand on the university's own Curriculum Catalogue page of each programme. Most of our courses are tied to the short programme page, which no longer prints them.
- S2-UniAdmit asked for the ties at 41 courses and got `identity_no_identity_proof`. The cause: nothing tells the reader where the page prints its own number.
- **The page does print it:** the NZQA number, the same one we hold. **Draft 640, `all.own_code_labels`, reads it.** It is the same kind of setting as at Auckland University of Technology (621, on).
- A tie by that number is accepted in New Zealand for every field, fees and entry text too.

**Test of 640 on all 633 stored catalogue copies:** 614 print exactly one number, none prints two, no page changed its number between copies. Of the newest copies, 231 of 234 page names are the name of the course with that number. Left out by the setting itself: AU4017, AU5712 and AU5713, because there a page prints another course's number or another name.

## What can go live: 152 courses with at least one new value

| Field | Ready | State |
|---|---|---|
| Fee 2027 | **76** | S2-Acceptance's PASS of 05:22 (86). The other 10 are not marked open in our record (AU5634 AU5716 AU5640 AU5138 AU5757 AU5505 AC1097 AU5761 AU5784 AU5593). 12 certificates stay on hold: their amount is the price of the whole certificate |
| English | **21** | Bachelor degrees, among them Arts, Commerce, Science, Fine Arts and Music. Version **17**, qualified, 27 of 27, with drafts **641, 642, 643** |
| Entry text | **123** | Drafts 255, 256, 257, cut on the newest catalogue copy; whole texts in the list |
| Starts 2027 | none new | 303 starts live since 11:20 |

## The order matters
1. **English first:** 641, 642, 643 on, then version 17, then the 21 courses written **while they are still tied to the programme page.** The catalogue page prints its own score, and the policy reader then holds the course.
2. **Then 640 on,** and every Auckland page read again at once. Until a page is read again, its identity answers `own_code_label_unread`. Nothing live comes off by this.
3. **Then the ties,** course by course, to the copy named in the list. The link that students click can stay the programme page; only the tied copy changes.
4. **Then fees and entry texts** (255 to 257 on).

## For S2-Acceptance to weigh
- **Draft 640:** may a tie rest on the number the page prints in its own data block? It stands there as the page's own field, without a label word. The name agrees on all but the three left out.
- **Version 17:** the policy page says each programme page gives its own score as the minimum. The 21 courses are named because every stored catalogue copy of theirs prints the same pair, 6.0 and 5.5. The year is not printed; "January 2026" on the page is the date of a test scale.
- **Entry texts:** many end with a paragraph on transfer of credit, which is not a condition. Keep, or hold those? A short text with it is longer, not wrong. Several bachelor texts send the reader to a country table below, which is not part of the text.

## Not possible by a setting
- **`English-MinimumOnNextLine` (S2-Build).** The catalogue page prints "6.5 - IELTS Academic score required" and on the next line "No bands less than - 6.0". The reader takes the overall score and the minimum only from one line. With this line of engine the page's own score could be read on most catalogue pages.
- **Six postgraduate courses are held** (AU0389 AU0393 AU0394 AU4015 AU4055 AU5666): on the postgraduate policy page a part for domestic students stands between the words for international students and the score. I did not narrow the guard to get past it.
- **57 open courses** have no catalogue page in the store that prints their number, or are among the three left out.
