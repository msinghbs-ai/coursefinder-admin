# Tested output · Batch 15

## Pins and live contract

| Check | Result |
|---|---|
| Admin review head at start | `348a0cb6a6e51e2093205ef81721c0eb5f225a57`; Batch 14 latest; no Batch 15 |
| Pilot head | `d9a35920ff1466c3ad179665cfe750a2d089dce0` |
| Fields reader build | `8932310b5ecc` |
| Rule 0 blob | `651165885680c13c0042b337d9e115d9319139df` |
| `d74_deadline_proofs_v1` MD5 | `ea57537db8fe483d3a68ca81e06dc4b8` |
| `d74_deadline_batch_v1` MD5 | `8473907cdcc65c032157f2702bdea986` |
| `d74_rules_sha_v1` MD5 | `6f7d91fc951d932c300eb3707b1f946c` |
| Rule validator MD5 | `6307184be3e46da4a215ecf6ad2f9747` |

## Positive replay: explicit deadlines

`security.d74_deadline_proofs_v1` was called read-only against the real pinned jobs.

| Provider | Job pages | Verified rows | Already filled | Binding missing |
|---|---:|---:|---:|---:|
| NIDA | 9 | 3 | 1 | 1 |
| UniSC | 103 | 1 | 2 | 0 |

The four verified rows each retain:

- an active international course and active 2027 intake;
- exact CRICOS identity on the current official international link;
- current evidence ID and SHA-256 matching the pinned result;
- an explicit date quote attached to that course page;
- zero existing deadline, lock, open update, Layer 4 item or same-job receipt.

The proof function returned no admissible default for other pages. Capture time, page-wide year presence and a different field's date were not used.

## Negative replay: fresh UNSW pages

Two pages changed after Batch 14 and were therefore rechecked once:

| Evidence | SHA-256 | CRICOS | Result |
|---|---|---|---|
| `11bf87ab-b3ac-49e0-bf14-e763634f970e` | `a195c28b...d0a6a` | `110682J` | International view proved; no fee, intake, English or deadline value |
| `b237cd73-4793-4287-88f2-260b2fce5a4d` | `83fd1121...ab0e5` | `106822C` | International view proved; no fee, intake, English or deadline value |

The reader observed 2027 among many page-wide years, but returned no field value. A year belonging to navigation, other editions or another field cannot be promoted into a 2027 tuition or intake proof. No provider rule was proposed.

## Receipt exclusion

Newcastle job `b7b6331e-429d-4bbf-bd96-ee16baf0ee93` still exposes one `ROW_SUPERSEDES` intake proof. It was excluded because receipt `acab6a3a-5ce1-4475-8e35-e3340c846304` already records a passing one-value readback for that exact job and 2027 field.

## Before and after

This batch made no live change.

| Measure | Before | Live after review | Projected after authorised writer |
|---|---:|---:|---:|
| NIDA active international courses with a deadline | 1 | 1 | 4 |
| UniSC active international courses with a deadline | 3 | 3 | 4 |
| Verified deadline rows available to authorised lane | 0 | 4 review artefacts | 4 canonical values |
| Reader rules written | 0 | 0 | 0 |
| Catalogue/intake rows written by this batch | 0 | 0 | 0 |
| Layer 4 items changed | 0 | 0 | 0 |
| New admissions | 0 | 0 | 0 |
| Active cron jobs at final read | 22 | 22 | unchanged |
| Manual locks at final read | 1 | 1 | unchanged |
| G3 consumer surface | 75 functions / 48 relations / 0 drift | unchanged | unchanged |

