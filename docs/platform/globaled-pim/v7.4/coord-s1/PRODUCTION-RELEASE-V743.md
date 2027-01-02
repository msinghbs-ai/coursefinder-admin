# Production release v7.4.3: what must be ready

COORD-S1, 1 January 2027, 15:50 AEDT. Platform Admin, 15:44: "What elase needs to be ready for production release. Database and repo needs to be maintained for the release as well." Times are Australia/Melbourne. Read live 15:45 to 15:50 unless a line says otherwise. One line per item: done only with its proof beside it. **S2-Build owns this file from now on** and writes each result here.

The live project is the one the website, Zoho and the Portal already read. The release on Saturday 2 January, 18:00 is therefore a go on the running system, not a move to another one.

## A. Platform
| # | Item | State | Owner | By |
|---|---|---|---|---|
| A1 | Federation's nine tests on reader 24c8a16be9c8 | **done, 16:20: nine of nine** on reader 24c8a16be9c8, with three limits by name (S2-Build-2, run 53093451431) | S2-UniAdmit, S2-Build-2 | Fri 19:30 |
| A2 | Rehearsal 2, every field | **done, 20:43: PASS after one repair, no wrong value.** The repairs are live: #2786 21:22, #2787 21:38. `CycleReceipt-ReplacedRow` (#2790) live 2 Jan 01:29: the receipt keeps the earlier fee; the way back follows with `ReceiptReverse-CycleFee` after the sign-off | S2-Build | Fri 20:00 |
| A3 | `ReaderGate-EnglishField` | **done, 18:24:** live as 20261217231099; the four Charles Sturt cases closed with it at 18:42 | S2-Build | Fri 19:00, or after the rehearsal |
| A4 | Test cases | **39 of 41** (S2-Acceptance, 2 Jan 11:38). Open: Victoria 118572F (after 4 January), 084198G (way of study, `Delivery-OwnPageFirst`) | S2-TestCases, count by S2-Acceptance | Fri 18:00, Sat 15:00 |
| A5 | Go or no go, every open fault by name | **GO, 2 Jan 14:51:** `2027-01-02/GO-NO-GO-SATURDAY-1500.md` | S2-Build | Sat 15:00 |
| A6 | Daily start on, Federation only | **on since 17:19; started by itself 2 Jan 18:00:00,** run 044532cb | S2-Build | Sat 18:00 |
| A7 | Second run without a hand | | S2-Build-2 | Sun 18:00 |
| A8 | Sign-off | | S2-Acceptance, Platform Admin | Mon 4 Jan 12:00 |

