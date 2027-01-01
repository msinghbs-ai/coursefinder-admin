# Which writers still use the old database proof, on reader build 24c8a16be9c8

S2-Build-2, 1 January 2027, 15:36 to 15:45 AEDT, read only. It replaces [`../2026-12-30/PROOF-SOURCE-BY-UNIVERSITY.md`](../2026-12-30/PROOF-SOURCE-BY-UNIVERSITY.md), made on build 8fd9acd95189. Year 2027. Counted: each provider with fees, English or start dates switched on, all countries.

**Result: all of them, as on 30 December.** None of the 123 switched-on field settings is written from the new reader's own proof.

| Reason (`security.d74_proof_source_v1`) | Fees | English | Start dates | What would change it |
|---|---:|---:|---:|---|
| not compared (`equivalence_not_clean`) | 31 | 4 | 56 | the comparison with the old proof, 20 readings of the field on this build with no difference |
| rules changed (`rules_changed`) | 2 | 15 | 4 | a new reading on today's rules |
| no active setting read (`mapping_not_active`) | 3 | 0 | 1 | a reading made with the switched-on version |
| part of the reading (`not_covered`) | 1 | 1 | 3 | a new reading: some pages have no proof |
| no reading on this build | 0 | 1 | 1 | a first reading |
| **All** | **37** | **21** | **65** | |

A reason hides the ones after it, so a repaired one may show "not compared" next.

## The main cause: the comparison starts again at nought with every build

| Build | Fees | Start dates | English | Closing dates |
|---|---|---|---|---|
| 7f3a3edb9bc5 (until 14:43 today) | 30 readings, no difference | 64, no difference | 136, **6 with a difference** | 11, no difference (20 needed) |
| **24c8a16be9c8 (now)** | **0** | **0** | **0** | **0** |

Fees and start dates had passed the comparison on the last build. Confirming the new one set them back. Closing dates can only be written from the new proof, so they stay held until 20 clean readings are compared.

## By name, where the reason is not "not compared"

- **Fees:** rules changed: Bond, Charles Sturt. Setting: James Cook, RMIT, Western Sydney. Part: Victoria University (one of its two records).
- **English:** rules changed: Charles Darwin, Federation, La Trobe, Monash, Queensland, RMIT, SAE, Southern Queensland, Swinburne, Sydney, Tasmania, Torrens, UTS, Melbourne, Wollongong. Part: Victoria University (one record). No reading: Notre Dame.
- **Start dates:** rules changed: Adelaide, Melbourne, Sydney, Wollongong. Setting: Swinburne. Part: Australian National, Southern Queensland, Victoria University (one record). No reading: Western Australia.

## How it was chosen

For each provider and field: the newest finished reading on this build that used the switched-on version; where there is none, the newest finished reading. Small test readings by other chats count, so a name can move between reasons within the day. The total does not move until the comparison is run.

The list of writers in the file of 30 December was not read again.

Signed: S2-Build-2
