# Retention-Readings: the read-only proof

S2-Build-2, 1 January 2027, 17:36 to 17:50 AEDT, read only. `PRODUCTION-RELEASE-V743.md` B12 line 3, due Saturday 06:00. Table: `pipeline.reader_job_results`, 4.2 GB.

## The answer

1. **"Keep the page text only behind a live value" is not safe with today's engine.** 120 functions use a page's text. Only seven ask for it again when it is missing. The others take a missing text as "no proof": nothing fails, a value is simply not found, not bound or not written.
2. **"Keep the newest reading of each page" is not safe as it stands either.** Most functions also find a reading through the job that made it, and the newest reading is not always the one they may use.
3. **What can go today without an engine change: 74,217 readings, about 257 MB.** The large part, about 1.9 GB, needs one engine change first.

## Counts

| | Readings | Size |
|---|---:|---:|
| Page text, newest of each page | 175,549 | 2,519 MB |
| of these: behind a live fee, start, English or entry row | 24,705 | 423 MB |
| of these: no live row, but bound to a course | 10,971 | 153 MB |
| **of these: neither** | **139,873** | **1,944 MB** |
| Page text, older | 28,009 | 438 MB |
| Field readings, newest | 114,508 | 177 MB |
| Field readings, older | 288,508 | 392 MB |
| All other kinds, older | 4,580 | 11 MB |

"Neither" does not count open review items, qualifications or awards, so it is the most that could go, not the count to approve.

**Older readings that nothing names:**

| | Older | not the one in use | no qualification, write or comparison names its job | and older than 7 days | Size |
|---|---:|---:|---:|---:|---:|
| Page text | 28,009 | 26,986 | 15,735 | **13,159** | 184 MB |
| Fields | 288,508 | 287,367 | 110,166 | **61,058** | 73 MB |

## Can a text be made again from the bucket?

**Yes, the route works, with four limits.**

- Proof from use: 55,008 page texts were first read from a stored copy more than a week old. Every page with a text names a stored file. In the last 14 days: 68,150 pages, 209 failed, 1.3 seconds a page, about US$0.0005 a page by the job estimates.
- **Limit 1, who asks.** Only the seven functions marked in the list, through `security.page_text_ensure_v1`. The rest do not ask.
- **Limit 2, it waits.** The text comes with a later job, not within the call. The check that missed it has to run again.
- **Limit 3, a failed reading blocks it for good.** `page_text_ensure_v1` does not ask for a page with a failed reading on record. 18 pages have a good and a failed one: take the good one off and the text never comes back.
- **Limit 4, the new text can differ.** Of a sample of 86 pages read twice from the same bytes, 82 texts were equal and **4 were not** (other reader builds). Entry texts are proved by their place in the text, so the text behind a live value must stay as it is.

I did not take a text off and ask for it again: a rolled-back test cannot wait for the reader. That test belongs in the change below.

## What the rule must keep, beyond the newest

| Keep | Why | Readings today |
|---|---|---:|
| The newest **usable** reading (ok, on a confirmed build) besides the newest | `signed_page_text_v1` takes no other. At 1,023 pages the usable text is an older one | 1,023 pages |
| Both readings of a page whose text was cut short | `page_text_complete_v1` counts two and then stops asking; with one left it asks again each time | inside the older ones |
| Readings of a job named by a qualification, a write batch or a comparison | the job is counted page by page (`d74_job_rules_v1`, 77 functions through `reader_job_item_results`); with a page gone it reads as "no longer proved" | fields 177,201, page text 11,251 |
| Everything younger than a number of days | jobs in progress; a setting | |

## Proposal

| Step | What | When | Gain |
|---|---|---|---:|
| A | `Retention-Readings`, part 1: the older readings that nothing names, by the rule above, with an approved count and one receipt a batch, as `Retention-CheckHistory` does | code can be ready after the delivery; one university first | about 257 MB |
| B | Engine change, **a name of its own, after 4 January:** one place that hands out a page's text and asks for it when it is missing ("waits for its text", never "no proof"); a failed reading may be asked again after a time | COORD-S1 to name | none by itself |
| C | Part 2: page text that nothing uses, after B is live and a test at one university shows every result the same before and after | on his yes to the count | up to 1.9 GB |

**I do not build part 2 before B.** It would look like success: no error, and fewer values found.

## The list

[`RETENTION-READINGS-FUNCTIONS.csv`](RETENTION-READINGS-FUNCTIONS.csv): 193 database functions that read this table, directly or through its helpers: which kinds, how each picks its reading, whether it asks again. **Made by a script from the function texts, not read one by one;** the column "how it picks" is a guide, and each function touched by step B is read in full then. Outside the database: `ondemand-reader-callback`, the reader gateway (`cloudflare/reader-burst`) and `scripts/untether/equivalence.mjs`; I have not read these for this proof.

Signed: S2-Build-2
