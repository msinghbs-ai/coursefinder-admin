# The University of Sydney (00026A) · 2027 research-period calendar · approval pack

Prepared by S1-UniFinder-Recovery, 14 Dec 2026 19:47 AEDT, under the Platform Admin's approval of 19:36 AEDT (steps 1 to 3). **Nothing here is approved or written.** The calendar approval is the Platform Admin's.

## 1. Source and evidence

| Item | Value |
|---|---|
| Address requested (one capture) | https://www.sydney.edu.au/students/research-dates.html |
| Address stored (the page it forwards to, same official host) | https://www.sydney.edu.au/research/graduate-research/current-students.html |
| Page title | Current students - The University of Sydney (section "Research periods and census dates") |
| Capture | on-demand crawl `ffa95a84-a90b-491f-994c-7751f0ea9fa0`, 14 Dec 2026 19:42 AEDT; read through Firecrawl (page status 200), **1 credit** |
| Evidence | `391233e0-1c47-4631-a568-f7771cb36e44`, source_snapshot, text/html, sha256 `d3fd7c01790c43ea78dd21720bbc0e40bf4d3862bdf0d1dbd98241c1c726368a` |
| Page-text reading | job `3f7553f2-00d7-401f-a575-3f00a3c6162c` (page_text_v1, no AI), ok, 6,871 characters, not truncated |
| Page modified (per the page's metadata, web look only) | 9 Dec 2026 |

## 2. What the stored page prints (exact lines from the stored text)

```
Research period Start date Enrolment deadline Census date End date
Research Period 1, 2027 1 January 21 January 1 Febuary 28 February
Research Period 2, 2027 1 March 21 March 31 March 30 June
Research Period 3, 2027 1 July 21 July 31 August 30 September
Research Period 4, 2026 1 October 21 October 31 October 31 December
```

Also printed: "The HDR academic year consists of four research periods, each with a fixed start and end date regardless of the calendar year." ("Febuary" is the university's own spelling.)

## 3. Proposed dates (start date column only; year printed on the same line)

| Period identifier | Year printed | Start printed | Proposed date | Use |
|---|---|---|---|---|
| Research Period 1 | 2027 | 1 January | **2027-01-01** | propose |
| Research Period 2 | 2027 | 1 March | **2027-03-01** | propose |
| Research Period 3 | 2027 | 1 July | **2027-07-01** | propose |
| Research Period 4 | 2026 only | 1 October | none for 2027 | **do not use**: the page gives no 2027 line, and the "fixed regardless of year" sentence is not used to supply one (approval item 6) |

Not used: enrolment deadlines, census dates and end dates; Sydney's teaching calendar (key-dates.html, approved, first start 22 Feb 2027); months; period names alone.

## 4. Applicability

- **Courses:** research courses whose own stored course page prints the same label ("Research Period N"). The page is the Higher Degree by Research (HDR) students' page.
- **The seven courses and what each row would get:**

| Course | Title | Rows read (period) | Proposed date per row |
|---|---|---|---|
| 000704A | Doctor of Philosophy (Business) | RP2, RP3 | 2027-03-01, 2027-07-01 |
| 068924E | Master of Fine Arts | RP2, RP3 | 2027-03-01, 2027-07-01 |
| 0100200 | Doctor of Philosophy (Arts and Social Sciences) | RP1, RP2 | 2027-01-01, 2027-03-01 |
| 008408M | Master of Laws (Research) | RP2 (row 1 read; row 2 not read by me) | 2027-03-01 (+ row 2 if RP1 to RP3) |
| 009061C | Master of Philosophy (Arts and Social Sciences) | RP2 (row 1 read) | 2027-03-01 (+ row 2) |
| 050922K | Master of Arts (Research) | RP2 (row 1 read) | 2027-03-01 (+ row 2) |
| 061144A | Doctor of Musical Arts | RP2 (row 1 read) | 2027-03-01 (+ row 2) |

- **Audience:** the page does not name an audience; research periods apply to all HDR candidates. Each course row still has to pass its own international-view proof on its own course page (unchanged gate).
- **Campus:** not stated on the page; the rows carry no campus (as today).

## 5. Routes the approval and step 4 would use (existing service routes; none called)

1. **Calendar approval (Platform Admin):** `security.calendar_fact_source_register_v1(provider, '<stored address>', reason, approved_by)` registers the address as a Sydney intake-calendar source. That is a precondition of the next route: `security.calendar_decision_record_v1(provider, 2027, '<stored address>', quotes, reason, approved_by)`. This route checks each quote is printed on the stored page text, the period is in the quote, and the day and month follow the period with the year printed. It refuses a date that differs from another live calendar for the same edition. It writes the approved decision Rule B reads. Reverse: `security.calendar_qualify_withdraw_v1`.
   - Proposed quotes: `[{"period":"Research Period 1","date":"2027-01-01","quote":"Research Period 1, 2027 1 January"}, {"period":"Research Period 2","date":"2027-03-01","quote":"Research Period 2, 2027 1 March"}, {"period":"Research Period 3","date":"2027-07-01","quote":"Research Period 3, 2027 1 July"}]`.
   - **Watch-point:** the date parser takes the first day and month after the period label. "Research Period 1, 2027 1 January" should give 1 January, but if the route refuses it, nothing is written and I report the exact refusal.
   - **Side effect to accept:** a registered source with decision approved is also visited by the hourly calendar re-read. Research labels do not match Sydney's semester labels, so teaching rows are not affected by label, but this is a new Sydney calendar source.
2. **Mapping (after approval, step 4):** one new Sydney mapping version, the active one plus a `calendar` block: `{"year": 2027, "periods": {"Research Period 1": "2027-01-01", "Research Period 2": "2027-03-01", "Research Period 3": "2027-07-01"}, "scope": "research courses (pages printing Research Period)"}`, saved and qualified through the existing mapping routes. The reader gives a session row its date only from this block; Rule B then checks it against the approved decision.
3. **Re-read:** the seven courses' stored pages only, through the existing on-demand route (no capture), then the normal writer.

## 6. Decision needed from the Platform Admin (one choice)

**Wider effect of the mapping.** A mapping version applies to every later read of a Sydney page. After step 4, any other Sydney research course read on its normal schedule would also get these dates, with the same gates. That would go beyond the seven. Choose:
- **(a) Seven only now; others on their normal schedule afterwards.** Simplest. This is a wider rollout over time, so it needs your yes.
- **(b) Seven only, nothing else.** Requires the new version not to become the active one, and I have not confirmed that the writer admits a read from a qualified-but-not-active version. I would check this first and report.