## B. Database
| # | Item | State | Owner | By |
|---|---|---|---|---|
| B1 | Every applied migration has its text in the repository | **done, 2 Jan 12:02:** head 20261217231105; 3,277 applied, every version has its file on main, none missing | S2-Build again after the last merge | Sat 12:00 |
| B2 | Two files in `supabase/migrations/` are not in the live history: 20261212092000, 20261213106500 | **done, 16:10: both are history, neither is missing live.** 20261213106500 (s1673) was refused by its own check on 6 December; its parts went live as 20261213106700 (s1677), read live. 20261212092000 (s1556, calendar search) was stopped by a deploy fault on 3 December and then held; nothing of it is live, and the four calendar jobs it serves are switched off. A deploy applies only the files of its own merge, so neither can go live by itself. Both stay in the repository: three tests read them | S2-Build | Sat 12:00 |
| B3 | Fresh copy of the live schema in git (workflow "Database schema dump", schema mode, read only) | **done again, 2 Jan 12:27:** run 53227071695, same head as live. Before that, 1 Jan 18:48: run 53106785494, branch `db-schema-dump/53106785494`, `schema.sql` 19.1 MB, md5 ca89a28a. Counted against live: 4,703 functions and 1,076 tables in nine schemas, all equal; no row data | S2-Build | Sat 12:00, after the merge stop |
| B4 | Backups: a daily backup of the last 24 hours is listed; point-in-time recovery on or off | **not known**, no session can see it | Platform Admin | Sat 12:00 |
| B5 | One tested restore into a throwaway project | **no record of any.** `RECOVERY-RUNBOOK.md` is a draft of 2 November; the database was 4.3 GB, it is 22 GB now | S2-Build-2 brings the plan and its cost ceiling up to date; the Platform Admin says yes to the spend | plan Sat 12:00; restore before or after sign-off by his word |
| B6 | Scheduled jobs | 23 on, 214 off. 13,033 runs in 24 hours, 1 failed. **Explained, 16:10:** `rollup-scheduler`, 31 December 16:32, stopped at its 2 minute limit while it counted one university's pages; the runs beside it took 78 to 106 seconds, so the database was busy. The next run passed, and so did all since: 1,439 passed, 1 failed. Nothing is lost, each run starts from the live rows. No change before the release | S2-Build, done | Sat 12:00 |
| B7 | Security findings of Supabase | none at error level. 3 functions open to callers that are not signed in (the three `..._gateway_claim_v1`, by one-time ticket), 24 functions without a fixed search path | S2-Acceptance: are the three safe as they stand. Any change is the Platform Admin's | Sat 12:00 |
| B8 | Old parts | 243 marked as retiring. **Nothing is removed before 16 January** | | after |

### B9. Size of the database, measured 1 January, 15:50 to 15:53 (read only)
| Day | Database |
|---|---:|
| 22 October | 3.7 GB |
| 1 December | 8.6 GB |
| 15 December | 15.5 GB |
| 22 December | 19.3 GB |
| 1 January | 22.2 GB |

- **The catalogue itself is 0.65 GB.** The pipeline's own records are 18.2 GB.
- **Largest:** reader results 4.2 GB (630,705 rows for 310,593 page and route pairs; `page_text_v1`, the whole text of 203,167 page readings, is about 3.1 GB of it) · the list of stored files 1.7 GB (the files, 42 GB, stand outside the database) · check history `pilot_write_outcomes` 1.4 GB (957,899 rows for 46,513 receipts; 911,386 are not the newest of their receipt) · stored page records 1.0 GB · search vectors 0.7 GB · completeness 0.6 GB · old proof checkpoints 0.6 GB.
- **Cause:** every reading and every check is added, none is replaced, and **every clean-up job is off.** `retention-worker`, `ledger-retention`, `housekeeping-daily`, `evidence-storage-dedupe-daily` and both layer housekeeping jobs last ran on 2 December. The job log has 493,154 rows; its setting says 3 days. `validator-recheck` is on and adds a new row for old receipts each night (12,848 check rows in the last 24 hours).
- No sign of wasted space in the largest tables: row sizes times rows fit the files. This is real content, much of it superseded.
- **Order, nothing removed before the sign-off of 4 January:** S2-Build-2 writes the plan by **Sunday 3 January, 15:00**, counts first, read only: (1) job log older than 3 days; (2) check history: keep the newest of each receipt and every one that is not valid; (3) repeated readings: keep the newest of each page and route, and every reading that a live value, a receipt, a qualification or an open item names; (4) what the old D74 tables still serve. For each: rows, size, what reads it, the way back. **Any removal and any clean-up job back on is the Platform Admin's own yes.** A removal frees space for new rows; the file shrinks only when the table is rebuilt.

**Page text in the database (Platform Admin, 1 January 15:57: pages belong in the storage bucket).** Read at 16:00: 203,167 `page_text_v1` rows for 175,158 pages. **Every one of the 175,158 has its file in the bucket `evidence`,** so the text is a working copy for the checks that run inside the database. 24,696 of these pages stand behind a live fee, start, English or entry row; 28,009 rows are older readings of the same page. **Target for the plan:** the database keeps the text only of pages behind a live value, an open item or a qualification; the rest is made again from the bucket when a check asks (`page_text_ensure_v1`: show first, read only, that it does so for a page without text). New text of a page that ends unused goes after a set number of days. No engine change before the freeze ends.

