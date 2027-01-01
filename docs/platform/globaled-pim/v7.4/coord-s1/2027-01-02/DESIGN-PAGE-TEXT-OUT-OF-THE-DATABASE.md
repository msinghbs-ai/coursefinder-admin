# Page text out of the database (queue line B6)

S2-Build-2, 2 January 2027, 05:38 AEDT. Design only, read live between 05:35 and 06:00, read only. It builds on `2027-01-01/RETENTION-READINGS-PROOF.md`.

## Short
- **Moving the text of all pages out is not worth it now.** About 90 database functions read the text inside their own step. A database function cannot open a file in the bucket, so each of them would have to change.
- **Three smaller steps free most of the space without that:** stop keeping the page's list of links, hand out the text through one door that asks again when it is missing, then clear the texts nobody uses.
- **Only 612 MB of the 3.0 GB is in use.**
- **It saves little money:** the whole 3 GB costs about US$0.40 a month at US$0.125 a gigabyte. The gain is a smaller backup, a faster restore and a slower growth. So it comes after the sign-off work, not before.

## What is there
`pipeline.reader_job_results`: 4.3 GB, the largest table of the 22 GB. Page text is 3.0 GB of it, 205,918 readings of 175,686 copies.

| Group | Readings | Size |
|---|---:|---:|
| **In use:** the copy is tied to a course, or stands under a live link, fee, start, English score, entry text or entry mark | 37,721 | 612 MB |
| Newest copy of its address, not in use | 54,125 | 655 MB |
| Older copy of an address, not in use | 83,840 | 1,253 MB |
| Older reading of the same copy | 30,232 | 472 MB |

"In use" does not count awards, qualifications, comparisons and open review items. So the clearable part is smaller than these lines suggest; the exact count comes with the change.

- **Growth:** nothing in the table is older than five weeks. It grew by 278 MB to 1.2 GB a week.
- **Inside a reading:** the text is 59%, **the list of the page's links 36%,** the headings 4%. I found one function that reads the links from there, `security.calendar_source_linked_from_own_v1`.

## Three ways looked at
| Way | For | Against |
|---|---|---|
| A. Text as a file in the bucket, functions read it | everything leaves the database | not possible inside a database function. About 90 functions would wait for an answer from outside |
| B. The checks move into the reader container, the database keeps only signed answers | the right end state, and where IR-036 already goes | field by field, over months. The text may go for a field only when its checks have moved |
| **C. Keep what is used, clear the rest, ask again when it is needed** | no check changes its result; each step can be undone by reading the page again | the text stays in the database for pages in use |

**Recommended: C now, B as each field moves.**

## The steps
| # | Name | What | Gain | After |
|---|---|---|---|---|
| 1 | `PageText-LinksApart` | New readings keep the links only for pages a calendar is looked for on, by a setting; the one function reads them there | about a third of the growth | the sign-off |
| 2 | `PageText-OneDoor` | One function hands out a page's text. If it is missing, it asks for it and answers "waits for its text", never "no proof". A failed reading may be asked again after a time. The 90 functions go over in groups of ten, each group with the same results before and after | none by itself | 1 |
| 3 | `Retention-PageText` | Clears, in this order: older readings that nothing names; older copies not in use; then newest copies not in use after a number of days. One receipt a batch, as `Retention-CheckHistory` | up to 2.4 GB, less what the rule keeps | 2 live, one university tried, **the Platform Admin's yes to the count** |

**Kept in every case:** the text under a live value, byte for byte. Of 86 pages read twice, 4 texts came back different, and an entry text is proved by its place in the text.

**Settings:** days an unused text is kept · days before a failed reading is asked again · whether links are kept.

## The gate
- **Check 2, two cases that need it:** the texts of any two universities; no setting can do it today.
- **Check 3, what a new university fills in:** nothing.
- **Check 5, to be tried on:** Federation (Australia), Canterbury (New Zealand), University of British Columbia (Canada), and one without stored pages, which must give nothing.

## How it is tested, and how it is undone
- For each group in step 2: the same call for 50 courses before and after gives the same answer.
- Step 3 at one university first: every live value on both feeds the same, and the check after writing gives the same answers.
- Undone: the copy of the page stays in the bucket, and its text is read again at about US$0.0005 a page. All 138,000 or so unused texts together would cost about US$70.

## Effort
Step 1: one day. Step 2: about a week, in ten small pull requests. Step 3: one day and the night run.

## Needed from COORD-S1
C or another way, the three names, and the place in the order. **My proposal: after `FieldWaits-ForPass` and the loader,** because it saves space and not time.

Signed: S2-Build-2
