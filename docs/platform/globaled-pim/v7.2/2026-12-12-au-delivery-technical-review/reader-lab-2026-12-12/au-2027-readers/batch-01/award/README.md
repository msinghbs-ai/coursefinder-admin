# Edith Cowan University scholarships for 2027

Review only · 13 December 2026 Melbourne · provider `fac03540-a412-4c76-a5ab-cd338d7760db`

Eight active published awards had a 2027 heading and commencement evidence, eight empty `academic_year` fields and seven existing 2027 study start labels. Creative Excellence also lacked the start label. All eight already had a monetary amount or percentage. The SQL used stored, untruncated `page_text_v1` results from build `45a0b7eabcb9`. No recapture, model call, write or activation.

## Rehearsal for Claude

1. Run `award-checks.sql` read only and compare with `award-receipts.json`. Require eight distinct award IDs, matching ECU URLs, source IDs, hashes, evidence IDs and true results in all three check columns. Hold on drift. The linked and reader evidence IDs can differ while the URL and digest agree. Line numbers are one-based. The scholarship award checker verifies the name and one component quote only. The year check also requires an exact heading and a commencement line. The supplied basis labels are review annotations. Exclude multi-year awards, closing dates and inferred rollovers.
2. Run `c9-replay.sql` and compare with `c9-results.json`. This adds the `ecu-c9.json` block in memory to version 3, MD5 `7fe185df750015513514e4a6e92982fc`. Require all seven mapping checks to pass. The base returns missing, Kickstart agrees, a changed year disagrees and absent title metadata, a range, two editions or missing AUD each return missing. Empty output means the pins failed. The expected year, stable key and component describe the review fixture. C9 validates a supplied comparison case and cannot populate a blank year.
3. Before integrating, recheck the latest version and existing scholarships block. Preserve every other module. Use the established draft and qualification process only after broader ECU regression checks. The award checker can use the fixed amount expression without C9's edition and section checks. Test for collisions on other bursaries before activation. Do not pass this partial block as a complete mapping or enqueue these sparse probes as award records.

## Interpretation and holds

| Award | Evidence to review |
|---|---|
| Americas, ASEAN, Europe and North Asia | 20% for standard course duration, subject to eligibility |
| Nursing C33 | 20% for the first year only |
| Creative Excellence | 10% for standard course duration |
| Kickstart | AUD 5,000 total in two conditional AUD 2,500 instalments. Retain campus, nationality and enrolment conditions. |
| Success | Starts at 15% and may progress to 20% and 25%. Hold the existing 25% headline for tier review. |

No course eligibility or scholarship mappings are inferred. The award reader does not write `academic_year`. The separate `public.svc_scholarship_apply_records` route requires `scholarship_source_key`, absent on both ECU source records, and can replace other fields. Retain these eight year findings as evidence pending a governed year update path. Never invent a source key or copy a percentage to every course. Count new coverage only after a catalogue read-back.
