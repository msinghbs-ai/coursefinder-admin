# Review tests • 13 December 2026, Melbourne time

Scope under Master Plan §3b. Database observations from 07:19 to 07:35 AEDT. Clock, build and active cron count sampled at 07:29 and 07:35 (22 on each check, lane delta zero). [Recheck SQL](checks.sql) and [live function identifiers](reconciliation/contracts.csv). The values below count distinct registrations except where labelled. Results reflect review-only SQL and offline reader tests.

| Check | Before | After | Decision |
|---|---:|---:|---|
| [SAE](sae/README.md), target-year proof across 58 distinct stored copies | 58 | 0 | One paired draft. No date inferred. |
| [ANU](anu/README.md), 21-copy field trial per version | 15 reads | 10 reads | Rejected. Five false absences on each version. |
| [Earlier proposed fees](reconciliation/README.md), exact primary code and no unresolved hold | 0 of 39 on recheck | 0 of 39 | Cancel prior admission and replay recommendations. |
| Live disputed ANU rows / SAE active 2027 rows | 3 / 29 | 3 / 29 | Existing state unchanged in the review interval. |
| Additional canonical admissions by this lane | 0 | 0 | No live operations. |

### Older-only tuition screen

[165 course rows](screen/older-only.csv) at ten further providers in [CHECKPOINT.csv](CHECKPOINT.csv). Active courses open internationally with active provider tuition before 2027 and none at or beyond 2027. [Provider dependencies](screen/provider-pins.csv) give the latest and active mapping hashes, rules and schedule keys. The rows retain source, reader build, returned codes, prior outcomes and receipt counts. This first pass used one mutually exclusive reason per registration.

- 10 pending or protected, 76 with prior results or receipts, 55 without a bound copy and one without matching prepared text.
- Nine did not have 2027 within 145 characters of a dollar sign. This screen cannot rule out a fee elsewhere.
- Fourteen had a nearby figure but no matching registration in the returned codes. Twelve of these were SAE. The other SAE older-only row already had a hold. These 13 are separate from the 29 SAE 2027 registrations.
- No new field value proposed by the screen. Existing fee lists require separate individual coverage and receipt comparisons. Do not infer a fee from proximity, a title alone when codes conflict, a different edition, a capture date or an intake.

Latest readback confirmed the earlier writer selection, ANU receipt joins, SAE 62-row history and validator results. Newcastle 111333M changed its recorded hold from BULK_PROOF_TARGET_YEAR to TARGET_YEAR_UNPROVED during review. No eligibility change. No cohort close-out. Remaining work includes independent tuition schedule checks and unreviewed AER, English, intake, explicit deadline, scholarship and official-link cases.
