# UNSW scholarship evidence review

Offline QA only. Reads existing prepared page text, with zero captures, admissions, mapping changes or publication changes. No new service or scheduler. The four evidence profiles in `unsw.json` belong to the offline test harness only.

## Reproduce

Run `input.sql` read-only against the authorised database. Save the resulting rows as a single UTF-8 JSON array, without connector envelopes, in a temporary location. Preserve the complete body. Page through by scholarship ID if the client limits response size. From this directory run

```sh
node --test test.mjs
node replay.mjs /path/to/input.json 2026-12-12
```

Keep the export and output local and out of git. The output includes source lines, evidence ID, original artefact SHA-256 and reader build. Hash checks compare stored metadata from the trusted export. The original bytes are not rehashed from derived text. Each required pattern must match exactly one line. A changed identity, hash, linked evidence, publication status, mapping count or round state stops extraction for that award. Review any new evidence before refreshing the profile.

## Replay on 12 December 2026

All 42 active-lifecycle UNSW award records had a non-truncated, hash-matched `page_text_v1` result by URL. The selected evidence ID matched the linked page on 41, including all four targets. Of 15 published awards, 11 had at least one course mapping of any state and four had none. The replay returned four review bundles and 38 outside the profile. Four tests passed. Every result has `admissible: false`.

| Award | Evidence recovered | Decision still required |
|---|---|---|
| International Student Award | 20% of tuition, 500-word statement, both 2026 and 2026–27 wording | Reconcile terms, citizenship list, new full-time on-campus study and exclusions. All 665 historic mapping candidates were superseded. |
| KoSASA | Full award name in the body despite title mismatch, A$35,000 a year | Check Canberra PhD offer, member affiliation, visa eligibility and project. |
| NDARC | Contextual body identification despite title mismatch, $40,000 a year for full-time HDR, currency unconfirmed | Verify school, research project and PhD, MRes or MPhil conditions. |
| SQA UGEX0006 | A$3,333, 1.5 years of study, international partner condition and 8 October 2025 deadline despite `no_dates` | The stored deadline has passed. Check for a new round before considering scope. |

## Where the existing process loses coverage

Australian candidate rows by discovery channel in `pipeline.scholarship_page_candidates` on the same review date follow. A candidate admission and a published award are different counts.

| Channel | Candidates | Read | Admitted |
|---|---:|---:|---:|
| Sitemap | 14,830 | 14,707 | 786 |
| Map | 9,939 | 9,531 | 919 |
| Register | 431 | 370 | 150 |
| Search | 337 | 221 | 13 |

Among 1,143 active-lifecycle published awards at Australian providers, 326 had zero course mappings of any state. Of those, 314 pages already had `read` status and nine had `name_mismatch`. Start scope review on the 314 stored reads. Review the seven remaining mismatches beyond UNSW using body evidence and URL binding.

Pilot's `supabase/functions/coverage-sweep/index.ts` uses `nameOnPage`. The live `svc_scholarship_read_record` can reject a discovered page on mismatch. Surface exact body identity and supporting conditions at that decision point for review. Keep contextual matches separate. Course scope runs through `scholarship_scope_suggest_v1` and `scholarship_scope_auto_decide_v1`. The global `scholarship.scope_suggest_aliases`, `scholarship.scope_all_patterns` and `scholarship.scope_none_patterns` settings cannot safely express the full applicant, round and project conditions above. No global setting change is proposed. The UNSW v14 mapping contains `scholarship_policy_v1`, but a search of database function bodies found no literal reference. Confirm consumption before relying on it.
