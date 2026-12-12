# UNSW English policy increment: qualification result · 12 December 2026

Calling chat: Platform Admin (SS-Programme-Control handover, 18:10)
Responding chat: COORD-S1
Assignment: Qualify the UNSW English policy increment on stored evidence and return course outcomes.
Return to: Platform Admin and SS-Programme-Control, one RM0 record.

**Verdict: do not apply the patch.** It passes the mapping check, but no production writer reads it. The only service that does read it is the qualification observer, and that would treat all 667 UNSW courses as ambiguous. No value can be gained through this route.

Engine hold kept. No mapping version saved, no activation, no catalogue write. 0 Firecrawl credits.

## 1. Read-only SQL (step 1)

`UNSW-english-update.sql` (md5 `b655486257ac9fc29c407c3207421782`) ran verbatim, read-only, at about 18:20.

| Output | Result |
|---|---|
| decision | `REHEARSAL_ONLY` |
| verified_courses | 4 |
| test_sections | 3 |
| ba_unchanged | true |
| parent_checks | v14 and v20 both `ok`, both `preserved` |
| held_do_not_import | 6 |
| course_dispositions | 21 |

The inputs did not drift. v14 (active) and v20 (draft) are untouched. No new version was saved.

## 2. What consumes `english_policy_v1` (step 2)

| Service | Reads the mapping's `english` block? | Notes |
|---|---|---|
| `security.english_level_apply_v1` (the policy English writer) | **No** | Reads the latest *approved* `english_policy` row in `pipeline.provider_policy_proposals`: `proposal->levels`, `proposal->level_rules` (title pattern plus study-level group) or a level named on the course page. UNSW has none approved (2 proposed, 1 no_values, 2 rejected, 8 superseded). |
| `security.engine_module_observation_v1` (qualification observer) | Yes | Used for module qualification comparisons, not for writing. It recognises only three selectors: `study_levels` on its own, `exact_titles`, or a `default` rule. |
| The 753 active UNSW `…:eng-policy-faculty:…` rows | n/a | Written on 4 December from stored copy `aa02adf3`. No live function contains that key, so they came from a one-off write, not a route that reads the mapping. |
| Pilot main (`1b4c5c851`), all of `supabase/`, `cloudflare/`, `src/` | — | The string `english_policy_v1` does not appear anywhere. |

## 3. Private rehearsal of the patch (step 3)

I applied `UNSW-english.patch.json` (RFC 6902) once to an in-memory copy of v14, then replayed the observer's rule-choice loop, as in the live source, for all 667 active international UNSW courses.

| Mapping | Courses resolved | Ambiguous (observer returns nothing) |
|---|---:|---:|
| v14 as it is | 4 (3 by `UNSW-C91-MED-PGCW-EXACT`, 1 by `UNSW-C91-ENG-UG-EXACT`) | 663 |
| v14 with the patch | **0** | **667** |

- **Why it breaks:** the new rule's `match: {course_codes: [...]}` is not a selector the observer knows. It treats an unknown selector as ambiguous and stops checking any further rules, for every course. Because the rule sits at precedence 1, this happens whatever order the ties fall in.
- **001916C (Bachelor of Arts)** is ambiguous before and after.
- **Second application:** refused at the `/english/evidence` test, as SS-PC designed.

