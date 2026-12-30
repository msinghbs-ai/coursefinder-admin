# Confirmed second reader · qualification holds · 30 Dec 2026

Release 497 §2. Confirmed build `8fd9acd95189`, confirmation 23 at 12:56 AEDT. Read live module plans, qualification events, settled container outputs and the current governed sampler. The assignments below record the 13 fee and eight intake holds. The result job records extraction. Qualifying a module and publishing a value have their own gates.

| Provider | Module | Result job | Live stop |
|---|---|---|---|
| UNSW Sydney | fees v32 | `bb7b492f-a782-48f6-9332-d593fa525744` | 5/20 eligible; 20 previously failed. All 25 return a fee, but five qualifying pages do not satisfy the sample. |
| University of Technology Sydney (UTS) | fees v34 | — | Eight fee cases passed on predecessor v33. Active v34 has no copied fee cases and no v34 manifest on the confirmed reader. |
| The University of Queensland | fees v23 | `1a71ec10-bc93-476c-8275-6527258733e3` | 14/20 eligible; six previously failed. Eleven proved fees and one `quote_not_on_page` hold. |
| Bond University Limited | intakes v14 | `a5b92b8b-e7f4-492e-b429-def445399b3f` | 14/20 eligible; six previously failed and return `no_match`. |
| Charles Sturt University | fees v19 | — | Eight cases are on predecessor v18. Active v19 has no registered fee cases or same-build manifest. Release 499 keeps this fee list on its existing reader this week. |
| Excelsia University College | intakes v3 | `52b66c5e-4e94-4644-8cb1-79c8ef18e214` | The v3 read returned `no_intake_pattern` on 19/19 and the carry batch also encountered v4’s read. A v4 qualification does not bind active v3. |
| Griffith University | fees v15 | `4340ba4f-4bc3-4a8a-a6e3-d844def96d38` | Exact v15 job had seven proved fees, but no completed current-build qualification was recorded at the check. The registered qualification page selector reported zero matching pages. |
| James Cook University | fees v19 | `f74b8347-ccdc-4386-abfe-904fdcfa8a89` | 20/20 report `year_not_associated`; zero proved fees. Only 14 cases pass the sampler. |
| Moore College | intakes v6 | `64c243e5-f8f7-48f4-9aaf-9f71bd5e1fe4` | 7/10 eligible; three previously failed and return `no_match`. |
| Murdoch University | fees v24 | `0c034b6c-5e90-4cfb-824e-79cb9d1c3200` | Eight fee rows are `fee_basis_unproved`, with zero proved fees; 18/20 eligible. |
| SAE University College | fees v12 | `d84e6c65-076a-4bac-b81e-b9edb57acd4d` | 13/20 eligible; seven previously failed and return `no_match`, although the other 13 fee rows verify. |
| SAE University College | intakes v12 | `d84e6c65-076a-4bac-b81e-b9edb57acd4d` | 13/20 eligible; seven previously failed and return `no_match`. |
| The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | fees v49 | `ce0329a2-451c-4d75-8deb-98e5216b87bb` | 18/20 eligible; two marked not offered. Ten fee rows returned `target_year_unproved`; its fee list stays on the existing reader under release 499. |
| University of Canberra | fees v13 | `023fae90-9c30-4ad1-8c2e-d8c7171ee1aa` | 14/20 eligible; six previously failed. Ten fees verify but the sample gate still holds. |
| University of Canberra | intakes v13 | `023fae90-9c30-4ad1-8c2e-d8c7171ee1aa` | 14/20 eligible; six previously failed and return `no_match`. |
| University of Divinity | fees v5 | `108b172e-b088-40e1-b137-18647b606bef` | 6/20 eligible after prior failures. Five candidate fees are `fee_basis_unproved`, with zero proved fees. |
| University of Wollongong | intakes v29 | `e1934f2b-be30-441a-a4e9-c6d19bef029e` | The 222-item submission split between the 153-result v29 job and a concurrent v31 job. No complete same-version qualification was saved for active v29. |
| UQ College Limited | fees v6 | `3ad7177a-6e39-4b15-9144-484e4ac79d9c` | 8/8 `pattern_year_ambiguous`; zero proved fees, and 6/8 eligible. |
| UQ College Limited | intakes v6 | `3ad7177a-6e39-4b15-9144-484e4ac79d9c` | 6/8 eligible; two previously failed and return `no_match`. |
| USQ - Sydney Education Centre | fees v9 | `de4cd049-8496-4a52-840c-e13945e10c2d` | 6/6 `year_not_associated`; no proved fees. Carry-forward saved its intakes only. |
| Western Sydney University | intakes v39 | `b1eb42da-e4f9-42e5-aedc-442752d0e766` | In the existing v39 proof read, 3/20 eligible, five of eight previously failed and return `no_match`; no earlier job replay. |

The [registered intake roster](S3-FIELDCONFIG-2-SECOND-READER-NAMED-CASES.md) is already complete through COORD-S1's carry-forward window. Readback: **23/23 active versions runnable, 122/122 cases matched, including 38 empty controls**, on 23 complete fenced jobs, zero unfenced. First two: Flinders v46 job `7963b69e-3367-4223-bfa5-a56e768b8d3c`, 10/10, and Curtin v49 job `f72818a3-d301-4e2c-bff0-880568300c3d`, 11/11. No resubmission. Flinders' five named courses remain undated at the check and S1-UniAdmit owns their send under release 497. RMIT's fees v36 and intakes v38 both remain runnable on the second build.
