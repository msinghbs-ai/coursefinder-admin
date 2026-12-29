# New Zealand: one missing setting stops us proving 1,400 course pages (COORD-S1, 29 Dec 2026, 13:17 AEDT)

**Finding.** The New Zealand register adds "(Level 7)" to every course name. The universities' own pages do not print it that way. So identity step 3 (exact name) fails, and nothing on those pages can be admitted, whatever the field. The engine has a rule key for this since release 348 §2, `all.identity_title_ignore_patterns`. It has no value for any university.

**Measured in rolled-back trials on live data (13:00 to 13:16, 2,972 New Zealand courses with a bound page):** proved to their own course **128 before**. With the values below about **1,528**, that is **1,400 more**. This counts read copies only; 940 more were not yet read and are being read now.

| University or college | Value (list of patterns) | Proved to own course |
|---|---|---|
| Every New Zealand provider | `\s*\(Level [0-9]+\)\s*$` | the base value; Canterbury 203, Waikato 101, AUT 151, Lincoln 72, SIT 62, Unitec 34, Ara 27 and others |
| University of Auckland (e096aba7) | base, and `\s+[–-]\s+University of Auckland\s*$` | 214 (1 with the base only) |
| University of Otago (ab12c7f8) | base, and `\s*\((B\|M\|PG\|Grad\|Dip\|D\|Ph\|Cert\|LL)[A-Za-z]*(\([A-Za-z]+\))?\)\s*$` | 170 |
| Massey University (229dc07d) | base, and `\s+–\s+[A-Za-z()]{2,24}(\s+-\s+Massey University)?\s*$` | 152 |
| Victoria University of Wellington (34616965) | base, and `\s*\[[A-Za-z()]+\](\s*\(international students\))?\s*$` | 94 |
| Eastern Institute of Technology (ea5a3fa6) | base, and `^(NZ\|New Zealand)\s+` | 32 |

**Why it is safe.** The rule is used only when no name is equal as printed. It counts only when exactly one active course is left. No match printed another level than its own course. New Zealand is not in "Verified admission (D74): countries" (Australia only), so setting the values writes nothing by itself: only a named Admit now can.

**Left out on purpose.** At Victoria University of Wellington, taking "– MC" off the page's main heading would match 42 certificate and diploma pages to the master's course. That pattern is not in the value.

**Wrong or doubtful links the trial shows (the page names another course):**
- Southern Institute of Technology: Graduate Diploma in Music Production (page: Graduate Certificate in Audio Production); New Zealand Diploma in Health and Wellbeing, Practice (page: Wellness and Relaxation Massage); Bachelor of Applied Management (page: Bachelor of Commerce); New Zealand Certificate in Adult Literacy and Numeracy Education (page: Adult and Tertiary Teaching); New Zealand Certificate in Personal Financial Capability (page: Business, Small Business).
- Canterbury: Conjoint Bachelor of Engineering with Honours and Bachelor of Science (page: Bachelor of Engineering with Honours).
- Ara: Graduate Diploma in Business Transformation and Change (page: Business Transformation and Strategy).
- Victoria University of Wellington: Master of Business (Professional) (page: Master of Global Business).
- Te Wānanga o Raukawa: Heke Kawa Oranga (Level 5) (two courses share the name).

**First gain once set:** 292 descriptions pass the writer's gate at once (Auckland 70, Canterbury 70, AUT 28, Unitec 21, EIT 18, Otago 17, Lincoln 12, Massey 11 and others). Fees, starts and English at the same pages become provable for a named Admit now.
Signed: COORD-S1
