# Tested output · Batch 14

## Pins and live contract

| Check | Result |
|---|---|
| Admin review head at start | `dfaf7fcf4951f74a67565637004e496af00726d0`; Batch 13 latest; no Batch 14 |
| Pilot head | `d9a35920ff1466c3ad179665cfe750a2d089dce0` |
| Fields reader build | `8932310b5ecc` |
| Rule 0 blob | `651165885680c13c0042b337d9e115d9319139df` |
| `d74_deadline_proofs_v1` MD5 | `ea57537db8fe483d3a68ca81e06dc4b8` |
| `d74_deadline_batch_v1` MD5 | `8473907cdcc65c032157f2702bdea986` |
| `d74_english_proofs_v2` MD5 | `ecc24b969e5624a35db68ccb46c98c9c` |
| English observation policy MD5 | `1de93fa061aef2401458e1870d987051` |
| Rule validator MD5 | `6307184be3e46da4a215ecf6ad2f9747` |

## Positive replay: UniSQ deadline

`security.d74_deadline_proofs_v1` was called read-only against the real pinned job. It returned exactly one row:

| Course | Intake | Evidence | Hash | Result |
|---|---|---|---|---|
| Master of Professional Psychology (`089812F`) | Block 1, 18 January 2027 | `f75abe45-471f-439a-8be2-0d57b6da86c7` | `87531dab...a01dd` | 14 September 2026; `ROW_VERIFIED` |

The official international URL, unique CRICOS binding, active 2027 intake and exact current evidence hash agree. The existing `intakes.year_sources` rule only supports the already-admitted intake year; no deadline rule or mapping change is required.

The other 43 pages in job `359bcdf5-a49a-4172-bace-8c000a326cc6` produced no deadline proof candidate. The proof function did not infer a deadline from intake dates, capture time or another field's date.

## Negative replay: QUT English

| Measure | Result |
|---|---:|
| Pages in pinned job | 73 |
| English proof candidates | 71 |
| `IELTS_BLOCK_INCOMPLETE` | 71 |
| Admissible complete IELTS blocks | 0 |

Representative stored official output contained an overall IELTS requirement and one named component minimum, with no complete component set. The active QUT mapping v13 has no English module and was qualified for other fields. The observation-rule module does not rewrite the hard-coded fields reader output. A provider configuration delta would therefore broaden the official requirement and fails the no-inference boundary.

## Additional negative tests

| Provider / field | Result | Decision |
|---|---|---|
| Flinders / deadlines | 2 candidates; `INTERNATIONAL_VIEW_UNPROVED` | Hold |
| Griffith / deadlines | 53 candidates; `OFFICIAL_COURSE_BINDING_MISSING` | Hold |
| Canberra / deadlines | No explicit proof candidate | No delta |
| ANU, Adelaide, La Trobe, Canberra, Southern Cross / fees | Current 2027 URL-path cases already `read` | No delta |
| UWA, Bond / fees | 2027 context belongs to another field or handbook edition, not the fee | No inference |
| ACU / fees | Active official 2027 fee schedule registration already present | Preserve |

## Protection and before/after

The UniSQ course/intake had zero manual locks, zero open locked updates, zero open Layer 4 items, zero prior deadline receipt batches and zero existing active deadlines.

| Measure | Before | After | Delta |
|---|---:|---:|---:|
| UniSQ courses with a live explicit deadline | 0 | 0 | 0 |
| Verified UniSQ deadline rows available to authorised lane | 0 | 1 | +1 review artefact only |
| Reader rules written | 0 | 0 | 0 |
| Catalogue/intake rows written | 0 | 0 | 0 |
| Layer 4 items changed | 0 | 0 | 0 |
| New admissions | 0 | 0 | 0 |
| Active cron jobs at final read | 22 | 22 | 0 |
| Manual locks at final read | 1 | 1 | 0 |
| G3 consumer surface | 75 functions / 48 relations / 0 drift | unchanged | 0 |

