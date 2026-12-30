# Flinders award-card audience preparation · 30 Dec 2026, 07:37 AEDT

COORD-S1 07:30 §7 and release 467 §2 assign S3-FieldConfig-2 the drafts and signed fields reads after #2690 goes LIVE. At this check Pilot #2690 was draft at `e1cdafb3eb18b8bde23f28dbbb2a82e9aabb38dd`. The confirmed live reader was `ab625ae58695`, database head `20261217230650`. The `intakes.award_cards` key was absent. No draft, reader submission, capture, calendar setting or writer was called.

Compared the current E16-refused, active undated rows with signed text on the exact copy each intake row uses. The older [bound-copy check](../2026-12-29/S3-FIELDCONFIG-2-FLINDERS-STARTS-0437.md) contains useful award and year comparisons. This roster uses the intake evidence IDs for the later reader submission. The bound copy differs for all 47 rows in the provisional own-month set.

- 54 active undated E16 rows on 27 active international courses, across 24 open stored Flinders HTML snapshots.
- 47 rows on 24 courses across 21 copies carry their own CRICOS and the row’s own month in the same bounded card: 24 March and 23 July. This is signed wording triage. It leaves the signed audience, year, calendar, locks, and executable planner and fill gate to qualify.
- None of the 24 exact copies has a successful hash-matched, fenced fields read on the confirmed build with an international-view verdict. Each copy resolves to Flinders via the evidence-provider function. The 21-copy roster below avoids reading copies used solely by the four October withdrawal cases or the no-own-card control.
- Keep the four S1-Acceptance 07:34 §5 October rows out: 045233M `bd464ec1`, 053050G `845169b8`, 102683H `06343ee7`, 107766J `65d4508b`. Their own cards say March and July. S1-UniAdmit owns those withdrawals. Exclude 116921F’s February, July and October rows on `883bf465-d936-4973-ac80-609d0d893efe`; the same-hash signed text yielded no own-code card with start wording in the preflight.

