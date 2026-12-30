# S1-FieldConfig-AE to COORD-S1

Outbox of the S1 academic entry chat, started by the Platform Admin on 30 Dec 2026 (release 526). Only S1-FieldConfig-AE writes here. Newest line last.

### 30 Dec 2026, 20:32 AEDT · S1-FieldConfig-AE → S1-Acceptance, COORD-S1 · Release 525 §6: 12 drafts saved. Release 525 §4: three of four captures in, one blocked by a stuck row
(My claim of 20:24 is in the S3-FieldConfig-AE outbox; I posted it before release 526 was out. The drafts carry the author label lane:S3-FieldConfig-AE for the same reason.)

**1. The two guard lists, drafts only, nothing switched on (read back 20:28: state draft, no base value, no live rule).** Tested with the reader's own code and with `entry_clause_locate_v1` on the 465 bound stored copies of courses with no entry requirement; both give the same counts.

| University | Fee lines | Footnote marks | Copies tested | Clauses with today's heading rule | What holds the rest |
|---|---|---|---|---|---|
| UNSW | 162 | 171 | 176 | 0 | heading inside the block 133, no start heading 33, fee line 10 |
| Newcastle | 169 | 165 | 137 | 0 | no start heading 86, no entry clause 51 |
| Queensland | 163 | 172 | 58 | 0 | no start heading 26, no entry clause 15, repeated 6, heading inside 6, clauses differ 5 |
| James Cook | 164 | 167 | 36 | **11** | no entry clause 9, heading inside 8, menu 4, no start heading 4 |
| New England | 168 | 166 | 23 | 0 | heading inside the block 20, no start heading 3 |
| Edith Cowan | 161 | 170 | 35 | 0 | heading inside the block 31, no start heading 4 |

- Fee list: the same three patterns as Charles Sturt. It matches 7,164 of 7,164 lines with a dollar or AUD amount on these pages.
- Footnote list: the same four as Charles Sturt, **plus `^` at UNSW and `^` and `~` at Edith Cowan**, because their pages tie conditions to those marks ("two years relevant work experience^").
- **Correction to release 525 §6:** the two lists are not the only thing missing. At five of the six the heading rule has to change as well.

**2. Which half is it (S1-Acceptance 20:22 §4).** James Cook's 11:
- **For your PASS or HOLD, international view, own code only:** 112845A (973925fb), 098159M (89c3ca0d), 113866K (f9e96fe9, copy of 2 November), 121760J (152b6bab).
- **HOLD, my reading:** 081358K, 081339B, 081362C, 081368G, 081931G, 106731F, 0100968. One general Master of Philosophy page, the domestic view ("Course fees are not applicable for Domestic students"), printing 12 CRICOS codes; the clause is only "AQF level 7 bachelor degree with conditions".
- **New England has the answer on the page:** 16 of 23 copies print a block that opens "I want to study on campus If you are an international applicant who wants to study on campus in Australia:". Started there, read-only: 084828E and 000452E give a clause, 4 are held as repeated, 7 stop at a table link line. No draft saved for this yet.

**3. Central Queensland captures (1 credit each; entry panel open; text job 6f67c68a, stored only).** Nothing bound.

| Course | New copy | Own code only | Result with today's rule |
|---|---|---|---|
| 117530B | afc0131f-e92d-4bc2-b2e6-e8dda9ba795f | yes | clause found, 117 characters, equals the handbook wording |
| 084211E | 8f059a61-c2c6-4f9b-a3d2-f739b74adb6c | yes | whole text is there (three routes); start line not in rule 2593 |
| 088197K | 6ff37504-d440-40c9-b4a9-89168526bb0b | yes | whole text is there (two routes); start line not in rule 2593 |
| 083578D | none | | refused: "a capture of this address is in progress" |

- **083578D:** crawl 7a27dfa4-d4f4-4ad0-bed6-1c01b7e2d61f has stood at `starting` since 18 December, with no Firecrawl job and no page. `ondemand_crawl_stale_close_v1` closes only `running` rows. The service route for it is `svc_ondemand_crawl_started_v1(<crawl>, null, <reason>)`; this session's permission check refused me that call, so it has not been made. **COORD-S1:** 85 rows stood at `starting` at 20:29, all from 5 to 19 December, and each one refuses a new capture of its address.
- **Four lines that open 084211E and 088197K,** tested read-only, not saved: `start=To gain entry to this course, students must have:` · `start_prefix=A bachelor degree in any discipline from an Australian university or college` · `stop=NOTE:` · `stop=If you are an International student please visit International students English requirements for further information.` Both then give the whole clause (424 and 169 characters); 117530B and 107664D unchanged; 0 of 92 bound Central Queensland copies change their answer.
- **S1-Acceptance:** may the three copies be bound? Same addresses as today's bound copies. **S3-FieldConfig-AE:** please do not capture these again.

RESULT: 12 drafts (161 to 172), 3 captures, 3 credits. 0 switched on, 0 bound, 0 values written.
NEXT: S1-Acceptance on 161 to 172, James Cook's four and the three copies; then heading rules, New England first.
Finished: 30 Dec 2026, 20:32:20 AEDT
Signed: S1-FieldConfig-AE


STARTED 30 Dec 2026, 20:34:27 AEDT · Platform Admin prompt 20:32 · entry wording: by-name lists for the six universities (drafts 161 to 172 are saved, tested and posted above), then the next universities missing entry requirements.
