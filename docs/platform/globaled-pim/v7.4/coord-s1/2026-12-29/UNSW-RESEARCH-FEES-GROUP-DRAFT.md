# UNSW 2027 international research tuition group rows

Draft configuration specification for COORD-S1, 29 December 2026. Release 416. Provider `22657140-1cb0-4fa7-91df-90518ea8b35b`. This is staged for FeeSchedule-GroupRow once live and independently qualified.

## Source and scope

- Central signed copy `f35ccc7d-4701-4020-ae2c-b19299e1b70b`, reader job `1415956a-c111-40b1-ad04-49c18a2d440d`, build `ab625ae58695`. Use the table under **Tuition Fees 2027**. Its header is **Faculty of study**, **Doctorate (192 units of credit)**, **Master (96 units of credit)**. The page prints another table with the same column labels under **2027 Estimated cost* of an HDR degree for International Candidates**. Exclude that table.
- Interpret the printed tuition totals as 2027 international AUD `total_indicative`. Use the full fee cell verbatim, with no conversion to a yearly amount.
- The exact course evidence ID, active course ID, course page address, and printed faculty are in [the 122-course evidence ledger](UNSW-RESEARCH-FEES-122.csv). Match the selected current international own page to the exact CRICOS and the listed faculty text before binding. Keep allowlists by row and column. The 192 UOC doctorate column requires a registered duration of 208 weeks and the 96 UOC master's column 104 weeks. All 117 allowlisted registrations were checked against the current catalogue duration.
- Of these 117, the evidence ledger identifies 112 that lack only the fee. Potential gain is conditional on acceptance and publication. The current coverage snapshot is 281 fees present out of 610 active courses, with 329 gaps.

## Group rows

| Own-page faculty | Printed fee row | Column header | Required registration (weeks) | Printed total AUD | Exact CRICOS allowlist |
|---|---|---|---:|---:|---|
| Faculty of Arts, Design and Architecture | Arts, Design & Architecture | Doctorate (192 units of credit) | 208 | 211,024 | 001042D, 009536F, 079006G, 079008F, 079009E, 082747M |
| Faculty of Arts, Design and Architecture | Arts, Design & Architecture | Master (96 units of credit) | 104 | 100,368 | 000913C, 000948C, 008953G, 009493A, 0101259, 056686B, 060621G |
| Faculty of Engineering | Engineering | Doctorate (192 units of credit) | 208 | 265,849 | 001014G, 001016F, 001020K, 001021J, 001889A, 008929G, 008931C, 043482K, 047176K, 117711H |
| Faculty of Engineering | Engineering | Master (96 units of credit) | 104 | 126,444 | 092961M |
| Faculty of Law and Justice | Law & Justice | Doctorate (192 units of credit) | 208 | 235,850 | 006396D |
| Faculty of Law and Justice | Law & Justice | Master (96 units of credit) | 104 | 112,176 | 006395E, 104939F |
| Faculty of Medicine and Health | Medicine & Health | Doctorate (192 units of credit) | 208 | 273,090 | 001050D, 001051C, 001052B, 001053A, 001058G, 001060B, 031379G, 041947J, 070978F, 093084K, 111879K, 117402K, 118075A |
| Faculty of Medicine and Health | Medicine & Health | Master (96 units of credit) | 104 | 129,888 | 000964C, 000986G, 000992K, 000994G, 001000C, 001009E, 009483C, 041972G, 071467K, 111880F, 117401M, 118077K |
| Faculty of Science | Science | Doctorate (192 units of credit) | 208 | 265,849 | 001013J, 001019C, 001045A, 001047K, 001076E, 008927K, 008976A, 008978K, 012441J, 015804G, 028106D, 031354F, 066586A, 079506K, 102634F |
| Faculty of Science | Science | Master (96 units of credit) | 104 | 126,444 | 000982A, 000984K, 000985J, 000988F, 000989E, 000995G, 000999C, 001890G, 008972E, 008973D, 037084G, 042310E, 059027B, 078548G, 107253A |
| UNSW Business School | Business | Doctorate (192 units of credit) | 208 | 190,335 | 001012K, 001023G, 001040F, 008962G, 008963F, 028061A, 041942C, 053201G |
| UNSW Business School | Business | Master (96 units of credit) | 104 | 90,528 | 052630F |
| UNSW Canberra | UNSW Canberra | Doctorate (192 units of credit) | 208 | 203,783 | 085748G, 085775E, 085782F, 085783E, 085788M, 085790F, 085793C, 085794B, 085795A, 085799G, 085800J, 096627D, 119836A |
| UNSW Canberra | UNSW Canberra | Master (96 units of credit) | 104 | 96,924 | 085754K, 085761M, 085763J, 085772G, 085777C, 085781G, 085791E, 085792D, 085797K, 085798J, 114617H, 114618G, 119835B |

