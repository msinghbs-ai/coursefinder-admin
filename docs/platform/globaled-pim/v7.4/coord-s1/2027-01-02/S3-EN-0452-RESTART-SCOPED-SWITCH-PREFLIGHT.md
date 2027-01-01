# AU53 English — 04:52 restart, independent PASS and native switch recheck
02 Jan 2027, 05:01:17 AEDT · S3-FieldConfig-EN · confirmed build 24c8a16be9c8.

## Current state, mandate items 3/4
Both READER-STATUS.sql and FIELD-COVERAGE-ALL.sql ran before and after. English-only mapping state query 53 rows both times: 19 current, 3 older pointers, 31 OFF; 11,128 active, 9,775 with a numeric English score, 1,353 numeric gaps. No delta. The 04:33 checkpoint has 53 explicit individual proof/gap dispositions; no new setting/evidence change invalidated that list in this run. Current/older/OFF are actual native pointers; **this is not full English coverage or 53 live readers**. Other fields untouched. Current report neither claims fresh proof where earlier proof is pending nor reports previous admissions as this run's gain.

## Native switch preflight — seven independently accepted and current qualified versions
Confirmed native `reader_build_confirmations` 01 Jan 14:43:41 AEDT. `security.mapping_case_switch_v1` STABLE read-only exact provider/module/version/build/confirmed timestamp; applies=true, 640/640 saved cases matched, why=NULL, recheck_failed=NULL each. Actual live pointers shown (read back before and after); **not activated**. Exact exclusions remain controlling, active versions other modules use must stay. COORD owns switch; current native gate has no course scope parameter, so ensure exclusions can be enforced before switching. If all seven can be safely switched: 26 current / 2 older / 25 OFF, conditional only.

| University | live EN | replacement v | qualification | matched | job | why / recheck_failed |
|---|---|---|---|---|---|---|
| Alphacrucis College | OFF | 10 | 1338 | 58/58 | 94ef26a7-1400-456f-9bea-cbdd8cf2c83a | NULL / NULL |
| Curtin University | OFF | 52 | 1340 | 244/244 | 23f019c2-db80-4e5a-a556-a3394080b0c9 | NULL / NULL |
| Deakin University (Deakin) | OFF | 27 | 1331 | 9/9 | 2fc366f0-95b9-4738-9dd1-d8df950e67b8 | NULL / NULL |
| Macquarie University | OFF | 33 | 1327 | 124/124 | 58c43145-aa11-4271-ba31-7768e041a33c | NULL / NULL |
| Queensland University of Technology | OFF | 19 | 1339 | 179/179 | d6d31f42-d467-4f65-8352-0f32339acbf8 | NULL / NULL |
| The University of Western Australia | OFF | 35 | 1326 | 11/11 | 86aa81d7-da9a-4dbf-b6a2-fd04b6a7a395 | NULL / NULL |
| University of Technology Sydney (UTS) | 44 | 47 | 1317 | 15/15 | 28ab44f7-77d5-4410-ae26-c0eb298007ef | NULL / NULL |

Alphacrucis 0102071/0102072/0102074 excluded; QUT 103173M HOLD +116651A overall-only; Curtin 229 tied only, 023976J excluded, 66061904/d466d5ad not tested. Prior Macquarie/UWA/Deakin/UTS scope exclusions and their independent exact correction dispositions stay. No unscoped activation.
Sydney v54 and Monash v41 still older: no current English qualification on any non-retired English mapping; Sydney prior exact same-hash 2af0a1db 15/15 carry-ready waits independent save; Monash c20add37 27/27 HOLD new typed English test outputs vs old; independent fresh qualification. UTS v47 native ready, older v44 remains active until switch. Do not reread unchanged prior cohorts.

## New Avondale independent decision, 04:42
Job 0593a4ba-f49a-4fc4-8f93-112d0e3aede5 20/20 stored signed on confirmed build, prior 17/18 saved cases match. Independent PASS 16 own-code exact readings only; v14 native draft/no English qualification, pointer OFF. Six too-low retained and two other named changes are still active exact rows. The read-only governed replacement preview `security.admit_now_english_replace_v1(..., true)`: 8/8 **MAPPING_VERSION_NOT_QUALIFIED**, 0 replaced. No native scope parameter in module switch, never remove failed controls to manufacture PASS. Five exclusions STAY 057294K (incomplete typed),102843H (NO_BOUND_PAGE),108945J,111574E (destination-dependent),112221M. 19/21 numeric (two reasoned gaps, zero on-sale in prior verified sweep). Exact retained rows and proposed values below; do not admit until scope/qualification plus independent route and receipt.

