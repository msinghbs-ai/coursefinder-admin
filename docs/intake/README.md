# Structured intake files

A research or processing worker (DOT first, later the Cloudflare reader) puts its candidates here. One file is one batch: `docs/intake/<submitter>/<batch>.jsonl`, with one candidate on each line. The platform never takes a candidate on trust. Every quote is proved on the platform's own stored copy of the page it names.

## How a file is taken

1. Merge the file in this repository.
2. In Pilot, run **Actions › Structured intake** with:
   - action `submit`;
   - the file path;
   - `ref` = the commit of the merged file;
   - `by` = who is acting.
3. The governed writer `public.svc_structured_intake_v1` stores each candidate once (submitter key and content key). The worker (coverage-sweep `intake_verify`) then proves the quotes. It reuses the stored copy; a page with no copy inside `aer.stale_source_days` is read once directly (robots.txt respected, $0) and kept as evidence. The decision uses the existing writers.
4. Run the same workflow with action `list` to see each candidate's status. Run it with action `verify` to prove waiting candidates again.

## Direct route from the pickup folder (s1326, 28 Nov 2026)

The route needs no admin commit, pull request or CI (SS-Programme-Control 28 Nov 2026 00:01 AEDT).

1. S1-Build collects a READY_FOR_PICKUP package from the submitter's Drive pickup folder.
2. It checks the package manifest's sha256 for each ready file and leaves every `DO-NOT-SUBMIT` file out.
3. It runs **Actions › Structured intake** with:
   - action `submit`;
   - file `drive/<submitter>/<batch>.jsonl`;
   - `content` = base64 of the gzip of the file's bytes;
   - `sha256` = the manifest's hash;
   - `source` = `drive:<file id>`;
   - `by` = who is acting.
4. If the bytes do not match the stated sha256, nothing is sent.

The source and hash are written to the writer's log (`by`). The writer, the submitter and content keys, the proof on stored copies and every decision are the same as the admin-commit route. The admin-commit route still works.

## Governed intake connector (s1386, 29 Nov 2026)

The routine route for every authorised data producer. It needs no GitHub dispatch, no admin commit and no S1-Build step
(Platform Admin, PC-20261129-GOVERNED-INTAKE-CONNECTOR, globalED PIM v7.0).

1. **Capability.** The Platform Admin issues the producer a capability with
   `public.admin_data_intake_capability_issue_v2(submitter, country, provider_id, domains, course_ids, package, any_package, hours, reason)`:
   - the producer must be listed in the setting `data_intake.producers`;
   - the provider must be in that country;
   - domains are `aer` and/or `scholarship`;
   - claimed courses are optional and must be the provider's own;
   - at most `data_intake.capability_max_hours`.

   The token is shown once; only its SHA-256 is kept. It is revoked at once with `public.admin_data_intake_capability_revoke_v1`.
2. **Endpoint.** The producer calls the existing `dot-intake` function with `?cap=<token>` or the header `x-intake-capability`. Use either:
   - HTTP: `action` = `preview`, `upload`, `finalise` or `status`;
   - MCP (JSON-RPC 2.0): tools `preview_package`, `upload_original`, `submit_package` and `package_status`.

   A many-package capability names each package `<package>.<name>`, for example `s3-aer.au-20261130-b01`.
3. **Preview** runs every check and the structured intake writer in a rolled-back sub-transaction; nothing is stored. It reports, per candidate:
   - received, duplicate or refused;
   - a manual lock;
   - active rows;
   - the bound page.
4. **Submit** (upload every original, then finalise the READY manifest) returns the **receipt**. The same manifest again returns the same receipt; a changed manifest needs a new package.
5. **Status** gives the package state and each candidate's proof and admission outcome, with its Layer 4 item and rows. Quotes come back raw (`quotes`) with `quote_text` beside them: HTML entities decoded to plain text.

The database enforces the scope on every call. Each of these is held or refused before anything is stored:
- a call outside the producer, provider, package prefix, domain or claimed courses;
- an unsupported domain;
- another provider's candidate;
- a hash or path mismatch;
- an expired or revoked capability.

