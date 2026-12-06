# Evidence storage purge plan v1.1 (old-year and duplicate course pages)

COORD, 07 Dec 2026 09:40 AEDT. Figures measured live at 09:30. Platform Admin question: purge all old course pages from 2026; can previous-year data in the database be kept; how much space can we reclaim?

## 1. Short answer

- **Reclaimable now: about 8.7 GB of the 29 GB evidence bucket (30%)**, without losing any evidence behind a value or a D74 decision. (v1.0 said 19.8 GB. When the manifest was frozen, 33,579 records turned out to carry a 365-day retention class and others a future retain_until. Those are kept unless the Platform Admin changes the retention rule: another 9.8 GB.)
- **Previous-year data in the database: keep it.** The rows are small, and they are the history for year rollover, change detection and audit. Only the stored page bodies are removed; each evidence record keeps its URL, capture date and SHA-256 fingerprint (`retention.raw_hash_keep_years` = 7).
- **Two data-correctness items surfaced** (section 5). They are not purges: 5,332 fee rows for 2026 or earlier are still marked active, and 1,279 active official links point to old-year pages.

## 2. What is stored (live)

| Store | Objects or rows | Size |
|---|---|---|
| Database total | — | 10 GB |
| Storage bucket `evidence` (stored pages and documents) | 351,516 | 27 GB (29.0 GB in bytes) |
| Storage bucket `adapter-captures` | 4,702 | 7.6 GB |
| Other buckets (provider assets, archive, staging) | 3,974 | 0.26 GB |

## 3. The evidence bucket by class

| Class | Objects | Size | Action |
|---|---|---|---|
| **Keep:** evidence behind an active or historical value, or a D74 row decision | 37,450 | 3.4 GB | Keep |
| Latest capture of a current page, not yet used | 96,515 | 5.3 GB | **Keep**: this is the input for reading and admission, including this morning's 13,000+ crawled pages |
| Older duplicate captures of the same URL, not referenced | 131,484 | 17.8 GB | **Purge** (the newest capture of each URL is kept) |
| Old-year pages (2026 or earlier in the URL), not referenced | 10,911 | 0.42 GB | **Purge** |
| Orphan objects (no evidence record points to them) | 75,156 | 1.6 GB | **Purge** |
| **Total to purge (v1.0 estimate)** | **217,551** | **about 19.8 GB** | |

**Frozen manifest v1.1 (cutoff 07 Dec 2026 09:30 AEDT), after also keeping every record with a retention class or a future retain_until, and anything captured in the 7 days before the cutoff:**

| Class | Objects | Size |
|---|---|---|
| Older duplicate captures, unreferenced | 104,731 | 7.4 GB |
| Old-year pages, unreferenced | 9,281 | 0.28 GB |
| Orphan objects (no record), older than 7 days | 31,699 | 0.99 GB |
| **Total** | **145,711** | **8.68 GB** |

The md5 of the sorted object paths is `db030c26f7cb2ae6dba4485bc12018eb` for all three classes, and `0aa2e549b2d8a7bc94293240511d4af5` for the 114,012 objects that have records. Held back by retention: about 9.8 GB, which needs a decision to change the retention rule.

Rules for "referenced": the object is the evidence for any row in `course_fees`, `course_intakes`, `course_english_requirements`, `course_entry_requirements` (any status), or for a `d74_row_dispositions` decision. Anything captured in the last 7 days (`retention.evidence_min_age_days`) is also kept.

## 4. How the purge runs (governed, reversible until the last step)

| Step | What | Who | Check |
|---|---|---|---|
| 1 | Freeze a manifest: every object to purge with bucket, path, size, SHA, class and reason. Store it as a CSV in `archive/` with its md5 | COORD (read-only query) | Counts match section 3 |
| 2 | Platform Admin approves the manifest (deletes are the Platform Admin's, never a migration) | Platform Admin | Approval recorded in `admin_control_events` |
| 3 | Mark the evidence records `retention_class = 'purged'` and keep `content_hash`, `source_url` and `captured_at`, through `docs/paste/PASTE-20261207-evidence-purge-mark.sql`. It recomputes the manifest under the same protective rules and refuses if it has grown past the frozen count | Platform Admin runs the paste | At most 114,868 records marked; the event is logged |
| 4 | Remove the objects through the Storage API in batches of 1,000 (never by SQL on `storage.objects`), logging each batch | S2-Build job, run once, then removed (no deployed probe) | Bucket size falls by about 19.8 GB; spot-check that 50 kept values still open their evidence |
| 5 | Turn it into a standing rule: a weekly retention job keeps the newest capture per URL plus all referenced evidence, under the existing `retention.*` settings (G1 catalogued, G2 settings) | S2-Build | Bucket stays near the kept set |

Steps 1 to 3 change nothing that cannot be undone. Step 4 is the irreversible one.

## 5. Data-correctness items (not purges; for the flow)

| Item | Count | Action |
|---|---|---|
| Fee rows for 2026 or earlier still marked `active` | 5,332 | When a 2027 fee is admitted for the same course, the older row becomes `superseded` (kept as history). Where no 2027 fee exists, it is shown as "2026, not yet updated", never as current. Owner: S2-Dev-C (one engine rule) |
| Active official links to old-year pages | 1,279 | Relink to the 2027 page (stage 7 binding). Owner: S2-Links |

## 6. Later (not in this purge)

- `adapter-captures` (7.6 GB): mostly screenshots and captures from adapter builds. `retention.screenshot_keep_days` is 7, so check why they remain before purging.
- Database run history (`entity_completeness` 578 MB, `reader_job_results` 457 MB, `field_enrich_items` 367 MB, `mode_outcome_ledger` 258 MB and others): archive under production plan P5 rather than delete.