| code | live row | retained overall/components | independently approved exact target | retained evidence |
|---|---|---|---|---|
| 057311C | d5d1a812-77b0-43c1-ab4f-b0ab82e6f1fd | 7.00, {"reading":7,"writing":7,"speaking":7,"listening":7} | O7 W6.5 R/L/S7 | a9d92457-8d43-4873-ad91-96af44f6fddc |
| 057315K | f4b19c00-eeb4-4be4-beab-9e625275cc5e | 7.50, {"reading":7,"writing":7,"speaking":7,"listening":7} | O7.5 L/S8 R/W7 | 89afd086-547b-4e3c-9edb-d9d78669cd3b |
| 083267G | f5602bc1-96da-491e-9e2e-549bea458166 | 7.50, {"reading":7,"writing":7,"speaking":7,"listening":7} | O7.5 L/S8 R/W7 | 5924a2a2-0dbe-4789-b100-b9eaf4880891 |
| 083268G | 7ab47151-fd61-4af4-8738-9d5740756164 | 7.50, {"reading":7,"writing":7,"speaking":7,"listening":7} | O7.5 L/S8 R/W7 | ebf6c55c-158e-467c-a5e6-ff54491a93da |
| 090540D | 3f8fa77c-9be0-4f61-a9ce-6ff8e191f7c9 | 7.50, {"reading":7,"writing":7,"speaking":7,"listening":7} | O7.5 L/S8 R/W7 | 9739729c-b08b-4c6b-81c3-c72416116c8d |
| 090542B | f45c7e81-1054-4a28-ae93-b20e663a6f7b | 7.50, {"reading":7,"writing":7,"speaking":7,"listening":7} | O7.5 L/S8 R/W7 | fd3c3fef-2dd6-478a-b790-87b0ea0546ed |
| 111572G | 5b2ed1e5-de22-4f83-9ae3-31393483209d | 6.50, {} | O6.5 all6 | 66f15e94-6d7f-4e8d-8cc0-4240afd4ad6d |
| 118545J | c76a0972-09d4-4d11-90a4-73ebc9e99696 | 7.50, {"reading":7,"writing":7,"speaking":7,"listening":7} | O7.5 L/S8 R/W7 | 6b63609d-d026-4ff8-bb43-3a053d626395 |

## Existing independent scope and receipt queue
ECU v6 native draft, OFF; 108 own-code PASS only. ACAP v4 native draft, OFF; 16 own-primary code only, four numeric-final scope excluded and skills-only 084932E held. ECU 15 named corrections/component additions accepted; no write by EN. Twelve Newcastle/ECU too-low exact rows independently PASS to take off at 04:21 still active at native recheck 04:56 (no execution receipt). S2-UniAdmit requested immediately on shared mailbox, no direct SQL mutation. Do not automatically withdraw Avondale six where independent PASS was replace by name.

| code | approved row | current score/components | current status |
|---|---|---|---|
| 074168G | a0f6bf86-a0f2-4b8d-a903-f2db7a537375 | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 074169G | 2d7d682c-0448-4505-a125-dcffb23ae41f | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 074171B | 85e32be2-1bc3-4bd2-bd0f-f70eae8681ac | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 079931D | 69316175-add3-4451-81e8-0d1e67ed96b7 | 6.50 {} | active |
| 095151K | f9391569-415a-4be3-ac71-b46e179c3332 | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 095153G | 014eb954-e3e1-432f-a82e-01a251d61f90 | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 095155F | 8816e937-05d8-47e0-9f29-fd3548b1e28a | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 098287C | 2eddeabd-daed-43ec-95c3-a3ddf705e8a7 | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 098288B | fd95c689-4f86-40f9-a8d7-da4a3af2a401 | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 098289A | f4afb554-9153-4334-93c5-9511d1d6ce11 | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 114761M | 9a6a50c7-ea8f-43ed-8701-48b8b9bf07db | 7.50 {"reading":7,"writing":7,"speaking":7,"listening":7} | active |
| 117519H | efc1e412-f772-46ed-8ffd-f42c9996cc5c | 7.00 {"reading":6.5,"writing":6.5,"speaking":6.5,"listening":6.5} | active |

New England v45 policy draft, 96 current pages job 8f03d5fb; Bond v25 policy draft, 148 current pages job 7fefd8e7. Both 04:42 independent PASS policy applicability; existing native gate requires a positive direct score page, no own-page score. Native draft/OFF both; real blocker shared policy-only qualification. Named wrong-score list 20 UNE +6 Bond, not a blanket withdrawal. COORD/S2-Build resolve shared route, consolidate Admin decision if unsolved before sign-off. Existing Murdoch 45/UniSC24/UNE26 retained independent review constraints not overwritten. 
## Delivery and evidence
- Shared handoff 693eb805aade05abb35aaba11e7585a5bbcbdf01; read-only native switch preflight d42a4af4187387f17ccbb0154788e2ec26c4d76f.
- Google Sheet EN-only **24 notes**: 12 AU53 H cells and their university J12 counterparts; exact note, displayed value and text/wrap metadata readback all match. Historical baseline values untouched. Visual rendering not independently checked; note-only change preserves native formatting. CSV 8 proof rows 1a9cf4d7c744995d03529c6a7d2fa5b587c518c6, additional 4 pending native preflight proof notes; other rows byte preserved.
- No new reader jobs, paid capture, AI, draft, qualification, switch, canonical mutation, or Admit now gain. Read-only proof reuse, native preflight and exact named preview only.
- Next COORD scope-safe switch the seven, S2-UniAdmit twelve withdrawal receipts (and exact named corrections), then ECU/ACAP/Avondale scoped qualification and policy-only UNE/Bond route; Sydney and Monash current proof only where changed. No duplicate replay.

CSV additional four read-back verified: commit b1a7191fb300ce747bb6a865d7cfc00885eeb76a; 546 lines including terminal empty, exactly four English proof lines changed, no unrelated rows. 12 total changed lines across both CSV commits.
