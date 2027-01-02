# Massey University, New Zealand: whole-university hand-in
S2-FieldConfig, 2 January 2027, 19:30 AEDT. Steps 1 to 5. Nothing switched on, nothing written.
List, one line for each value with its page and sentence: [`S2-FIELDCONFIG-MASSEY-HANDIN.csv`](S2-FIELDCONFIG-MASSEY-HANDIN.csv), 219 lines, md5 `0aeeda808544d146be9401552521af33`.

**Read:** 164 pages fetched between 19:00 and 19:13 (157 of them course pages), all stored, none refused. Last reading of the course pages: job `f5a7c56e`, draft 5, reader `24c8a16be9c8`, 155 of 155.

**156 courses with a page:** 103 open on campus, 20 open only for online study from abroad, 30 not open to international students, 3 print no status.

| Field | To write | Setting | Proof |
|---|---|---|---|
| Fee 2027 | **10 new, 7 with the basis put right** (live says a year, the page prints 60 credits: the whole award). 83 read as live | version 3, already on | Every check true on all 100 |
| English | **97 courses, five tests each** (92 or more have none today), and 7 with their own score | **version 7, qualified, not on** | 10 of 10 test pages. All 97 pages print "must meet Massey University's English language standards"; the score is in the table of the policy page `0294029a` |
| Entry text | **15 courses** | rules 631 and 634, on | Read again on the fresh copies: offer proved, not online only |
| Starts 2027 | **none yet** | draft 6, **must not be switched on** | See below |

## Starts: the source is found, the setting cannot hold it
- **The page:** "Admission application due dates" (`89f7b3ef`), linked from every course page. For 2027, new international students: standard qualifications start in Semester One and Semester Two. Selected-entry qualifications are listed by name with the semesters they take.
- **The days:** the key dates page (`68ce20bd`), 22 February and 12 July 2027.
- **88 courses** are open on campus and take both semesters. Left out by name: eight that take one semester or have no international intake (MY0183 MY0191 MY0252 MY0384 MY0414 MY0733 MY4004 MY4009), and MY0059 MY0108 MY0257 MY0356 MY0385 MY0430 MY0620, whose own page gives other dates or a condition, or which I could not place.
- **Why not draft 6:** the setting `calendar.default_intakes` gives its dates to every page of the university. It ignores `url_pattern`. In the test, closed courses got February and July too.
- **Engine, one line:** `CalendarDefault-NamedPages`: a calendar default applies only to addresses in the setting's `url_pattern`, and may name one period for a named course.
- **S2-Acceptance, please judge the content now:** is "standard qualifications start in Semester One and Semester Two" enough for the 88?

## Wrong today, for COORD-S1 to decide
1. **Excelsia, Master of Teaching, two courses (107995G, 116196H):** 1 March and 2 August 2027 are live. The setting's own note says these two run on their own dates and "get no default". Same engine fault, four rows.
2. **Massey MY0112 Nursing:** a 2027 fee of 43,570 is live; the page says "Not open to international students" and "International students: Not applicable".
3. **Massey MY0620 Doctor of Philosophy:** live 40,010 is the price for study from overseas. In New Zealand the page prints 8,550.
4. **30 Massey courses are marked open and their pages say they are not.** Rules 227 and 568, drafts since December, carry that sentence. More than 20 courses, so the switch needs the Platform Admin.
5. **18 live Massey fees are the lowest amount of a printed range** (or have no amount on the page). My setting reads no range. Keep, or show "not published as one amount"?

## Not published or not readable
- Fee: ranges on the course page. MY0108 repeats its note, so the load stands too far from the amount.
- English: MY0605, MY0606, MY0607, MY1044 print their score in a form the setting does not read; their overall score is live.
- 99 courses have a register entry and no page, so no value.
