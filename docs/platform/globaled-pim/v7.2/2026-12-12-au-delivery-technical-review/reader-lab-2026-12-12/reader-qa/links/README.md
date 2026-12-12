# Course link QA on retained UNSW pages

Offline review only. This folder contains two read-only queries and a local comparison. It performs no fetches, schedules no work and writes no decisions.

## Result on 12 December 2026

The capture and reader cut-off was 22:00 AEDT. The active international catalogue at query time held 667 courses, 470 with official links and 197 without. Pages are counted once per exact requested address, including query strings. This is an on-demand capture sample, not all URL discoveries or all historic versions.

- Of 1,245 retained addresses, 965 came from Firecrawl scrape, 267 from Firecrawl crawl and 13 from direct reads. Eighteen recorded a redirect or had a different final URL.
- Across the full set, 67 lacked a successful matching text read and two had truncated text. The label scan detected CRICOS course codes on 817 pages, including 682 also printing a programme code. **None of those labels matched the 197 missing codes.** There were zero new review candidates and zero unique missing-course title leads under these checks.
- **360 existing official links** agreed with their printed CRICOS code. This does not establish international view, fee accuracy or the correctness of every course field. The 359 alternate addresses refer to already linked courses.
- **25 capture records** had a code conflict on 24 distinct final addresses affecting 25 catalogue codes. See `review-collisions.csv` for 26 evidence/course pairs. A single address can be assigned to multiple courses and a redirect can reach the same address as another capture. Keep these on hold. For example, the pages linked to 085777C, 085778B and 085779A display parent programme 8621 and CRICOS 067604G. That does not prove the specialisations should inherit the parent registration.

Counts by status report the first reason for each page. For example, only 41 pages reach `no_matching_read` after earlier checks. The remaining 26 of the 67 already failed earlier checks.

## Reproduce

1. Run `pages.sql` and `courses.sql` as SELECTs on the same database. Export every row as a JSON object, preserving arrays, nulls and booleans. Combine the two result arrays into one UTF-8 file of the form `{"pages":[...],"catalogue":[...]}`. The page result exceeds 1,000 rows, so check for export limits. The roster is live and retained evidence can change.
2. From this directory, run the tests and local replay. The CLI uses only built-in Node modules. Omit `--detail` for totals only.

```powershell
node --test audit.test.mjs
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
Get-Content -Raw -Encoding utf8 .\input.json | node .\run.mjs --detail
```

The SQL joins the latest retained evidence per requested URL to its successful `page_text_v1` read by ID and hash. The checker compares labelled CRICOS codes in that text with the reader's parsed codes. Both derive from the same evidence. It checks exact provider hosts and paths, known HTTP errors, domestic selectors, redirects, source URL, hashes, completeness, registration ownership, locks and pending link decisions. Only missing links with a unique matching registration and a matching normalised title can reach `candidate_review`. A title by itself is a lead. Raw URL equality keeps alternate views separate. The reusable comparison takes provider settings from `unsw-profile.mjs`.

## Existing engine route

Reuse `security.d74_link_proofs_v1` for live qualification. UNSW already enables `cricos_code`, `adapter_code` and `exact_title` in `security.official_link_bases_v1`. The handbook URL pattern in `security.mapping_course_code_pattern_v1` identifies a programme number. To resolve unmatched codes, require an evidenced programme-to-CRICOS crosswalk including the applicable year and award or specialisation. Do not infer that mapping from the URL alone. Check existing discovery records and missing text reads for relevant pages first. The local comparison is deliberately stricter than the live rule set and never authorises replacement or admission.
