# La Trobe University (4f86e09a-557c-4544-a0a3-3eb5dc8468a9)

Courses (active): 249 · Target year: 2027 · Board row: 19
Switched-on versions (last live read): fees 16, intakes 19 · Older versions not retired: 1

## Claims
| Lane | Chat | Claimed | State (claimed / handed-on / closed / closed with blockers) | Closed |
|---|---|---|---|---|

## Picture at claim and at close (FIELD-PICTURE.sql; gaps from UNIVERSITY-BOARD.sql)
| Field | At claim: admitted / 2 / 3 / 4 / 5 / 6 | At close: admitted / 2 / 3 / 4 / 5 / 6 | Gain (courses) |
|---|---|---|---|---|

## Sources (stored evidence by role)
| Role | Address | Evidence id | Edition / year | Used for |
|---|---|---|---|---|

## FieldConfig section

## EN section

## AE section

## Switch-on log (COORD)
| Time | Version | Modules | Qualification | Retired |
|---|---|---|---|---|

## Admission log (S3-UniAdmit)
| Time | Request | Fields | Filled / replaced / unchanged / held (reason) / failed | Receipts | Website v3 / Zoho v3 |
|---|---|---|---|---|---|---|


### 21 Dec 2026, 10:24:00 AEDT · UA-18 links (before the university-completion mandate was read)
| 21 Dec 2026, 10:24:00 AEDT | `fd613e1b-a916-47d2-b400-64e0e4f744e2` | links, 2 chosen exact signed courses | 1 / 1 / 0 / {} / 0; 2 examined | #439417, #439418 | canonical all checked; Website v3 and Zoho v3 all receipts matched |

- Field picture (classes 1/2/3/4/5/6), before → after: links 162/81/0/0/6/0 → 163/80/0/0/6/0; fees 159/6/0/78/6/0 → 159/6/0/78/6/0; intakes 110/10/21/101/7/0 → 110/10/21/101/7/0. Net newly filled link courses: 1; replacements: 1. No closure claimed.
- Current reader roster read later this restart: fees current v16; intakes older build v19; older versions not retired 1.
- Receipt specimens (old → new, evidence):
  - #439417 062549E: https://www.latrobe.edu.au/courses/bachelor-of-biomedical-science → https://www.latrobe.edu.au/courses/bachelor-of-biomedical-science?studentType=int; `feed8270-6737-4907-96f9-5c0609efc038`; canonical/Website/Zoho all equal: true
  - #439418 110457G: NULL → https://www.latrobe.edu.au/courses/bachelor-of-visual-arts?studentType=int; `8ccb9ee7-84c4-42f0-af88-6d54a9ac1e9f`; canonical/Website/Zoho all equal: true
- Preflight class 2 counts, non-exclusive (not admission holds): class2=81; oldEdition=26; hashAbsent=38; identityMismatch=47; addressMismatch=7; signedLinkAbsent=67; pending=42; locked=0; remaining class 2 is not established proof of admissibility. Exact stored page roles, audience/edition, signed output, identity conflicts and Layer 4 are to be resolved by FieldConfig/COORD. Full receipt details and exact held examples in [S3-UniAdmit outbox](../coord-s1/mailbox/S3-UNIADMIT-TO-COORD-S1.md).
- Next step when this university is claimed: read this admission log, check changed bindings/proof/current reader activation, address remaining field gaps and blockers inside the university. Never replay `fd613e1b-a916-47d2-b400-64e0e4f744e2`; no fees/intakes request was made in this link-only run.
