# S1-UniAdmit: the standing text of the 30-minute check

Written 30 December 2026, 11:25 AEDT, from the check message as booked until 11:20. It holds what does not change from one check to the next. **`S1-UNIADMIT-STANDING-NOTES.md` is newer where they differ.** COORD-S1's releases and the plan (`V743-DELIVERY-DATES.md`) come first.

## Before any write

- **Calendar send:** preview `security.intake_dates_plan_v3` (it takes course ids) and the gate `security.intake_fill_gate_v2` on every row, with the arguments that `security.intake_dates_apply_v1` builds (since #2703: the period families of the row's own university). Read each copy's signed text, and the course's other own copies such as the Handbook, for: suspended, closed or no intake, domestic only, student visa refused, and whether its fee types include an international one.
- **Admit now on fees or starts:** `security.mdg_cycle_module_plan_v1(provider, confirmed build)` must show a version for the field, not `skipped`.
- **Admit now on links:** `security.course_link_hold_basis_v1` must answer null for each course.
- **While a university's run is open** a second Admit now joins it and writes nothing: wait until it has ended. None at a university where COORD-S1's run is open.
- **After a withdrawal:** if publishing answers busy, ask `search.course_refresh_request_v1` for those courses only. Read both feeds.
- Read what counts a routine's rows before running it, also a comparison. Heavy read-only trials in small parts. Compare keys, never only counts, before a bulk run. Before a bulk rebind, list every field that reads the present page.
- Stored copies first, and the newest stored copy that proves the international view, also when an order says capture. Look behind the page before a value is called missing (mandate section 0a).

## Never, or not without the named decision

- **ACU and NIDA:** no fee request by anyone (release 450 item 1).
- **'deadline' in any Admit now:** on hold for every list S1-Acceptance has not read. Melbourne's eight are done (480712 to 480719). The deadline comparison is run again after a build confirm.
- **UNSW** is COORD-S1's university. No bulk run at UNSW or Melbourne.
- **Western Australia:** never 107481M, 102875M, 114455K, 068916E, 106081B; 114339C held; nothing for closed or restricted courses (077708E, 077709D, 077710M, 107444E and others). No rebind for 106083M, 107575E, 107577C, 107580H, 114339C, 114377H, 119495F. 046894K and 108371J stay on the handbook. No Admit now with links there.
- **Sydney:** never 016238B, 019178G. 115416J, 115417H, 117213D August starts stay. The six research degrees go only by the route COORD-S1 names.
- **Melbourne:** 105697M and 085430G get no start; 105697M's fee stays until item 949's outcome; 009699J is closed for 2027; 023185G, 029294J, 096347A, 031945E held; the 63 are cancelled; the 17 English leads keep the live 7.0; nothing from COORD-S1's 24 copies of 30 December 06:27. 002143B, 002153M, 002167E, 058838G: the Platform Admin's decision.
- **Curtin:** 118500M stays out of every Admit now; 118283D, 061491D, 105741A held; 116201E, 046656B, 061498G have no 2027 fee yet; 099032G, 107687H, 117065M, 050729M, 032965D: fee absent on the page. 023976J: never `stale_twin_hold`.
- **UTS:** never 084259M, 084099M. **La Trobe** 119510A is never rebound to a `/courses/data/` address.
- **No copy prints their own code, never rebind:** Murdoch 110546F; Queensland 002057M, 060533G, 102796K.
- **Same title, links stay, no start or fee may rest on them, no Layer 4 items:** the 172 of release 459 §6, with 094864G, 0101474, 120362J, 061210G.
- **Test-page hold, do not retry:** fee 011433F (6099a244); Divinity 053016J. No Admit now with fees for the six closed courses' universities. Fees on closed courses and Griffith's three stay.
- **Rows that stay:** Swinburne 092696A, Torrens 121810D, S1-Acceptance's 15 holds, the four Australian College of Physical Education starts, AK3611 until its binding is settled, Southern Institute 2754 and 2935.
- **The 72 New Zealand fees withdrawn** (465662 to 465733) are never proposed again without the Platform Admin.
- **Bond** `/fees` pages: no new capture before mid January.
- **Layer 4 items 932 to 958** are raised (941, 949, 950 extended). I decide none and never raise them again. Write in an item only what a stored copy or filed record shows.
- Never repeat the two refused qualify calls or the `tafeqld_he_2027` dry run. Month rows are otherwise never withdrawn by hand.
- **Victoria 103254K's two 2027 starts:** only on the user's own yes in this chat. Asked; not asked again every check.

## Waiting, with what releases it

| Work | Released by |
|---|---|
| Western Australia 111643H, 111645F, 114377H, 116869E, 116898M | rule 119 with `[Cc]ourses` (draft 131) switched on; then plan, gate, one send |
| Sydney research starts: 000704A, 003519M, 008408M, 061144A, 000685K (1 March, 1 July), 0100200 (1 March only) | COORD-S1's route, once v48 or later is on |
| Sydney re-proof: `2026-12-29/SYDNEY-STARTS-REPROOF-2.csv` (478 to send, 536efc77), then rebind of 250 courses, at most 75 a call | draft 90 decided |
| Flinders 080523K, 080524J, 085900E (March and July), then the rest of the 43; 109405G and 109406F | drafts 132 and 133 on, S1-Acceptance's list |
| Entry clauses (drafts 93 to 95, 97 to 109, 125, 126): Charles Sturt 107739A and 120702E first, then by name, the first 20 of each university to S1-Acceptance. Always out: Flinders 063691B, 093041K; Sydney 108337M; Victoria 075216G, 115012G; Western Australia's 13 closed or restricted | COORD-S1's switch |
| Central Queensland's 39 fees (`2026-12-30/CENTRAL-QUEENSLAND-FEES-NAMED-LIST.csv`); 0101470, CQ91, CB67 and every online-only, "~" or "#" row out | second image, S1-Acceptance's look at the preview, COORD-S1's word |
| Notre Dame's fees (45 of the 59 lack only the fee); Western Sydney's 12 fees | second image, S1-Acceptance |
| Victoria's 78 semester fees | `FeeSchedule-GovernedListReplace` named by the Platform Admin |
| The 19 values passed at 03:11 §5 of 30 December, to come down | that university's own-code label rule (#2680) on |
| Bond's links 121739F, 121740B, 108627A and the 23 links with another title | the Platform Admin's route (release 459 §6) |
| AUT's eight starts (AK3003, AK3006, AK3726, AK3743; 22 February and 12 July 2027; proof job 0d2bd19f; never by `d74_intake_batch_v1`); Bond's ten rebound courses (093908G, 093909G, 093910C, 093915J, 093916G, 093918F, 093921M, 099216K, 107260B, 111665B), 085653D, 121741A: links and starts | own-code label rules on, then read those pages again |
| Bond's fees, 121 courses with only the fee missing | mapping, two rule lines, one `page_text_v1` job over the fee pages, then Admit now |
| University of Auckland v1 (26 courses, 41 starts) and Southern Institute rule 780; change no date format | their settings on the confirmed reader (#2652) |
| Waikato's starts; no capture; WI1024, WI1029, WI1014 out; WI0932 only without its November row | proved identity and S1-Acceptance's PASS |
| Canterbury no gap; Massey prints no term, write nothing; Otago stays a draft. Later: a finer AUT rule for AK3324, AK3515 (12 July) and AK3761 (22 February) | |
| Fifteen colleges, 110 courses, 569 starts (`COLLEGE-STARTS-NEWEST-COPY.csv`): the engine writes 415 by itself; compare every receipt; Admit now for the other 154 | `d74.proof_provider_types` holds private_vet and higher_education_institute (the Platform Admin's Settings step) |
| UTS's other courses | Rebind-PreferInternationalView (#2671) |
| English by Admit now | #2698 live and the university's English version on |
| Second official links: Melbourne 031944F, 096347A (items d4923ec3, 155e4c45); RMIT 103226C | Platform Admin 141 and 142, then one Admit now on links |
| 12 links passed, Melbourne 120886C, 121224M, Sydney 093857C | the delegated links route, by COORD-S1 |
| Apex starts; TAFE Queensland's 82; Penfold's 140 | Intake-PastPrintedCalendarStart; Intake-CentralDocumentByOwnCode; a way to join a start list by title |
| Melbourne Institute of Technology's fee list; other college fees | `amount_by_header`; S1-Build's writer |
| Federation 072732A links | only if an onshore offer is proved |

## Done before 30 December, 09:50: never repeat

- **Withdrawals:** 473082 to 473127, 473129 to 473179, 473340 to 473370, 473453, 473454, 473580 to 473617, 473630 to 473635, 474203 to 474209, 476357 to 476509, 478229 to 478420, 479961 to 479980, 480344 to 480352, 480712 to 480719, 482207 to 482319 (Curtin's 113 undated twins), 482745 to 482755, 483005 to 483022.
- **Rebinds:** 473311 to 473451 (AUT), 473455 to 473512 (Lincoln), 477929 to 478112 and 480353 (UTS), 478717 to 479080 (Queensland), 479880 to 479889 and 480096 (Bond), 480720 to 480760 and 481703 to 481707 (Western Australia), 72 between 481744 and 481819 (Curtin), 482327 and 482756 (Sydney 023941J, 000685K), 482424 to 482435, Flinders 482568 to 482571 and 482617 to 482621.
- **Admit now requests:** AK1004 1e3f6135, Lincoln 5c655d02, Wellington 4479dc1a, AUT af3528a9, UTS 86834992 and 56474897, Queensland e6781416, Curtin 63fbe8b3, 03daafa4.
- **Starts:** Notre Dame's 59 (events 104076 to 104134), Western Australia's 21 (104139 to 104218). New Zealand: 306 live.
- **Reading jobs:** 7a76e00f, b7aeefbe, 8b6f02ce, e2ddfded, a53c4802, 43791fa7; Queensland d5e43670, 93b99642, 2f3cfb09, a5b32e6a, 026f996d; UTS 54dc3360, 8db66a08; AUT 0d2bd19f; Western Australia 7f920565.

What was done from 09:50 on 30 December is in the dated paragraphs of the standing notes.
