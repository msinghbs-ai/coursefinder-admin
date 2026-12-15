# S2-Calendar: per-provider map of offerings to calendars, and where each provider first fails (15 Dec 2026, 21:50 AEDT; Swinburne re-check 22:45; Monash, Deakin, VU Sydney and Adelaide re-check 23:25)

**What this is.** One row per provider on the S2-Calendar worklist. It shows which calendar its courses run on, as far as main's records show, and the step where its keys fail first.
- **Built from:** S2-Calendar's per-key files (batches 2 to 15) plus the JCU rows of `au-dispatch/S2-Calendar.csv`, by [`provider-map-build.py`](provider-map-build.py). Counts: [`S2-CALENDAR-PROVIDER-MAP-counts.csv`](S2-CALENDAR-PROVIDER-MAP-counts.csv).
- **Coverage:** 1,199 worklist keys and 6 routed ECU keys.
- **No SQL, capture or page read was made for it.**

**Families.** These group the named first failed transitions; they are not owner counts. For example, "binding" includes UWA's 112 handbook-only pages and is wider than S2-Link's register of 331.

| Family | Keys | Meaning | Usual owner |
|---|---:|---|---|
| binding | 365 | Bound to the wrong page: an earlier edition, a handbook, a variant, a unit page, a document or a double degree | S2-Link |
| view | 224 | International view not stored, not buildable or not proven | S3-Build-Acquisition |
| in_flow | 49 | Re-checked 22:45 and 23:25: the intake was read from a stored copy that is already international, so the view is not the blocker. 1 admitted at 22:14 (Swinburne 098496E); 48 are past the view in D74 (Swinburne 10, Monash 14, VU Sydney 10, Deakin 8, Adelaide 6) | S1-Build (per-key disposition, export E1) |
| year | 175 | International page read, but no 2027 is printed with the intake | Held (Rule B: no inferred year) |
| calendar | 155 | Needs an approved calendar, a calendar capability or an intake module | S2-Calendar, then the Platform Admin |
| not_read | 84 | No stored copy read (capture reserve) | Held until 1 Jan, or a stored copy |
| reader | 78 | A reader rule or pattern gap on a page that was read | S2-Reader / S2-Build-Reader |
| identity | 61 | One page shared by several courses (GOLD2) | Layer 4 |
| absent | 10 | The page states nothing offered, or no upcoming intake | Evidenced outcome |
| other | 4 | Canberra, held for S1-Build | S1-Build |

## Providers where the calendar is the first failure (155 keys)

| Provider | Keys | Calendar courses run on (records) | Calendar status | Next step and owner |
|---|---:|---|---|---|
| James Cook 00117J | 69 | Trimester or study-period calendars, 2027 PDFs stored | No approved 2027 decision. **Layout gap:** month printed only as a heading (V72-CLOSE iv) | Platform Admin approves (iv) by name; then Recovery's prepared registration |
| Federation 00103D | 21 | Research candidates (HDR) | Not known offline whether the pages print a research term | Export item D4, then a research calendar only where offered |
| Sydney 00026A | 19 | 7 research-period courses; 12 research candidates | **RP1 to RP3 approved (PC-V73-30)**; waits on A1 | Recovery runs step 4 after A1 ([prep](SYDNEY-PC-V73-30-STEP4-OFFLINE-PREP.md)); the 12 via export D4 |
| Notre Dame 01032F | 17 | Week-grid calendar (S2-Reader) | No intake module. Same month-heading gap as JCU | (iv) decision, then a module |
| Divinity 01037A | 16 | Not known offline | No intake module | Export D5, then a module proposal |
| ACU 00004G | 13 | Semesters (1 March, 2 August) | **Approved**, but the pages print February and July | Layer 4 evidence conflict; referral line with COORD-S1 |

## Providers where something else fails first (calendar not reached)

| Provider | Keys | Largest families | Calendar note |
|---|---:|---|---|
| Melbourne 00116K | 240 | binding 150, view 80 | Active view v56 how-to-apply; calendar not reached |
| Flinders 00114A | 154 | year 66, binding 41, identity 25 | Year not printed on most international pages |
| UWA 00126G | 130 | binding 113 (handbook only) | Semesters; staged study-page delta P2 (1 key) after A1 |
| RMIT 00122A | 122 | year 79, identity 21 | Year not printed |
| La Trobe 00115M | 53 | view 34, binding 18 | 9-period calendar (2 semesters, 6 terms, summer) staged as **P3 (LTU-CAL)**, pending decision; the view (case A) comes first |
| Griffith 00233E | 52 | view 48 | Trimesters; v15 `location=intl` already active; copies not stored |
| UTS 00099F | 50 | reader 46 | Reader rule gap; export D2 |
| Monash 00008C | 32 | in flow 14, year 8 (stale copy), not read 6 | Re-checked 23:25: 14 were read on an international copy; case E is no longer their first failure |
| CDU 00300K | 29 | not_read 24 | Capture reserve |
| Swinburne 00111D | 24 | in flow 11, view 7, reader 6 | Re-checked 22:45: 11 stored copies are already international (098496E admitted 22:14). Case F covers only 7 |
| Deakin 00113B | 23 | view 13, in flow 8 | Case E for 13 with no read; 8 were read on an international copy |
| Wollongong 00102E | 19 | identity 14 | PhD page shared by 14 codes; export D1 |
| Others (12 providers and the 6 routed ECU keys) | 86 | mixed; VU Sydney 10 and Adelaide 6 now in flow (re-checked 23:25) | See the counts file |
| Non-calendar keys of the six calendar-first providers above | 36 | ACU binding 9 and reader 6; Sydney view 5 and binding 5; others | See the counts file |

## Readout
- **Calendar work is not the main blocker.** Only 155 of 1,205 keys (13%) first fail at the calendar step. Of those, 69 + 17 wait on one capability decision (V72-CLOSE iv), 19 on A1 or the export, 21 + 16 on the export, and 13 on a Layer 4 judgement.
- **Binding and view (589 keys, 49%) come first** for the large providers.
- **Year (175)** is a correct hold under Rule B. It is not a calendar gap: the international page has to print the year.
