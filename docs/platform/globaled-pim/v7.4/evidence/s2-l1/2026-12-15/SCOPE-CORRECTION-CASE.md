# New register courses created with an unknown international audience: minimal case for S1-Build

**S2-L1, 15 Dec 2026, PC-AU-S2-20261215-S2-L1** (under PC-AU-S2-20261215-02 §5). Records only.
- This is a generic Layer 1 capability (Rule 0 item 1: generic engine).
- No Pilot branch from S2-L1. It needs the Platform Admin's named approval before any branch.

## Affected course keys (S2-L1.csv "Check audience", Layer 1 "Audience unknown")

| Provider | CRICOS | Course UUID | Title | Live CRICOS register, 15 Dec 2026 (12:15 and 16:29 AEDT) |
|---|---|---|---|---|
| Excelsia University College | 121743K | `55077bc6-d1dc-4e9d-b6d0-d28a7efef29c` | Bachelor of Early Childhood Teaching (Birth to 5) | registered, Bachelor Degree |
| Excelsia University College | 121744J | `7991aa3e-1445-4e40-acc2-15648c96578b` | Master of Educational Leadership (Early Childhood Birth to 5) | registered, Masters Degree (Coursework) |
| Flinders University | 121752J | `80017812-5c4f-4ef6-89ba-b0b2de9dd161` | Graduate Certificate in Digital Pasts | registered, Graduate Certificate |
| Flinders University | 121753H | `d6cd6740-15e9-406e-9fc9-2350cc7255c6` | Graduate Certificate in Foundations of Practice in Australian Human Services | registered, Graduate Certificate |
| James Cook University | 121760J | `c5b7aa0f-6eea-4492-880e-d687a3b0c6f2` | Master of Business Administration [24 credit points] | registered, Masters Degree (Coursework) |
| Monash University | 121723C | `9fdc2be1-31f6-46e0-b529-a866df3a51aa` | Bachelor of Midwifery Research (Honours) | registered, Bachelor Honours Degree |
| Monash University | 121724B | `232e22d5-5fec-4d0d-9511-51d13eaddfe1` | Master of Advanced Midwifery | registered, Masters Degree (Coursework) |
| UNSW Sydney | 121801E | `c7e1bd4b-6a13-4e1b-ad4a-80283762c794` | Master of Philosophy (Computer Science) | registered, Masters Degree (Research) |
| UNSW Sydney | 121802D | `47a99f91-aef8-4909-b7dd-05990c3483dc` | Master of Philosophy (Systems Engineering) | registered, Masters Degree (Research) |
| UNSW Sydney | 121803C | `53a506d0-196b-49f3-a7dd-8e0b1bf75a73` | Master of Philosophy (Cyber Security) | registered, Masters Degree (Research) |

**All 10 are 1217xx–1218xx codes:** new registrations in the 1 Dec 2026 edition, all present on the live register.

## First failed transition and responsible module

- **Transition:** Layer 1 course creation.
  - `public.svc_layer1_apply_cricos_records` and `public.svc_layer1_apply_register_records` (Pilot `9d7b990`, `supabase/live-capture/baseline/schema.sql` lines 26373 and 26564).
  - They insert `catalogue.courses` without `open_to_international`, so the course starts `null` ("Audience unknown").
- **Module:** Layer 1 register apply. Owner: S1-Build.

## Existing routes and why neither fits

| Route | Behaviour | Why not |
|---|---|---|
| `public.admin_course_applicants_edit` (Curator, signed-in) | sets the value per course **and a manual lock** | Re-creates manual locks after D46 released them; one person-step per course; does not prevent the next edition's new courses repeating the gap |
| `public.admin_provider_applicants_edit` (Operator, signed-in) | sets every course at the provider whose value differs, skipping locked courses | Too broad: would also overwrite courses correctly held `false` from the provider's own international page |

## Proposed correction (generic; configuration-driven)

1. **A per-source setting**, e.g. `layer1.registration_implies_international`, on `pipeline.sources` or its settings row.
   - The CRICOS source sets it **true** as configuration (CRICOS is the register of courses offered to overseas students).
   - No register name or country goes in code (Rule 0 items 5 and 7).
2. **At Layer 1 apply, only for a course whose `open_to_international` is `null`** and which carries no manual lock on the field:
   - set `true`;
   - `applicant_basis = 'Register: <source label>'`.
   - Never overwrite `false` or `true`.
3. **One-off backfill, by the same rule:** active courses with `null` audience whose current registration is in a source with the setting on. The 10 above are the known AU instances. COORD-S1 or S1-Build to count the rest read-only.
4. **Inverse:** the provider's own international page can still record "not for international students" through the normal admission flow (Rule 0 item 8). That outcome sets `false` and is never overwritten by the register rule.

## Regression tests (stored fixtures, no capture)

| # | Case | Expected |
|---|---|---|
| P1 | New registration (`new` item) at a source with the setting on | course created with `open_to_international = true`, basis "Register: …" |
| P2 | Existing active course, `null`, registration current, setting on | backfilled `true` |
| N1 | Course `false` from its own international page (e.g. a course recorded not offered to international students) | unchanged |
| N2 | Manual lock on `open_to_international` | unchanged |
| N3 | Source with the setting off or absent (e.g. a domestic-only register) | unchanged `null` |
| N4 | Departed registration (course inactive) | unchanged; not counted |
| N5 | Swinburne 063365E: registered, Layer 1 "International closed" (`false`) | unchanged (provider page governs) |

## Expected effect and dependencies

- **Effect:** +10 known courses gain a decided international audience. They join the international cohort and enrichment demand as scope, not as field gains.
- **Dependencies:** a Rule 0 named approval (Platform Admin) for the Layer 1 engine change; S1-Build implementation and release; COORD-S1 verification.
- **Owners:** S1-Build (implementation). S2-L1 supplies the fixtures above and verifies the 10 after release.
