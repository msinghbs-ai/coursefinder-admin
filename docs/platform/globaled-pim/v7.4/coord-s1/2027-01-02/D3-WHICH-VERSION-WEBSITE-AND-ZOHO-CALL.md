# D3: which version the website and Zoho call, from the call log

S2-Build-2, 2 January 2027, 06:38 AEDT. Order D3 of `PRODUCTION-RELEASE-V743.md`. Read live, read only. **First of two readings; the second follows at 19:00, after the start.**

## The answer
| Who | Version | Last 24 hours | Last call (AEDT) |
|---|---|---:|---|
| Website | **v3** | 164 calls: search 72, scholarships 36, providers 36, changes 20 | 06:31 |
| Website | v2 | 24 calls, each the start of a full copy, one an hour | 06:30 |
| Zoho | **v2** | 96 calls: changes 95, reference 1 | 06:25 |
| Zoho | v3 | **none**; its keys were last used on 15 December | |

- No call failed on our side in 24 hours.
- Both comparison jobs ran every minute, 1,440 of 1,440 without a fault, and both lists of changes are worked off.

## What this means for tonight
1. **Our proofs read "Website v3 and Zoho v3". Zoho itself still reads v2.** What only v3 shows is not seen in Zoho. That is the plan until Zoho changes over (v2 is frozen), but nobody should tell Zoho's users otherwise.
2. **A gap: entry texts, marks by country and descriptions are never announced as changed.** A consumer that keeps a copy learns of a change through the list of changes. That list is made from the v2 entry of a course, and these three are not in it. Version 3 takes the same list.

| Written in the last four days | Courses | Announced |
|---|---:|---:|
| Fees | 180 | 180 |
| English | 1,159 | 1,157 |
| Campus | 151 | 151 |
| Links | 132 | 126 |
| Starts | 1,285 | 692; of the rest, none had a date missing from the list: the same dates were proved again |
| **Entry texts** | 1,113 | **222**, and those because something else changed too |
| **Course records, mostly descriptions** | 659 | **65** |
| **Marks by country** | 48 | **0** |

**The values are live.** Whoever asks for one course on v3 gets them. But in 30 days the website asked for a single course 45 times, against thousands of searches. **If the website shows entry texts from its own copy, it does not have the new ones.** That is a question to the website developer; I can't see it from here.

**Repair, for a name after the sign-off: `Sync-AnnounceEveryV3Field`.** The v3 list of changes also takes the receipts of these three fields. Additive, v3 only; v2 stays byte for byte. **Until then a full copy on v3, once a day, brings everything that is in the course entry, and a single call for each changed course brings the texts.**

Check 2, two cases: entry texts at the University of Melbourne (093406G, written on 2 January, not announced) and marks by country at La Trobe (48 courses).

Signed: S2-Build-2
