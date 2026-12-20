# ANU 00120C and UWA 00126G · India and Nepal entry · reconciliation and draft rules · COORD-S1 · for PC review

Snapshot 19 Dec 2026, about 10:50 AEDT, from `catalogue.provider_entry_matrix` and the stored copies. These are matrix rows at provider level; there are no course rows in either university.

## ANU 00120C (provider e47a940d)

| Country / qualification | Active | Proposed (20, 27 Nov) | Current copy | Disposition |
|---|---|---|---|---|
| IN · AISSC (CBSE) · undergraduate | 11 rows, ev 7472fb7f (70→10.5 … 99→20.0) | 11 rows, ev d2be9b38, **min_value null** | | **G** (active held). Reject the 11 proposals: no value. |
| IN · ISC · undergraduate | 11 rows, ev 352185ce (70→77 … 99→96) | 9 rows, ev 2bc2e8aa, **band and value swapped** (band "Indicative score required: 77", value 70) | Values equal the active rows where both are printed | **G**. Reject the 9 proposals: column swap. Extraction defect in trial mapping bbaa7241 v2 on this layout (negative control). |
| NP · postgraduate (prior degree, Nepal 4-point GPA) | **none** | none | `70a4853a` sha `9d64cb0506696f9264a0789bd66e00ab72104029476f28f5d8fbad4fa6815925` (7 Dec), "postgraduate-program-indicative-entry-requirements/nepal": ANU GPA 4.0/7.0 → 1.0/4.0; 4.5 → 1.5; 5.0 → 2.0; 5.5 → 2.5; 6.0 → 3.0; "PM = Pass Mark" | **B** (stored, not read). New rule draft below. |
| IN · postgraduate | none | none | **No stored copy** of the matching India page | **A**: UniScout source role "ANU postgraduate indicative entry — India" |
| NP · undergraduate | none | none | No stored ANU undergraduate indicative page for Nepal | **A**: absence not proved |

**Draft extraction rule ANU-PG-GPA v3** (new `aer_table_mappings` row; untested; HTML_TABLE is pre-authorised):

```json
{"url_like": "https://study.anu.edu.au/apply/postgraduate-program-indicative-entry-requirements/%",
 "mapping": {"shape": "band_ladder", "reader": "aer-table-map-v1", "audience": "international",
  "table": {"header_contains": ["anu gpa", "local gpa"]},
  "band_header": "ANU GPA", "value_header": "Local GPA", "country": {"from": "url_slug"},
  "level": "postgraduate_prior_degree", "scale_from_caption": true}}
```

**Acceptance:**
- Keep the scale printed in the caption ("Nepal 4-Point GPA", "PM=GPA 1.0") and the value as the printed fraction (1.0/4.0).
- Do not convert to a percentage.
- Keep the page's caveat as a condition: "actual conversions may vary … program-specific requirements".
- Postgraduate only. Never applied to undergraduate.

**Negative control:** the undergraduate page layout ("Entrance Rank | Indicative score required") must not match.

If `level` and `scale_from_caption` are not existing keys of `aer-table-map-v1`, this is the first missing operation: one line to the Platform Admin; no code.

## UWA 00126G (provider via canonical name "University of Western Australia")

| Country / qualification | Active | Proposed (8, 7 Dec) | Current copy `5f19b4cb` (27 Nov) sha `a70b71c784972186b8380ce5fbc2fa6a6b32ff2718fb05d131ce566e8daf90bc` | Disposition |
|---|---|---|---|---|
| IN · All India Senior School Certificate (CBSE) | **0** (74 IN rows superseded 3 Dec, reason "read again on newest copy") | 8 rows with values 9.0/70 … 19/98 that match the copy, but **qualification_name "Study"** | Table "All-India Senior School Certificate Points / ATAR Equivalent": 9.0→70, 12.0→80, 14.0→85, 16.0→90, 17.0→94, 17.5→95, 18→96, 19→98. Notes: best 4 subjects; grade points A1=5 … E=0 | **C** (qualification label missed). Do not approve "Study". |
| IN · Indian School Certificate (CISCE) | **0** | **none** | Table "Indian School Certificate Average / ATAR Equivalent": 60→70, 70→80, 75→85, 80→90, 88→94, 90→95, 92→96, 96→98. Notes: best 4 subjects, rounded down | **C** (table not proposed) |
| NP | none | none | Page has no Nepal entry | **A**: absence on this page does not prove UWA-wide absence |

**This is a loss.** UWA India had active values (the same numbers, under the correct CBSE and ISC names) until 3 Dec. They were superseded for a re-read that produced a defective proposal. UWA currently serves **no India academic entry at all**. Correcting this is a restoration from the current copy, not a new fill. It needs its own authority and a receipt.

**Draft extraction rule UWA-INTL-QUALS v1** (`aer_table_mappings`, HTML_TABLE):

```json
{"url_like": "https://www.uwa.edu.au/study/how-to-apply/pathways-and-eligibility/international-and-overseas-qualifications%",
 "mapping": {"shape": "band_ladder", "reader": "aer-table-map-v1", "audience": "international",
  "table": {"header_contains": ["atar equivalent"]}, "band_header": "ATAR Equivalent",
  "value_header_from_table": true, "qualification_from": "section_heading", "country_from": "qualification_map",
  "qualification_map": {"All India Senior School Certificate CBSE": "IN", "Indian School Certificate CISCE": "IN"}}}
```

**Acceptance:**
- Qualification = the section heading (CBSE or CISCE).
- Scale: points for CBSE, average for ISC.
- Conditions: "best 4 subjects", plus the CBSE grade-point note.
- Level Bachelor.
- Never cross boards.

**Controls:**
- Canadian High School section → not IN.
- The ISC average must not be read as CBSE points.
- The 8 CBSE values must equal the copy.

If `qualification_from` and `qualification_map` are not existing keys, that is the first missing operation: one line to the Platform Admin; no code.

**Next:**
- PC reviews both drafts. The authorised AER v2 draft facility saves them (no live setter).
- Preview on `5f19b4cb` and `70a4853a`.
- Settle through the existing AER decision route.
- Check the Admin resolver, Website v3 and Zoho v3 for IN, NP and Global on one UWA bachelor course and one ANU postgraduate course.
