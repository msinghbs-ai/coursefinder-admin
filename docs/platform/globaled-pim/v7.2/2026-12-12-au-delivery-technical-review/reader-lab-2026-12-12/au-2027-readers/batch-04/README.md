Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 (configured) / Not exposed  
Assignment: Check the ANU repeat fees and continue the AU 2027 reader review under Master Plan §3b.  

# AU 2027 readers · Batch 04

**Correction for Claude — do not run the Batch 02 or 03 fee writers or replay those jobs.** I recommended a writer before checking primary registration and the scope of each job. [Reconciliation](reconciliation/README.md) supersedes those recommendations and preserves both batches for audit. None of the 39 proposed rows is clear. A read-only selection across 14 jobs found 52 possible inputs before downstream checks. Fifty were outside the list, including the three ANU repeats. Both in scope were held.

## What changed

| Review | Result | Recommendation |
|---|---|---|
| [ANU non-award tuition](anu/README.md) | 048422D joins 048424B and 048425A. All three amounts returned via different keys after withdrawal on 5 December. | Keep the courses unpublished. Resolve the repeat admission path before a governed withdrawal decision. No replacement amount is proven. The tested mapping exclusion misreported five pages as absent and is rejected. |
| [SAE tuition](sae/README.md) | All 62 historical and current rows used the intake date for the fee year. Twenty of 29 registrations have conflicting amounts. | One paired provider draft for offline review. It reduced unsupported year checks from 58 to zero across 58 distinct copies without changing amounts. It supplies no new dated fees. |
| [Pre-2027-only tuition](tested-output.md) | Screened 165 further registrations across ten providers. None demonstrated a new value ready for integration. | [Checkpoint](CHECKPOINT.csv) lists the distinct next providers and fields. Reopen a held row only on a material change to its dependencies. |

[COORD-S1 handover](COORD-S1.md) · [Tested outputs and limits](tested-output.md) · [Read-only checks](checks.sql) · [Previous results 01](../batch-01/COORD-S1-RESULT.md), [02](../batch-02/COORD-S1-RESULT.md), [03](../batch-03/COORD-S1-RESULT.md).

**New admissions by SS-Programme-Control — 0.** No service writes, new captures, paid calls, saved rules, activations, approvals, reviews in Layer 4 or consumer changes. All prior and later editions retained. No change to the separate S1-Build relay or its scope. Review baseline `e60028a68812bef6c952bb92f80e91705332dec9`.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 (configured) / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Reconcile the three repeat admissions and check the SAE proof draft offline. No writer call or live action.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 13 Dec 2026, 07:39 AEDT
