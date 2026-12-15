# Save D, `english.tests`: call sheet for the Platform Admin's own session (option b)

**Status: NOT TO RUN until S3-Release-QA clears its HOLD (A2 export, #2936) and COORD-S1 releases save D.** S2-Reader runs nothing. Option (b) is from COORD-S1 #2937 after S1-Build's session refused configuration saves (#2929).

**Sources:** signature from Pilot main `8c01f29` migration `20261213241000_cf247_s1801_reader_rules.sql` lines 256-310 (`security.reader_rule_set_v1(p_scope text, p_provider uuid, p_field text, p_key text, p_value jsonb, p_reason text)`; scope is `global` or `provider`; a global rule names no provider; a null provider value retires a provider row). Values from [`english-tests-save-order.json`](english-tests-save-order.json) (md5 `404b3d5c1ac0`, revised after A3). Current state from S1-Build's [A3 export](../../../v7.3/evidence/s1build/ENGLISH-A3-EXPORT-20261216.csv): none of the 11 providers has an English provider row; global `tests = ["IELTS"]`, `toefl_ibt_range = [0, 120]`.

**Role:** a direct database session with no API claims, or the Platform Admin signed in (the function refuses anyone else).

## 1. Global TOEFL iBT range first (S2-English #2732)
```sql
select security.reader_rule_set_v1('global', null, 'english', 'toefl_ibt_range', '[7, 120]'::jsonb,
  'Save D step 1 (S2-English #2732): refuse a 1-6 scale TOEFL score as an iBT total, before any provider names TOEFL_IBT');
```
- **Read back:** the active global row `english.toefl_ibt_range` is `[7, 120]`; Settings › Toolsets & limits › Reader rules shows the same.
- **On any error: stop.** Do not run step 2.

## 2. Provider rows, one at a time, read back after each

### 2.1 Monash University
```sql
select security.reader_rule_set_v1('provider', '543b87b8-f0dd-4bc7-80d6-76252cfaabec', 'english', 'tests', '["IELTS", "PTE", "TOEFL_IBT"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE", "TOEFL_IBT"]`; no other provider's English rows changed.

### 2.2 La Trobe University
```sql
select security.reader_rule_set_v1('provider', '4f86e09a-557c-4544-a0a3-3eb5dc8468a9', 'english', 'tests', '["IELTS", "PTE", "TOEFL_IBT"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE", "TOEFL_IBT"]`; no other provider's English rows changed.

### 2.3 Swinburne University of Technology
```sql
select security.reader_rule_set_v1('provider', '349da14b-66b1-4c57-9dfd-6f9c36412432', 'english', 'tests', '["IELTS", "PTE", "TOEFL_IBT"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE", "TOEFL_IBT"]`; no other provider's English rows changed.

### 2.4 RMIT University
```sql
select security.reader_rule_set_v1('provider', '8e1adb6c-e069-43db-9584-bd054255e702', 'english', 'tests', '["IELTS", "PTE", "TOEFL_IBT"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE", "TOEFL_IBT"]`; no other provider's English rows changed.

### 2.5 The University of Melbourne
```sql
select security.reader_rule_set_v1('provider', 'de6d32b0-f91b-4dd0-a3da-a542f1aba5f2', 'english', 'tests', '["IELTS", "PTE", "TOEFL_IBT"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE", "TOEFL_IBT"]`; no other provider's English rows changed.

### 2.6 The University of Queensland
```sql
select security.reader_rule_set_v1('provider', 'e55396d2-869a-46ef-9d17-841c7eab1313', 'english', 'tests', '["IELTS", "PTE", "TOEFL_IBT"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE", "TOEFL_IBT"]`; no other provider's English rows changed.

### 2.7 Adelaide University
```sql
select security.reader_rule_set_v1('provider', 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0', 'english', 'tests', '["IELTS", "PTE"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE"]`; no other provider's English rows changed.

### 2.8 Southern Cross University
```sql
select security.reader_rule_set_v1('provider', 'f30cd2cd-01fc-458e-a061-b7aa5faa8a00', 'english', 'tests', '["IELTS", "PTE"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE"]`; no other provider's English rows changed.

### 2.9 UNSW Sydney
```sql
select security.reader_rule_set_v1('provider', '22657140-1cb0-4fa7-91df-90518ea8b35b', 'english', 'tests', '["IELTS", "PTE"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE"]`; no other provider's English rows changed.

### 2.10 University of Newcastle
```sql
select security.reader_rule_set_v1('provider', '1822b40a-8b13-44dc-8c37-106ae31bb447', 'english', 'tests', '["IELTS", "PTE"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE"]`; no other provider's English rows changed.

### 2.11 University of Tasmania
```sql
select security.reader_rule_set_v1('provider', '719403bc-6957-4d21-af69-2b3b102df578', 'english', 'tests', '["IELTS", "PTE"]'::jsonb,
  'Save D (S2-Reader #2893/#2918): feedback sprint English IDs; PTE/TOEFL proved by d74_english_test_proofs_v1 where the page prints them');
```
- **Read back:** exactly one active provider row `english.tests` for this provider = `["IELTS", "PTE"]`; no other provider's English rows changed.

## 3. After the last row
- `security.d74_rules_sha_v1(provider, 2027)` differs from before for each of the 11 providers (proofs made on old rules are not reused).
- **Effect to watch** (S1-Build, derived only): next D74 English tick, per-test proof reasons for the 20 QA-sample courses; `TEST_SCORE_OUT_OF_RANGE` and `TEST_BANDS_DIFFER` counts; **no IELTS row changed**. Note that `english.tests` also feeds the IELTS proof's `tests_rx` (migration line 579: a quote must name one of the tests); IELTS proof reasons for the same providers should not change, and any change is a stop signal.

## 4. Rollback (per provider)
```sql
select security.reader_rule_set_v1('provider', '<provider uuid>', 'english', 'tests', null, 'Save D rollback: <reason>');
```
- Retires the provider row; the provider falls back to the global `["IELTS"]`. English rows already written keep their supersession records. The global TOEFL range stays at `[7, 120]` (it cannot be removed, only set).

## Not in this save
- Victoria University (already `[IELTS, PTE, TOEFL, OET]`; `TOEFL` maps to TOEFL iBT, s1846) and EIT (no active mapping): withdrawn after A3 (#2918).
- UNE and Sydney (S2-English policy route); `english.every_band_patterns` (after Engine-EnglishBandPhrases); `english.on_filled` for Monash and UQ (after the guard).
