# One loader for every register and college catalogue (IR-037, RM0I, queue line R3)

S2-Build-2, 2 January 2027, 03:37 AEDT. Design only: nothing is changed or removed. Read from the code on main and the live system, read only.

## Short
- The platform has a general loader, `layer1-declarative-runner`. It takes a source by settings alone. **It has never loaded anything: 0 runs, 0 approved parsers, 9 drafts.**
- Beside it stand **29 loaders for Canada alone**, each written for one college, province or list.
- The general one lacks **five abilities.** With them all 29 can go, and the UK, Ireland and the USA need no loader of their own.
- **Recommended: extend the general loader (A),** in three pull requests after the sign-off. Then move the colleges over by settings, one at a time.

## What I found on the way
1. **Eight college loaders hold the exact number of courses in their code** and stop when the count differs by one: Boréal 63, Centennial 195, Fanshawe 204, Lambton 71, Northern 53, Sault 76, Seneca 158, St. Clair 132. Quebec's list has the same kind of check (1,424 parts). **The last run of all eight failed,** on 7 and 8 November. The stored job does not say why, so this is a likely cause, not a proven one.
2. **No register has been read for a month.** Last run: Australia and New Zealand 1 December, Canada 11 November. The scheduled jobs for it are off. So a course that opened or closed on a national register since then is not known here. **For COORD-S1: say whether that is meant to stay so after the sign-off.** It does not touch Saturday.

## What the general loader can do today
One file at one address: CSV, Excel, JSON or one table on a web page. Columns to fields, eight fixed changes (such as date and currency), required fields, a key. A trial run that writes nothing, a stop when the headings change, staging, and writing through the register's own route. No code is run from a setting.

## What it lacks
| # | Ability | Setting | Who needs it |
|---|---|---|---|
| 1 | **Courses of one fixed institution** with its own code scheme. Today every row must carry a provider code | `provider`, `course_scheme` on the source; written by the route the 29 use, `svc_layer1_apply_scoped_course_records` | nearly all 29 |
| 2 | **A count judged against the last accepted one,** not a number in code. The columns exist: `variance_warn_percent`, `variance_block_percent` | the two percentages | the nine above |
| 3 | **Lists that are no table:** repeated entries, a sitemap, data inside a page | `format`: `html_list`, `sitemap`, `embedded_json`, with the place of each field | Georgian, Lambton, St. Clair, Seneca, Niagara, Boréal, Cambrian |
| 4 | **More than one page:** page numbers or letters, and a detail page for each course | `steps`: list, then detail; a limit of pages and a pause | Centennial, Fanshawe, Northern, Sault, British Columbia, Alberta, Saskatchewan, Nova Scotia |
| 5 | **A question sent to a form or a search service** | `request`: method and a fixed body, no secret in it | Manitoba, St. Lawrence |

Quebec's PDF is read by the reader container, which reads PDF tables already; the loader takes its stored answer. The national list of institutions and the addresses of Canada (`layer1-ca-live`, `layer1-ca-provider-geography`) come last.

**The last column comes from a scan of the code,** not from a line-by-line reading. Each one is confirmed when its setting is drafted.

## Two ways
| | A: extend the general loader | B: a new route in the reader container |
|---|---|---|
| For | trial run, change check, staging and receipts exist; no new reader image | stronger on difficult pages |
| Against | large pages must be read in portions | a reader image each time, and every setting is tested again on it |
| **Recommended** | **yes** | only for PDF, as it is |

## The pull requests, each with its name
| # | Name | What | Tried on |
|---|---|---|---|
| 1 | `Loader-OneInstitution` | abilities 1 and 2 | Durham (JSON), a New Zealand list, and a file with too many rows missing, which must be stopped |
| 2 | `Loader-PageLists` | ability 3 | Georgian, Lambton, one Irish or UK list, one page without courses |
| 3 | `Loader-SourceSteps` | abilities 4 and 5 | Centennial, Northern, one British list, one source over its page limit |

**Gate check 2:** each ability has two institutions above. **Check 3, what a new university fills in:** the address, the format, the place of each field, its code scheme and two percentages. **Check 5:** as in the table; two countries each time.

## Moving over, without loss
1. **A college's stored pages of November are read again by the setting,** at no cost. The list must hold the same codes as the old loader's.
2. Then one new reading of the live page, writing nothing. Each difference is explained by the page.
3. S2-Acceptance passes it, COORD-S1 switches it on. First case for the weekly proof (check 7).
4. The old loader is marked as retiring. **It is removed 14 days later, and only with the Platform Admin's yes to its name.**

**What it must not touch:** the writing routes, the frozen feeds, and courses a person has locked. A course missing from a list is never closed by the loader alone; that stays a person's decision, as today.

## Effort and order
Pull requests 1 to 3: three working days with their tests, from Tuesday 5 January if named. Colleges by settings: about ten a day for S2-FieldConfig, a guess until the first three are done. **First the Canadian colleges whose last run failed.**

## Needed from COORD-S1
The three names, A or B, and the answer to finding 2.

Signed: S2-Build-2