### B10. Stored files are in no backup
The nightly database backup holds the list of files, not the files (Supabase documentation; `RECOVERY-RUNBOOK.md` section 3 says the same). `evidence` 34.5 GB, `adapter-captures` 7.4 GB, `provider-assets` and `archive` 0.1 GB each: **no second copy is recorded.** `provider-assets` (uploads by people) and `archive` (the only copy of rows taken out by paste files) cannot be made again and are small: first. S2-Build-2 writes one option with its cost by Sunday 15:00. The Platform Admin decides.

### B11. Which module cleans up, which part backs up (Platform Admin, 1 January 16:07)
**Correction to B9, cause:** switching the old clean-up jobs on again would not have kept the database small. Read at 16:10: no function, on or off, removes reader results, check history or proof checkpoints. The old jobs clear job logs, used codes, the group runner log and, when a person queues it, screenshots and evidence files. **On-demand UniAdmit has no clean-up step.** `ondemand-crawl-stale-close` only closes a stuck capture; it removes nothing.

**Proposal, for the Platform Admin; to be built after the freeze of 4 January, each name approved first:**
| What grows | Module that makes it | Rule |
|---|---|---|
| Page text and readings | UniRead | keep the newest for a page behind a live value, an open item or a qualification; the rest after a number of days |
| Check history | UniValidate | keep the newest check of each receipt, and every one that is not valid |
| Captured pages and files | UniScout | keep what a value or decision names; list first, files only on his yes |
| Receipts | UniTrace | kept: they are the way back |
- **When:** a last step of each on-demand run, after UniValidate has passed the written values, for that university only. No new schedule.
- **Numbers of days are settings** (Platform health › Storage & retention), never code. Each clean-up leaves a receipt with the rows taken off.

**Backup is not one of the nine modules; it stays a platform service.** Database: Supabase, each night. Settings: `settings-backup-daily`, works (last 1 January 06:50, 61 kept), shown on Settings › Backup & restore. Files: nothing yet (B10). Proposal: new files only, copied each night to storage outside Supabase, with last copy, count and a test restore on the same screen. It needs his choice of place and his keys.

### B12. Order of work (Platform Admin, 1 January 16:12, `PA-2027-01-01-1612`; takes the place of the Sunday and Monday dates in B9 to B11)
| # | Name | What | Author | READY | Live and run |
|---|---|---|---|---|---|
| 1 | `Retention-CheckHistory` | `pilot_write_outcomes` keeps the newest check of each receipt and every check where the result changed. Counted 16:12: **860,827 rows, about 1.1 GB, only repeat the result before them.** The table is append-only by design (s1620): that guard stays for every other caller, and only this route may take off such a repeat, in batches, with one receipt a batch | S2-Build-2 | Fri 21:30 | Sat 02:00 to 07:00 |
| 2 | `housekeeping-daily` on again | job log older than its setting of 3 days: **454,238 of 493,343 rows**; used codes; the group runner log older than 14 days | S2-Build | Fri 21:30 | Sat 02:00 to 07:00 |
| 3 | `Retention-Readings` | newest reading of each page and route; page text only behind a live value, a receipt, a qualification or an open item. **First a read-only proof:** every reader of this table listed, and a page without text gets it again from the bucket | S2-Build-2 | proof Sat 06:00 | one university first, then all, after the delivery |
| 4 | `Retention-OnDemandLastStep` | rules 1 and 3 as the last step of an on-demand run, for that university, after UniValidate | S2-Build-2 | after 3 | after the delivery |
| 5 | `Backup-StoredFiles` | new files of the four buckets to Cloudflare R2 each night; `provider-assets` and `archive` first; last copy, count and a test restore on Settings › Backup & restore | S2-Build | steps and cost Fri 22:00 | when the Platform Admin has made the bucket and put its key in himself |
| 6 | The other groups (D74 proofs, AI, status, events) | what reads each, then a count | S2-Build-2 | Sun 15:00 | on his yes |