Proof on the platform's stored copies, locks, the admission rules and Layer 4 are those of structured intake (s1321). Admin screens show entry quotes decoded; the stored quote stays exactly as printed.

Other fields (English language, tuition, intakes) are not intake domains yet. Each has its own writer and admission rules. A domain is added only when its existing writer can take a proved candidate with the same guarantees.

## Autonomous admission across fields (s1388, 29 Nov 2026)

GDAM admits through each field's existing writer. A candidate proved on the course's bound stored page is handed to that writer under its own extractor (`gdam-<producer>-<item>`). The writer admits it, or raises its own Layer 4 exception, or holds it with its reason. There is no extra approval step.

| Domain | Facts | Writer |
|---|---|---|
| `aer` | as s1321; add `complete: false` only when other printed routes are left out | structured intake proposal and AER machine rules |
| `english` | `test` (ielts, toefl_ibt, pte, oet, celpip, cambridge), `overall` (number) or OET `grade`, optional `components`; or `tests: [ ... ]` with an optional `proof` index each | `security.elr_det_record_v1` |
| `fee` | `amount`, `currency` (ISO 4217), `basis` (annual, total, per_semester and the like), `audience: international`, optional `fee_year`; amount and year printed in the quote | `security.fid_det_record_v1` |
| `intake` | `months` (English month names), optional `year`; printed in the quote | `security.fid_det_record_v1` |
| `deadline` | `date` (YYYY-MM-DD) or `rolling: true`, optional `intake_hint` | `security.fid_det_record_v1` |
| `scholarship` | as s1321 (proved and held for the scholarship writers) | none yet |

- **Release.** A domain is admitted automatically once it is released on Settings › Pipeline settings (`structured_intake.released_domains`). Until then its candidates are received and kept.
- **One-time step.** First the Platform Admin runs the one-time schema step `docs/paste/PASTE-S1388-GDAM-DOMAINS.sql`.
- **Producer access.** `public.admin_data_intake_capability_issue_v3` issues one capability for the producer's providers in one country, with a package prefix. The holder rotates it with the MCP tool `rotate_access`, or the HTTP `action=rotate`, before it expires. Each call names `provider_id`.
- **Data Delivery.** The GDAM block on Layer 2 › Operations shows each domain's records: received, waiting for qualification, verifying, validated, admitted, published, Layer 4 exception, held and rejected. It also shows producer access and the recent records. The Catalogue's "last admitted" lists GDAM admissions.

## Candidate contract (s1321)

| Field | Rule |
|---|---|
| `domain` | `aer` or `scholarship` |
| `provider_id`, `course_id`, `course_code` | The course must belong to the provider and carry that code. Academic entry candidates must name a course. |
| `provisional_key` | The submitter's own key. It is unique per submitter. |
| `scope` | `exact_course` is the only scope proposed. Any other scope is held. |
| `facts` | An object. For academic entry: `min_value` with `scale` (the number and the scale word must both be printed in the requirement quote), `qualification_code` (`IB_DP` needs "International Baccalaureate" or "IB" in the quote), `minimum` (text), `comparison_only`, `complete` (set `true` only when the candidate covers every requirement on the page). |
| `proof` | 1 to `structured_intake.max_proofs` entries, each with `final_url` (https), `quote` (8 to 300 characters, exact) and `sha256`. |

## Outcomes

| Status | Meaning |
|---|---|
| `proposed` | One proposed course entry row with a Layer 4 `course_entry_first_read` item (reader `structured_intake`). The machine rules `aer-machine-v1` and `aer-course-partial-v1` admit it, or a person decides. |
| `compared` | The course already has active rows. The comparison is kept, and replacing or adding to them is a person's decision. |
| `held` | A reason is recorded, for example: no bound page, the bound page differs, identity, value not in the quote, a lock, a waiting read, a person's earlier decision, a scholarship reason, or no stored copy. |
| `rejected` | A quote is not printed on the stored copy. |

Scholarship candidates are proved and held with their reasons. Activation authority stays with the Platform Admin.

## Files

| File | sha256 | Taken |
|---|---|---|
| `dot/batch01-20261127.jsonl` | `ed745e6660b251326268d972968558a6f8778882b987fa5c90d87ecaa468c256` | s1321 |
