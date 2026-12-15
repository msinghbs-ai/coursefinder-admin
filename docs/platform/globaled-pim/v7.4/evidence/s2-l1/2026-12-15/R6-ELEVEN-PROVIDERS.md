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