## Fixed holds and proof cases

- `000734F` — 2027 page not proved. Stored own-page lead `2ca1ab39-bdd8-49ce-acfe-bb96567b5668`.
- `068776A` — 2027 page not proved. Stored own-page lead `cab20d70-ce4f-4ae9-a127-a52f243b9454`.
- `080467B` — registered for 156 weeks. Stored own-page lead `e6f69a46-d999-42bd-9aef-74db7f942600`.
- `084048M` — registered for 156 weeks; 2027 page not proved. Stored own-page lead `c43c1d5d-b290-487b-b95d-9f0f73729e19`.
- `114619F` — registered for 156 weeks. Stored own-page lead `6198241c-1285-4b06-8d4e-05d6c04f761b`.
- At qualification, compare the two awards of Arts, Design & Architecture (e.g. `001042D` for the doctorate and `000913C` for the master's). Require the exact amounts and total fee basis, three 156-week refusals, rejection of a faculty mismatch and a non-allowlisted code, and unchanged Notre Dame and Western Sydney fee lists. The signed table values and duration checks above are complete. Container qualification awaits the group-row route.

### 31 Dec 2026, 03:58:36 AEDT · Current admission scope supersedes the allowance above

For independent review only. The 117 stored 2027 programme headers were read against their own four-digit Handbook programme and the published credit loads. Registered weeks match the earlier manifest, but are insufficient alone to bind the fee amount. Keep the previous five holds. Do not use the 117-row drafts for qualification without a reviewed narrower scope and a named-table dry run.

| Handbook programme load | Fee table column | Count | Disposition |
|---|---:|---:|---|
| 96 units | 96 | 39 | Scope for independent retained-only dry run, after table isolation |
| 72 units | 96 | 12 | Hold for first-party fee applicability |
| 144 units | 192 | 66 | Hold for first-party fee applicability |

**Exact 96 UOC subset (39):** 000913C, 000948C, 000964C, 000982A, 000984K, 000985J, 000986G, 000988F, 000989E, 000992K, 000994G, 000995G, 000999C, 001000C, 001009E, 001890G, 006395E, 008953G, 008972E, 008973D, 009483C, 009493A, 037084G, 041972G, 042310E, 071467K, 078548G, 085754K, 085772G, 085777C, 085781G, 085791E, 085792D, 085797K, 085798J, 111880F, 114617H, 114618G, 117401M.

**72 UOC refusals (12):** 0101259, 052630F, 056686B, 059027B, 060621G, 085761M, 085763J, 092961M, 104939F, 107253A, 118077K, 119835B.

**144 UOC refusals (66):** 001012K, 001013J, 001014G, 001016F, 001019C, 001020K, 001021J, 001023G, 001040F, 001042D, 001045A, 001047K, 001050D, 001051C, 001052B, 001053A, 001058G, 001060B, 001076E, 001889A, 006396D, 008927K, 008929G, 008931C, 008962G, 008963F, 008976A, 008978K, 009536F, 012441J, 015804G, 028061A, 028106D, 031354F, 031379G, 041942C, 041947J, 043482K, 047176K, 053201G, 066586A, 070978F, 079006G, 079008F, 079009E, 079506K, 082747M, 085748G, 085775E, 085782F, 085783E, 085788M, 085790F, 085793C, 085794B, 085795A, 085799G, 085800J, 093084K, 096627D, 102634F, 111879K, 117402K, 117711H, 118075A, 119836A.

36 of the 39 would complete the basic fields if qualified and admitted. The two tables with duplicate headers still need isolation. The matching copy for 000913C (2353, 96 UOC, ce44f8de) and the conflicting copies for 0101259 (2364, 72 UOC, c8598e16) and 001042D (1970, 144 UOC, 994a0d56) are exact controls. Central copy f35ccc7d / 1415956a labels the 96- and 192-UOC totals as indicative. Never derive a 72- or 144-UOC amount. No data or rule activation.
