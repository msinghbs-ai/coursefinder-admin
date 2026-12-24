# Release 148 item 4: untether phase 4 ready to start (S1-Build, 24 Dec 2026 02:45 AEDT)

## 1. Inventory re-run (done)

Hand-started `Untether inventory` run 51370975388 (read-only, load gate green) on Pilot main 1987a214, live migration head 20261217201500. Generated copy replaces `docs/platform/v743-untether/INVENTORY.md` and `.csv` in this change (generator output, not hand-edited).

| | Reviewed copy (19 Dec, head 20261217190500) | Re-run (23 Dec 15:37 UTC, head 20261217201500) |
|---|---:|---:|
| Objects | 10,361 | 10,605 |
| CORE / CONSUMER / ADMIN-READ / REGISTER | 5,683 / 128 / 379 / 96 | 5,661 / 128 / 387 / 96 |
| CONFIG-SOURCE / RETIRE / CORE-GAP / UNPLACED | 211 / 1,604 / 6 / 2,254 | 215 / 2,062 / 6 / 2,050 |
| Allow-list guard (functions, edge functions, jobs outside the kept classes) | | 3,095 of 4,727 (report mode) |

Differences against the reviewed copy: 260 objects added (112 specs, 43 CORE functions, 31 UNPLACED functions, 23 RETIRE functions, 16 settings, 11 screens, 8 CORE tables, others), 16 gone (12 screens, 4 specs), 557 reclassified (mainly CORE → RETIRE for 198 settings and 91 functions, UNPLACED → RETIRE 94, UNPLACED → CORE 71 functions and 44 tables). **55 added functions, edge functions or jobs sit outside the kept classes.** Under phase 5 step 1 any new object stops the cutover, so these need COORD-S1 and PC review (gate A delta) before phase 5; phase 4 does not wait on them.

## 2. Stored evidence set (pinned by definition and digest)

The set phase 4 reads: for each AU53 provider (the `AU53` maintenance cohort, 53 matched), each linked course, scholarship, campus and provider entity, its newest stored copy with a storage path and content hash captured at or before **2026-12-23T15:45:00Z**.

```sql
with au as (select provider_id from security.maintenance_cohort_resolve_v1('AU53') where match_state='matched'),
l as (select l.entity_type, l.entity_id, e.id, e.content_hash,
  row_number() over (partition by l.entity_type, l.entity_id order by e.captured_at desc nulls last, e.id) rn
  from pipeline.evidence_entity_links l join au on au.provider_id = l.provider_id join pipeline.evidence_artifacts e on e.id = l.evidence_id
  where e.storage_path is not null and e.content_hash is not null and e.captured_at <= '2026-12-23T15:45:00Z')
select encode(sha256(convert_to(string_agg(entity_type||'|'||entity_id||'|'||id||'|'||content_hash, E'\n' order by entity_type, entity_id), 'UTF8')), 'hex')
from l where rn = 1;
```

| Measure | Value |
|---|---:|
| Pins (entity → stored copy) | 15,228 (course 12,394; scholarship 2,489; campus 292; provider 53) |
| Distinct stored copies | 10,610 (128 PDF) |
| Newest copy in the set | 2026-12-23 12:28 UTC |
| Set SHA-256 | `f17083e13001537d555e8886778267ed1e710f7535ad69a25541b33017e34cc0` |

The comparison run refuses to start unless this query returns the same digest (the C1 pinned-manifest rule: no run without a complete pin). For scale, all active providers would be 55,176 pins over 22,113 copies.

## 3. Expected duration

Container proof time over the last 7 days: 30,460 pages in 2,974 s (98 ms a page; median 125 ms per page). 10,610 copies at 98 to 125 ms is 17 to 22 minutes of reading; with the storage downloads and the per-provider comparison reads against live canonical values (53 bounded batches), **expected about 45 minutes (30 to 60) in one container slot**, no live writes, nothing captured, no spend.

## 4. Still to build (next S1-Build work run)

The rolled-back comparison run itself (Untether-Equivalence): one runner over the pinned set that dispatches each copy through the C1 operations with the drafted configuration, compares against live canonical values and current reader outputs, and writes the difference report classed (a) configuration gap, (b) old code wrong, (c) design cannot express. It reuses the existing per-operation pinned harnesses in `cloudflare/reader-burst/test/c1/`. Phase 4 itself starts only when Needs PA item 8 (reader switch to build a54dd9609ff0) is given.

## 5. Comparison runner built (S1-Build, 24 Dec 2026 03:30 AEDT): Pilot #2510 Untether-Equivalence

