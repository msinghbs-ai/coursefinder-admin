# Gate A by chain: draft specs (fees chain first)

- **Status:** DRAFT by S2-Build, 20 Dec 2026.
- **Owners:** S3-Build (QA-Untether-Tests) owns the final spec and may adopt, change or replace this draft. S1-Build owns the generator and the chain file it reads. COORD-S1 and SS-Programme-Control accept each chain.
- **Authority:** COORD-S1 release 56, "Finishing sooner" 1 (Gate A by module chain, in order: (1) UniPublish and UniValidate with fees, (2) intakes and deadlines, (3) English, (4) academic entry, (5) official links, (6) descriptions and the rest; one cutover at the end).
- **Builds on:**
  - `tests/uat/cf-247-s2073-untether-inventory-contract.spec.mjs` (`buildInventory`, `loadRules`, `readSnapshot`, the sample snapshot);
  - `cf-247-untether-gate-a-identity.spec.mjs`;
  - S3-Build's qualified-identity draft (QA file, #2385 re-return).
- **Counts:** taken from the 19 Dec 23:20 AEDT `INVENTORY.csv` on admin main. They show the size of the work, not what the spec asserts.

## 1. A chain must be data, not judgement: proposed `scripts/untether/chains.json`

Gate A per chain only works if chain membership comes from a generator. Hand-picked membership cannot be reviewed for completeness. Proposal for S1-Build:

```json
{ "chains": [
  { "id": "fees", "order": 1, "modules": ["UniPublish", "UniValidate"], "fields": ["fees"],
    "roots": { "edge": ["fee-schedule-etl"], "name_re": "(^|_)fees?(_|$)|tuition", "settings_prefix": ["fees."], "rule_field": ["fees"] } },
  { "id": "intakes", "order": 2, "fields": ["intakes"], "roots": { "name_re": "intake|deadline|calendar|term_date", "settings_prefix": ["intakes.", "calendar."], "rule_field": ["intakes"] } },
  { "id": "english", "order": 3, "fields": ["english"], "roots": { "name_re": "english|elr_|ielts|band", "settings_prefix": ["english."], "rule_field": ["english"] } },
  { "id": "entry", "order": 4, "fields": ["aer"], "roots": { "name_re": "^aer_|_aer_|entry_", "settings_prefix": ["aer.", "entry."], "rule_field": ["aer"] } },
  { "id": "links", "order": 5, "fields": ["links"], "roots": { "name_re": "link|official_url|course_page", "settings_prefix": ["links."] } },
  { "id": "rest", "order": 6, "fields": ["*"], "roots": { "all_remaining": true } } ] }
```

**How membership is decided:**
1. A member is an inventory row that matches a root:
   - its object name;
   - an edge function named in `roots.edge`;
   - a setting under a listed prefix;
   - a `pipeline.reader_rule_keys` field;
   - or, for the modules a chain owns (fees owns UniPublish and UniValidate), every row of that module.
2. Then every row reached from a member through `callers` or `schedules_or_calls`, in either direction, until nothing new is added. The walk never passes through a CORE object of another module: shared CORE stays shared.
3. A row reached by two chains is **shared**. A shared row must be CORE, CONSUMER or REGISTER, or carry a COORD decision naming its owner chain.
4. Everything else belongs to `rest`.

**Size of the fees chain**, before the closure walk, on that snapshot: **637** rows matched by name or module.

| Class | Rows |
|---|---:|
| CORE | 382 |
| RETIRE | 147 |
| UNPLACED | 62 (51 functions, 11 tables) |
| CONSUMER | 18 |
| ADMIN-READ | 13 |
| CONFIG-SOURCE | 12 |
| REGISTER | 3 |

124 of the 637 carry holds.

## 2. Spec `cf-247-untether-gate-a-chain-contract.spec.mjs` (generic; runs once per chain)

```
// Guards: UNTETHER-01 gate A by chain (COORD-S1 release 56, Finishing sooner 1; programme §5 phase 1 Gate A); G3 exact identity (s57)
```

Each chain gets its own `describe('<chain>')` block, driven by `chains.json`. A chain's block is **required** (runs and must pass) from the moment COORD-S1 records the chain as returned. Until then it runs **informational**: it reports, and does not block. This is not a skip, so G4's "nothing carried skipped" holds: the block runs every time and prints its status line.

