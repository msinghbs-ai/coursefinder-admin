# S3-FieldConfig field lanes: English and academic entry (v7.4.3)

COORD-S1, 21 Dec 2026, at the Platform Admin's request (04:04 "fasten up the coverage and build reader configuration fast now"; 04:41 "Yes give me their starting prompt"). Two more S3-FieldConfig chats work beside the original one, each on one field across all 53 AU universities. Returns to: **COORD-S1**.

## 1. The three S3-FieldConfig lanes

| Chat | Fields | Outbox (you write) | Inbox (COORD-S1 writes) |
|---|---|---|---|
| **S3-FieldConfig** (existing) | official link, fees, intakes, deadline, description, delivery mode, campus | `S3-FIELDCONFIG-TO-COORD-S1.md` | `COORD-S1-TO-S3-FIELDCONFIG.md` |
| **S3-FieldConfig-EN** (new) | **English** only | `S3-FIELDCONFIG-EN-TO-COORD-S1.md` | `COORD-S1-TO-S3-FIELDCONFIG-EN.md` |
| **S3-FieldConfig-AE** (new) | **Academic entry** only (India, Nepal and global kept separate) | `S3-FIELDCONFIG-AE-TO-COORD-S1.md` | `COORD-S1-TO-S3-FIELDCONFIG-AE.md` |

All mailboxes are in `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/` of `msinghbs-ai/coursefinder-admin`.

## 2. Everything in `S3-FieldConfig.md` applies to you
Read it in full on every start: the goal (section 1, for your field), "You decide" (section 2), the reading list (section 3), the loop (section 4), the hourly schedule (section 5, under your own chat name), lessons (section 6) and the footer (section 8). This file changes only:
- **your field** (section 1 above);
- **your outbox, inbox and restart prompt** (section 6 below);
- **the university order** (section 3);
- **the rules for working beside the other two lanes** (section 4).

## 3. University order (largest gap first; re-run `FIELD-COVERAGE-ALL.sql` each hour, it wins over this list)

**S3-FieldConfig-EN (English gap, 21 Dec 03:55):** UNSW 229, Melbourne 127, Macquarie 84, Torrens 70, UWA 68, Sydney 34, Victoria University 32, Flinders 30, Central Queensland 26, Adelaide 24, ACU 23, Southern Cross 15, Bond 15, SAE 15, La Trobe 15, QUT 15, Federation 10, JCU 13, then every other university with a gap.

**S3-FieldConfig-AE (academic entry gap, 21 Dec 03:55):** Sydney 422, Melbourne 410, UNSW 335, Flinders 292, Macquarie 276, Adelaide 272, Swinburne 204, La Trobe 199, Wollongong 196, Monash 194, Western Sydney 175, RMIT 174, UTas 154, Griffith 150, Bond 148, Curtin 143, UTS 139, Federation 134, UWA 133, then every other university with a gap.

Today only one university has a switched-on English reader and none has an academic entry reader, so most work is a first version. Use the university's central entry documents first (English policy page, entry requirements by country): one central document can fill hundreds of courses (`AU-READERS-ALL-FIELDS-BRIEF.md` step 3).

## 4. Working beside the other lanes
1. **Your module only.** Base each draft on the active version of your own module (`english` or `academic_entry`). Change only your module's keys. Never activate, qualify, retire or edit another module's version.
2. **Retiring.** When your new version is switched on, list for retirement only older versions that no module still uses as active. A version another module still points to stays.
3. **One university until it is closed (replaces "same university, same hour", Platform Admin 21 Dec 2026 10:24).** Claim a university from `coord-s1/AU53-UNIVERSITY-BOARD.md`, work every field of your lane there, hand over one cumulative version and close it with its record, under [`MANDATE-UNIVERSITY-COMPLETION-V743.md`](MANDATE-UNIVERSITY-COMPLETION-V743.md). Another lane on the same university is not a reason to leave: change only your own modules and rebase on the switched-on versions before hand-over.
4. **Reader rule keys** (`pipeline.reader_rules`) are changed only through a C6 draft that COORD-S1 reviews. A case no key can express is one line to COORD-S1 (RULE 0 §4); the value stays unwritten.
5. **Admission.** Admit now does not carry your field yet. S1-Build is adding academic entry now and English next (release 92). Prove and hand over your drafts now; COORD-S1 qualifies them on their cases, and S3-UniAdmit admits as soon as the field is in Admit now. Do not wait for it.
6. **Field rules** (`FIELD-CONFIGURATION.md`):
   - **English:** test name, overall score and the named component bands, all in the same requirement group and with exact course applicability. Never infer a band from the overall score. Never overwrite a conflicting retained value.
   - **Academic entry:** course-level prerequisites and alternatives before any provider minimum. Keep India, Nepal and global qualifications separate, each with its scale, equivalence and audience. Keep AER53 course overrides. Never apply a general minimum over a course override.
7. **Google Sheet.** English goes in the university's "2027" tab and academic entry in its "entry 2027" tab. Update only your own columns and keep every other row and owner.

## 5. Start line, schedule and footer
As in `S3-FieldConfig.md` sections 4.0, 5 and 8, under your own chat name. Your scheduled task is named **"S3-FieldConfig-EN hourly restart"** or **"S3-FieldConfig-AE hourly restart"**. Its text is your restart prompt below.

## 6. Restart prompts

### S3-FieldConfig-EN
```
S3-FieldConfig-EN restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-EN-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig-Field-Lanes.md, S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, your last restart line, COORD-S1's latest entries in coord-s1/mailbox/COORD-S1-TO-S3-FIELDCONFIG-EN.md, and the latest STARTED lines of the other two S3-FieldConfig outboxes.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 for English only, in the order of S3-FieldConfig-Field-Lanes.md section 3, from your restart line, until every university has a proven English reader switched on or its gap is recorded with a reason.
(5) Record results, the sheet update and lessons; end with the footer in S3-FieldConfig.md section 8 and this restart prompt.
```

### S3-FieldConfig-AE
```
S3-FieldConfig-AE restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-AE-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig-Field-Lanes.md, S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, your last restart line, COORD-S1's latest entries in coord-s1/mailbox/COORD-S1-TO-S3-FIELDCONFIG-AE.md, and the latest STARTED lines of the other two S3-FieldConfig outboxes.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register", the university's "entry 2027" tab.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 for academic entry only (India, Nepal and global kept separate), in the order of S3-FieldConfig-Field-Lanes.md section 3, from your restart line, until every university has a proven academic entry reader switched on or its gap is recorded with a reason.
(5) Record results, the sheet update and lessons; end with the footer in S3-FieldConfig.md section 8 and this restart prompt.
```