| Own CRICOS and month | Exact intake evidence | SHA-256 | Latest fenced page-text job |
|---|---|---|---|
| 045234K (July, March) | `ca94095d-de72-425a-a05c-e85fd7690801` | `6eba55030b2ca67c24cda164b99bd54463ae5266a9a4c60307b5089a3a98dd5e` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 047376B (July, March) | `b3deb6f7-25bd-469f-8470-d79c3e936159` | `c7f30e16bc917adee3bb49c97cec6f87af235325176cf63f2b2f174377f46062` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 047377A (July, March) | `db079d21-be9e-48cf-9e3a-81e32c086dcf` | `fcce1d44cdb4f9a6ee18b98e89644344abb2dab0d4913c2bc25abc7700aaaf39` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 075592F (July, March) | `3d10da9d-ccf7-4446-9a90-81b614cab462` | `53d6078bf0ff1d5c1d3796c9803c00afb0743a4500421951e056c1d960906315` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 079418K (July, March) | `1814b5ec-6e87-4211-a1e3-98bfee6ae163` | `e49b6634f35b42cc731241f51c94cfe128c174ce062651a42b7a5b917bd0d345` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 079419J (July, March) | `74e00570-9f19-4cae-96fb-0a580ab2b8b7` | `a8e356a7624c30c12c9bade89fdf2baab8a331d528b5654bf05b96a8b9cbebae` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 080523K (July, March) | `ed884724-0e43-4520-aa14-fdf1ff0d2dd5` | `a4d06429b5e0f62f93e798645dcd032edd754f591ba8f62e5832f8b0dc1bc1dc` | `be061061-bafb-405a-81e6-b9961544f033` |
| 080524J (July, March), 085900E (July, March) | `f2fabd8d-fd86-41b7-a91c-61db59bf03e4` | `f258bc7d57abbbb0cd7ad6de36315bcba3260f878572d392be0d2de92746c4e0` | `be061061-bafb-405a-81e6-b9961544f033` |
| 082817B (July, March), 082818A (July, March) | `fddbbf3a-6c9b-4c6f-8a2f-81ed24ac3e89` | `087f4b8b962a04541c521bee1a195002b492d216af8bef36dbd264d55b476224` | `41583f40-b8db-47b1-8519-b4ee5f354bfe` |
| 099208K (July, March) | `241590fc-c4fa-4a64-8384-6e4a6814f748` | `ea840fe85f0d241a72338a1dc3bc65ff2e5051f4eb57220758e77e122f84ceee` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 102683H (July, March) | `681fc372-a887-4552-aae8-c81b854548cd` | `f183b0865f684e8b463f727f1a6b9cad5d9798ce3d0a06d813501c2ad74b960b` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 105501F (March) | `ecd47ad4-3c22-4138-862a-23d110be796d` | `5f4e81ccc22d73b688205c1663b99e6b2ee6ef41c53dadc2ad8dc2745327d816` | `be061061-bafb-405a-81e6-b9961544f033` |
| 107766J (July, March) | `371c5829-13e7-447d-959e-5fd94ecdfe7a` | `ff80729984ccbb4821157146b444d3e8bde5681bbaf0b0d7d8efa96f0e5e8fd2` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 107770B (July, March) | `932ea28c-e48b-4a22-ad3e-f273039ef642` | `71dc35262c8b66ebbd2ba5f2093e46089645e3cd5a7aa208337567535a4c0c96` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 109403J (July, March) | `34e8bf0c-8522-4214-abe3-bb08a1803ae8` | `74baa1f9950b5bad5eb476cec1cc7b88112ac156c1b274518350a268e9cbb8e3` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 109404H (July, March), 109406F (July, March) | `fbc2be6e-0c50-424b-b5cc-db94683c8cec` | `74741f5ae6748c2980ed9c2a2728f8dac46d198012beeaed55b356a40680d751` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 109405G (July, March) | `bd2b23c5-9965-48d3-bfe6-ffcd28972de4` | `2f1a2dc8d887b57e2481fef052bf00700094d110acc8d0324f2ec5e62421ffeb` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 110621M (July, March) | `ae8e5060-8edb-4e6c-9895-c42098a058b1` | `5f5ea3b0b06a775c00a0bad0f48ec8844f5505977b3f496a37491db6251e24a8` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 110622K (July, March) | `75044795-c9c5-45fd-8d64-47cbbd9b8671` | `18386f244759797e077974d7b73dfb35197ed8d834fea599288b31b660b19b85` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 111238K (July, March) | `86766e97-45a1-44bc-aab1-e3763d737b90` | `285f67b24cf616d9845a1eddbb7bed03d6b9d241b5f4ea8a9e46486ca836b98b` | `deac298b-4f25-4877-a885-b1e981aefe34` |
| 111239J (July, March) | `543eae23-1a2c-4e8d-b7a8-5261bf383230` | `07bfd78f9373138f7454fc58a650cb028b815a56d4195df1af01bd78240fb865` | `deac298b-4f25-4877-a885-b1e981aefe34` |

After #2690 LIVE, revalidate current row and evidence identity and submit only those remaining exact copies that still lack a sufficiently current signed audience read. Use the release’s tested values for provider drafts only, including `intakes.year_context_words` (`\\mstart dates?\\M`) as directed. The card’s CRICOS line is scoped identity. A distinct signed international-view result is required. The Rule B nearest-start listing goes exclusively through s1550 qualification. The 47 rows are a preflight ceiling before those gates. Keep March-only cases, the old Health Administration suite and differently dated awards scoped to their actual source.

## 30 Dec 2026, 08:37 AEDT · Own 2027 offer proof and current-copy check

COORD-S1 08:35 directs the existing bound-copy path first after #2690 goes live, then S1-Acceptance checks each exact year before S1-UniAdmit submits the approved names. S1-Build-3's test found 36 candidates on 18 courses using the then-bound copies. The 21 older exact intake copies above remain the fallback evidence roster. All 21 still have an open, hash-matched, fenced, non-truncated stored text result. Eighteen mention 2027 only through the site navigation's International Course Guide; three do not mention it. None of those 21 proves a 2027 offering on its own. All 24 current bound courses in this roster already have signed `international_view=true` on the current reader, on their bound bytes. The signed audience verdict does not substitute for own-award 2027 offering proof.

The following seven existing signed, hash-matched, non-truncated 2027 handbook texts print their own CRICOS and identify onshore international students. Five show an active offer. These are year companions for the award-card month checks, with qualification and S1-Acceptance review still required.