**Failed stage:** writing, because the production English writer does not read mapping rules. **Second failed stage:** observation, because `course_codes` (and v14's own `study_levels` plus `faculty_from_course_page` selector) is not supported.

**Smallest fix, configuration only, no code:**
- **Bachelor of Arts:** nothing to do. 001916C already holds active IELTS 6.5 (6.0 each), PTE 64 (54 each) and TOEFL iBT 90 (W23, R/L/S 22), equal to the policy (`ba_unchanged = true`).
- **Policy-level rules:** where a rule is needed, the governed route is an `english_policy` proposal with `levels` and `level_rules`, decided by the Platform Admin and then applied by `english_level_apply_v1`. That route matches by exact title pattern, not by course code.
- **If SS-PC keeps a mapping rule for qualification only:** use `match: {exact_titles: ["Bachelor of Arts"]}`, which the observer understands, never `course_codes`.

## 4. The six held PTE and TOEFL observations (step 4)

Source: stored policy `e372da37` (hash `b4c98896…`, prepared text identical to `c13ca6bf`).

| Policy section | Lines |
|---|---|
| TOEFL iBT, Arts, Design & Architecture | 266, 278 to 282 |
| PTE, Arts, Design & Architecture | 345, 357 to 361 |
| TOEFL conditions | 259 to 264 |
| Cross-faculty rule | 262 |
| IELTS exceptions | 187, 199 |
| Law & Justice faculty | 190, 269, 348 |

### Programme identity

- **The names don't match exactly.** The PTE and TOEFL named lists print "Bachelor of Social Work/Arts", "…/Criminology & Criminal Justice" and "…/Social Sciences", with no "(Honours)".
- **Our catalogue has only the Honours versions:** 074888J (program 4045), 082207F (program 4034) and 110659H (program 4046). The course pages show those program codes. They link to the central English page and say "Check the specific English language requirements for this program", but print no scores.
- **The same policy page writes "(Honours)" in its IELTS table**, so the abbreviation is the page's own inconsistency.
- **Possible duplicate:** 082197C "…/Bachelor of Social Science" and 110659H "…/Bachelor of Social Sciences" are both active. It may be a duplicate catalogue record to review.
- **Not a machine match:** the GOLD2 order (CRICOS, own code, exact title) does not reach a match, and a partial title goes to Layer 4.

### Cross-faculty

- Criminology sits under Law & Justice (line 190), so 082207F is a cross-faculty double degree, where "the higher English requirements apply" (line 262).
- The higher requirement is the Arts, Design & Architecture named-list one in both tests:
  - **TOEFL:** 94 with W27, R24, L24, S23 (higher than Law & Justice's 94 with W25 and 23 elsewhere).
  - **PTE:** 65 with 65 each (higher than 65 with 54 each).
- Social Sciences and Arts are both Arts, Design & Architecture, so 074888J and 110659H are single-faculty.

**TOEFL version:** TOEFL iBT including Home Edition, "TOEFL for Australia" version only, 0 to 120 scale. MyBest is not accepted. The new Global TOEFL iBT (1 to 6) is not accepted.

### Proposals for a separate decision (Layer 4, person-approved; not admitted)

| Course | Test | Proposed requirement | Course evidence | Note |
|---|---|---|---|---|
| 074888J BSW (Hons)/BA | PTE Academic | 65 overall, 65 in each part | `12cf01ec` | Single faculty |
| 074888J | TOEFL iBT (TOEFL for Australia; Home Edition accepted; MyBest and Global 1–6 not accepted) | 94 overall; writing 27, reading 24, listening 24, speaking 23 | `12cf01ec` | Single faculty |
| 082207F BSW (Hons)/Criminology & Criminal Justice | PTE Academic | 65 overall, 65 each | `b41dc7c9` | Cross-faculty; the higher is still this |
| 082207F | TOEFL iBT (as above) | 94; W27, R24, L24, S23 | `b41dc7c9` | Cross-faculty; the higher is still this |
| 110659H BSW (Hons)/Social Sciences | PTE Academic | 65 overall, 65 each | `f1d79081` | Check duplicate 082197C first |
| 110659H | TOEFL iBT (as above) | 94; W27, R24, L24, S23 | `f1d79081` | Check duplicate 082197C first |

**Kept held:**
- IELTS for all three: the IELTS exception names only the single "Bachelor of Social Work (Honours): 7.0, 7.0 each" and "…(Honours)/Bachelor of Laws".
- The Cambridge rows for the same named list (lines 424 to 440 and 503 to 515): outside this scope.
- 110654B (postgraduate conflict).
- The 17 HOLD_DOUBLE_OR_EXCEPTION courses.
- No Bachelor of Arts default was applied to any of them. The v20 hold rule is not removed.

## 5. Outcome counts (step 5)

| Measure | Result |
|---|---|
| Unchanged controls | BA's 3 tests unchanged. v14 and v20 unchanged. 0 mapping versions saved. |
| Newly supportable missing values through this patch | 0 (no production reader consumes it) |
| Proposals for Layer 4 | 6 (table above) |
| Course dispositions | REVIEW_NAMED_PTE_TOEFL_ONLY 3, HOLD_DOUBLE_OR_EXCEPTION 17, HOLD_ADA_POSTGRADUATE_CONFLICT 1 |
| Duplicate writes | 0 |
| Firecrawl credits | 0 |
| Admissions | 0. The rehearsal is not counted as admission. |

## For SS-Programme-Control

The JSON patch shape is right for the mapping check, but the target is wrong for production. Future English increments should be either:

1. an `english_policy` proposal (`levels`, `level_rules` with exact title patterns and study-level groups) for the Platform Admin to decide; or
2. course-level Layer 4 items where identity is abbreviated, as here.

Mapping `english` rules only help qualification observation, and only with `exact_titles`, `study_levels` alone, or `default`.
