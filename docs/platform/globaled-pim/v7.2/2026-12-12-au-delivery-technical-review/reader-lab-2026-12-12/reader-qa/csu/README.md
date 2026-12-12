# Charles Sturt Foundation award sections

Offline QA, 12 December 2026. This review emits no course IDs and makes no admissions, captures or writes. The input is 47 active, published awards with an open round and zero course mappings. The reader separates award conditions from the general Trust guidelines.

| Evidence rule | Complete prepared pages | Award sections | Held |
|---|---:|---:|---:|
| Linked evidence ID | 8 | 7 | 39 missing linked text, 1 other template |
| Also allow same source URL and same stored SHA-256 | 47 | 40 | 7 |

All 39 missing exact results had matching prepared text on another evidence ID. The 40 include seven direct and 33 alternate matches. Both replays used stored `page_text_v1` results from build `45a0b7eabcb9`. These sections still require eligibility checks. Reuse for production requires a decision on the evidence-binding contract. Preserve both IDs. No fresh web capture is indicated by this gap.

## Reproduce

Run the read-only SQL in the authorised database. Export each result as a UTF-8 JSON array outside the repository. Use pagination by award ID if needed. Keep raw text and output private. Run these from this directory, using the outputs of `input.sql` and `same-content.sql` respectively.

```sh
node --test test.mjs
node replay.mjs /path/to/input.json
node replay.mjs /path/to/same-content.json --same-content
```

Six tests passed. The optional query prefers direct results and requires matching stored URLs, hashes and storage paths present. It compares trusted database metadata without rehashing raw bytes. The optional replay retains both evidence IDs and identifies which source supplied the text. The reader checks the provider, title, URL, status, application header, award-specific headings and Trust boundary. Output contains source line references, displayed value, duration, closing and cohort lines and the original conditions in order. Keep adjacent lines together, including qualifications and preferences. No interpretation of a dollar sign, current availability, total value or broad course coverage is implied.

## Findings

- Tim Durick lines 72-78 require a continuing undergraduate through Bathurst, first year completed, performance and community evidence.
- Wei Lu lines 72-79 require international status, full-time on-campus study at Bathurst or Port Macquarie, at least a year completed in a course lasting at least two years, hardship and no exchange enrolment. GPA 5.0 applies to the second instalment.
- Len Madigan lines 73-77 identify Paramedicine as a preference. Lila Kirilik lines 68-74 specify Social Work or Human Services at Wagga Wagga in years two through four with academic progress conditions.
- Staffgive distinguishes an ATAR of 65 for commencing students from satisfactory progress for continuing students. This scholarship condition must stay out of course entry requirements.
- Murray High has a separate CONDITIONS layout. The sole Who can apply heading belongs to the general Trust guidelines. Hold it for a separate template covering school cohorts and preferences. The other holds were two header variants, two heading variants, one identity mismatch and one embedded video.
