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

### 30 Dec 2026, 20:37 AEDT · S1-FieldConfig-AE → S1-Acceptance · Release 525 §6: the 465 courses by name (drafts 161 to 172, today's heading rules, bound stored copies, nothing written)

**UNSW** (drafts 162, 171)
- HEADING_INSIDE_BLOCK (133): 000725G, 000734F, 000985J, 000986G, 000988F, 000999C, 001009E, 001058G, 001881J, 001890G, 001916C, 001919M, 001920G, 001934A, 005946J, 005947G, 006681K, 008727G, 008928J, 008969M, 008977M, 009487K, 009531M, 0100680, 0100682, 0101073, 0101074, 0101081, 0101083, 015779C, 015849E, 018567B, 028068E, 037084G, 038393J, 038415G, 042310E, 048749C, 052630F, 056835E, 059027B, 059315E, 061597E, 068783B, 068957G, 074885A, 074886M, 074887K, 074890D, 075094B, 075259G, 075263A, 077423G, 077430G, 077867A, 077869K, 078548G, 080282M, 080283K, 080470G, 081121J, 082748K, 082787C, 082790G, 083233G, 083245C, 083250F, 084277J, 084282A, 085130J, 085468E, 085762K, 085780G, 085793C, 085801G, 088764F, 088765E, 088833J, 088835G, 088837E, 088839C, 088840K, 088860F, 088861E, 088862D, 088863C, 088870D, 088873A, 089222F, 089223E, 089471M, 090701C, 093085J, 094952G, 096229G, 096230C, 097999A, 098000A, 098001M, 098376B, 098444F, 099869F, 099873K, 099986A, 103150G, 106822C, 108474B, 110652D, 110653C, 110656M, 110660D, 110670B, 110671A, 110672M, 110674J, 110679D, 110680M, 110682J, 110683H, 110684G, 110685F, 110686E, 110688C, 110753K, 111880F, 113669D, 113778K, 113779J, 116901K, 116902J, 119744E, 121801E, 121802D
- NO_START_HEADING (33): 000845K, 0100678, 0100683, 0100684, 0101807, 019322D, 022173G, 027951G, 030461M, 038258E, 061132E, 067602J, 075260D, 085758F, 085760A, 085784D, 085789K, 089845G, 097354E, 097359M, 097364C, 097370E, 098050B, 099645M, 103149M, 107252B, 107253A, 109398A, 111881E, 111889H, 113184C, 117801F, 118353F
- FEE_LINE_NOT_ENTRY (10): 017227G, 061903M, 072206A, 073442C, 077428B, 080468A, 088871C, 088874M, 099104G, 110687D

**Newcastle** (drafts 169, 165)
- NO_START_HEADING (86): 000628G, 000738B, 0100265, 0100471, 0100760, 0101397, 015700D, 022956K, 023082C, 027432J, 030569K, 032730A, 050541A, 059999E, 061922G, 061935C, 062019J, 064596D, 070062F, 073274C, 084166E, 084247D, 084248C, 084249B, 088342F, 095150M, 095152J, 095154G, 095156E, 095233G, 096443A, 096747G, 096750A, 098283G, 098284F, 098285E, 098484J, 098485G, 098562M, 098563K, 102239F, 102240B, 102441D, 104603H, 104604G, 104606E, 104607D, 104608C, 104612G, 104613F, 105361B, 106895H, 111304E, 111381C, 111382B, 111383A, 113052D, 113054B, 113058J, 113390H, 113784A, 113786K, 113848A, 113850G, 114391K, 115099F, 115617M, 116296D, 116622F, 117170K, 117171J, 117172H, 117173G, 117174F, 117175E, 117629B, 117630J, 117631H, 117632G, 118234B, 118237K, 118238J, 118240D, 118244M, 119422A, 119423M
- NO_ENTRY_CLAUSE (51): 001133A, 001602K, 001603J, 001608D, 027437D, 032765A, 044439E, 055918K, 059877D, 072216K, 082394J, 095143K, 095144J, 095145G, 095153G, 098483K, 098540F, 098541E, 098543C, 102641G, 106118E, 106119D, 106659J, 110884K, 111298J, 111299H, 111300J, 111302G, 111303F, 111306C, 111307B, 111308A, 111309M, 111310G, 111332A, 111333M, 111338F, 111339E, 111371E, 111373C, 111374B, 111375A, 111376M, 111377K, 111378J, 111379H, 111380D, 111462B, 113053C, 116126M, 116127K

**Queensland** (drafts 163, 172)
- NO_START_HEADING (26): 0100691, 0100883, 022210G, 027288A, 056193A, 073271F, 073759D, 074243B, 078842B, 081216B, 081756G, 081758E, 082504G, 082599G, 082600G, 082615A, 082616M, 087882G, 087884F, 089169F, 089662D, 092449E, 096808K, 102788K, 114807B, 116548M
- NO_ENTRY_CLAUSE (15): 002042G, 0100213, 0100214, 0100215, 0100216, 058537K, 080920G, 082614B, 082618J, 082620D, 082628G, 092445J, 092458D, 102479A, 121168C
- HEADING_INSIDE_BLOCK (6): 0101740, 081640G, 085243M, 113753H, 117054C, 117061D
- CLAUSE_REPEATED (6): 0100690, 060533G, 093154A, 094111D, 095578E, 102796K
- CLAUSES_DIFFER (5): 0100693, 038556F, 076217K, 082608M, 089178E

**James Cook** (drafts 164, 167)
- **CLAUSE_FOUND** (11): 0100968, 081339B, 081358K, 081362C, 081368G, 081931G, 098159M, 106731F, 112845A, 113866K, 121760J
- NO_ENTRY_CLAUSE (9): 0101385, 0102134, 010351E, 010441C, 031833B, 082840C, 085452B, 092515M, 121157F
- HEADING_INSIDE_BLOCK (8): 0100451, 013245E, 044939G, 044940C, 046079G, 075190B, 081345D, 081373M
- NO_START_HEADING (4): 081369G, 085388E, 086055G, 121155H
- MENU_NOT_CLAUSE (4): 081377G, 081379E, 081385G, 106733D
- Of the 11: **four for your PASS** (112845A, 098159M, 113866K, 121760J), **seven HOLD** (domestic view), as in my entry above.

**New England** (drafts 168, 166)
- HEADING_INSIDE_BLOCK (20): 000379J, 000380E, 000446C, 000452E, 016022G, 017603M, 029635D, 054748J, 058149M, 058150G, 065083K, 072405E, 084828E, 093386G, 099083G, 113711G, 114684H, 114685G, 119284F, 119285E
- NO_START_HEADING (3): 016049G, 055701E, 079197G

**Edith Cowan** (drafts 161, 170)
- HEADING_INSIDE_BLOCK (31): 0100521, 0100523, 0101100, 0102000, 050058A, 052093D, 059125M, 060854A, 060864K, 065186C, 070518A, 079123C, 079125A, 083181C, 083183A, 083185K, 083335A, 083336M, 091870M, 098287C, 098288B, 099362M, 105882K, 105884H, 107636H, 115037J, 115039G, 115040C, 115046H, 116686A, 117362B
- NO_START_HEADING (4): 083400G, 083642A, 096859K, 118968H

Each refusal stands until its heading rule changes; no page of the six is recorded as "not published" on this.
Signed: S1-FieldConfig-AE
