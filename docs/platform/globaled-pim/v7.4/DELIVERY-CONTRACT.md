# StudySearch delivery contract

One page. Every chat reads this first, at every start and after every few messages. It gathers what the Platform Admin has already asked for, so that he does not have to say it again. Made at his request, 2 January 2027, 16:20 AEDT. If another order of COORD-S1 disagrees with this page, this page wins. Only the Platform Admin changes sections 1 to 4.

## 1. The goal
1. **Every university in Australia (53), New Zealand (28) and Canada (55) has its courses live on the Website and Zoho:** fee, start date, English and entry requirement for international students. Where the university does not publish a value, we show "not published".
2. **The engine does this from settings alone, for any university in any country, and renews it each year without being asked.**

## 2. His standing rules
1. Settings first. University work is never code and never a pull request.
2. **UniScout is step 1, always:** Firecrawl with the site map, then fresh pages.
3. One university at a time, finished, then the next.
4. Every value comes from the university's own stored page, for international students, for 2027.
5. A gap is better than a wrong value.
6. Do not ask him what this page or the design already answers.
7. Follow his request as he gave it. An improvement is welcome only if delivery stays on time.

## 3. One university, from nothing to live
One chat owns the university from step 1 to step 5. Each university has **one file** (`universities/<name>.md`) with these eight steps and the last result. **The file is the memory, not the chat:** read it before each message, update it after each step.

| Step | What | Who | Finished when |
|---|---|---|---|
| 1 | **UniScout:** site map with Firecrawl. Find the course pages, 2027 fees, calendar, English policy and entry page | The university's chat | Each page is named, or the map was searched and has none |
| 2 | **Capture** what is missing, fresh, international view | `UniScout-CrashIsNotAVerdict` #2801 and `Probe-ExactTitle` #2802 ready, merge from 01:00 on Sunday. Two settings are missing (pages it looks at, international view) | S2-Build; the two settings: the Platform Admin | Sunday 12:00 |
| 3 | **Tie** each course to its own page: official code, then own code, then exact title. Leave out courses closed to international students | `CycleDaily-SignedStarter` #2799 approved by name and passed by S2-Acceptance; then its account, then Federation again | S2-Build | Sunday 18:00 |
| 4 | **Settings** for all four fields, together | The same chat | One draft |
| 5 | **Test**, then hand in the whole university as one list: course, value, page, sentence | The old parts of named universities are out (#2798). #2792 `Loader-OneInstitution` ready at a new head; 19 old Canadian loaders left | S2-Build-2, S2-Build-3 | New code ready Tuesday; the old parts go 14 days after, on the Platform Admin's yes |
| 6 | **One independent check** of the whole list, not field by field | S2-Acceptance | PASS or HOLD for each course |
| 7 | **Switch on and write** what passed, in one go | S2-UniAdmit | Receipts |
| 8 | **Read it back** on the Website and Zoho | S2-UniAdmit | Number of courses live |

- **Sample, record, move (Platform Admin, 2 January 2027, 20:20):** "Sample couple of courses for extracted value record them and move. Not every page present different structure, its same for each uni. Should be done in less then 5 min per uni." One rule for each field, proved on two course pages of the university, recorded in its row, then the next university. Steps 1 to 5 take about 5 minutes once the pages are stored. Stuck after two tries: status Parked, the one cause in the row, take the next.
- **One register:** the course links Google Sheet, tabs `Canada 2027` and `New Zealand 2027`, one row for each university: recipe, two samples, lesson, what it is stuck on. Australia stays in its own tabs. Read copy for chats without the Sheet: `coord-s1/CANADA-2027.csv`, `coord-s1/NEW-ZEALAND-2027.csv`.
- A HOLD on some courses never stops the others.
- A field that is not published yet is an answer. It does not hold back the other fields.
- No chat works on two universities at once. A parked one comes back when its cause is gone.

## 4. What counts as done
| Word | Meaning |
|---|---|
| **Live** | A student sees it on the Website or Zoho. **Only this is a result** |
| On | The reader is switched on **and** has read a page of that university since |
| Draft, tested, handed in, merged | Work, not results. Never the first line of a report |

## 5. The engine is finished when all seven are true
| # | Test | State, 02 Jan 2027, 23:26 | Owner | Aim |
|---|---|---|---|---|
| 1 | One call fills every field of a university | All three parts of `FieldWaits-ForPass` are live since 20:50. Two lists are still empty: the settings that make the one call ask for every field | The Platform Admin, two settings, after tonight's entry texts | Sunday 09:00 |
| 2 | UniScout runs by itself for any university | It runs again. Two settings are missing (pages it looks at, international view) | S2-FieldConfig | Tonight 20:00 |
| 3 | The daily start renews values | Not passed, 19:08: Federation started and ended by itself, but its fees and starts were not read, the daily start has no signed user | S2-Build, after the Platform Admin's yes to the account | Sunday 18:00 |
| 4 | The final proof is the new reader's own, not the old database check | 123 settings still on the old check; needs 20 clean comparisons for each field | S2-Build | Comparisons from tonight |
| 5 | No university's name, code or address in the engine | 7 or 8 old functions and 19 old Canadian loaders left | S2-Build-2, S2-Build-3 | New code ready Tuesday; the old parts go 14 days after, on the Platform Admin's yes |
| 6 | A page that names the course differently can be accepted by a recorded decision | **Live since 21:13.** Seven decisions recorded at 21:39; their starts of 11 January wait for S2-Acceptance to read the newest copies | S2-Build-2 | Sunday 12:00 |
| 7 | **The proof:** a university with no reader goes live with no pull request | La Cité is skipped (French pages; Platform Admin, 2 January, 19:30). Camosun College, Canada, takes its place: 34 entry texts with S2-Acceptance | S4-Canada-2, S2-Acceptance, S2-UniAdmit | Sunday 12:00 |

Nothing else is built until these are true, except a fault that stops them. **Building does not wait for the sign-off;** one release at a time, main green, each one passed by S2-Acceptance before it is merged.

## 6. Every report
1. **What went live since the last report:** university, number of courses.
2. **Which university is being worked on, at which step.**
3. **What is stuck:** the cause, who removes it, by when.
4. **What only he can do.** If nothing, say nothing.

At most one phone screen. A correction comes first.

## 7. The line to hold any chat to it
> Read DELIVERY-CONTRACT.md. Which university are you on, at which step, and what went live since your last report?
