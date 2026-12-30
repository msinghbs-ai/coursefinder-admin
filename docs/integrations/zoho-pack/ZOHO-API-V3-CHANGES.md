# Zoho API v3: changes against v2

**For:** Divya (Zoho Creator and Zoho CRM). **Address:** `zoho-api-v3` (same keys scheme as v2, its own v3 key). Zoho API v2 keeps running unchanged beside it.

This lists what v3 returns differently from v2, newest first. Fields, columns and actions are only added; ignore what you do not use.

## 31 December 2026 (releases #2722 and #2739)

**English: the score for each skill.** Each entry of `english_requirements` on `search`, `course`, `courses` and `sync` has one new field beside today's: `subtest_scores { listening, reading, speaking, writing }`.
   - For example `{"listening": 7, "reading": 7, "speaking": 7, "writing": 6.5}` with `min_overall_score` 7 and `min_band_score` 6.5.
   - Each score is as held. A null skill, or null as a whole, means not held; `min_band_score` may still be there. Do not fill a skill from it.
   - The course CSV has the same columns as before, without the four skills. v2 does not change.


1. **Course fee: the year the student would start, with next year's fee beside it.** This applies to `search`, `course`, `courses`, `sync` and the course CSV. Until now v3 gave the newest fee held, so next year's fee replaced this year's as soon as it was published.
   - `tuition` holds the fee of the year in force: the year of the course's next start, or, when no start is held, the year it will be in about four months.
   - `tuition.year_in_force` (new) is that year.
   - `tuition.next_year` (new) holds the later fee when one is held: `year`, `amount`, `currency`, `basis`, `basis_label`, `annual_amount`, `annual_is_derived`, `source`. Otherwise it is null.
   - `tuition.year_status` has one new value, `next_year`: only a later fee is held. `year_label` then says so, for example "2028 fee, no 2027 fee held".
   - `tuition.basis` has one new value, `first_year`: the amount is for the first year only and `annual_amount` is null. Until now these fees said `unspecified`.
   - The CSV has the same columns; its fee columns follow the same rule. v2 does not change.

## 30 December 2026 (release #2714)

1. **`course` with `edu_country`: a new answer, `not_available`.** `entry.resolution.outcome` can now be `not_available` (`rule` `country_not_available`): the provider says the course is not available to applicants with education from that country. Until now such a course answered `case_by_case`.
   - Show it as "Not available", never as "case by case".
   - `note` holds the whole row of the provider's document, in its own words. It can also state another way in, for example the bachelor entry minimum. `words` holds the statement alone, `source_url` the document and `as_at` its date. `rows` is empty.
   - The other three answers are unchanged. v2 does not change.

## 21 Nov 2026

1. **Course CSV export (`export`, entity `course`): English test columns.** The v2 columns stay first, unchanged and in the same order. Nine columns are added at the end:

   | Column | What it holds |
   |---|---|
   | `toefl_ibt_overall` | Lowest TOEFL iBT overall score the course accepts |
   | `toefl_ibt_band` | Lowest TOEFL iBT section score, where the course states one |
   | `cae_overall` | Lowest Cambridge C1 Advanced overall score |
   | `cae_band` | Lowest Cambridge C1 Advanced component score, where stated |
   | `det_overall` | Lowest Duolingo English Test score (Duolingo has an overall score only) |
   | `oet_overall` | Lowest OET overall score (numeric scale) |
   | `oet_band` | Lowest OET subtest score (numeric scale), where stated |
   | `oet_grade` | OET letter grade the course asks for (for example `B`), where stated |
   | `oet_subtest_grades` | OET letter grade for each subtest, for example `Listening B, Reading B, Speaking B, Writing C+` |

   An empty cell means not held, not "no requirement". The export response reports `api_version: "zoho-v3"` for the course file. The provider, campus and contact files are the v2 files.

2. **Countries in the change stream and CSV: Australia, New Zealand and Canada.** The setting `zoho.sync_countries` now holds AU, NZ and CA (it was AU only). Because the setting is shared, **v2 `sync` and `export` include New Zealand and Canada as well**. New Zealand and Canada providers, campuses, contacts and courses arrive through the normal delta sync over the next cycles. Each item carries its `country_code`, so you can filter or route them.

## Earlier v3 additions (13 to 21 Nov 2026)

`search`, `course`, `courses`, `scholarships`, `scholarship` and `rankings` carry the v3 additions described in the Website API v3 guide: intake start-date status, description excerpt, the top five scholarships of a course, entry requirements by the student's country of previous education (`edu_country`), scholarship detail fields and paging.