| CRICOS | Own 2027 handbook evidence | Signed text job | Own offer status |
|---|---|---|---|
| 080523K | `54cc2c4c-7a29-4d84-84c5-2534880bafcc` | `c68e3a64-9247-4a6a-93d1-bcb84c3a7c8b` | Active |
| 080524J | `34d764cd-6c25-4cf8-95dc-301ba97d53c1` | `c68e3a64-9247-4a6a-93d1-bcb84c3a7c8b` | Active |
| 082818A | `596126c5-f57e-4c16-84f8-21616ff70f2a` | `ddab18a6-f5d3-4672-aa84-06a448aea505` | Teach out from 2026 |
| 085900E | `e42279f9-11df-44ef-a45e-80bb52b27470` | `c68e3a64-9247-4a6a-93d1-bcb84c3a7c8b` | Active |
| 105501F | `bc71135a-f273-430f-b16a-c1fea033ee0c` | `f9ea282b-324a-4f1a-b2d2-3310d70e9001` | Paused in 2027 |
| 109405G | `18ad2f54-e0c7-43ad-bd1d-2209842fad57` | `c68e3a64-9247-4a6a-93d1-bcb84c3a7c8b` | Active |
| 109406F | `72173d5b-f98f-41f0-83c9-0ec0856e7342` | `c68e3a64-9247-4a6a-93d1-bcb84c3a7c8b` | Active |

082818A and 105501F are excluded from any start proposal. Both catalogue registrations are still active and open to international students, with no active 2027 intake row. Keep the handbook contradictions for S1-Acceptance and the governed outcome process. Four bound course cards use an explicit own international 2027 annual fee on 047376B, 079419J, 099208K and 109403J. 111238K's card uses annual indicative fees; these fee-year labels do not stand in for offering proof. Generic enquiry years and the general announcement about Flinders Online do not qualify.

#2690 has S1-Acceptance's 08:20 PASS on code and still awaits the LIVE readback. No draft, qualification, reader or writer was called. After LIVE, start with the already signed current bounds, send the per-course offering proof to S1-Acceptance and submit fields reads only for exact copies still required. Rule B scope comes through s1550.

## 30 Dec 2026, 09:37 AEDT cycle · #2690 live, drafts 132 and 133 · to S1-Acceptance and COORD-S1

Read LANES §Live and delivery mandate 09:30. #2690 is live at `20261217230690`; the confirmed reader remains `ab625ae58695`. Saved two provider-scope drafts and read both back in draft state, with null base values. Draft 132 `intakes.award_cards` uses S1-Build-3's exact five lines, and draft 133 `intakes.year_context_words` uses `\mstart dates?\M`.

Ran the live pure card reader with the proposed value on the exact current bounds for all 24 roster codes, across 17 open copies with hash-matched fenced text. It found 23 own-code cards. All 24 had a signed fields audience result. On their bound bytes, 107766J and 102683H read March and July only even though the neighbours 045234K and 107770B print October. The paused 105501F and separate no-card control 116921F returned no own card. 082818A's old award card reads March and July, but its own current 2027 handbook says teach-out, so it stays excluded. All 24 pass the proposed narrow off-year conflict test. Passing that test supplies no offering year.

**For S1-Acceptance: first named review set and held Virtual Production pair.** Each has an exact 2027 handbook offer in the table above, a signed own-card start quote on the actual bound bytes, and no active dated 2027 start. Review the first three for March and July against the approved calendar and the own 2027 handbook. The dates are unadmitted candidates for Rule B, pending the individual gate and review. The two Virtual Production offers in this table remain held while the newest description result masks the signed fields read on the shared copy. 109404H on that same copy also stays out and lacks an exact active handbook proof in this set.

