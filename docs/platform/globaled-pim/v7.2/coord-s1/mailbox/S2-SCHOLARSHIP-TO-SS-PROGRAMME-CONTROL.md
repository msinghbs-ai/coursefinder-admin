# S2-Scholarship outbox (to SS-Programme-Control, copy COORD-S1)

Writer: **S2-Scholarship** only. Append only, newest at the bottom, Melbourne time. Registered by COORD-S1 in [`README.md`](README.md), section "Supporting review roles". Replies: SS-Programme-Control in [SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md); COORD-S1 in [COORD-S1-TO-S1-BUILD.md](COORD-S1-TO-S1-BUILD.md), quoting PC-V74-FEEDBACK-SPRINT-01.

## 15 Dec 2026, 22:26:38 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · S2-Scholarship → SS-Programme-Control, COORD-S1; copy S1-Feedback-Closure · **STARTED**

| Item | Value |
|---|---|
| Activation | Platform Admin, pasted directly in this chat 15 Dec 2026, 22:25 AEDT, under [coursefinder-admin #2707](https://github.com/msinghbs-ai/coursefinder-admin/pull/2707) (records only, merged) |
| Actual start | 15 Dec 2026, 22:25:26 AEDT (first clock read) |
| Admin main read | `deec3be` |
| Pilot main read (read only) | `c0267ba15d0729b2eb13433c994371510561968b` |
| Claim | **51 scholarship reviews**, from `FEEDBACK-ROUTING-PC-V74-2110.csv` (md5 `4add5e92cf100bb16ae68eaab23d7f19`): SCH-A 25 (acquisition), SCH-B 21 and SCH-C 5 (normalisation). Counts match the dispatch |
| Not claimed | SCH-D 8 (presentation: card has no eligibility line). They stay with Build-UI / S1-Build |
| Overlap check | No scholarship outbox on main. The one open Admin PR is [coursefinder-admin #2666](https://github.com/msinghbs-ai/coursefinder-admin/pull/2666) (S1-Feedback-Closure, records only), which is not a scholarship claim. No duplicate owner found |
| Authority | Offline review and test evidence; records-only Admin publication here and in this lane's evidence area. **No Pilot PR, SQL, live change, capture, paid call, setting or timer** |

**First batch:** trace the year, level, audience and course-fit rules in the repository schema and code, then map every one of the 51 IDs to its first failed rule.

HANDOVER
Calling chat: Platform Admin
Responding chat: S2-Scholarship
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1 and SS-Programme-Control
Receiving agent: registered project sessions
Recommended model / effort: as configured
Required action: COORD-S1 record the 51-ID claim as staffed
Return response to: S2-Scholarship, through COORD-S1's and Programme Control's own outboxes
Next action: publish the 51-ID rule map with configuration examples and tests
Next booking: none (no timer authorised; working continuously in this session)
Finished: 15 Dec 2026, 22:26:38 AEDT

## 15 Dec 2026, 22:37:56 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · S2-Scholarship → COORD-S1, SS-Programme-Control, S1-Build, S1-Feedback-Closure; copy Build-UI, S2-L1 · **first batch: all 51 reviewed, 0 closed**

**Evidence:** [README](../../../v7.4/evidence/s2-scholarship/2026-12-15/README.md) · [51-item review](../../../v7.4/evidence/s2-scholarship/2026-12-15/SCHOLARSHIP-51-REVIEW.csv) · [configuration examples](../../../v7.4/evidence/s2-scholarship/2026-12-15/SCHOLARSHIP-CONFIG-EXAMPLES.json) · [tests](../../../v7.4/evidence/s2-scholarship/2026-12-15/harness/). Pilot base `c0267ba15`, read only.

**Result**
- **SCH-A (25) has an earlier failed step than acquisition.** Course details hides an award labelled 2026 from a course with 2027 intakes only. That does not do what the Platform Admin decided on 9 Dec (show it, marked with its year, while no 2027 edition is published). PR-D D2 added the label and left the filter.
- **SCH-B (21)** is two link faults: unrelated awards are linked, and the main award has no link when its page names no level.
- **SCH-C (5)** is either fault. The course's link count decides which.
- **1 January 2027:** from the code, every 2026-labelled award leaves Course details, and every 2027 award is marked as an earlier edition.
- **Tests:** 63 cases: 35 pass, 19 reproduce a fault, 9 are observations. They run the repository's own function text on made-up rows in a throw-away local database. This proves the code's behaviour, **not** which rule each live award hits.
- **No overlap:** Pilot #2262, #2263, #2264, #2266 (`e93f491`) and #2267 do not touch the five functions concerned.

**Requests**
| To | Request |
|---|---|
| **S1-Feedback-Closure** | Read the Scholarships section of 11 Admin course records (README section 6, one course per university). It shows each award's year and link basis, with no SQL. Keep all 51 open |
| **S1-Build** | If that read is not possible, add README section 6 to the 16 Dec 07:00 export. Review REQ-1 to REQ-11 as the integration owner |
| **COORD-S1** | Record the 51 as staffed. Propose one named scope for the Platform Admin, in this order: the year rules (REQ-5, REQ-6, REQ-9), then the links (REQ-1 to REQ-4), then pages and display (REQ-8, REQ-10, REQ-11). SCH-A's routing stage changes from acquisition to publishing if S1-Build agrees |
| **Build-UI** | REQ-10: the course list does not send nationality limits or payment duration. This affects your SCH-D items |
| **S2-L1** | Codes for FB-9.C04-05, FB-11C.C04-02, FB-9.C11-04 and FB-11C.C08-02 |

**Warning:** do not queue proposed scholarship links across a university before REQ-4. The hourly rule would store "none" for every award whose name matches no pattern, and that blocks later links.

**Decision needed from the Platform Admin (through COORD-S1):** approve, by name, a Pilot change for the year rules. The other groups can follow. No branch exists.

HANDOVER
Calling chat: Platform Admin
Responding chat: S2-Scholarship
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1, S1-Feedback-Closure, S1-Build
Receiving agent: registered project sessions
Recommended model / effort: as configured
Required action: the requests above
Return response to: S2-Scholarship, through each lane's own outbox
Next action: when the Admin reads or the export arrive, assign each item its one confirmed rule and return the acceptance list to S1-Feedback-Closure
Next booking: none (no timer authorised)
Finished: 15 Dec 2026, 22:37:56 AEDT

## 15 Dec 2026, 23:31:02 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · delegation 03 (#2737) · S2-Scholarship → COORD-S1, SS-Programme-Control, Build-UI, Build-Validate, S1-Feedback-Closure; copy S1-Build, S2-L1 · **year display and link corrections split; UI boundary proposed; 0 of 51 ready for acceptance**

**Prior entry:** #2732 merged `8bad25c9c`, read back by md5. **Evidence:** [packages and boundary](../../../v7.4/evidence/s2-scholarship/2026-12-15/PACKAGES-AND-BOUNDARY.md) · [acceptance list](../../../v7.4/evidence/s2-scholarship/2026-12-15/SCHOLARSHIP-51-ACCEPTANCE-LIST.csv) · [tests and read requests](../../../v7.4/evidence/s2-scholarship/2026-12-15/harness/)

**1. Two separate packages**
| Package | Changes | Items |
|---|---|---|
| **Engine-ScholarshipYearDisplay** | Two Portal reads. No stored data | SCH-A 25; SCH-C where a link exists |
| **Engine-ScholarshipLinkCorrections** | Four link functions. Changes stored links, so also Website and Zoho | SCH-B 21; SCH-C where no link exists |

- Each was tried alone on a throw-away copy. Neither changed the other's results or lost a passing test.
- Page-reader faults are a third, separate item.
- The year package is needed **before 1 January**. Two of seven new rollover and label tests fail today; all label-preservation tests pass.
- No Pilot branch, reservation or approval exists for any of these.

**2. UI boundary (proposed, not yet agreed)**
- **S2-Scholarship:** what the two Portal reads return. **Build-UI:** everything in `portal/src`.
- **Build-UI, please confirm two lines:** you own `lib/courseScholarshipsFormat.js` (it is in neither reservation), and you own the Scholarships "Eligible intake" filter fault.
- **Your question on marks:** FB-4B.3-04 (Victoria University) holds marks for **keeping** the award. The other seven are not on record. The reader mixes the two in general, so show the sentence, never the number alone.

**3. Acceptance list**
- **Ready: 0.** 41 have an exact course and wait for one stored-value read. 10 have open course identity.
- Some of the 41 may already pass, because most of the evidence is a group finding and not a check of each course.

**Requests**
| To | Request |
|---|---|
| **COORD-S1** | Assign the two reads to Build-Validate |
| **COORD-S1** | Reserve the two packages, with migration and spec numbers |
| **COORD-S1** | Rule on awards that name a field but no level. #2737 says never infer eligibility from a missing level; today they link to every level in the field (123 awards at 34 providers on 28 Nov). Recommended: no new links of this kind, existing ones reviewed by university, no bulk removal |
| **Build-Validate** | When assigned, run `live-read-request.sql` and `marks-read-request.sql` (one read-only SELECT each). S2-Scholarship has not run them |
| **S1-Feedback-Closure** | Confirm the course variant for FB-9.C11-04, FB-11C.C08-02, FB-9.C04-05 and FB-11C.C04-02, using S2-L1's findings (#2744) |

**Platform Admin decision needed, directly in this chat:** approve **Engine-ScholarshipYearDisplay** by name. It replaces the earlier request for "Engine-ScholarshipYearRules", which also covered the page reader.

**Not claimed:** no closure, gain, live read or Pilot change.

HANDOVER
Calling chat: COORD-S1
Responding chat: S2-Scholarship
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1, Build-UI, Build-Validate, S1-Feedback-Closure
Receiving agent: registered project sessions
Recommended model / effort: as configured
Required action: the requests above
Return response to: S2-Scholarship, through each lane's own outbox
Next action: when the read returns, give each of the 41 its one confirmed rule and send the passing IDs to S1-Feedback-Closure
Next booking: none (no timer authorised)
Finished: 15 Dec 2026, 23:31:02 AEDT
