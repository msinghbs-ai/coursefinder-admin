# CRICOS retirement without successor transfer: minimal reproduction and proposed correction

**S2-L1, 15 Dec 2026, PC-AU-S2-20261215-S2-L1 (under PC-AU-S2-20261215-02).** Records only. For S1-Build (sole engine integrator); COORD-S1 consolidates.
- No Pilot branch or code from S2-L1.
- Rule 0: this is a generic engine capability (Layer 1 edition finish). No catalogue value goes into code.

## 1. Current behaviour (Pilot `ad8825b`, `supabase/live-capture/baseline/schema.sql`, `security.layer1_plan_finish_v1`)

1. Collects every active AU course whose CRICOS registration code is in the plan's `departed_keys`.
2. Holds the plan when that count exceeds `max(50, ceil(register_total × 0.02))`. For run `93dd62bd` that is 1,041 > 499.
3. On approval (`security.admin_layer1_approve_departures_v1`, forced):
   - `layer1_course_retirements` row ("Not in the register as of 02 Dec 2026");
   - `courses.lifecycle_status` → `inactive`;
   - CRICOS registration → `inactive`;
   - consumer snapshots before and after.
4. **Successor handling exists only at provider level:** a provider left with no active course gets a `layer1_provider_departures` note asking a person to "record any successor".
5. **Nothing links a departed course to a course re-registered under a new code at the same provider. Nothing carries its admitted fields over.**
6. **Reactivation** happens only when the **same** code returns as `new` in a later plan.

## 2. Minimal reproduction (stored evidence only)

| | Course A | Course B |
|---|---|---|
| Provider | Murdoch University fbe38fea-5f2c-4946-9097-1de27ea0940f | same |
| CRICOS | 0101673 (new 7-digit format) | 110889E |
| Course UUID | 9f9ba9eb-e5d8-4c13-97b9-dc0c25dce349 | d691631d-c8db-4d68-8742-8dd57d19424a |
| Link / 2027 fee / dated intake (13 Dec 18:00 cohort) | 1 / 0 / 0 | 1 / 1 / 1 |
| Reader evidence | A's bound page prints **110889E** (AU-ADMISSION-EXCEPTIONS, 13 Dec): fee "Course identity unresolved", intake "No matching intake decision" | none needed |

**Steps:**
1. If the held edition lists 110889E as departed and 0101673 as registered, approving run `93dd62bd` retires B.
2. A keeps link only. B's fee and intake leave Website v3 and Zoho v3.
3. A's fee and intake stay unadmitted because A's page prints B's code (GOLD2 identity refusal).

**Net consumer effect:** one complete course becomes one link-only course.

**Same pattern:** 11 more pairs at Murdoch and VU (`S2-L1-RECORD-LEDGER.csv`, group 3a). AU-wide, the 13 Dec exceptions file holds 106 rows where the page prints another code.

**Reconciled 15 Dec 12:10 against Programme Control's `au-dispatch/2026-12-15/S2-L1.csv`** (commit `8986c5f`, sha256 `5baa23d3…`, matches the manifest):
- In the 12 pairs, **5 codes depart**: Murdoch 0101766 and 084237F; VU 084106F, 084107E and 084110K.
- **Each one is the link-only side.** Its complete partner is still registered.
- **So the 12 pairs carry no field loss.** Those 5 retirements remove duplicates.
- In the other 7 pairs, neither code departs.

The mechanism above stays real. **The live exposure is elsewhere:**
- **11 departing courses** have a same-provider, exact-title course that is not departing (`S2-L1-WORKLIST-CLASSIFICATION.csv`, deferred):
  - Federation 063657D → 121282A;
  - Griffith 090617K → 086236B;
  - UNSW 096379D → 080283K and 102631J → 113783B;
  - Murdoch 3 × Bachelor of Science;
  - Victoria University 052707A → 025147G, 099082G → 088596F or 099081J, 103255J → 084109C;
  - UTS 088974G (Doctor of Philosophy, a generic title, expected negative).
- Title alone is not identity, so each needs the check in section 3.

## 3. Proposed correction (engine, generic)

### A. Successor proposal before retirement

- **Inside the finish route, before setting any course inactive:** for each departed course with admitted consumer fields, find candidates at the **same provider** where either:
  - (i) one course's own stored, bound page prints the other's CRICOS code (the existing reader `reader_cricos` signal); or
  - (ii) exact title and study level are equal and the candidate's code is `new` in this plan or newer than the departed registration.
- **Candidates go to Layer 4 as `successor_proposal` items**, with both UUIDs, codes, evidence ids and fields at stake.
- (ii) alone is never automatic. A partial title goes to Layer 4 only (GOLD2).

### B. Hold only the affected courses

- A departed course with an open successor proposal stays active until the Layer 4 decision.
- The rest of the approved retirement proceeds.
- The threshold stays as the safety control.

### C. After an accepted successor

- Write the relationship (predecessor → successor) on the retirement row.
- Re-queue the predecessor's stored evidence for the **successor's** key through the normal admission flow (Rule 0 point 8): reader, then GOLD2 match on the successor's code, then validator, then receipt.
- **No row is copied.** A field whose page does not print the successor's code stays held.
- Then retire the predecessor.

### D. Inverse

- Successor rejected: the predecessor retires as now.
- A retired code returns as `new`: the existing reactivation runs, and any successor link stays in history.

## 4. Regression tests (each over stored fixtures, no capture)

| # | Case | Expected |
|---|---|---|
| P1 | Departed B (complete), registered A at same provider; A's page prints B's code | Layer 4 `successor_proposal` A↔B; B not retired until decided; on accept, B's evidence re-read for A |
| P2 | Same, title and level exact, no printed code | proposal created, never auto-accepted |
| N1 | Departed code, provider left with no active course (e.g. one of the 11 empty providers) | no course proposal; existing provider-departure note only |
| N2 | Candidate at a **different** provider with the same title | never paired |
| N3 | Partial title match only | Layer 4 only; no proposal auto-created as identity |
| N4 | Neither code departed (both registered) | no successor action; remains a binding/identity case (S1-UniFinder-Recovery) |
| N5 | Departed course with no admitted fields | retires as now, no proposal |
| N6 | Accepted successor, predecessor page does not print the successor code | field stays held; no copied value |
| R1 | Returned code (`new` equals a retired code) | existing reactivation unchanged |

## 5. Expected improvement

- **Not a data gain.** It prevents loss of complete consumer records when re-registrations retire. That is up to the number of departed courses with a registered successor, which is **unknown** until the export.
- **Upper bound for the 12 reproduced pairs:** 12 complete courses (Website v3 and Zoho v3).

## 6. Dependencies and owners

| Item | Owner |
|---|---|
| Membership and impact export for run `93dd62bd`, incl. the 44 S2-L1 keys and 12 pairs (requested by Programme Control 11:58) | S1-Build |
| Engine correction A to D | S1-Build, after a Rule 0 named approval |
| Identity of the 12 pairs | S1-UniFinder-Recovery |
| Approval of run `93dd62bd` | Platform Admin, after COORD-S1 reconciliation |

**Interim recommendation:** approve run `93dd62bd` only after the export shows which departed courses have a registered successor at the same provider. Exclude those (or hold them by provider) until A to C exist or a person decides each one.
