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

## Loop 2 · 25 Dec 2026, 02:19 to 02:35 (COORD-S1 hourly run)

### Admit now `39ae623d` settled (done 02:17)
- Fees: read 229, unchanged 149, filled 0. Intakes: read 229, unchanged 159, filled 0; held `NO_INTAKE_ROW` 243, `held:rule_b_month_differs` 127, `EVIDENCE_AMBIGUOUS` 42, `READER_CORRECTION_NEEDED` 20, `held:month_only_year_not_proved` 17. Deadline held 457 (engine note). Links as at 01:40.
- The 127 Rule B holds are extra July rows: pages print "July" for Semester 2 and the 2027 calendar dates Semester 2 at 2 August, so they are held (Rule B: the stated month must be the calendar start month). The courses already carry their dated February start. No value is lost.

### Advertised today: what is still open (233 advertised, own 2027 international pages)
- **All 209 admitted 2027 fees are advertised courses; 203 of 233 advertised courses have fee and dated start.**
- Fee open 24, each with a reason configuration cannot change:
  - 9 research degrees (Master of Research 116006H, 116008F, 116010A; Master of Philosophy 116007G, 116009E, 116011M; Doctor of Philosophy 116029A, 116030H, 116031G): one page prints three codes and a fee table by study area; no rule key reads a research fee table yet (as Needs PA (2), UNSW).
  - 14 graduate certificates print "Published fees are for international students starting in 2026" and "$… per 0.5 of a year": the 2027 fee is not published (115789B, 115790J, 115793F, 115795D, 115796C, 115799M, 115804H, 115809C, 115811J, 115824D, 115827A, 115830F, 115831E, 117264D; 115796C also prints "$22.550").
  - 115780M prints "$57.100" (the university's own typo): no amount is proven.
- Dated start open 18: the 9 research degrees (no calendar for research starts); 115789B, 115799M, 115811J, 115932M print "June", and 115794E, 115899G, 115953F, 115954E, 115955D print "January": term months with no calendar date (Needs PA (12), Adelaide terms), so no dated start is written.

### Configuration this run
- **Rule `fees.year_disclaimer_patterns` (provider, id 512):** `fees are for international students starting in (?!{year})[0-9]{4}`. Checked on stored page text before setting: 0 of the 209 admitted fee pages match; 53 of 107 graduate-certificate copies match; the same sentence with the target year does not. Effect: a page that says its fee is for another year can never prove a 2027 fee (held `TARGET_YEAR_UNPROVED`). Previous value: none (global `[]`).

### Rebinds (`security.course_page_rebind_v2`, `cricos_code`): 24
- 24 advertised degrees were bound to an undated copy. Each now points at its own 2027 international page (the degree's own address, not a major), which prints only its code: 115658B, 115679H, 115682B, 115689F, 115690B, 115695H, 115719E, 115722K, 115723J, 115728D, 115729C, 115730K, 115760D, 115812H, 115846J, 115849F, 115858E, 115875D, 115877B, 115889J, 115903E, 115905C, 115906B, 117411J. All 24 "relinked".
- Not rebound: 115807E (the only 2027 page printing its code is the Systems Engineering major, not its own title).

### Admit now `63a14ae8` (started 02:29:35)
- Links (done 02:30): **replaced 21** (21 receipts), unchanged 72; held: no bound page 209, URL not the read evidence 139, identity 38, Layer 4 pending 12, link set aside earlier 8.
- Website v3 and Zoho v3 show the new 2027 address for 115722K, 115905C and 117411J.
- **Held, link set aside earlier (5 advertised):** 115675A, 115729C, 115825C, 115846J, 115875D. Their 2027 international address was written on 3 Dec and later set `inactive` in `catalogue.course_links`, so the writer will not put it back (`course_link_hold_basis_v1`, route superseded). A person reinstates it or confirms the old address; added to Needs PA.
- Fees, intakes and deadline still reading at the run's finish (the read takes about 40 minutes); the next run reads the settled counts. Nothing new is expected for fees or starts (all advertised gaps above have reasons).

### Track 2 · India and Nepal entry (checked this run)
- Source `aer.sources`: `AU_Undergraduate_Admission_By_Country.pdf` (own host), table mapping `95efba51` (trial, `pdf_rows`, column "Country").
- **Active rows already match the document:** India 2 (All India Senior School Certificate / Indian School Certificate 70%, and Higher Secondary Certificate from a State Board 80%, both best four subjects); Nepal 1 (National Examinations Board, "See Note B", no number).
- 2 proposed India rows (`be1b1a92`, `13fcab01`) are the same minimums with the qualification collapsed to "Class 12 (10+2)", so they are less exact than the active rows: **not promoted.** They stay in Layer 4 (AER decisions are the Platform Admin's).
- Track 2 needs nothing more at provider level. Course-level board tables (188 pairs, 24 courses, S3-FieldConfig-AE 22 Dec) are a later item.

### Status after loop 2
- Before (00:31) → now (gap_closure_summary_v1, 02:32): link 257 → 257, fee 209 → 209, dated start 224 → 224, deadline 0 → 0. The links are the same courses, but 45 of them (24 + 21) now carry the current 2027 international address instead of an undated one; 2027 addresses 217 of 246 course addresses.
- Advertised open after this loop: 30 courses (9 research, 14 graduate certificates with 2026-only fees, 1 typo, 6 courses with a fee but a term-month start), plus links: 5 set aside earlier, 7 major-page degrees in Layer 4, 3 research codes on shared pages, 115807E.
- **Adelaide is ready to close** once the next run reads `63a14ae8`'s settled counts and confirms 0 filled (MANDATE-ONDEMAND §0 step 7).

## Loop 3 · 25 Dec 2026, 03:19 (COORD-S1 hourly run): CLOSED (MANDATE-ONDEMAND §0 step 9)

### Admit now `63a14ae8` settled (done 03:07, read closed 03:06)
- Links: replaced 21, unchanged 72, filled 0; held no bound page 209, URL not the read evidence 139, identity 38, Layer 4 pending 12, link set aside earlier 8.
- Fees: read 214, unchanged 155, **filled 0**. Intakes: read 9, **filled 0**; held `NO_INTAKE_ROW` 243, `EVIDENCE_AMBIGUOUS` 40, `READER_CORRECTION_NEEDED` 22, identity 1. Deadline: held 219 `PROOF_NOT_FROM_CONTAINER: EQUIVALENCE_NOT_CLEAN` (engine note). Receipts 84. No failed chunk.
- Two loops in a row filled 0 for fees and starts, and every advertised course still open has a reason only a person or S1-Build can act on (step 7 met).

### Consumers (step 8, read 03:25)
- Website v3 (`IN`) and Zoho v3 show for 115722K: AUD 45,100 (2027, annual), starts 2027-02-22 and 2027-08-02, own 2027 international address; 115905C: AUD 48,600, same starts and own address; 117411J: AUD 57,100, same starts and own address. Values match.
- Observation: the extra "July" row the reader proposed (Rule B hold) shows on both consumers as `start_date_status: not_yet_read`, beside the dated Semester 2 row. Not a wrong value; listed for the UI and API lane (no change by COORD-S1).

### CLOSED line
- **Before (25 Dec 00:31) → after (03:25), all 499 active:** official link 257 → 257 (45 moved from undated copies to their own 2027 international address), 2027 international fee 209 → 209, dated 2027 start 224 → 224, deadline 0 → 0. Advertised today 233: **203 complete** (link, fee, dated start).
- **Open, advertised, grouped by reason:**
  - 9 research degrees (Master of Research 116006H, 116008F, 116010A; Master of Philosophy 116007G, 116009E, 116011M; PhD 116029A, 116030H, 116031G): three codes per page, fee table by study area, no calendar start (Needs PA (2), the research-fee rule key).
  - 14 graduate certificates: the page prints only 2026 fees (held `TARGET_YEAR_UNPROVED` by rule 512): absent for 2027 on the page.
  - 115780M: the page prints "$57.100": no amount proven.
  - 6 with a fee but a "January" or "June" start that no calendar dates (Needs PA (12)).
  - Links: 5 set aside earlier (Needs PA (24): 115675A, 115729C, 115825C, 115846J, 115875D); 7 major-page degrees in Layer 4; 3 research codes on shared pages; 115807E (only a major page prints its code).
- **Not advertised, still on CRICOS: 266** (Needs PA (22)); none archived.
- **Track 2:** India 2 and Nepal 1 active rows match the university's own PDF; 2 less exact proposals left in Layer 4. Closed for provider level.

## Loop 4 · 26 Dec 2026, 15:21 to 20:33 (COORD-S1 hourly runs): reopened per the 15:02 order, CLOSED WITH BLOCKERS again

### What changed since loop 3
- 15:21 to 17:45: **144 courses moved by CRICOS code** from the dead `adelaideuni.edu.au` host to their stored 2027 international pages (`course_page_rebind_v2`, stored first, $0); Admit now b77fedea replaced 4 links (`URL_NOT_THE_READ_EVIDENCE` 139 → 1).
- 17:01 to 19:41: fee and intake reader v25 was bound to the superseded build and read nothing (e7c7384a read 0). S3-FieldConfig-2 requalified v25 independently on `ab625ae58695` at 19:41 (fees 9 ok, intakes 24 ok, 0 contradicting); plan fees 25, intakes 25.
- **Admit now 2b0ba0d9** (20:01). Its read cycle **d058cbb1** (`fields-v1@ab625ae58695`) admitted at 20:05: fees **unchanged 161** (jobs 9ec0d618 130, 0a5b8c21 31), held 0, filled 0; intakes **unchanged 135**, held `rule_b_month_differs` 110 (the extra "July" rows; the courses keep their dated August start) and `month_only_year_not_proved` 2, filled 0. Links unchanged 231; held `NO_BOUND_PAGE` 208, `IDENTITY_NOT_CRICOS_OR_EXACT_TITLE` 39, `LAYER4_PENDING` 12, `LINK_REPLACED_REJECTED_OR_HELD` 8, `URL_NOT_THE_READ_EVIDENCE` 1. The request settled done after 20:31 (20:40 chat line): fees read 209, unchanged 37, filled 0; intakes read 142, filled 0; deadline held 212 (`EQUIVALENCE_NOT_CLEAN`). Step 7 met again.
- Refind report (20:25): of the first 200 unbound, 195 have no own page printing their code, 5 conflict on the shared research pages (Binding-SharedPageOwnCode).
- Consumers (20:28): Website v3 (`IN`) and Zoho v3 agree for 115722K (AUD 45,100, 2027 annual, start 2027-02-22), 115905C (48,600) and 117411J (57,100), each with its own 2027 international address.

### CLOSED WITH BLOCKERS (26 Dec 2026, 20:33)
- **Before (15:21) → after (20:33), 499 active, all on CRICOS:** 2027 international fee 209 → 209; dated 2027 start 224 → 224; official link 257 → 257 (144 bindings moved to the current 2027 pages; 4 links replaced); India rows 2 → 2 (match the PDF); Nepal 1 → 1 ("See Note B", non-value).
- **Open, by reason:** as loop 3 (9 research degrees; 14 graduate certificates with 2026-only fees; 115780M "$57.100"; 6 term-month starts, Needs PA (12); links: 5 set aside (24), 7 major-page degrees in Layer 4, 3 shared research pages, 115807E), plus the 10 MPhil/MRes/other-code bindings kept, and Nepal Note B waiting on AER-RowNoteReference (approved, Group B).
- **Not advertised, still on CRICOS: 266** (Needs PA (22)); none archived.
- Next university for COORD-S1: **The University of Melbourne** (plan order #4, current from 25 Dec 03:19 and never closed).
Signed: COORD-S1