- **Rehearsal 2 and the delivery go first.** Nothing of this runs from 19:30 until the rehearsal ends, nor from Saturday 10:00 until the delivery has been read at 19:00. What is not passed by Saturday 07:00 waits until after 19:00.
- Each name: S2-Acceptance's PASS at its exact head, a rolled-back test, and a backup of the night before that is listed.
- **Each removal shows its count first and needs his yes to that count.** Numbers of days are settings.

**Correction to B9 and B12, 01 Jan 2027, 18:41:** the proof of S2-Build-2 (`2027-01-01/RETENTION-READINGS-PROOF.md`) shows 120 functions that use page text and only seven that ask for it again. Line 3 of B12 is therefore in two parts: older readings, about 74,200 rows, **257 MB**, after the delivery; the other 1.9 GB only after an engine change, after 4 January. Line 1 is 806,624 rows, 1,001 MB.

## C. Repositories
| # | Item | State | Owner | By |
|---|---|---|---|---|
| C1 | Main green, no open pull request that is not held | **done:** the 7 open ones are held, for later, or (#2785) merged only with its own yes | S2-Build | hold to Sat 18:00 |
| C2 | Edge functions live and in git | **done, 2 Jan 12:02:** nothing merged since (#2786, #2787, #2790) changed an edge function | S2-Build again after the last deploy | Sat 12:00 |
| C3 | Merge stop | Fri 18:00, except a fault the rehearsal finds, and A3 | both build chats | Fri 18:00 |
| C4 | Release mark: tag `v7.4.3` on the delivered commit in both repositories, with the migration head, the reader build and the rollback build in its note | **commits recorded, tag not set:** Pilot `705ac3128d3c4bb465ba1052dccc899bbf1f9e76`, migration head 20261217231105, reader 24c8a16be9c8, way back 7f3a3edb9bc5. This chat's access to GitHub may not create tags; the Platform Admin can set `v7.4.3` on that commit by hand | S2-Build | Sat 18:00, after the go |
| C4a | After the delivery, by the contract's engine tests | S2-Build-2's #2788, #2789, #2785 and S2-Build's #2794, #2796, #2797 (`FieldWaits-ForPass`, parts 1 to 3) live 2 Jan 19:16 to 20:51. Pilot `bffb5f2ef5b0a954b725f4843382e98499b21a83`, migration head 20261217231112, reader unchanged. All lists ship empty. Way back: empty `admit_now.pass_first_fields` | S2-Build | done |
| C5 | Admin repository: 18 old records pull requests open (3822 to 8617) | open: is the text on main, then close; if not, join it | S2-Build-2 | Sat 12:00 |
| C6 | Old branches: about 2,000 in Pilot | list only: merged, parked, unknown. **Nothing is deleted** without the Platform Admin's own yes; parked ones are kept | S2-Build-2 | after 4 January |

## D. Documents and the way back
| # | Item | Owner | By |
|---|---|---|---|
| D1 | `CURRENT-STATE.md`, module map, SOP mirror, UI map, test register at the delivered commit | S2-Build-2 | Sat 15:00 |
| D2 | One page: how to go back. **Written, 16:40: `GO-BACK-V743.md`.** **Checked again Saturday 12:02.** Two gaps it names: 70 of 157 field settings have no earlier version, Federation's English among them; no restore was ever tried (B5) | S2-Build | Sat 12:00 |
| D3 | Website and Zoho: which version each one calls today, from the call log; both sync checks green after the go | S2-Build-2 | Sat 12:00 and 19:00 |

**No go** if one of these is open on Saturday, 15:00: A1, A2, B1, B3, C1, C2, D2, or a wrong value on a feed without a decision. B4 and B5 are named in the go line with the Platform Admin's word on them.
