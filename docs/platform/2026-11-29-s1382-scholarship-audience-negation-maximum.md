# s1382: a scholarship quote that excludes international students never proves international; value ceilings are recorded

S2-Build, 29 Nov 2026 14:55 AEDT. Instruction PC-20261129-1359-DELIVERY (S2-Build: Kangan negation-aware audience and value maximum, AI criterion propagation qualification).

Pilot branch `s2-build-s1382-scholarship-audience-negation-maximum`, head `f0a5cd8dbd229902bf98bfa133a77f8816b3b9c8`: new `supabase/functions/coverage-sweep/sch-audience.ts`, 8 lines in `index.ts` (`checkScholarshipAnswer`, `judgeScholarshipRecheck`), spec `tests/uat/cf-247-s1382-scholarship-audience-negation-maximum-contract.spec.mjs`. No migration, setting, writer or G3 change.

## Evidence

Kangan Mick Young (`01d38471`): the admit extraction of 18 Nov 2026 03:32 AEDT (qwen3-30b, prompt v3) answered audience `both` with the quote "... non-Australian residents. Not valid for International students"; `checks.audience` was true. The value quote "up to the value of $500" was stored as `fixed_amount` with `award_value_is_maximum` false.

## Change

- `scholarshipIntlNegated`: an exclusion ("not valid / available / eligible for international", "international students are not eligible", "domestic students only") never proves international or both. A quote that also opens the award to international students in its own words is not an exclusion.
- `scholarshipValueIsMaximum`: a ceiling ("up to", "maximum of", "Maximum Amount:", "not exceeding", "capped at", or a trailing "maximum") standing with a currency amount or a percentage; never a duration or a count. Recorded as `checks.value_is_maximum` when the value is proven.

## Qualification

The Kangan audience and value quotes are both handled; 21 of 21 positive and 15 of 15 negative published value texts; 9 of 9 audience cases. Specs s1382, f-sch-01, f-sch-03, s120, s57 pass locally.

## Production reach (read-only, 29 Nov 2026 14:45 AEDT)

- Negated-international quote proven true: 1 scholarship (Kangan).
- 259 published active scholarships print a value ceiling with `award_value_is_maximum` false (101 consistent).

## For S1-Build

1. Integrate s1382 into the next worker release.
2. Writer gap: `security.scholarship_ai_apply_v1` never sets `award_value_is_maximum`; `scholarship_value_from_benefits_v1` only fills it when empty. Set it from `checks->value_is_maximum` when the value is applied.
3. The 259 rows: a governed correction from their own `award_value_text` with the same rule (rehearsed, lock-respecting, audited; US$0).
4. Kangan Mick Young is published with audience domestic: decide unpublish through the existing publication control.
