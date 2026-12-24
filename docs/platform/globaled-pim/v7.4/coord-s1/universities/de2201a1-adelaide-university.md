# Adelaide University (`de2201a1-69ee-40ff-b6aa-0e54e535e6c0`, CRICOS provider 04249J) · COORD-S1 admission record

MANDATE-ONDEMAND-V743.md §0, plan order #3. Signed: COORD-S1. Times Australia/Melbourne.

## Loop 1 · 25 Dec 2026, 00:31 to 01:45 (COORD-S1 hourly runs)

### Step 1 · measure (before, 00:31)
- 499 active courses. Official link 257, 2027 international fee 209, dated 2027 start 224, deadline 0.
- Admit now `a83d37ac` (stored copies, done 01:14): links unchanged 67, held no bound page 209, URL not the read evidence 170, identity not CRICOS or exact title 38, Layer 4 pending 12, replaced-or-held 3; fees read 248, unchanged 6, filled 0; intakes read 248, held `NO_INTAKE_ROW` 243, month only 9, Rule B month differs 2, ambiguous 1; deadline held 280 (`PROOF_NOT_FROM_CONTAINER: EQUIVALENCE_NOT_CLEAN`, engine note).

### Advertised today (own pages, container `page_text_v1` codes)
- The site's course pages are `adelaide.edu.au/study/degrees/2027/<slug>/int/?student=future` (international view; a domestic-only programme redirects to `/dom/`). Older undated copies `/study/degrees/<slug>/` are also stored.
- Before this run: 982 newest open copies under `/study/`, 966 with page text; they print **231** distinct CRICOS codes, all active courses here. No printed code is unknown or inactive.
- Step 2 this run (on-demand, Firecrawl as the site refuses plain reads; window `8df5fe6e` and `c10188c4`, closed; plan 43,037 → 42,809 units):
  - **154** 2027 pages the university's own stored pages link to but that were never captured: stored, page text read (job `6e962b6b`). They print no new code (22 are domestic-only programmes that print only the provider number).
  - **228** 2027 international addresses built from the slug of each active course no page prints: **221 return 404** (page gone for 2027), 7 stored; 2 of those print a code (115712A, 115680D).
- **After: 233 advertised, 266 not advertised on any own 2027 page, all still on CRICOS** (associate degrees, diplomas, many double degrees, research masters, graduate certificates and diplomas, older engineering and teaching combinations). Not archived; listed for the Platform Admin (Needs PA (22)). Query: the "advertised" split in the 25 Dec 01:20 log line.

### Rebinds this run (`security.course_page_rebind_v2`, identity `cricos_code`)
- **24** advertised courses bound to an undated or older copy moved to the one 2027 international page that prints only their own code (115675A, 115683A, 115693K, 115725G, 115748M, 115750F, 115754B, 115781K, 115787D, 115798A, 115825C, 115839H, 115862J, 115898H, 115917K, 115921C, 115927H, 115933K, 115934J, 115935H, 115941K, 115951H, 115966A, 117410K).
- **2** relinked to their new 2027 pages (115712A, 115680D).
- **7** degrees with no page of their own, only major pages (Bachelor of Aviation 115678J, Bachelor of Commerce 115684M, Bachelor of Medical Radiation Science (Honours) 115731J, Bachelor of Music (Honours) 115736D, Bachelor of Social Science 115755A, Master of Science 115957B, Master of Advanced Clinical Physiotherapy 117265C): every major page prints only the degree's code, with one fee and one start set on every page (Commerce: 13 of 14 read starts, all the same), so each is bound to one major page (QUT precedent). All 7 have a pending Layer 4 official-link item, so Admit now holds them `LAYER4_PENDING` for a curator.
- 22 more advertised courses print their code on several major pages and are bound elsewhere: not rebound this run (next run checks fee and starts across the majors first).

### Step 5 · Admit now `39ae623d` (started 01:37:57)
- Links (done 01:40): **replaced 24** (receipts 24), unchanged 61, held: no bound page 209, URL not the read evidence 150, identity 38, Layer 4 pending 12, replaced-or-held 5. Website v3 and Zoho v3 show the new 2027 address for 117410K.
- Fees, intakes and deadline still reading at the run's finish; the next run reads the settled counts.

### Open, by reason (after loop 1)
- Not advertised, still on CRICOS: 266 (never archived; Needs PA (22)).
- Layer 4 pending: 12 link items (curator), including the 7 major-page degrees.
- Several major pages, bound elsewhere: 22 (next run).
- `URL_NOT_THE_READ_EVIDENCE` 150 and `NO_BOUND_PAGE` 209: mostly the not-advertised 266 (their old bound addresses are on the retired `adelaideuni.edu.au` host or 404); the next run splits the advertised part.
- Deadline: engine note (container proof), as at Flinders.
