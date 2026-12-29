# Swinburne and Flinders bulk fees — 29 December 2026

COORD-S1 21:15 AEDT. Coverage at the start was 225 missing fees across 395 Swinburne courses and 171 across 477 Flinders courses. This record gives exact identity results before independent qualification.

## Swinburne

Active fee mapping v28 is scoped to `.course-fees.international`. The existing v32 draft and the active intake v33 carry the exact same alternative configuration. The marker in that configuration requires the 2027 annual fee panel with a positive amount and the fee-estimate label immediately after it. The domestic panel prints a total. The official [Bachelor of Science (Honours) international page](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-science-honours/?student_type=international) confirms $46,300 per year for the international panel. The same amount and edition already appear in the catalogue, as does $39,800 for 0100245.

The signed jobs `ac1486cd-2a8d-4c33-bf34-465ea0c9ffe3` and `79991d9c-1c7d-4589-add3-ea0e04c294d1` finished 27/27 at build ab625ae58695. The reader matched 21 positive panel amounts from the apparent gap group, including 20 that printed a CRICOS code. Binding the printed code to its current active registration and the exact evidence course leaves **five first-fill candidates**. The other 15 positive results show a different course's existing CRICOS. Their copied amounts go out of scope. Keep the same-year discrepancy on sibling 095882G out of any replacement action. Keep 079150M out because its signed copy printed no CRICOS. Four zero-panel controls read no fee. The two published-value controls matched the printed annual value.

| CRICOS | 2027 fee per year | Signed copy | Exact course |
|---|---:|---|---|
| 0100753 | A$43,850 | `5b1a6a51-4de0-4422-9470-ebfd6e507d3c` | `fcdc3598-32db-4d51-9e10-88fc4f454271` |
| 108352A | A$42,600 | `f38d3e39-c4d4-4c7f-b48f-7d0c77fec6e8` | `536ac580-6b7c-47e0-8e6e-0288f1ffc7e1` |
| 108357G | A$42,600 | `cc2da36b-0b24-4e1a-99be-a78a9ebda80f` | `c3335eef-0bc4-40dd-af23-bed27a284a47` |
| 108360A | A$44,510 | `961fb5ba-19cd-484b-a9b8-5a31d3c7fa90` | `a33ef6ef-fffa-4e08-a342-e120185340ef` |
| 119076C | A$44,970 | `cf197c38-2ec1-42ed-83fe-3e9e5eb369fd` | `b797e354-14a4-42ad-acc1-cf69b5077af1` |

S1-Acceptance can qualify the fee module on the existing v32/v33 payload for these five exact keys. The fee mapping v28 remains active pending the decision.

## Flinders

The stored international schedule `36ecb7e1-2846-4a52-bf0e-b02430eaa641` is registered as `flinders_2027_commencing`. Signed PDF tables job `e06e352d-ebc1-498a-a32b-1eb4be4642ab` and text job `4f26a720-166b-4a07-89a2-454093b3b47a` identify the cohort's printed codes and amounts. In the signed course-page set, 75 copies had paired CSP and FFP lines. Eleven missing-fee course rows had a single FFP line.

The [official 2027 international commencing schedule](https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf) attributes seven distinct printed CRICOS codes to other, standalone courses. The governed schedule preview bound six codes and returned six `same` results. A separate preview for 064064K returned `same` too. All seven already have the printed 2027 fee on their own registered course. The remaining printed code 121362A is absent from the schedule and appears on signed copies bound to two different Graduate Certificates. None of the 11 courses' own registered CRICOS appears anywhere in the signed 2027 schedule (ruled table output). The catalogue check confirmed that all 11 lack a current 2027 provider fee. The current fee mapping v54 has no proved configuration gain for this cohort. Find the combined degree's own international key and schedule row or report absence with its signed proof.

| Gap course title | Registered CRICOS | Sibling or unproved CRICOS printed | FFP amount printed | Bound copy |
|---|---|---|---:|---|
| Bachelor of Laws and Legal Practice (Honours), Bachelor of Finance | 058428D | 113537E | A$44,300 | `2b6ca8cb-203c-4465-92e8-df084d3cf49a` |
| Bachelor of Science (Forensic and Analytical Science)/Bachelor of Laws and Legal Practice | 074808C | 023581F | A$45,600 | `4b2a23ee-5dc8-4c24-bc9b-bd5eab2ca057` |
| Bachelor of Science (Marine Biology)/Bachelor of Laws and Legal Practice (Honours) | 074817B | 033068G | A$45,600 | `1550da20-9293-44e3-b1b6-a83dbe404671` |
| Bachelor of Science (Marine Biology)/Bachelor of Laws and Legal Practice | 074815D | 033068G | A$45,600 | `259658ac-4382-4945-9d98-dd44c5e6ac26` |
| Bachelor of Science (Biodiversity and Conservation)/Bachelor of Laws and Legal Practice (Honours) | 074797A | 039816E | A$45,600 | `e903bbc7-cefc-44d6-9317-7ba84cabe7cf` |
| Bachelor of Mathematical Sciences/Bachelor of Computer Science | 079416A | 064064K | A$45,700 | `43c1450e-f59e-4fb1-8cc8-cf887ed28e2f` |
| Bachelor of Science (Animal Behaviour)/Bachelor of Laws and Legal Practice (Honours) | 074789A | 074770A | A$45,600 | `e9198627-de20-4fc9-8118-e9fdc8b3315c` |
| Graduate Certificate in Australian Health Care | 121362A | 121362A | A$23,800 | `85a7505e-0e2f-460b-8a83-328640df2e37` |
| Graduate Certificate in Foundations of Practice in Australian Human Services | 121753H | 121362A | A$23,800 | `5c34c2e2-8763-4a9e-9b85-dbd9b367f668` |
| Bachelor of Science (Biodiversity and Conservation)/Bachelor of Laws and Legal Practice | 074796B | 039816E | A$45,600 | `17cd6baa-9fd5-49ba-ba05-4b2d795d9888` |
| Bachelor of Science (Environmental Science)/Bachelor of Laws and Legal Practice (Honours) | 074805F | 036355J | A$45,600 | `b71e783b-2fe9-47dc-8114-22ef4e70d3d1` |

No production value or activation changed. Gain 0. Capture credits 0.

## Signed follow-up

- **Swinburne:** the read-only D74 proof returned `ROW_VERIFIED` against the exact course IDs for all five first-fill candidates. Leave sibling 095882G out even though a broad proof reroutes its fee to the existing CRICOS and reports `ROW_SUPERSEDES`. The ownership and same-year amount differences are part of the hold. Scope the independent fee review to the five rows in the table.
- **Flinders:** [121362A's own official page](https://www.flinders.edu.au/study/courses/graduate-certificate-australian-health-care) supplies the fee even though the PDF does not. Fee-only draft **v55** adds the exact own-code, 2027 and Tonsley panel to v54, preserving the configured annual period. Job `a16c2ada-faf2-4306-82a8-30651da96752` read 7/7. Both copies of the page read $23,800 and both D74 rows resolve to the same registered Australian Health Care course `ccd74100-7b39-40d5-abe8-be1475e31f7e`. The five unrelated controls returned no fee. Send only own copy `85a7505e-0e2f-460b-8a83-328640df2e37` for independent qualification. The bound sibling copy `5c34c2e2` and its actual course 121753H stay out. The other ten gap registrations have no exact 2027 PDF row and stay open for their own course evidence.
