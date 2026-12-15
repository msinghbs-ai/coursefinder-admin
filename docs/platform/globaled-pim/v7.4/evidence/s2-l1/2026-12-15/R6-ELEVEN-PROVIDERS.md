# R6: the 11 providers left with no active course after run 93dd62bd (S2-L1 review, 15 Dec 2026, live checks 18:10–18:14 AEDT)

PC-V74-PARALLEL-01, assigned by COORD-S1 18:01 and Programme Control #2543.
- **Review only.** No closure, transfer, deletion or successor write.
- Evidence comes from the **live CRICOS register** (https://cricos.education.gov.au, Institution Search by CRICOS provider code; Claude in Chrome, read-only, $0).
- **Positive control:** UTS 00099F returns its details page (City Campus 351 courses, Moore Park 6).

**Caveat:** the platform does not print provider codes on its R6 list, and S2-L1 cannot read them without SQL. Each code below was taken from the Admin repository text next to the provider's name. **S1-Build must confirm each provider's own CRICOS code** before any status is acted on. Where two candidate codes were found, both were checked.

| # | Provider (platform list) | Candidate CRICOS provider code(s) | Live register, 15 Dec | Reading | Proposed status (for the Layer 4 / Platform Admin review) |
|---|---|---|---|---|---|
| 1 | Pacific Islands Institute | 04324C | **not found** | no registration under that code | **closure (probable)**; confirm code |
| 2 | Redlands College | 00923A | **not found** | the name search "Redlands" finds only **SCECGS Redlands 00713M** (NSW, 4 courses), a different provider | **closure (probable)**; not a successor (different entity) |
| 3 | Mid City College | 03627G | **not found**; name "Mid City" also not found | none | **closure (probable)** |
| 4 | Australian National Institute of Education | 03682M | **not found** | the name search finds **Australia Academy International Pty Ltd 03590D** (QLD) and **First Choice Education Pty Ltd 03838G** (NSW), apparently through a trading name containing the phrase | **unresolved: possible merger or trading-name transfer.** Check which of 03590D or 03838G trades under the name |
| 5 | Avalon College Australia | 04384B; 04076C | **04384B not found; 04076C registered: Avalon College Pty Ltd**, 480 Avalon Rd, Avalon VIC, 7 courses | **discrepancy:** a provider by that name is live with 7 courses | **unresolved: successor or wrong provider mapping.** If the platform's provider is 04076C, its courses may have been re-registered under new codes (new items in the edition): check the 59 `new` items for 04076C |
| 6 | Nexgen Institute | 04151H | **not found** | none | **closure (probable)** |
| 7 | SAIBT / CELUSA | 02193C | **not found** | none on the register | **unresolved: merger candidate.** Pathway colleges are commonly absorbed by a partner university; evidence is needed and **not assumed** |
| 8 | AISHE | 04331D | **not found** | none | **closure (probable)** |
| 9 | Australian Educare College | 04027A | **not found** | none | **closure (probable)** |
| 10 | Platinum Institute Australia | 03433F; 04409J | **03433F not found; 04409J registered: Platinum Institute Pty Ltd**, Melbourne VIC 17 courses, Toowoomba QLD 3, Townsville … | **discrepancy:** a same-name provider is live under 04409J | **unresolved: successor provider (probable).** The old registration 03433F left and a new entity is registered. Successor proposal for Layer 4; **no automatic transfer** |
| 11 | Australasia International School | 02747G | **not found** | none | **closure (probable)** |

## Summary

| Proposed status | Providers |
|---|---|
| Closure (probable), code to confirm | 1, 2, 3, 6, 8, 9, 11 (7 providers) |
| Successor (probable) | 10 Platinum (04409J) |
| Unresolved, live same-name registration | 5 Avalon (04076C) |
| Unresolved, possible merger or trading-name transfer | 4 ANIE, 7 SAIBT/CELUSA |

**Decisions needed (Layer 4 or Platform Admin, one item each):**
- confirm closure for the 7;
- record a successor for Platinum if confirmed;
- resolve the Avalon mapping;
- seek evidence for ANIE and SAIBT/CELUSA.

**Route for confirmed successors:** the existing provider-departure record ("record any successor"). No course or field transfer from this review.

**Ask (S1-Build):** for the 11 provider UUIDs, return their CRICOS provider codes and whether any of the 59 `new` codes in the 1 Dec edition belong to 04076C or 04409J. Derived values only.

---

## Addendum: legal-entity and continuity evidence for the four held providers

Requested by Programme Control 18:22:50 ("return exact legal-entity/continuity evidence before any transfer proposal"). Public web sources only, read 18:30–18:40 AEDT; no capture.
- Third-party listings are **leads, not authority**. The CRICOS register and TEQSA are authoritative.
- **No successor, merger or transfer is proposed for approval here.**

| Provider (code) | Evidence | Reading | Status |
|---|---|---|---|
| **Avalon College Australia (04384B)** | One U RTO page: legal name **APEX AIM PTY LTD**, RTO 46459, CRICOS 04384B, Burwood VIC (https://www.oneuedu.com/en-US/rto/46459). DEWR 2027 VET provider allocations list "04384B APEX AIM PTY LTD 20" (https://www.dewr.gov.au/ne/download/17704/…). Live CRICOS 15 Dec: **not found**. The live **04076C** is **Avalon College Pty Ltd**, an ELICOS centre for students aged 10–17 at 480 Avalon Rd, Avalon VIC (Study Melbourne; Study Australia course pages) | **Two different legal entities.** 04076C is **not** a successor. The 2027 allocation listing for 04384B conflicts with its absence from the live register | **Unresolved:** registration status of APEX AIM PTY LTD needs confirming (S1-Build: whether 04384B's provider row and its departed codes match the edition). **Correction to 18:08:** the "live same-name registration" is a different entity |
| **Platinum Institute Australia (03433F)** | Live **04409J** = **Platinum Institute Pty Ltd**, RTO 46497 (One U, citing training.gov.au); courses in early childhood, mental health, individual support. Study Australia's "Platinum Institute Australia" is an RTO in **Building and Construction**, 351 Moorabool St, **Geelong** | Different names, addresses and fields. **Continuity not shown** | **Correction to 18:08: "probable successor" withdrawn.** Hold; treat as a separate entity unless legal continuity is evidenced |
| **ANIE (03682M)** | One U: ANIE CRICOS 03682M, Seven Hills NSW campus, data updated 09 Jul 2026. Live CRICOS 15 Dec: not found. No source links it to 03590D or 03838G | Registered at mid-2026, absent now. No continuity evidence | **Unresolved;** keep retired with history. The name-search matches (03590D, 03838G) are **not** evidence |
| **SAIBT/CELUSA (02193C)** | TEQSA: "**Online Institute of Higher Education Pty Ltd (formerly South Australian Institute of Business and Technology Pty Ltd)**", trading as Path Forward Institute of Higher Education and SAIBT (https://www.teqsa.gov.au/provider/online-institute-higher-education-pty-ltd-formerly-south-australian-institute-business-and-technology-pty-ltd). Study Adelaide: Eynesbury merged with SAIBT in 2025 (https://studyadelaide.com/study/institutions/saibt). SAIBT: Navitas to bring its SA pathway colleges under one name, Eynesbury College (https://saibt.sa.edu.au/?p=6091) | **Legal entity renamed. Pathway operations consolidated into Eynesbury College (Navitas).** | **Merger evidenced at operator level.** A course successor needs Eynesbury College's CRICOS code and course-level identity (GOLD2). Layer 4 item, **no automatic transfer** |

### Revised R6 summary

| Status | Providers |
|---|---|
| **Closure (probable): keep retired, history preserved** | Pacific Islands Institute, Redlands College, Mid City College, Nexgen, AISHE, Australian Educare College, Australasia International School (Programme Control 18:22 safe disposition) |
| **Merger evidenced (operator level)** | SAIBT/CELUSA → Eynesbury College (Navitas). Course-level successor not yet identified |
| **Unresolved; separate entities, not successors** | Avalon (04384B ≠ 04076C); Platinum (03433F ≠ 04409J) |
| **Unresolved; no evidence** | ANIE (03682M) |
