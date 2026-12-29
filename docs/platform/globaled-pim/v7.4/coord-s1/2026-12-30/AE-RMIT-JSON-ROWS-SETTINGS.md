# RMIT #2673 academic entry row settings — 30 Dec 2026, 01:57:11 AEDT

**Proposal only.** Releases 440/441/444/452, code of #2673 and #2676 reviewed (not deployed), existing C6 88 draft remains untouched. No new capture, no new run, no actual rule or mapping saved. Signed exact fixture hashes and course control set in [RMIT university record](../../universities/8e1adb6c-rmit.md), 29 Dec 23:06. New browser observation from own public 079303K AD026 (International selected, own CRICOS 079303K and program AD026, 2027 fee label independent of entry year): one `.calculator script` assignment of `window.ENTRY_REQUIREMENTS_DATA`, JSON value only (not executed by us), 34 country keys including `india`, `nepal`, `other_country`; exact field names `name`, `gpa`, `description` confirmed. No Firecrawl, no latest stored-byte proof of script just because same URL.

## Proposed national-only mapping for reviewed undergraduate URL cohort

```json
{
  "shape": "json_rows",
  "study_level": "Undergraduate",
  "audience": "international",
  "records": {
    "fields": [
      "script=window.ENTRY_REQUIREMENTS_DATA",
      "within=.calculator",
      "list=*",
      "country=$key",
      "qualification=name",
      "note=description",
      "mark:only=^All India Senior School Certificate \\(AISSC\\) – 10\\+2$|^Indian School Certificate \\(ISC\\)$|^State Boards of Education \\(Higher Secondary Certificate, HSC\\)$;scale=percentage=gpa",
      "mark:only=^Nepal Higher Secondary Certificate \\(HSC\\) or Proficiency Certificate \\(PC\\)$|^Nepal HSC or PC plus completion of first year at a recognised university or tertiary institution$;scale=percentage=gpa"
    ],
    "marks": [
      "percentage=^(?:Minimum average of[[:space:]]+)?([0-9]{1,3}(?:\\.[0-9]{1,2})?)[[:space:]]*%$"
    ],
    "refused": [
      "^(?:Not accepted|Not eligible)$"
    ]
  }
}
```

Use `aer.course_country_rows` with `data=json_rows` only under new #2676 own-page data chain. One mapping must be selected by own URL and qualification level; no global catch-all for all RMIT awards. Keep audience and level deliberately scoped to exact signed international undergraduate offers; associate degree eligibility and level encoding must be reviewed separately. `only` excludes every global and unspecified qualification for this experiment; use exact printed names and test on all four raw copies. Do not weaken strict percentage anchor to consume the conditional Nepal route: `65% or equivalent GPA ... case-by-case` must not become unconditional 65%. Exact refusal phrase from signed raw data still required; `Not applicable` is not equivalent to not accepted, and discretionary result retains HOLD. Explicit not accepted only if the source says it. Candidate fields and regex are not parser/qualification proof.

### Actual 079303K UI data observed

| Country key | Qualification name | gpa | description |
|---|---|---|---|
| india | All India Senior School Certificate (AISSC) – 10+2 | Minimum average of 60% | Graded academic subject average; excludes Work Experience, Physical & Health Education, Art, Religious and General Studies |
| india | Indian School Certificate (ISC) | Minimum average of 60% | Same exclusions |
| india | State Boards of Education (Higher Secondary Certificate, HSC) | Minimum average of 65% | Same exclusions |
| nepal | Nepal Higher Secondary Certificate (HSC) or Proficiency Certificate (PC) | 70% | Blank |
| nepal | Nepal HSC or PC plus completion of first year at a recognised university or tertiary institution | Not applicable | Blank; not rejected qualification |
| other_country | Cambridge GCE ‘A’ Levels / Pearson International Advanced Levels | Minimum 4 points for 2 A Level and 1 AS Level subjects.i.e. DE/E | Blank in other_country; India/NP copies print A=5,B=4,C=3,D=2,E=1 |
| other_country | Global Assessment Certificate (GAC) Level 3 | Minimum CGPA of 2.0 | Cumulative Grade Point Average |
| other_country | International Baccalaureate Diploma (IBDP) | 24 | Blank in other_country; IN/NP copies mention bonus and penalty points |
| other_country | Other qualification | Your academic eligibility will be assessed when you apply | No numeric criterion |

## Critical configuration boundary found from #2673 / #2676 review
The current op `entryAnswer` assigns `country_code` whenever `country=$key` resolves to a country, even when the qualification is IB/GCE/GAC. Global fallback is only tried when the country is not recognised. The India and Nepal arrays repeat these same global quals, while `other_country` leaves some descriptions blank: treating all 34 arrays as national would duplicate/misclassify them and lose their explicit scoring notes. In #2676 `entry_page_data_rows_v1` and submit select only newest URL-matching json_rows mapping. Thus adding a second matching mapping doesn't union scopes. **ENGINE to COORD: course-page JSON needs one mapping capable of per-list/per-record national versus global qualification routing, preserving same-mark different notes as conflict, with exact qualification identity; do not use an IN/NP alias or other-country rewrite to flatten globals.** Could safely test national allowlist alone first; no proposal to write only an incomplete credential set as complete. Source quote also omits note field in synthetic joined line; signed note span and conditions must survive existing proof/writer, not silently truncate or discard. 

Global-specific prospective marks (not saved, only once global selection/condition path is expressible): for exact IBDP only points=^([0-9]{1,2})$, GAC only gpa=^Minimum CGPA of ([0-4](?:[.][0-9]{1,2})?)$, Cambridge/Pearson only points=^Minimum ([0-9]{1,2}) points for .+$. Hold 110804D Other qualification bare 33, 061154K selection task and 079303K Maths must remain separate. Compare 110804D 85/85/90, 111191J 70/70/75, 061154K and 079303K 60/60/65; Nepal direct negative/conditional in first two versus 70% and NA in last two; retain prior central 3.2 alternative conflict in associates. Do not copy values into country rows. Four raw positives < 5 required; add fifth current exact-code own young copy from known 66, plus negative 060830J, mismatched/ambiguous 0100709/0100714, unchanged domestic rows; test only once signed route available and gate permits. Prior 213 strict reasons remain, 57 domestic-only, 108 young copies no recapture. Admit now gain 0.
