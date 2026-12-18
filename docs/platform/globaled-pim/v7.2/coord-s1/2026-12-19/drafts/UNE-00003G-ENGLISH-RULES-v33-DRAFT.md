# UNE 00003G · English rules · draft v33 (parent v32) · COORD-S1 · for PC independent review

Untested. COORD wrote this draft from stored evidence and has not saved it through any setter. Provider `fa0e0d13-838a-42ff-b6a3-9cea84bd80b2`. Parent mapping v32 (state qualified, created 18 Dec 01:19Z). No module pointer exists for UNE English.

**Why.** Build #3776: the engine reads only three selector forms: `study_levels`, `exact_titles` and `default`. In v32, UNE-HDR uses `{plus, study_levels}` and UNE-LAW uses `{area}`. Both rules are precedence 3. The first one cannot be proved, so every course comes out ambiguous: the comparison returns 46 of 46 null (result 265, job bfc22740, v27 on c769bd8e2940; v32 carries the same two rules).

**Evidence.** Annex 00221 current version is `3eb57176-a2b4-4ab7-9f44-f1954155592b`, sha256 `fc0bc510e34dd97df0ce247eb03af0a46b7de5faa8101d1fc01b3846420615a7`. It prints these headings:
- "All Higher Degrees by Research and Master of Scientific Studies" (clause 13);
- "Courses in Law" (clause 9: IELTS overall 6.5, writing 6.5, no other band below 6.0; TOEFL iBT 91, writing 22). Clause 9 does not list the courses.

## Change: the `english.rules` array only. `levels`, `evidence` and every other rule stay unchanged.

| rule_id | match (only forms the engine reads) | level | precedence | Note |
|---|---|---|---|---|
| UNE-HDR | `{"study_levels": ["doctorate", "masters_research"]}` | HDR | 3 | `plus` removed |
| UNE-HDR-MSCS | `{"exact_titles": ["Master of Scientific Studies"]}` | HDR | 3 | Annex heading names this course; it is held as masters_coursework (000441G) |
| UNE-LAW | `{"exact_titles": ["Bachelor of Laws", "Bachelor of Laws - Undergraduate 4 Years", "Master of Laws"]}` | LAW | 3 | Single-award Law titles in the catalogue (016049G, 069338D, 079197G, 084919B) |
| UNE-LAW-COMBINED | `{"exact_titles": ["Bachelor of Accounting/Bachelor of Laws", "Bachelor of Agriculture / Bachelor of Laws", "Bachelor of Arts/Bachelor of Laws", "Bachelor of Business/Bachelor of Laws", "Bachelor of Computer Science/Bachelor of Laws", "Bachelor of Criminology/Bachelor of Laws", "Bachelor of Economics/Bachelor of Laws", "Bachelor of Environmental Science/Bachelor of Laws", "Bachelor of Media and Communications/Bachelor of Laws", "Bachelor of Science/Bachelor of Laws"]}` | LAW | 3 | **Interpretation for the reviewer.** Is a combined degree containing the Bachelor of Laws a "Course in Law"? If the reviewer is not satisfied, drop this rule; those courses then fall to STD. 114684H and 114685G are online only on the UNE schedule (release 33); their audience holds stay. |
| (all others) | unchanged | | | NURSING, SOCIAL_WORK, EDU_NESA, ANNEX-OTHER, STD default |

**Deliberately excluded:**
- Master of Laws (Research) 051776G and Doctor of Philosophy (Law, …) 065291B / 049930J match HDR only. They are not in any Law list, so no two precedence-3 rules overlap.
- Doctor of Education 088984E is held as `doctorate`, so it matches HDR. **The reviewer should confirm** that UNE treats it as a higher degree by research (the annex heading covers "All Higher Degrees by Research"). If not, add it to an exclusion before activation.

## Expected effect on the comparison cohort (46 receipts, result 265)

| Cohort group | Cases | Matched rule | Expected overall vs receipt |
|---|---:|---|---|
| doctorate (8 PhD titles) | 18 (IELTS 8, PTE 8, TOEFL 2) | UNE-HDR | 6.5 / 64 / 91 = receipts |
| masters_research (8 titles) | 20 (IELTS 8, PTE 8, TOEFL 4) | UNE-HDR | 6.5 / 64 / 91 = receipts |
| diploma / advanced diploma (4 titles) | 8 (IELTS 4, PTE 4) | UNE-STD | 6.0 / 57 = receipts |
| **Projected** | **46** | | **46 of 46 agree on overall.** The comparison scores components separately. |

**Controls for the preview:**
- Positive: PhD Band 1 119285E → HDR. Bachelor of Laws 016049G → LAW (IELTS W 6.5).
- Negative: Master of Laws (Research) 051776G → HDR, not LAW. Bachelor of Scientific Studies 095677B → STD (not MSCS).
- Unchanged: Bachelor of Nursing → NURSING_NMBA (precedence 1). Master of Teaching (Secondary) → EDU_NESA.
- Ambiguity check: no course matches two precedence-3 rules.

**Next steps after PC review:**
1. Save as v33 draft through the authorised draft facility.
2. Re-compare on the intended build c769bd8e2940 under s2059 (Pilot #2364).
3. If passed (agreement ≥ 0.95, coverage ≥ 0.9, ≥ 2 cases), activate English for UNE through `mapping_module_activate_service_v1` (actor coordination), one provider only, with figures recorded.

Live UNE default rows (IELTS 6.0 / PTE 57) stay as they are. No correction is implied.
