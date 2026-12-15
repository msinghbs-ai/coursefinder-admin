# Engine-TypedCandidateAdmission: reader side, interface and tests (S2-Build-Reader, 16 Dec 2026)

Offline preparation for S1-Build's pull request (Programme Control #2983). Synthetic pages only. Nothing here is live, set or approved for release.

## 1. The finding that decides the design
`disposition: "candidate"` is **not** safe to admit. It was accepted for reports only, with 79 wrong offers in QA's set. So the reader now says **how** each value was proved, and marks the only records that may be admitted: `proof.direct`.

| Field | Meaning |
|---|---|
| `proof.audience` | `own` (the value's own line or column names it), `heading` (the nearest marked-up heading, with no other audience line between), `page` (the page names no audience and its own view is international), `label`, `mention` (a plain line near it) |
| `proof.role` | `line`, `column`, `official_calendar`, `heading`, `label` |
| **`proof.direct`** | true only for a candidate with audience `own`, `heading` or `page`, meaning `line`, `column` or `official_calendar`, and no turning word ("not", "except", "non") in those labels |

**Measured:** 12 random sets of 20,000 pages (seeds 2002 to 7007, plain and with sections).

| | Correct values | Wrong values |
|---|---:|---:|
| `direct` | 103,091 | **0** |
| candidate, not direct (report only) | 49,419 | 249 |
| held | 107,615 | 1,839,179 |

QA's set (seeds 2002 and 3003, both kinds) is inside it: **its wrong offers are all "not direct"**. The six earlier generated tests, with their stated known limits counted in, also give 0 direct. **Zero here is zero on these sets, not a proof for every page.** The existing proof and Layer 4 stay in front of every write.

**Cost:** about 40% of the correct values on these deliberately messy pages qualify. The rest stay with the existing proof and Layer 4.

## 2. What the consumer must do
1. **Never use `disposition` to admit.** Use `proof.direct = true`, `holds = []` and `missing = []`.
2. **Pair by `field` and `ordinal`.** One record for the fee (`ordinal` 1) and one for each intake, in the order of `intakes` (`ordinal` 1 to n). The amount or date in the record must equal the one in the reading.
3. **No silent fallback.** When the job asked for typed records and `typed_candidates` is absent, is not a list, or has no record for a value, that value is held. An older container build returns no list and no error, so absence must be read as a hold.
4. **Check the pins again at admission and at replay:** `identity.provider_id`, `evidence.evidence_id`, `evidence.source_sha256`, `mapping.id`, `mapping.version`, `mapping.digest` and `reader.build` against the live values. Any difference is a hold.
5. **Prove outside the record** what the reader cannot know: the course row, the declared address (host, path and query), variant and the confirmed edition.
6. **A bad record never removes a good sibling.** Each value is judged alone.

## 3. Step by step: editor, and the test or the missing piece
| Step | Editor | Reader-side position |
|---|---|---|
| `svc_ondemand_submit_v1`: build `settings.typed[provider] = {context, rules}` | S1-Build | **Missing: no producer.** Context: `mapping_id`, `mapping_version`, `mapping_digest`, `evidence_role`. Rules: four lists from `reader_rules`. The settings hash already changes with it, so a typed read is a new result, never a reused one |
| Gateway | S2-Build-Reader wrote it; live | Passes typed settings for the item's own provider only. Provider, evidence and build are the gateway's own. Test: `gateway-container-check.mjs`, 7 of 7 |
| Container | S2-Build-Reader wrote it; live | Returns records. `proof.direct` needs the attached patch and **a container deployment** |
| `svc_reader_job_results_v1` | S1-Build | Stores `output` whole, so `typed_candidates` is kept. **Missing: nothing records that a requested list did not arrive** (rule 3 above) |
| Proof | S1-Build | The intake proof checks that a date is printed, real and in the target year. **It does not ask what the date is for**: an open day or a closing date passes (`event-date-proof-check.mjs`). This is the step that must require the typed record |
| `pipeline.admit_ready_items` | S1-Build | **Missing: rule 4, the second check of the pins** |
| Other intake callers | S1-Build names them | Any path that queues an intake without the typed record bypasses the gate. Each needs the same check or must refuse a provider that is switched on |

## 4. Rules a provider needs before it is switched on
`audience_patterns`, `fee_role_patterns`, `date_role_patterns`, `currency_patterns`. A missing list is a hold, never a pass. All four are configuration, owned by S2-Fee and S2-Calendar, saved only by a named operator.
- The international pattern should cover the whole label ("international students", "for international applicants"), or the nearest-line checks treat it as a mention.
- Never use a bare "international" as the tuition word.
- `neutral=` names column headings that say nothing ("Date", "Amount").

## 5. Files
- `typed-direct-proof.patch`: applies to Pilot main `7ea1ef132`. `typed-candidates.ts` and its spec (30 of 30). On about 380,000 generated readings no hold, value or disposition changes against the released code; only the proof fields are new, and `heading` is now split into `heading` (marked up) and `label` (a plain line).
- `typed-direct-proof-check.mjs`: the random-page test. Run: `node typed-direct-proof-check.mjs <checkout> <seed> 20000 0 [sections]`.
