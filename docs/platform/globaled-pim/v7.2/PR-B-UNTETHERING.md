# PR-B: untethering catalogue values from engine code

**Last updated:** 9 Dec 2026 20:50 AEDT · S2-Build (rebased on PR-A; labelled)
**Orders:** COORD-20261209-020 and -023 · **Approval:** PR-B approved by name by the Platform Admin, 9 Dec 2026 17:45 AEDT
**Pilot branch:** `s2-build-pr-b-untethering` · **Migrations:** `20261214020000` to `029900` · **Merge order on main:** PR-A, then PR-B, then PR-C

PR-B moves values that are about a university, a country or a printed page out of engine code. They become reader rules or registration rows (Rule 0 items 5 and 7).

The PR registers each rule key without a value. COORD sets today's values as global rows through `security.reader_rule_set_v1`, before the reading code deploys. A key with no row gives no value: the reader holds the row and writes nothing. Each value is copied exactly from the code it replaces, so behaviour on the day of deploy is unchanged.

## Items

| Item | What moves | Migration | Guard spec |
|---|---|---|---|
| Keys | 8 keys (B1 to B4); `reader_rule_set_v1` creates a key's Settings row on its first global value | `20261214020000` | `cf-247-prb-rule-keys-contract` |
| B2 Fee amount block | (After the PR-A rebase it edits `d74_fee_proofs_v2`, where PR-A A5 moved the D74 fee proof.) How an amount may be printed: `fees.amount_forms` (templates `{trim}`, `{whole}`, `{cents2}`). Read by one helper in the D74 fee proof, the mapping sample check and the verified schedule apply. Cents are accepted once COORD adds `{whole}.{cents2}`. Supersedes the closed #2154 and #2156 | `20261214020100` | `cf-247-prb-b2-fee-amount-forms-contract` |
| B3 English band groups | The wording that ties one score to a list of bands (`english.ielts_band_group_patterns`, `english.test_band_group_patterns`) and the list connectors (`english.band_list_connectors`). Supersedes the closed #2153. Both readers become STABLE | `20261214020200` | `cf-247-prb-b3-english-band-groups-contract` |
| B4 Layer 4 field map | Which Layer 4 field code is re-read by which reader: `all.layer4_field_map` ("field code=reader") | `20261214020300` | `cf-247-prb-b4-layer4-field-map-contract` |
| B1 Fee schedule sources | Removed from `fee-schedule-etl` (v0.9.15): the list of 14 hosts and the map of one university's English table documents. See the B1 section below | `20261214020400` | `cf-247-prb-b1-fee-schedule-sources-contract` |
| B7 English test vocabulary | 13 keys covering the printed test labels, the test names that end a block, the words after a label that mean "not a score", and the names by which a quote mentions each test. Read in the two named-block readers (the edits sit in `020200`, after B3) and `elr_det_quote_ok_v1`. Test codes stay engine identifiers | `20261214020500` (keys, `elr_det_quote_ok_v1`) | `cf-247-prb-b7-english-test-vocabulary-contract` |

**B1 in detail.** Each part of the old code is now data:
- **Hosts:** an address is read only when it is on the provider's own site (`svc_provider_url_own_v1`, which uses `provider_page_host_v1`). Inspect mode must name its provider.
- **English table documents:** they are rows of the new, empty table `pipeline.english_table_registrations`. COORD adds them with `security.english_table_register_v1` and the worker reads them through `svc_english_table_registrations_v1`.
- **Amount cells, amount range and excluded titles:** they are read from `fees.schedule_amount_cell_patterns`, `fees.schedule_amount_range` and `fees.schedule_exclude_title_patterns`.

**Specs updated with the rule change:** d162, s1396, s1608 and s1613 now assert or pass the rule values instead of the literals they pinned. No test is retired.

**Rehearsals (rolled back, each file alone):** run 48251427114 covered the first five files and all passed. B3 and B7 together were re-run after the B7 edits moved into `020200`. A probe that called a helper from another file failed with PROBE-ERROR; this was expected, because each file runs on its own.

**Found on the way (B1):** the host list in code had been refusing capture for 5 registered schedules (ACU, CQU, Flinders, Newcastle, QUT). The own-site check accepts every registered schedule except the held `usc_intl_2026_check`, whose `www.usc.edu.au` is not USC's own host on record.

## Today's values (COORD sets these as global rows)

| Key | Value |
|---|---|
| `fees.amount_forms` | `["{trim}", "{trim}.00"]` |
| `fees.schedule_amount_cell_patterns` | `["^(?:A\|AU\|AUD)?\\s?\\$\\s?(\\d{1,3}(?:,\\d{3})+\|\\d{4,6})(?:\\.00)?(?:\\s*\\/\\s*(?:year\|yr\|annum))?$"]` |
| `fees.schedule_amount_range` | `[12000, 150000]` |
| `fees.schedule_exclude_title_patterns` | `["english for academic\|general english\|elicos\|english language"]` |
| `english.band_list_connectors` | `["\\s*,\\s*(?:and\\s+)?", "\\s+and\\s+"]` (add `"\\s*&\\s*"` for the s1858 fix) |
| `english.ielts_band_group_patterns` | `["{n}\\s+in\\s+each\\s+of\\s+the\\s+(?:two\|three\|four)\\s+components?\\s+of\\s+"]` |
| `english.test_band_group_patterns` | `["{n}\\s+(?:in\|for)\\s+(?:the\\s+\|each\\s+of\\s+(?:the\\s+)?)?"]` |
| `all.layer4_field_map` | `["course_intake=intakes", "course_english=english", "provider_current_tuition_validation=fee"]` |
| B7 (13 keys) | As in relay S2BUILD-20261209-1829 |

After deploy, COORD also adds the English table row with `security.english_table_register_v1`, giving the table key, the provider's CRICOS code, the label, the two document addresses on the provider's own site, the state and a reason.

## B5 to B7 inventory (S2-Build, 9 Dec)

| Where | Period words (B5) | Fee period phrases (B6) | Test vocabulary (B7) | Tonight |
|---|---|---|---|---|
| D74 admission path (every function reachable from the four D74 batches) | Comments only, plus `fee_annualise_v1` | `fee_annualise_v1`, `native_fee_admit_v1` (both PR-A A5) | Named-block readers, `elr_det_quote_ok_v1` | B7 built |
| `coverage-sweep` (reader container general routes and the frozen AER v1) | 146 | 36 | 136 | Recorded only: too large to untether safely by 03:00, and AER v1 is frozen (Decision 276) |
| `fee-schedule-etl` | 6 | 4 | 11 (UQ table parsers in `elp.ts`) | Hosts and the English table map done in B1; the parsers are university-specific code, recorded for a later item |
| Consumer API (`website_v2_*`, `zoho_v2_*`, `api.*`) | 3 to 9 per function | Fee basis labels | Test labels in exports | Frozen (G3); not touched |

The remaining rows are for COORD to schedule.