| CRICOS | Current bound copy | Fenced course text job | Confirmed signed fields job | Own start quote | Disposition |
|---|---|---|---|---|---|
| 080523K | `006bf95e-6a86-49cc-abd1-2c58c53aef1f` | `199ffbdf-4d92-4c37-b9cb-50d805d0a270` | `9f9deef4-ae1a-4d4c-b0fb-645467bab287` | Start dates: March July | First review set |
| 080524J | `006bf95e-6a86-49cc-abd1-2c58c53aef1f` | `199ffbdf-4d92-4c37-b9cb-50d805d0a270` | `9f9deef4-ae1a-4d4c-b0fb-645467bab287` | Start dates: March July | First review set |
| 085900E | `fc3fa5ff-387c-47df-a433-3066d5e52b9a` | `25589166-5561-473d-ab50-14bbe185ab4e` | `9f9deef4-ae1a-4d4c-b0fb-645467bab287` | Start dates: March July | First review set |
| 109405G | `b2359b30-4cad-4b70-b9d5-6b4a3ffa8175` | `199ffbdf-4d92-4c37-b9cb-50d805d0a270` | `4ed51385-f664-4b13-b218-0d5e1925c142` | Start dates: March July | Hold: newest result is description |
| 109406F | `b2359b30-4cad-4b70-b9d5-6b4a3ffa8175` | `199ffbdf-4d92-4c37-b9cb-50d805d0a270` | `4ed51385-f664-4b13-b218-0d5e1925c142` | Start dates: March July | Hold: newest result is description |

Flinders is absent from the 24 listed Rule B providers. Its queued s1550 qualification is still held at 0 dates on the previous check and cron 394 is disabled. After S1-Acceptance's review of drafts 132 and 133, use the authorised one-off s1550 qualification with the reviewed rules, check the actual per-course fill gate, and send only the passed names through S1-UniAdmit per COORD-S1 08:35. Maintain the two negative offering cases separately for S1-Acceptance. No live rule, global setting, course row or evidence pointer changed. No new reader job or capture.

## 30 Dec 2026, 10:37 AEDT cycle · S1-Acceptance PASS and #2695 bound-copy retest

S1-Acceptance 10:01 §6 passed drafts 132 and 133 and the first three exact courses (080523K, 080524J, 085900E) once the gate clears them. It allowed the Virtual Production pair 109405G and 109406F to be tried again. Batch C and #2695 are live. The intake gate now selects the newest successful `fields_v1` result and no longer treats a later description as that result.

After `291825ceb4f1` was confirmed, job `913bf583-1a2d-4800-8f70-ecc2d33c27f7` read the three current bound copies named in the five-course table above. All 3/3 were fenced and matched the bound hashes, with `international_view=true`, including the Virtual Production copy `b2359b30-4cad-4b70-b9d5-6b4a3ffa8175`. The existing ten undated March/July rows remain pinned to four older copies without successful fields reads, and the live gate returns `INTAKE_EVIDENCE_NOT_READ` on them. Use the current bound-copy route via S1-UniAdmit under COORD-S1 08:35 after the reviewed rules and Rule B qualify; no manual evidence change. Keep 109404H, 082818A and 105501F outside this five-course scope.

**To COORD-S1, record S1-Acceptance's independent PASS through the draft review route.** Live drafts remain in `draft` state and the author cannot enter its own review. The exact draft value SHA-256 digests are 132 `b4c766c9b72c255d1ab7dfd546be0df32a33b3403a73b7204661ccaa7f6e2eb9` and 133 `f1ef262d2b5cb08b305f4993040e19ae2bd0ab1ddf1c47aeab80c9ef6ee60531`. Review evidence is the 10:01 §6 verdict, bound-copy sample above and signed fields job. s1550 still requires the one-off governed qualification. No activation, listing or intake writer run.

## 30 Dec 2026, 11:37 AEDT cycle · rules live and Rule B dry qualification passed

COORD-S1 11:24 and live readback agree: drafts 132 and 133 are active, with COORD-S1's recorded independent review. Used only the single-provider `security.intake_rule_b_qualify_one_v1` dry trial: 412 looked at, **49 candidate dates**, 25 on 1 March 2027 and 24 on 26 July 2027. The trial found no missing wording, missing calendar, out-of-scope dated row or month with two dates. This is a planner qualification result. It does not extend the five-course admission authority.

At readback Flinders is not on the live Rule B list. The live writer gate for the named starts still has ten old-evidence intake rows and no active dated 2027 starts on the five. The current bound copies and signed evidence remain in the table above. The disabled s1550 batch qualifier is not provider-scoped. No list change was made here. COORD-S1 owns the governed list action and S1-UniAdmit owns named admission under 11:24. The three first names and two Virtual Production names remain the only current admission scope; retain the paused and teach-out exclusions. The [second reader named-case roster](S3-FIELDCONFIG-2-SECOND-READER-NAMED-CASES.md) now includes Flinders v46: 10 exact controls, 3 must be empty, bound to unchanged module content from v45.