| ID | Assertion | Fails when |
|---|---|---|
| A1 | Every member has exactly one class from `CLASSES` | Any member has none, or more than one |
| A2 | **No UNPLACED member** | Any member is UNPLACED (fees today: 62) |
| A3 | No unresolved RPC reference reaches a member | Any `unresolved_rpc` row names a member as a caller or callee |
| A4 | CONSUMER members equal the G3 baseline by exact qualified identity | A member is CONSUMER without an exact baseline match (schema, name and qualified argument types), or a baseline object in the chain is not CONSUMER. Includes S3-Build's `alpha.code` / `beta.code` counterexample |
| A5 | RETIRE members are safe to retire | A RETIRE member has a static caller that is kept (CORE, CONSUMER, ADMIN-READ or REGISTER), an active schedule, a UI reference from a screen that is not retiring, or a hold whose evidence is not cleared (`retire_eligible` must be true). It also fails if "no static caller" was decided by the class instead of from the call evidence (#2385 lines 242–292 finding) |
| A6 | CONFIG-SOURCE members have a destination | A CONFIG-SOURCE member names a literal kind with no target. Targets: a registered rule key in the chain's field, a G2 setting, a register-loader setting, or a listed CORE-GAP. Gate B, not gate A, checks the values themselves |
| A7 | CORE members are generic | A CORE member holds a strong literal (`uuid`, `host`, `country_branch`, `institution_name`, `course_code`), or a weak literal not accounted as generic, or has no section 4 module |
| A8 | The chain's CORE-GAP inputs are listed | The chain needs a core gap that is not a `core_gap` row. Fees needs C1 op 1 (fee-schedule block) and C3 slice 1 |
| A9 | Paused jobs stay paused and are classed | A member job is active when its row says paused (release 56 decision 2), or a paused job has no class |
| A10 | Shared rows are settled | A shared row is not CORE, CONSUMER or REGISTER and carries no owner decision |
| A11 | Decisions are recorded | A member whose class came from a reviewed disposition has no `decision` reference (COORD or PC record id) |
| A12 | The inventory is reproducible | Re-running the generator on the same snapshot gives byte-identical CSV rows for the chain, and the generator, class-rules and dispositions md5 values match the INVENTORY.md header |
| A13 | The snapshot is fresh | The live migration head at acceptance time is newer than the snapshot's (the live check is the generator's existing `--check`) |

**Negative controls**, planted in the sample snapshot (each must make the named assertion fail):

| Control | Assertion it must fail |
|---|---|
| N1: a fee member planted UNPLACED | A2 |
| N2: a fee CORE function holding an institution-name literal | A7 |
| N3: a RETIRE fee function still called by a CORE writer | A5 |
| N4: a same-named function with a different argument-type schema | A4 (S3-Build's draft) |
| N5: an active job that the row marks as paused | A9 |
| N6: a CONFIG-SOURCE fee function whose literal has no registered key and no CORE-GAP | A6 |

## 3. Fees chain: chain-specific assertions (`describe('fees')`)

```
// Guards: UNTETHER-01 gate A fees chain (COORD-S1 release 56 order 1: UniPublish and UniValidate, with fees); v7.2 PR-A A5; G3 (s57)
```

| ID | Assertion |
|---|---|
| F-A1 | `fee-schedule-etl` is CONFIG-SOURCE, with retirement at cutover, and its literal (one institution name, on the snapshot) has a target row in the extraction ledger plan. The edge function is not RETIRE before C1 op 1 qualifies |
| F-A2 | `coverage-sweep`'s fee module (`fees.ts`) is covered by the coverage-sweep CONFIG-SOURCE row, and the fee route it serves maps to C1 op 1 |
| F-A3 | Every `fees.*` reader rule key in `pipeline.reader_rule_keys` is read by a CORE object or by C1 op 1's draft contract. A key read by no one is listed for retirement (gate B) |
| F-A4 | Every `fees.*` G2 setting has `used_by` naming a member that is not RETIRE. Settings used only by RETIRE members are RETIRE too |
| F-A5 | **UniPublish (search projection, publication refresh):** every fee column the projection writes is read from the canonical fee contract (UniWrite's single writer), never from a CONFIG-SOURCE or RETIRE member |
| F-A6 | **UniValidate:** every fee check that is a field rule is listed for C3 (configured predicate). Generic receipt, canonical, evidence and digest checks stay CORE. A fee check holding a strong literal is CONFIG-SOURCE, never CORE |
| F-A7 | The fee consumer surface (18 CONSUMER rows today: 16 functions and 2 tables) is unchanged against `tests/uat/consumer-api-baseline.json` |
| F-A8 | **The admin fee reads are placed:** `admin_fee_reader`, `admin_provider_fee_range`, `admin_provider_fee_schedule_decide` and the `svc_fee_*` queue functions (UNPLACED on the snapshot) each get ADMIN-READ (kept, reads CORE), CORE (a route in §4) or RETIRE. `admin_fee_reader` backs the Fee reader (AI) fold on Data delivery (UI-5, interim until C6), so it cannot be RETIRE before UI-Untether-Cleanup removes that fold in the same cutover |

**Acceptance line printed by the spec** (used in the COORD and PC review):

`gate A · fees · members N · UNPLACED 0 · shared S (settled S) · holds H (cleared H) · CORE-GAP [C1.1, C3.1] · inventory <md5> · PASS`

## 4. Order and hand-off
1. S1-Build adds `chains.json` and the membership walk to the generator. The generic spec above lands with it.
2. **Fees chain:** S1-Build places the 62 UNPLACED rows. COORD-S1 and PC review the printed line and the CSV slice. Once accepted, gate B (extraction) and the fee core gaps (C1 op 1, which S2-Build builds, and C3 slice 1) start.
3. Each later chain enters as informational and becomes required when it is returned. The next chain starts while the previous one is in review (release 56, Parallel lanes).
