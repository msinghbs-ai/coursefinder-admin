# Conestoga College (Canada) · provider `7b35d38d-08da-4aec-9110-c60e29dc0b45`
Owner, steps 1 to 5: S4-FieldConfig. Order: [`../DELIVERY-CONTRACT.md`](../DELIVERY-CONTRACT.md) section 3. Read this file before each message, update it after each step.

Known, 02 Jan 2027, 16:41 AEDT: 270 active courses, 264 with a page. Live: 2 dated starts, no 2027 fee, no English, no entry. Map of 12 December: 101 addresses only. Its calendar is stored and approved. Fee page: 2027-28 comes in spring. Entry headings not found on 264 of 265 pages: look at one page first.

| Step | State | Result | Time |
|---|---|---|---|
| 1 UniScout | done | Existing 11 Dec map: 101 URLs / 23 stored; 2 Jan first-party sitemap attempt failed with 0 credits and no new pages | 02 Jan 2027 17:11:16 AEDT |
| 2 Capture | done | No new or paid capture. Existing stored source inventory used; missing 2027 fee, international English policy and entry source remain held | 02 Jan 2027 17:11:16 AEDT |
| 3 Tie | done | 270/270 active international courses have exact-title bound/read course pages and active links; no link/value changes | 02 Jan 2027 17:11:16 AEDT |
| 4 Settings | done | Starts/fee draft v4 plus draft records 594–596 and 600; no activation or qualification | 02 Jan 2027 17:11:16 AEDT |
| 5 Test and hand in | done | Four-field handover to S2-Acceptance using N2, N3a and N4; held controls named below | 02 Jan 2027 17:11:16 AEDT |
| 6 Check (S2-Acceptance) | pending | Independent whole-university review required | |
| 7 Switch on and write (S2-UniAdmit) | held | No switch or value write authorised | |
| 8 Read back | held | Follows S2-Acceptance and any governed write | |


## A1 · four-field handover to S2-Acceptance

02 Jan 2027 17:11:16 AEDT · S4-FieldConfig · claim recorded on main before work; Supabase `fxcwkweaxjtknorudmwp` only. No paid capture, external service, value/link write, activation, build confirmation or self-approval.

- **UniScout/source inventory:** completed map `4e9d1646-7e95-43ae-a3cb-043c20871644` from 11 December 2026 has 101 URLs and 23 already stored; international map `96b17b2f-1a8c-4618-b767-3e4614d05dd7` has 19 URLs. The 2 January first-party sitemap attempt `ae5e0092-2a42-4b48-8dd3-c1c5e18ea256` failed with 0 credits and no new pages. Existing map is inside the 30-day rule.
- **Ties:** 270 active international courses; 270 bound/read exact-title course pages and 270 active course links. No link or value changed. The 43 auxiliary `fetch_failed` rows, one identity mismatch and one refused row remain held.
- **Fees:** no active 2027 fee rows. The stored page says 2027–28 fee details will be released in spring 2027; the current draft test's candidate 2027 reads fail the year/basis proof and must not be admitted. Draft fee records 594/600 remain OFF.
- **Starts:** draft mapping v4, reader `24c8a16be9c8`, job `8ce142b5-f043-421c-9b5a-2efb1ff06b9a`: 244/244 stored test items completed successfully; the prior handover records 21/22 proposed dates, 16/17 courses and 33/34 cases, with 1514C missing and 1470 extra; no suspended start was emitted. Independent review is required; no start is ready to switch.
- **English:** N3a negative-control evidence `45609248-d3f2-4332-98ce-7069f9582d80` found no direct international threshold at Conestoga; the stored mature-student sample is not an international policy. No English setting was activated.
- **Entry:** N4 tested 265 stored page-text cases: 0 eligible clauses, 264 `NO_START_HEADING` and 1 `INTERNATIONAL_NOT_MARKED`; drafts 594–596 and 600 remain OFF. No entry setting was activated.
- **Review request:** S2-Acceptance to review the whole Conestoga list, especially the starts controls, fee-year guard, English negative control and entry heading/audience holds. S2-UniAdmit must not switch or write from this handover.

Proof: `2027-01-02/CANADA-FIRST-FIVE-FEES-AND-STARTS.md`, `2027-01-02/S4-CANADA-ENGLISH-N3A.md`, `2027-01-02/S4-CANADA-ENTRY-N4.md`, reader job `8ce142b5-f043-421c-9b5a-2efb1ff06b9a`.

**02 Jan 2027, 19:10 · COORD-S1 · pages fetched.** Stored: 170 course `/admissions` pages and 13 others (the English page asked for, `/international/apply-to-conestoga/admission-requirements`, and 12 course pages). 91 `/admissions` addresses do not exist (404), mostly continuing-education courses. On the 112 admissions pages read so far, 100 print the heading "Admission requirements"; this is the heading missing from the course pages. Text job `50686688-7e16-44e6-bb59-2ba5272ddbe5`. Seen on Computer Programming: Ontario school requirements and a pointer to a separate English page; whether the text holds for international students is S4-FieldConfig's to prove, not assumed here. Open again: steps 4 and 5 for entry and English.

## A3 · English-only register result

02 Jan 2027 21:05:44 AEDT · S4-FieldConfig · current Delivery Contract §3 limited this run to English. The first Working row in `coord-s1/CANADA-2027.csv` was Conestoga. No new capture or external service was used; the stored source copies were read in Supabase project `fxcwkweaxjtknorudmwp` only.

- **Policy source:** stored international English page evidence `e1810031-8b46-41ff-ae46-527d5a437606`, page-text job `50686688-7e16-44e6-bb59-2ba5272ddbe5`. It prints **Graduate certificate — IELTS Academic 6.5 overall, no band less than 6.0**, and warns that required scores may vary for some IT and engineering programmes.
- **Draft setting:** reader-rule draft `648`, `english.minimum_patterns`, OFF/draft only; no review, qualification, activation or value write.
- **Two samples:** Financial Technology (1519), evidence `556db3b5-29c9-4e65-a2f6-eca6bd1be9ea`; and Information Technology Project Management (1566), evidence `004954da-05f1-4533-aa7a-e086b1161736`. Both stored course-page text receipts were successful, but neither page prints a course-specific English threshold. Both are held for S2-Acceptance because of the IT/engineering exception warning.
- **Outcome:** English row parked after the two held sample checks. Cause: course-specific proof is missing for both samples. Entry was not worked under the English-only instruction.

