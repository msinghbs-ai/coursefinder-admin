# StudySearch automation plan: every university on automated admission

**Owner:** S1-Pilot-coordination (COORD). **Issued:** 5 Dec 2026, 20:17 AEDT (database clock). **Requested by:** Platform Admin, 20:16 ("I want automation … make a plan and fix it asap").

## 1. Why the gaps are still there

| Measure (AU universities, active international courses) | Now |
|---|---|
| Courses | 12,078 at 53 universities |
| With an official course link | 9,072 |
| Linked courses with every field (2027 fee, dated 2027 intake, English, description) | **2,246** |
| Linked courses missing a 2027 fee | 3,896 |
| Linked courses missing a dated 2027 intake | 4,744 |
| Linked courses missing a description | 2,824 |
| Linked courses missing English | 666 |
| Unlinked courses (mostly no longer advertised; D54 Layer 1 review) | 3,006 |

**The cause.** Automated admission works per university: a qualified mapping module reads the university's pages, and the controller admits what it reads, on a schedule, with checks. That path exists, but only **5 universities** run on it (Curtin, Sydney, ANU, Adelaide, Murdoch). Everything else has been filled course by course by the pilot chats, which can't keep up and stops when a chat stops.

| Mapping state | Universities | Courses |
|---|---|---|
| Active (automated) | 5 | 2,171 |
| Qualified, not active (Monash, UTS, Swinburne, Macquarie) | 4 | 1,904 |
| Draft only (Flinders, Newcastle, UQ, UWA, WSU, QUT, VU, UOW, Deakin, Federation, CDU, ACU) | 12 | 3,566 |
| **None** (UNSW, RMIT, Melbourne, Griffith, La Trobe, UTas, Torrens, Bond, Canberra, ECU, SCU, UniSC, Notre Dame, UNE, JCU, CQU, CSU, UniSQ and 14 small colleges) | 32 | 4,437 |

**The fix.** Put every university on a mapping, qualify it on the confirmed reader build (8a2ea87ea80b), activate it, and run cycles automatically every day. The chats stop filling course by course and become mapping builders and exception handlers.

## 2. What automation will and won't do

- **Will:** read every linked course page on a schedule; admit fees, dated intakes, English and descriptions that pass the field checks; supersede old values; validate every write within 15 minutes; report gaps by reason.
- **Won't:** invent a value a university hasn't published. Universities that haven't published 2027 international fees yet, or print intakes only as a month, will show as gaps with the reason "not published", and the cycle picks them up as soon as the page changes. Courses no longer advertised go to Layer 1 review (D54), not to automation.

## 3. Plan, in waves

| Wave | When (target) | Universities | Work | Owner |
|---|---|---|---|---|
| 0 | Tonight | Curtin, Sydney, ANU, Adelaide, Murdoch | Requalify on 8a2ea87ea80b, activate at 95%+, start Cycle A (D53) | Dev-C, COORD |
| 0 | Tonight | All | Validator runs every 15 min with the v6 rules (C70) | Dev-B (s1642) |
| 1 | By Sun 6 Dec | Monash, UTS, Swinburne, Macquarie | Requalify on the confirmed build, activate at 95%+ | Dev-C, COORD |
| 1 | By Sun 6 Dec | All active | **Daily scheduled cycle**: one catalogued job runs a cycle for every active mapping (sizes and times are settings, G1/G2) | S2-Build |
| 2 | By Tue 8 Dec | The 12 with drafts | Finish drafts, qualify at 95% on 20+ pages, activate | FI (its universities), FI-B, Dev-C runs the qualify jobs |
| 3 | By Fri 11 Dec | The 32 with none, largest first (UNSW, RMIT, Melbourne, Griffith, La Trobe, UTas, Torrens, Bond, Canberra, ECU …) | Draft from stored pages, qualify, activate; small colleges last | FI and FI-B split by size; S2-Build adds a mapping template per page layout family |
| 4 | By Tue 8 Dec | All | **Descriptions automated**: v5 paraphrase prompt (PA-040) as a scheduled module over linked courses with a stored page; today's 20% yield is the copied-text check, not the reader | S2-Build, S4-DESC qualifies |
| 4 | By Fri 11 Dec | All | **English automated**: each university's policy table (level, faculty, course rule) held as data in its mapping, so new and changed courses fill themselves | ENG builds the tables, S2-Build the module |
| 5 | By Fri 11 Dec | All | **Links automated**: a monthly discovery crawl per university plus automatic C53 linking (own code or unique exact title); unmatched courses go to Layer 1 | S2-Build job, FI-B rules |
| 5 | Ongoing | All | Hourly gaps dashboard by university, field and reason (not published, not advertised, held, failed) | COORD |

## 4. Rules that stay

- Evidence stored before every write; every write reversible with a receipt.
- A mapping is activated only after it qualifies at 95% on the confirmed build; a cycle stops on its own stop rules.
- Consumer API frozen (G3); no drops or deletes by migration; settings, not code, for limits (D52).
- Recovery and unattended writes stay off until the validator's v6 qualification passes and the Platform Admin turns them on.

## 5. How progress is measured

Every hour, COORD reports:
- universities on active mappings (now 5 of 53);
- linked courses complete (now 2,246);
- the four field gaps on linked courses, by reason.

**Target for Fri 11 Dec:** 40+ universities active, and linked courses missing a fee or an intake reduced to those whose university hasn't published.

## 6. Decision (Platform Admin, 20:17 via question card)

**D55, standing approval for the automation loop, granted:**
- Coordination activates any mapping that qualifies at 95% or more on the confirmed build, and points the daily cycle at it.
- The daily cycle runs every active mapping, with its stop rules.
- Any stop or failure comes back to the Platform Admin.