`scripts/untether/equivalence.mjs` and the hand-started `Untether equivalence` workflow (inputs: mode `pin` or `run`, cohort, cutoff, set digest, and for `run` the pin run's id). Read-only throughout: every database read is `set transaction read only; …` through the management API, one batch per cohort provider; nothing written, captured or spent.

| Step | What it does |
|---|---|
| Set gate | Re-reads the §2 definition; NOT_RUN unless the digest equals the input (re-read 04:00: `f17083e1…4cc0`, 15,228 pins, 10,610 copies) |
| Drafted configuration | Newest draft per scope, field and key (draft, qualified, active, rolled_back; never rejected, withdrawn or superseded); provider over country over global. Today: drafts 12 to 14 (month names, abbreviations, ordinal suffixes) feed the term harnesses; drafts 1 to 11 (fees) wait for the fee harness; draft 21 (english) for the list harness |
| `pin` | Seals one phase 4 pin: set, overlay ids and digest, month keys, each wired harness's own manifest (R133), the unwired harnesses and the count of copies with no page text reading |
| `run` | NOT_RUN unless set, overlay, month keys and every case set equal the pin; each harness's `runLedger` decides each case; difference report pre-classed `match`, `config_gap` (a?), `review` (a or b), `run_fault` (gate C cannot pass); class (c) is the reviewer's call |

**Wired now:** `term_date_join` (397 cases, 1 provider) and `term_row_deadline` (776 cases, 2 providers). **Not wired yet** (listed in every pin and report, so a partial run cannot pass gate C): `central_deadline_join`, `official_link_identity`, `accordion`, `labelled_value`, `list`, `table`, `pdf_cell_grid`, `band_ladder`, `fee_schedule_block`. Most of these read the stored bytes (HTML or PDF) rather than the page text reading, so the next step adds the storage read (hash-checked against the signed content hash) and their case builders. 1,096 of the 10,610 copies have no page text reading; the run lists them and never creates one.

**Local proof on live data (read-only, no pin kept):** term_date_join 397 of 397 match under the drafted month keys; term_row_deadline slice of 120 (60 per provider): 117 match, 3 review (today `no_rows`, C1 `term_label_unsupported`; both hold, nothing would be written either way). A changed draft or month key stops the run before any comparison.

## 6. Live: Pilot #2510 merged, phase 4 pin sealed (S1-Build, 24 Dec 2026 03:48 AEDT)

Pilot #2510 merged e271da43 at 03:41; Deployed UAT 51385087396 on e271da43 passed. Pin run 51384768905 on main (read-only, load gate green): **phase 4 pin `2063543e9ecac234a097cec94bacf028103ffc88fa9feaf90568be460955fb9e`** over set `f17083e1…4cc0` (15,228 pins, 10,610 copies), drafted configuration ids 12, 13, 14; term_date_join 397 cases (manifest `07ba42e8…c075`, the same digest as the local proof), term_row_deadline 776 cases (manifest `268f1322…0ed0c`); 9 harnesses unwired; 1,096 copies without a page text reading. Artifact `untether-equivalence-pin` (14 days).

To start phase 4 when Needs PA item 8 is given: dispatch `Untether equivalence` with mode `run`, the same cohort, cutoff and set digest, and pin_run_id 51384768905. The run refuses if the set, the drafts or any case set has moved since the pin; then re-pin first.

## 7. Stored-bytes harnesses wired (S1-Build, 24 Dec 2026 05:28 AEDT): Untether-Equivalence, second part

Under the Untether-Equivalence name (programme §6, Platform Admin 19 Dec 20:15; unfinished work inside the named item, decision record §2). Read-only as before; nothing written, captured or spent.

| Change | What it does |
|---|---|
| Stored-bytes read | Each pinned HTML copy is read from the evidence bucket (a GET of the object; the service key read from the management API, as `archive_export.py` does), inflated when gzip, and refused unless its SHA-256 equals the signed content hash (`EVIDENCE_HASH_MISMATCH`) or when it cannot be read (`STORED_COPY_UNREADABLE`). Both are sealed in the pin (`byte_faults`) and are run faults in the report, so gate C cannot pass while one remains. The container's own rule (op-contract.ts). |
| Per-provider manifests | Bytes are held one provider at a time; each byte harness seals one manifest per provider (`manifest-<harness>@<provider>.json`), and the pin seals the set of them. The pin and the report hold digests only. |
| Wired | `accordion` (keys all.section_heading_patterns, aer.heading_sections), `list` (english.band_list_connectors, all.section_heading_patterns), `labelled_value` (fees and duration/delivery keys; today's baseline reads duration and delivery only). A provider has cases only where one of the harness's needed keys is configured, live or drafted. |
| Still unwired, each with its reason in every pin and report | `central_deadline_join` (see below), `official_link_identity` (needs the dispatcher facts per course and kind), `table` (no pinned harness yet), `pdf_cell_grid` and `band_ladder` (their harnesses pin positioned PDF pages: the PDF page step is not wired), `fee_schedule_block` (Deno harness with schedule registrations). |

**Expected cases on the pinned set** (read-only count, 24 Dec about 05:24): 7,556 pinned HTML copies; accordion **1,896** (12 providers); list **7,556** (53 providers; its connector key is global); labelled_value **0** (no AU53 provider configures duration or delivery patterns). The list harness runs without band words (the database band-list functions hold them; no rule key carries them), so it compares the coded list awards and records the band-run check as not taken.

**Finding for COORD-S1 (QUESTION):** the central term page that `d74_deadline_central_proofs_v1` reads for the one provider with an active `intakes.central_term_layout` (copy `9952500b`, captured 17 Dec, matched by `intakes.central_term_pages`) has **no evidence entity link**, so it is not in the pinned set (the set keeps each linked entity's newest copy; the provider entity's pinned copy is a 3 Nov page). `central_deadline_join` cannot be compared on the set as defined. Option (a): add a second, separately digested component to the phase 4 set: each cohort provider's newest own-host copy matching its configured page addresses at the cutoff (a new set digest and a re-pin); option (b): leave the central join out of phase 4 and prove it by its own pinned harness only. S1-Build proposes (a).

**Proof:** guard spec `cf-247-untether-equivalence-contract` 10/10 (3 new: hash check, key selection with drafts, pin and run per provider with an unreadable copy faulted); s42, s57, s120, s980 and s32 green except the one s32 browser test this environment cannot start (missing browser binary, same on clean main; CI runs it). No local storage credentials here, so the live proof is the hand-started pin run after merge: a new phase 4 pin replaces 2063543e…fb9e (the harness set changed).

## 8. Live: Pilot #2512 merged, new phase 4 pin sealed (S1-Build, 24 Dec 2026 06:28 AEDT)

Pilot #2512 merged e5f11508 at 05:41; Security gates 51409707153 and Deployed UAT 51410107007 green. Pin run **51409800287** on main (read-only, load gate green; pin step 05:43 to about 06:27, so about 44 minutes): **phase 4 pin `60e27401912f0378e59dc67182ae5e3cc5ec9fc97ca70c5ead4134cd4ba552e4`** over set `f17083e1…4cc0` (15,228 pins, 10,610 copies), drafted configuration 12, 13, 14. It replaces `2063543e…fb9e`.

| Harness | Cases | Providers | Manifest |
|---|---:|---:|---|
| term_date_join | 397 | 1 | `07ba42e8…c075` (unchanged) |
| term_row_deadline | 776 | 2 | `268f1322…0ed0c` (unchanged) |
| accordion | 1,896 | 12 | `3cafe245…56c1` (per provider) |
| list | 7,556 | 53 | `f68dd6ec…` (per provider) |
| labelled_value | 0 | 0 | none (no provider configures duration or delivery patterns) |

Stored copies unreadable or not the signed bytes: **0** (every one of the 7,556 pinned HTML copies passed the hash check: the list harness, which takes every HTML copy, has 7,556 cases). Copies without a page text reading (term harnesses only): 1,096. Still unwired: central_deadline_join (release 151 next), official_link_identity, table, pdf_cell_grid, band_ladder, fee_schedule_block. Artifact `untether-equivalence-pin` (14 days).

**Found (release 151 §4, stays open):** the central term page a live D74 check reads (`d74_deadline_central_proofs_v1`, copy `9952500b`) has no evidence entity link, a gap in the one admittance flow (RULE 0.8). Linking it is configuration for the lane that owns evidence, not part of release 148.

## 9. Central term page as the second set component (S1-Build, 24 Dec 2026 07:22 AEDT; time corrected 07:50, first written as 07:45): Untether-Equivalence, third part (release 151)

COORD-S1 release 151 (option (a)) built in `scripts/untether/equivalence.mjs`, read-only:

| Part | What it does |
|---|---|
| Second component, by rule | Every AU53 provider with an active `intakes.central_term_layout`: its newest stored copy captured at or before the same cutoff whose address matches one of its configured `intakes.central_term_pages`, on the university's own host (`provider_page_host_v1 = 'own'`), with a page text reading signed with its hash: the page `d74_deadline_central_proofs_v1` reads, by the same rule. No copy id, provider or address in code or in the pin definition. |
| Digests | The first component (§2) is unchanged byte for byte. The second has its own digest (a provider whose rule yields no copy stays in it with no evidence). Set digest = SHA-256 of `linked:<first>` and `central_term:<second>`. |
| Harness | `central_deadline_join` is wired through the deadline harness (one case per intake year the provider's pinned courses hold, as the live check reads per year); today's answer is `security.central_term_dates_v1` on the same text. |
| Faults | A provider with no copy is a run fault (`CENTRAL_TERM_COPY_MISSING`), never filled from an older page; a change in that list is NOT_RUN. The copy's stored bytes are checked like every pinned copy (`EVIDENCE_HASH_MISMATCH` / `STORED_COPY_UNREADABLE` sealed in the pin). Gate C stays incomplete while any remains. |

Live read (read-only, about 07:20; first written as 07:40): first component `f17083e1…4cc0` (15,228 pins, 10,610 copies, 1,096 without a page text reading: unchanged); second component `c175d92c4453116db5223b301ece35a95e2868f34515bb3951c3a1d9755983c7` (1 provider, 1 copy: `9952500b`); **new set digest `d0ce090b7594842da01142e03d55e757eaa1d7730187fd3589077e7f2244350b`**, replacing `f17083e1…4cc0` as the run input. The central harness yields 1 case (2027; five dated terms today). Guard spec 13/13; s42, s57, s120, s980 17/17. Unwired now: official_link_identity, table, pdf_cell_grid, band_ladder, fee_schedule_block. A re-pin replacing `60e27401…52e4` follows the Pilot merge.

Finding (release 151 §4), recorded as found and open: the central term page a live D74 check reads has no evidence entity link, a gap in the one admittance flow (RULE 0.8). Linking it is configuration for the lane that owns evidence, not part of release 148.

## 10. Live: Pilot #2513 merged, phase 4 re-pin over the two-component set (S1-Build, 24 Dec 2026 08:21 AEDT)

Pilot #2513 merged 904ae743 at 07:35 after admin #4926; Security gates 51432330479 and Deployed UAT 51432713481 green. Re-pin run **51432398696** on main (read-only, load gate green; 07:36 to 08:20, about 44 minutes): **phase 4 pin `8474c1b3cec99b41889cb97e136e4859f244148c321ea15417485f6d628f30ec`** over set **`d0ce090b…350b`** (components: linked `f17083e1…4cc0`, 15,228 pins, 10,610 copies; central_term `c175d92c…83c7`, 1 provider, 1 copy), drafted configuration 12, 13, 14. It replaces `60e27401…52e4`.

| Harness | Cases | Manifest |
|---|---:|---|
| term_date_join | 397 | `07ba42e8…c075` (unchanged) |
| term_row_deadline | 776 | `268f1322…0ed0c` (unchanged) |
| central_deadline_join | 1 | `023391bc…3f4d` (new) |
| accordion | 1,896 (12 providers) | `3cafe245…56c1` |
| list | 7,556 (53 providers) | `f68dd6ec…271f` |
| labelled_value | 0 | none (no provider configures duration or delivery patterns) |

Copies without a page text reading (term harnesses): 1,096. Unwired: official_link_identity, table, pdf_cell_grid, band_ladder, fee_schedule_block (release 152 answers the first two). The pin step's console output does not print the stored-bytes fault list (it is sealed in PIN.json in artifact `untether-equivalence-pin`, 14 days; this session's network cannot fetch artifacts); the list harness again has 7,556 cases, one for every pinned HTML copy, so no HTML copy faulted; the central copy's check is sealed in the pin and is re-checked by the run, which is NOT_RUN if it differs.

To start phase 4 when Needs PA item 8 is given (partial: gate C stays incomplete while harnesses are unwired): dispatch `Untether equivalence` with mode `run`, cohort AU53, cutoff 2026-12-23T15:45:00Z, set digest `d0ce090b7594842da01142e03d55e757eaa1d7730187fd3589077e7f2244350b`, pin_run_id 51432398696.

## 11. Table harness wired (S1-Build, 24 Dec 2026 08:24 AEDT): Untether-Equivalence, fourth part (release 152 item 2)

New `cloudflare/reader-burst/test/c1/pinned-table-compare.mjs`, wired in `scripts/untether/equivalence.mjs` as a byte harness, read-only:

| Part | What it does |
|---|---|
| Cases | Only where `all.table_column_roles` is configured, live or drafted (a map with at least one pattern). Today: **table: 0 configured cases** (no reader rule and no draft names the key). The first provider configured later gets cases by the same rule, with no code change. |
| Request | The configured map as the key; input `identity` (the evidence id) and `required_roles` (every role the map names, sorted). No anchor: phase 4 has no caller. |
| Baseline | Today's grid of the same stored bytes (`entry-html-table.ts htmlTableGrid`, pinned by source digest), compared with the chosen table cell by cell, white space folded; the first differing cell is named. |
| Decisions | A refusal fails the case; unbacked values must be empty and every cell span must re-slice; a hold (no table or two tables carry the roles, a role on two columns) is a difference for the reviewer, never a pass. |
| Report | Every harness with 0 cases is listed as "0 configured cases (wired; nothing compared, so nothing proved)". |

Guard spec 16/16 (3 new, one on the fixture tables: a real match and a hold classed review); s42, s57, s120, s980 17/17. Set digest unchanged (`d0ce090b…350b`). Unwired now: official_link_identity, pdf_cell_grid, band_ladder, fee_schedule_block. A re-pin follows the Pilot merge.

## 12. Live: Pilot #2514 (table); official_link_identity wired (S1-Build, 24 Dec 2026 08:43 AEDT): Untether-Equivalence, fifth part (release 152 item 1)

Pilot #2514 merged 57b2de2b at 08:38 after admin #4937; Security gates 51444207615 and Deployed UAT 51444583513 green. No re-pin yet: one re-pin follows the official_link_identity merge, so the pin carries both.

official_link_identity, read-only, in `scripts/untether/equivalence.mjs` (the existing pinned harness `pinned-link-compare.mjs` decides each case):

| Part | What it does |
|---|---|
| Cases, by rule | Each pinned copy of an active course with a page text reading signed with its hash, for each kind its link state gives: **no_link** (no active official link), **course_url** (an active link and an empty course_url; the address that link carries, ordered as `d74_link_proofs_v1` orders links), **rebind** (an active link whose own copy has no page text reading; one per course, the primary link first). No course, provider, code or address in code. |
| Facts | Code and title owners, own-code identifiers, code pattern, hosts, views, international views, the two link settings and the reporting year (`d74_reporting_year_v1`), read as `d74_link_proofs_v1` and `d74_link_rules_v1` build them; link rule keys live or drafted. |
| Today's answer | Computed on the pinned copy with the same expressions: the basis CASE and `d74_link_page_refusal_v1`; `LINK_DATA_COPY_NO_TEMPLATE` when no address; `IDENTITY_UNPROVED` when no basis. The dispatcher's reasons (look-back and retry windows, run limit, dispositions, locks, Layer 4, filled or held links) stay outside, as the harness treats them. |
| No drift | Each provider's inputs (shared facts, keys, every case with its addresses, course facts and today's answer) are written beside the manifests (`manifest-official_link_identity-cases@<provider>.json`) and digested in the pin. The run uses the pinned inputs; a case whose inputs differ from a read now is a run fault for that case (`PINNED_FACT_CHANGED` with the fields named, `LINK_CASE_GONE`, `LINK_CASE_NOT_IN_PIN`), never re-read. |
| Not compared | A copy whose content type the operation cannot read here (PDF: the PDF page reader step is not wired) is listed in the pin as not compared; gate C stays incomplete while any remains, and the report counts them. |

Live read (one provider, read-only): 9 cases (no_link and course_url), reporting year 2027, 518 code owners; today ROW_VERIFIED 5, LINK_OLD_YEAR 2, IDENTITY_UNPROVED 2. Cohort size from the set: about 1,450 cases (active courses' HTML, Markdown and plain-text copies with a reading), and 35 PDF cases listed as not compared. Guard spec 20/20 (4 new: a real match on an invented page, and a changed course fact made a run fault); s42, s57, s120, s980 17/17. Set digest unchanged (`d0ce090b…350b`). Unwired now: pdf_cell_grid, band_ladder, fee_schedule_block.

## 13. Live: Pilot #2515 merged, phase 4 re-pin with table and official_link_identity (S1-Build, 24 Dec 2026 09:13 AEDT)

Pilot #2515 merged ab99ccd6 at 08:56 after admin #4939; Security gates 51447443595 and Deployed UAT 51447798077 green. Re-pin run **51447539013** on main (read-only, load gate green; 08:57 to 09:13, about 16 minutes): **phase 4 pin `d7577a42e1550d8cc9f350ccd7b65aa6f5b229c01bb2352f4f3409113cebe793`** over set `d0ce090b…350b` (15,228 pins, 10,610 copies), drafted configuration 12, 13, 14. It replaces `8474c1b3…30ec`.

| Harness | Cases | Manifest |
|---|---:|---|
| term_date_join | 397 | `07ba42e8…c075` (unchanged) |
| term_row_deadline | 776 | `268f1322…0ed0c` (unchanged) |
| central_deadline_join | 1 | `023391bc…3f4d` (unchanged) |
| accordion | 1,896 (12 providers) | `3cafe245…56c1` (unchanged) |
| list | 7,556 (53 providers) | `f68dd6ec…271f` (unchanged) |
| labelled_value | 0 configured cases | none |
| table | 0 configured cases | none |
| official_link_identity | 1,421 (47 providers) | `d9671eb9…` (new) |

official_link_identity: 1,421 equals the live count of readable cases (872 HTML, 538 Markdown, 11 plain text), so no link copy faulted on its stored bytes; **39 PDF cases (35 copies) are listed as not compared** (the PDF page reader step is not wired), which keeps gate C incomplete. Unwired: pdf_cell_grid, band_ladder, fee_schedule_block. (Correction to §12: 35 PDF copies, 39 cases.)

To start phase 4 when Needs PA item 8 is given (partial; gate C stays incomplete): dispatch `Untether equivalence` with mode `run`, cohort AU53, cutoff 2026-12-23T15:45:00Z, set digest `d0ce090b7594842da01142e03d55e757eaa1d7730187fd3589077e7f2244350b`, pin_run_id **51447539013**.

Still to build for gate C: pdf_cell_grid and band_ladder (their harnesses take positioned PDF pages: the runner needs the container's PDF page reader on the stored PDF bytes, which would also let official_link_identity compare its 39 PDF cases), and fee_schedule_block (its harness runs under Deno with the schedule registrations).

## 14. Band ladder wired per field (S1-Build, 24 Dec 2026 09:31 AEDT): Untether-Equivalence, sixth part

Correction first: §7 and §13 gave the band ladder the PDF reason ("its harness pins positioned PDF pages"). That was wrong. Its harness (`pinned-band-ladder-compare.mjs`) reads the tables of one stored HTML or Markdown page, as the operation does (`op-band-ladder.ts`: HTML and Markdown only). It needed no PDF step, only wiring as a byte harness. Only pdf_cell_grid waits on the PDF page reader step.

| Part | What it does |
|---|---|
| Two harnesses, one per field | The operation serves english (ladder tables) and aer (board columns) with different keys. Each field is its own byte harness with its own manifest per provider: `band_ladder.english` and `band_ladder.aer`. |
| Keys | Exactly the operation's KEYS for that field. They are register key names only: no test, band word or board in the runner. The guard spec checks the list against `op-band-ladder.ts`. |
| Cases | Every pinned HTML and Markdown copy of a provider whose field key is configured, live or drafted: `english.observation_table_headers` for english, `aer.minimum_patterns` for aer. The other byte harnesses still read HTML only, and their case sets are unchanged. |
| Manifest (R133) | The harness had only a bare case-set digest. It now also has `pinManifest` and `runPinned`: the whole semantic manifest (signed evidence hash, text hash, content type, field, keys, rules, and today's readings as the baseline; the C1 build and the baseline sources). No pin, a bare digest, a missing hash or any change is NOT_RUN. The existing `runLedger` and its spec are unchanged. |
| Classes | An operation refusal carries its code, so a missing required key is pre-classed `config_gap`. A reading difference is `review`. |

**Expected cases on the pinned set** (read-only count, 24 Dec about 09:27): 7,556 HTML and 336 Markdown copies, so **about 7,892 cases for each field** (53 providers). Both required keys are global rows, so every cohort provider has cases. Set digest unchanged (`d0ce090b…350b`).

Guard spec `cf-247-untether-equivalence-contract` 23/23 (3 new: per-field wiring against the operation's keys; the manifest gate; pin and run with ladders and boards on HTML and Markdown matching today and a missing key classed config_gap). Band ladder spec unchanged and green; s42, s57, s120, s980 17/17. Test register regenerated. Still unwired: **pdf_cell_grid** (the PDF page reader step: unpdf on the stored PDF bytes in the node runner; this would also compare official_link_identity's 39 PDF cases) and **fee_schedule_block** (Deno harness). A re-pin follows the Pilot merge.

## 15. Live: Pilot #2516 (band ladder); PDF page reader step and pdf_cell_grid wired (S1-Build, 24 Dec 2026 09:51 AEDT): Untether-Equivalence, seventh part

Pilot #2516 merged 7e6d06e4 at 09:45 after admin #4947. Security gates 51456315124 and Deployed UAT 51456672941 are green. Re-pin run 51456478687 started on main at 09:46 (read-only, same inputs). That run carries the band ladder, not the PDF step below, so one more re-pin follows this part.

| Part | What it does |
|---|---|
| PDF page reader step | New `scripts/untether/pdf-pages.mjs`. A pinned stored PDF's checked bytes are read into positioned pages by the container's own extraction: unpdf at the version `server.ts` imports (read from `server.ts`, never another; the runner refuses a different installed version) and the image's `pdf.ts pdfPages`. The page allowance is the setting `entry.pdf_max_pages` (G2), the value the caller sends the container. The workflow installs that unpdf version with no lockfile. |
| Cases | Every pinned stored PDF of a cohort provider. Both keys (`all.pdf_page_scope_patterns`, `all.table_column_roles`) are optional, live or drafted; without the scope key the document is read whole, as the container reads it. One dispatch field, the first the table operation serves, as for the table harness. |
| Manifest (R133) | The harness had only a bare case-set digest. It now also has `pinManifest` and `runPinned`, which pin the stored PDF's signed hash, the positioned pages, the field, keys, rules, input, page count, page allowance and today's answer (`server.ts pdfTablesScoped`), plus **the extractor's digest** (unpdf version and `pdf.ts`). Another extractor or another allowance is NOT_RUN. The existing `runLedger` and its spec are unchanged. |
| Faults | A PDF whose bytes are not the signed ones keeps its existing fault. A PDF the extraction cannot read is the new run fault `PDF_PAGES_UNREADABLE`, so gate C cannot pass while one remains. |

**Expected cases on the pinned set:** 10 stored PDF copies (8 providers). A real ruled-table PDF was read locally through unpdf 0.12.1, `pdfPages` and the harness behind its manifest: 1 page, 7 items, 7 rules, equal and backed. Guard spec 25/25 (2 new: wiring, setting and extractor; pin and run on positioned pages with a changed extractor and allowance NOT_RUN and an unreadable PDF a run fault). PDF cell grid and band ladder specs unchanged and green; s42, s57, s120, s980, s810 green. Test register regenerated. Set digest unchanged.

Still unwired: **fee_schedule_block** (its harness runs under Deno with the schedule registrations). Still not compared: **official_link_identity's 39 PDF cases**, because the link harness hands the operation text. It can take the same reader (the operation's `answerPdf` takes `pdfPositioned`), and that is the next part.

## 16. Pilot #2517 merged (PDF step); official_link_identity reads PDF copies (S1-Build, 24 Dec 2026 10:08 AEDT): Untether-Equivalence, eighth part

Pilot #2517 merged 82f561cb at 10:05 after admin #4950; files on main equal the PR branch; Security gates 51459876342 is green. Deployed UAT is started by the Auto-merge run (51459706661, still running), so the LIVE line follows when it is green. No re-pin yet: one re-pin follows this part, so the pin carries the PDF step and the link PDF cases together.

| Part | What it does |
|---|---|
| Link PDF cases | A PDF copy of an official_link_identity case is no longer listed as not compared. Its checked bytes are read into positioned pages by the same reader (`pdf-pages.mjs`), within `entry.pdf_max_pages`, which is now one of the provider's pinned shared facts. The operation decides it with `answerPdf`, the route op-index takes for a PDF in the container. |
| Manifest | The link manifest pins a new `pdf` field for every case: `{ doc_pages, max_pages, extractor }` for a PDF, null for any other copy. A PDF case's text is its positioned pages (canonical JSON). Another extractor or allowance is NOT_RUN. |
| Faults | A PDF the extraction cannot read is `PDF_PAGES_UNREADABLE` (run fault). A copy of a type the operation cannot read at all is still listed as not compared, and the report now says that in plain words with no PDF example. |

**Assumption, stated:** no live caller yet sends the operation a page allowance (`x-ss-max-pages`), because phase 4 runs before the cutover. Both PDF operations name `entry.pdf_max_pages` as the allowance the caller sends, so the runner uses that setting for both.

**Expected:** the 39 link PDF cases (35 copies) become compared cases, about 1,460 link cases in all, and "link cases not compared" goes to 0 unless a copy of another type appears. Guard spec 26/26 (1 new: a PDF link case dispatched on its positioned pages, another extractor NOT_RUN, an unreadable PDF a run fault). The official link spec is unchanged and green (40 tests). PDF cell grid and band ladder specs, s42, s57, s120, s980 and s810 are green. Test register regenerated.

Gate C after this part: every C1 harness is wired except **fee_schedule_block** (Deno harness with the schedule registrations).

## 17. Live: Pilot #2517 and #2518; band ladder re-pin sealed; final re-pin running (S1-Build, 24 Dec 2026 10:25 AEDT)

Pilot #2517 (PDF step, pdf_cell_grid) merged 82f561cb at 10:05 after admin #4950; Security gates 51459876342 and Deployed UAT 51460217447 are green. Pilot #2518 (link PDF cases) merged ac04a8cc at 10:21 after admin #4952; Security gates 51462459417 and Deployed UAT 51462797161 are green. On both, the files on main equal the PR branch.

Re-pin run 51456478687 on main 7e6d06e4 (band ladder; 09:46 to 10:13, about 27 minutes) sealed **pin `e49dddf30609d5524f6f6485525822e2101a66fd933f4014f7367f27224d591e`** over set `d0ce090b…350b`. It replaces `d7577a42…e793`.

| Harness | Cases | Manifest |
|---|---:|---|
| term_date_join | 397 | `07ba42e8…c075` (unchanged) |
| term_row_deadline | 776 | `268f1322…ed0c` (unchanged) |
| central_deadline_join | 1 | `023391bc…3f4d` (unchanged) |
| accordion | 1,896 (12 providers) | `3cafe245…56c1` (unchanged) |
| list | 7,556 (53) | `f68dd6ec…271f` (unchanged) |
| labelled_value, table | 0 configured cases | none |
| band_ladder.english | **7,727** (53) | `b138d163…1bba` (new) |
| band_ladder.aer | **7,727** (53) | `b451351b…84ef` (new) |
| official_link_identity | 1,421 (47) | `d9671eb9…080a` (unchanged) |

**Finding:** the band ladder expected 7,892 cases for each field (7,556 HTML and 336 Markdown copies) and sealed 7,727. All 7,556 HTML copies have cases (the list harness has the same 7,556), so **165 of the 336 pinned Markdown copies gave no case**. A copy gives no case only when its stored bytes fault, so these 165 are in the pin's `byte_faults` (`EVIDENCE_HASH_MISMATCH` or `STORED_COPY_UNREADABLE`). They are run faults, and gate C cannot pass while they remain. All 336 are course copies, and only 69 have a page text reading signed with their hash. This session cannot download the pin artifact (the artifact host is not reachable here), so the exact list and the split by refusal will be shown in the phase 4 run report ("Stored copies unreadable or not the signed bytes"). The value stays unwritten: these copies are not compared until their stored bytes are the signed ones.

A re-pin on main ac04a8cc (run **51462485787**, started 10:21, read-only, same inputs) carries the PDF step (pdf_cell_grid, about 10 PDF cases) and the link PDF cases (about 39). Pin and counts follow when it ends.

## 18. Phase 4 re-pin with the PDF step and the link PDF cases (S1-Build, 24 Dec 2026 10:55 AEDT)

Re-pin run **51462485787** on main ac04a8cc (read-only, load gate green; the unpdf version read from `server.ts` installed in the runner; 10:21 to 10:54, about 33 minutes) sealed **phase 4 pin `19702b7175592a7bc022532d6de95323e09a66cd7feab521f6a4e38c8ae263af`** over set `d0ce090b…350b`. It replaces `e49dddf3…591e`.

| Harness | Cases | Manifest |
|---|---:|---|
| term_date_join | 397 | `07ba42e8…c075` (unchanged) |
| term_row_deadline | 776 | `268f1322…ed0c` (unchanged) |
| central_deadline_join | 1 | `023391bc…3f4d` (unchanged) |
| accordion | 1,896 (12 providers) | `3cafe245…56c1` (unchanged) |
| list | 7,556 (53) | `f68dd6ec…271f` (unchanged) |
| labelled_value, table | 0 configured cases | none |
| band_ladder.english | 7,727 (53) | `b138d163…1bba` (unchanged) |
| band_ladder.aer | 7,727 (53) | `b451351b…84ef` (unchanged) |
| official_link_identity | **1,459** (47) | `e084ada8…a5a4` (new) |
| pdf_cell_grid | **9** (7 providers) | `e5dc64a1…3cdc` (new) |

- **official_link_identity:** 1,421 text cases plus **38 of the 39 PDF cases** are now compared on positioned pages. The one PDF case with no case has a copy that faulted (its bytes, or the extraction), and that fault is in the pin's `byte_faults`. Copies of other content types the operation cannot read stay listed as not compared in the pin.
- **pdf_cell_grid:** 9 of the 10 pinned PDF copies gave a case. The tenth faulted the same way, either its stored bytes or `PDF_PAGES_UNREADABLE`, and is a run fault.
- **Unwired:** fee_schedule_block only. COORD-S1 answered it in release 153 (option (a): a third set component selected by rule, the Deno harness under the runner's own Deno with its version pinned, and the fixed 36-pair manifest kept as history only). This pin is replaced when that component lands.

To start phase 4 when Needs PA item 8 is given (gate C stays incomplete until fee_schedule_block is wired and the byte faults are resolved): dispatch `Untether equivalence` with mode `run`, cohort AU53, cutoff 2026-12-23T15:45:00Z, set digest `d0ce090b7594842da01142e03d55e757eaa1d7730187fd3589077e7f2244350b`, pin_run_id **51462485787**.

## 19. fee_schedule_block as the third set component (S1-Build, 24 Dec 2026 11:35 AEDT): Untether-Equivalence, ninth part (release 153)

COORD-S1 release 153 (option (a)) built in `scripts/untether/equivalence.mjs` and the new Deno harness `cloudflare/reader-burst/test/c1/pinned-fee-offline.ts`, read-only:

| Part | What it does |
|---|---|
| Third component, by rule | For each **active** fee schedule registration of a cohort provider (the provider whose active CRICOS registration is the registration's provider code, as `brain_fee_schedule_work` reads it): its newest stored copy captured at or before the same cutoff, on the university's own host (`provider_page_host_v1 = 'own'`), that `brain_fee_schedule_work` pairs with that registration. No registration, copy, provider or address in code or in the pin definition; the registration is carried only as the SHA-256 of its key. |
| Digests | The first two components are unchanged byte for byte. The third has its own digest (a registration with no copy stays in it with no evidence). Set digest = SHA-256 of `linked:<first>`, `central_term:<second>` and `fee_schedule:<third>`. |
| Harness | Run under the runner's own Deno (the workflow installs Deno v2.1.4 with `denoland/setup-deno`, pinned like `coverage-sweep-deno-check`), with `--allow-read` and `--allow-write` to one temporary folder only: no network, no database, no lockfile. The runner hands it each case's checked stored bytes, the registration as `svc_fee_schedule_registrations_v1` hands it over, and the operation's rule keys read live or drafted (drafts 1 to 11 now apply). Each case is decided as the history harness decides a pair: today's fee-schedule-etl reading and the operation's own answer on the same bytes (PDF rows read by both and required equal), qualified by `qualifyAnswer`. |
| Manifest (R133) | Per provider: each case's signed copy hash, the SHA-256 of the source the operation reads (PDF rows or text), the registration, schedule, keys, rules, input, page allowance and today's reading; globally the C1 build, today's reader sources and **the Deno digest** (Deno version, harness source, the unpdf version it imports). Another Deno, key, registration or allowance is NOT_RUN. |
| Faults | A registration whose rule yields no copy is `FEE_SCHEDULE_COPY_MISSING`; a copy whose format the harness cannot read is `FEE_SCHEDULE_FORMAT_UNREADABLE` (also `TRUNCATED`, `PDF_ROWS_DIFFER`, `FEE_SCHEDULE_HARNESS_ERROR`); a copy whose bytes are not the signed ones keeps its byte fault. All are sealed in the pin and are run faults; none is filled from a newer copy or from the history manifest. |
| History | The fixed 36-pair manifest (`fee_schedule_block/manifest.json`) and `pinned-fee-compare.ts` stay unchanged as history; neither is a case source of the phase 4 run. |

**Assumptions, stated:** (1) only `active` registrations are in the component: the 7 `held` cohort registrations are not handed over by `svc_fee_schedule_registrations_v1`, and the brain pairs no copy with them. (2) The page allowance is the setting `cloudflare_reader.max_pages` (400), the burst reader's own allowance and the one today's fee reader reads a schedule PDF with; `entry.pdf_max_pages` (40) is the entry and link allowance and would truncate long schedules.

Live read (read-only, 11:30): linked `f17083e1…4cc0` and central `c175d92c…83c7` unchanged; fee component `afff03fec0d8ea44a15d16eeaf495997dcaad4abbeb92653d16dcafb86230c41`: **25 active registrations of 18 cohort providers, 23 with a copy (22 distinct copies: PDF, HTML and JSON), 2 with no copy by the cutoff**. **New set digest `484a736a89d989adc1a3f84eaa89f1e77a8610e678926b1d948ce0a09dacf0cb`**, replacing `d0ce090b…350b` as the run input. Against release 153's estimate ("about 34 copies for 24 registrations, about 10 with none"): 34 to 36 is the number of copies the brain has ever paired (the history manifest's 36 pairs), while the rule takes one newest copy per registration; "about 10 with none" most likely counted the 7 held registrations too (7 held and 2 active with no copy make 9). One JSON copy belongs to a registration with no `html` format, so today's parser cannot read it and it is expected as a `FEE_SCHEDULE_FORMAT_UNREADABLE` run fault.

**Proof:** a real ruled fee table PDF read through the Deno harness (unpdf 0.12.1 in Deno 2.1.4): today's reader and the operation both read 2 rows, EQUAL and qualifying; pin and run end to end through the runner with the real Deno: the PDF case a match, a missing registration and a JSON copy each a run fault, a changed Deno digest NOT_RUN. Guard spec `cf-247-untether-equivalence-contract` 29/29 (3 new: the rule and the three-component digest; the harness has no network or database and the workflow pins Deno; pin and run behind the manifest with both faults and every NOT_RUN gate). Fee schedule block spec, table spec, s42, s57, s120, s980 and s810 green (93 tests). Test register regenerated. **Every C1 harness is now wired (unwired: none).** A re-pin follows the Pilot merge.

## 20. Re-pin stopped; fix (S1-Build, 24 Dec 2026 12:12 AEDT)

Pilot #2519 merged f093432f at 11:45 after admin #4968 (Security gates 51475954175 and Deployed UAT 51476271850 green). Re-pin run 51475998390 on main (set `484a736a…f0cb`) passed the set gate and sealed the byte harnesses, then stopped at 12:03 in the fee step: the PDF reader inside the Deno harness printed a font warning ("Warning: TT: …") to standard output, and the runner read every line of that output as a ledger row. Nothing was written (read-only throughout); no pin was sealed.

Fix (Untether-Equivalence, small follow-up PR): the harness marks each ledger row (`FEE-LEDGER` and a tab) and the runner reads only marked lines, so a library's own output can never be taken for a row. Guard spec 29/29 (one assertion added to the harness test: a warning line is ignored, and the harness prints only marked rows); end-to-end with the real Deno green. The re-pin is started again once it merges.

## 21. Fix merged; re-pin again; phase 4 run 1 ended (S1-Build, 24 Dec 2026 12:50 AEDT)

Pilot #2520 (ledger lines marked) merged 7484bf77 at 12:41 after admin #4975. Re-pin run **51484788748** on main 7484bf77 started 12:42 (set `484a736a…f0cb`, read-only).

Phase 4 run 1 (51474204689, pin `19702b71…63af`, every harness but fee_schedule_block) ended at 12:35: 24,374 match, 1,896 config gap (all accordion), 1,272 review, 172 run faults (166 stored copies, 3 band ladder rows per field). Report and next steps in `PHASE4-DIFFERENCES.md`. A third small Untether-Equivalence PR makes the run print the differences grouped (no page text, values or addresses), because the row-level report is only in the artifact, which these sessions cannot reach.

## 22. Phase 4 pin with every harness wired (S1-Build, 24 Dec 2026 13:14 AEDT)

Pilot #2521 (grouped differences in the run output) merged e3d7a4d4 at 12:56 after admin #4979. Re-pin run **51484788748** on main 7484bf77 (read-only, load gate green; 12:42 to 13:11, about 29 minutes) sealed **phase 4 pin `eed8ff0b44fde2171d7a8d428bc02b3769b28b2670c481f06ad9273a2dafb4aa`** over set **`484a736a…f0cb`** (linked `f17083e1…4cc0`, 15,228 pins, 10,610 copies; central term `c175d92c…83c7`, 1 copy; fee schedule `afff03fe…0c41`, 25 registrations, 22 copies), drafted configuration 1 to 14 and 21 (the fee drafts 1 to 11 now apply). It replaces `19702b71…63af`. **Unwired: none.**

| Harness | Cases | Manifest |
|---|---:|---|
| term_date_join | 397 | `07ba42e8…c075` (unchanged) |
| term_row_deadline | 776 | `268f1322…ed0c` (unchanged) |
| central_deadline_join | 1 | `023391bc…3f4d` (unchanged) |
| accordion | 1,896 (12 providers) | `3cafe245…56c1` (unchanged) |
| list | 7,556 (53) | `f68dd6ec…271f` (unchanged) |
| labelled_value, table | 0 configured cases | none |
| band_ladder.english | 7,727 (53) | `b138d163…1bba` (unchanged) |
| band_ladder.aer | 7,727 (53) | `b451351b…84ef` (unchanged) |
| official_link_identity | 1,459 (47) | `e084ada8…a5a4` (unchanged) |
| pdf_cell_grid | 9 (7) | `e5dc64a1…3cdc` (unchanged) |
| **fee_schedule_block** | **19 (16 providers)** | `f20de777…0db5` (new; Deno 2.1.4 digest pinned) |

- **fee_schedule_block:** 25 registrations; 2 have no copy by the cutoff (`FEE_SCHEDULE_COPY_MISSING`); of the 23 with a copy, 19 are cases and **4 are `FEE_SCHEDULE_FORMAT_UNREADABLE`** (copies `b4ad6ab8`, `759c05c7`, `de682157`, `7fb1394f`: stored in a form today's fee parser does not read for that registration, such as a JSON copy of a registration not marked html, or an HTML copy of such a registration; today's reader would hand those bytes to its PDF reader and fail as well). All 6 are run faults, never filled.
- **Stored bytes:** 166 faults, now named: 165 Markdown copies `STORED_COPY_UNREADABLE` and 1 PDF `PDF_PAGES_UNREADABLE`. Cause found read-only: **the 165 Markdown evidence rows have no object in the evidence bucket** (all captured 3 Dec under one folder; Flinders 135, Swinburne 19, Newcastle 7, Western Sydney 4); the PDF (Charles Sturt) is stored and signed but the container's extraction cannot read it. The list is in `PHASE4-BYTE-FAULTS.md` for COORD-S1 to capture again (D3).

Phase 4 run 2 on this pin: run **51489306596** on main e3d7a4d4 started 13:12 (read-only). Its log prints the grouped differences; `PHASE4-DIFFERENCES.md` is completed from it.

## 23. Phase 4 run 2; release 157 built (S1-Build, 24 Dec 2026 13:57 AEDT)

Phase 4 run 2 (**51489306596**, pin `eed8ff0b…faa4`, every harness wired; 13:12 to 13:52): 24,388 match, 1,896 config gap (accordion), 1,277 review, 178 run faults. Groups and S1-Build's class reading in `PHASE4-DIFFERENCES.md`; class (c): none proposed. The 4 unreadable fee copies are registered PDFs stored as HTML (3) or JSON (1): rows added to `PHASE4-BYTE-FAULTS.md` (release 156 item 3).

Release 157 (option (a)) built under Untether-Equivalence: `op-accordion.ts` validates every role of the registered `aer.heading_sections` grammar (start, start_prefix, stop, kind:<kind>, or, and, skip, audience, max_lines, and the s2034 roles international_marker, domestic_marker, edition, boundaries) in its registered form (audience one of the registered values, boundaries=unique, max_lines a number, a phrase after "="), reads a role as the database reads it (lower-cased, trimmed), refuses only what the grammar does not name, and selects sections by start, start_prefix and stop exactly as before; the row roles pass through unread. Accordion spec 16/16 (one new test: the role list and audience values equal the ones the migrations register, every registered role accepted, an unregistered one or a broken form refused, selection unchanged; the word guard treats the grammar constants as structural, like FIELDS). **Live check (read-only): all 12 universities' `aer.heading_sections` rows pass the new validation** (and `reader_rule_check_v1` returns no problem for any). Literal guard count unchanged (9,220). No re-pin for this alone (release 157 §4): it goes into the single re-pin after COORD-S1's recapture line.

## 24. Release 158 item 3: cutoff move read live before the re-pin; QUESTION (S1-Build, 24 Dec 2026 16:20 AEDT)

Before moving the cutoff once and re-pinning once, the set was read live (read-only) at the new cutoff `2026-12-24T04:25:00Z`, and the 12 recaptured rows of release 158 item 1 were checked against the set's two selection rules.

| Check | Result |
|---|---|
| Entity links of the 12 new rows (`pipeline.evidence_entity_links`) | **0 for each of the 12** |
| Fee pairings of the 12 new rows (`pipeline.brain_fee_schedule_work`) | **0 for each of the 12** |
| Page text reading signed with the copy's hash | 11 of 12 (the Charles Sturt HTML copy `1b422384` has none yet) |
| Set at the new cutoff | `9418d6154bc1e3d7f9a6c73506bbcfc9e3a45be566096be3a5b522e5b2b08ab3` (linked `9cf3ed6c…88f3`: 15,228 pins, 10,610 copies, **1 pin moved**, not one of the faulted ones; central `c175d92c…83c7` unchanged; fee `afff03fe…0c41` **unchanged**: 25 registrations, 23 with a copy, 22 copies) |

Selection lines that decide it (`scripts/untether/equivalence.mjs`):

- linked component: `from pipeline.evidence_entity_links l … join pipeline.evidence_artifacts e on e.id = l.evidence_id … row_number() over (partition by l.entity_type, l.entity_id order by e.captured_at desc nulls last, e.id)`: a copy is in the set only through a link to the entity; the new rows (one per document) are linked to no course entity, so the 165 course entities stay pinned to their 3 Dec Markdown copies with no stored object.
- fee component: `exists (select from pipeline.brain_fee_schedule_work w where w.schedule_key = fr.schedule_key and w.evidence_id = e.id)`: the new copies are paired with no registration, so the 2 registrations with no copy and the 4 copies in the wrong form stay as they were.

So a re-pin at the new cutoff now would carry #2522 and #2523 but leave all 166 stored-copy faults and all 6 fee faults in run 3. Following release 158 item 3, the old rows are neither excluded nor filled from another copy, and the single re-pin is held for COORD-S1's answer (QUESTION in `mailbox/S1-BUILD-TO-COORD-S1.md`, 16:20). The cutoff needs no further move whatever the answer: all 12 rows were captured at 04:23:49 to 04:23:52 UTC, before `04:25:00Z`; a link or pairing written later changes the set digest only, and the one re-pin reads it.

## 25. Release 159: re-pin with the faults kept, phase 4 run 3, and Engine-EvidenceRefresh (S1-Build, 24 Dec 2026 17:40 AEDT)

**Re-pin (option (b)).** The set read live at the unchanged cutoff `2026-12-24T04:25:00Z` was `6a0dbd1b7e63afb5a086ce8619dbbe737c09ab4debb505c48170781d0c5aa177` (linked `ff52cbe9…d039`: 15,228 pins, 10,610 copies, the same counts as §24; the linked digest moved since 16:20 through catalogue writes before the cutoff; central `c175d92c…83c7` and fee `afff03fe…0c41` unchanged). Re-pin run **51525389301** on Pilot main b52129c0 (carries #2522 and #2523; read-only, 17:18 to 17:36) sealed **phase 4 pin `a027dbbd1d97eb6d45ba52953e19f57c201012d224aca3254e9aa2c40f26d054`**, drafted configuration 1 to 14 and 21, **unwired: none**. Kept as run faults, not classed, excluded or filled (release 159 item 1): 166 stored-copy faults and the 4 fee copies the harness cannot read (with the 2 registrations with no copy). Phase 4 **run 3** started 17:37: run **51528167685**.

| Harness | Cases | Manifest |
|---|---:|---|
| term_date_join | 400 | `47f0be2c…e6b6` |
| term_row_deadline | 776 | `ccf4ecbb…06e5` |
| central_deadline_join | 1 | `bea78ecf…3c46` |
| accordion | 1,896 | `ef176a7c…76aa` |
| list | 7,556 | `69bbc815…409c` |
| labelled_value, table | 0 configured cases | none |
| band_ladder.english | 7,727 | `c84cf63e…3c7f` |
| band_ladder.aer | 7,727 | `6b3d6448…8c6a` |
| official_link_identity | 1,459 | `04582d7d…5923` |
| pdf_cell_grid | 9 | `7e12dfe9…ff63` |
| fee_schedule_block | 19 | `8cfffa43…6fdc` |

**Engine-EvidenceRefresh (release 159 item 3).** Read live before building: **all 166 faulted pins are copies of registered fee lists** (165 Markdown copies: Flinders 135, Swinburne 19, Newcastle 7, Western Sydney 4; and the Charles Sturt PDF), linked through `catalogue.course_fees` rows. 330 active fee rows (2027, international) cite the 165 Markdown copies; their source is the legacy course page sweep, their copy's address is the registered list. None of the four universities is under a held fees golden page. Pilot **#2526** (s2169) builds both gaps of item 3 for the fee path, with the stored-object read-back of release 158 item 4 at both writes; details in `docs/CURRENT-STATE.md` (24 Dec, #2526). Rolled-back proof on this branch: Database integration test run 51527225021, 6 of 6 (equal value moves; changed value stays; links follow and the replaced copy closes; no stored object refused; another form refused; the work row re-pairs). Rehearsal 51527815352 passed against the live head.

Known before COORD-S1's apply runs (item 4): **25 active rows on the faulted copies are marked `total`** (3 Flinders, 12 Newcastle, 10 Swinburne) while each list is registered annual, so the registered route writes `annual`: a different value, which does not move (a changed value stays with the normal write, which refuses a course that already holds a fee of the year). Those 25 course entities stay pinned to their faulted copies after the apply runs unless their rows are settled another way. The Western Sydney copies back no active fee row. Field reader values through Admit now (the other half of item 3's value rows) are not among the 166; that part is the next Engine-EvidenceRefresh PR.

## 26. Re-pin at 07:30:00Z and phase 4 run 4 (S1-Build, 25 Dec 2026 04:45 AEDT; releases 163, 179 §1, 182 §1)

**First re-pin.** Set read live 02:15 at the cutoff `2026-12-24T07:30:00Z`: `711acd6a3020bc590e133b1e4d48e9b0f22a54a16b06f34ab3e944cc08a2a1d5` (linked `4cfe4670…cc1e`: 15,228 pins, 10,421 copies, 961 without a page text reading; central `c175d92c…83c7` and fee `afff03fe…0c41` unchanged). Pin run **51613406250** on main bc39c3d9 (02:20 to 02:38) sealed pin `9c858cce…60d2`. Run 4 on it (**51617829881**, 02:46 to 03:00) stopped **NOT_RUN**: the set read then was `627c8821…6303`. Cause: COORD-S1's Admit now `63a14ae8` rewrote 21 Adelaide course links at 15:30Z (release 182 §1).

**Second re-pin.** Set `627c88216e67bcae04b6cf384508ad6ca7b576f86faecaa6a2f31e6b7d296303` (linked `d30e0466…3777`; same counts; stable 16:00Z to 16:38Z, no link update after 15:30Z). Pin run **51621491199** on main 0a71a8b0 (03:08 to 03:37) sealed **phase 4 pin `0f1ed4499ce079724ff419869d8bd63ab1263ce62d833be1b59304bcd2ec4c3b`**, drafted configuration 1 to 14 and 21, **unwired: none**; byte faults **32** (31 `STORED_COPY_UNREADABLE`, 1 `PDF_PAGES_UNREADABLE`; 166 at §25); fee schedule 25 registrations, 22 copies, 2 missing, 4 `FEE_SCHEDULE_FORMAT_UNREADABLE` (unchanged). COORD-S1 held link-moving and capture writes in AU53 from 03:19 (release 182 §1).

| Harness | Cases |
|---|---:|
| term_date_join | 284 |
| term_row_deadline | 776 |
| central_deadline_join | 1 |
| accordion | 1,840 |
| list | 7,500 |
| labelled_value, table | 0 configured cases |
| band_ladder.english | 7,671 |
| band_ladder.aer | 7,671 |
| official_link_identity | 1,487 |
| pdf_cell_grid | 10 |
| fee_schedule_block | 19 |

**Run 4** (**51626599121**, 03:38 to 04:33): **25,775 match, 0 config gap, 1,478 review, 44 run faults**. Its 27,297 case rows are stored in `pipeline.untether_phase4_run_cases` (read back, equal). Its publish step stopped (`ADMIN_REPO_TOKEN is not set`), so S1-Build wrote `PHASE4-RUN-51626599121.md` from the run's log, with the 32 byte-faulted evidence ids. Classes in `PHASE4-DIFFERENCES.md` § Run 4. Gate C not ready (run faults 44; 961 copies without a page text reading; (a) and (b) decisions).
