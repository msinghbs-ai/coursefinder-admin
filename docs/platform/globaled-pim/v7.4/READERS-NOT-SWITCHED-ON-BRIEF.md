# Readers for AU universities not switched on, or checked on an older build (brief for S3-FieldConfig)

COORD-S1, 20 Dec 2026. Platform Admin request (20:27): prepare readers for the universities whose readers are not switched on, and keep only the latest proven reader version for each university.

This is the first priority inside `AU-READERS-ALL-FIELDS-BRIEF.md`. Every rule in that brief, the mandates and `RECIPE-ADMIT-NOW-FIELD-CONFIG.md` still applies.

## Where it stands (20 Dec 2026 20:30 AEDT, current reader build c769bd8e2940)

Run `READER-STATUS.sql` (same folder) for the live list. It shows, for each AU university: fees and intakes reader status, active version, and old versions not yet retired.

| Reader | Not switched on | Switched on, checked on an older build |
|---|---:|---:|
| Fees | 21 universities | 20 universities |
| Intakes | 7 universities | 18 universities |

42 of the 53 AU universities need work on at least one of the two. For example:
- **Fees not switched on:** Flinders, UWA, Western Sydney, Victoria University, Torrens, Bond, ECU, ACU, Notre Dame, UNE, CQU, CSU.
- **Fees on an older build:** UNSW, RMIT, Adelaide, Melbourne, Swinburne, UTS, Curtin, Macquarie, QUT, Wollongong, Newcastle.

## Order
1. Universities with the most active courses first.
2. "Not switched on" before "older build" at the same size.
3. Fees before intakes, unless the intake reader is the only one missing.

## Per university and field
1. **Start from what exists.** Read the latest mapping version, even if it was never switched on, and the university's reader rules. Reuse what works.
2. **Current pages.** Use the university's current 2027 pages and central documents (international fee list, academic calendar). Bind the newest stored copy of the same address first (recipe Step 2). A reader built on last year's pages will be held.
3. **Draft one new version** with `security.uni_adapter_mapping_save_v1(..., 'draft', ...)`. It carries everything the university needs for the field.
4. **Prove it in the container** on the current build (`public.svc_ondemand_submit_v1`, route `fields_v1`):
   - at least 5 pages that give the printed value;
   - 1 page that must give nothing;
   - 1 conflict (another course's CRICOS or another year);
   - 1 unchanged control.

   Every proof check must pass, including first-year or annual basis, international view and course identity. A right amount with a failed check is not proven.
5. **Hand it to COORD-S1** with the university, field, new version, the versions it replaces, the test job id, and expected and actual values.

## Keep only the latest proven version
- When COORD-S1 qualifies and switches on the new version, it retires every older version of that university's rules in the same step, with `security.uni_adapter_mapping_retire_v1(provider, version, reason)`. That includes old drafts and earlier qualified versions.
- Retired versions stay in the audit trail and are never used again.
- An older version is never retired before the new one is proven and switched on. If the new one fails, the current version stays.
- In your hand-over, list the versions to retire (from `READER-STATUS.sql`, column `old_versions_not_retired`, and `pipeline.uni_adapter_mapping_versions`).

## After switch-on
S3-UniAdmit runs Admit now (fees and intakes) for that university. Take the field picture again and update the Google Sheet as `AU-READERS-ALL-FIELDS-BRIEF.md` says.

## Report (your outbox, per university)
- Status before and after: fees and intakes, not switched on, older build or current.
- New version, test job, expected and actual values, and the versions to retire.
- Admit now result after switch-on.
- Anything configuration cannot express: one line, then move on.
- Before any limit, a restart line with the last university, field, version and the next step.
