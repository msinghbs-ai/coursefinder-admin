# S2-Link export requests to S1-Build, consolidated for 16 Dec 2026 07:00

**Why this file exists.** S1-Build moved part 2b-2 to 16 Dec 07:00 (S1-BUILD-TO-COORD-S1, 15 Dec 21:15, #2676). Its list names "S2L-X2 items 2–4", but S2-Link's later requests are not on that list (the feedback keys, the UTS and CSU links, the CSU fee list, the AUTO-WAVE rebinds). This page states every S2-Link request once, with exact keys, so one export answers them all.

**Key file:** [`S2-LINK-EXPORT-REQUEST-KEYS-0700.csv`](S2-LINK-EXPORT-REQUEST-KEYS-0700.csv). It has **1092 courses** (23 shared-link census courses added to B1 at 05:13 on 16 Dec; after removing 85 retired courses at 02:33 on 16 Dec, per S2-L1 #2878; 862 at 21:32; 4 added at 22:34 from Feedback-Closure's 21:15 keys; 284 rebind-register courses added at 02:15 on 16 Dec from S2-Link's suspect pass 2 (item B1); 2 La Trobe Rule 8 courses added at 00:53 on 16 Dec; 2 Monash feedback courses added at 22:53 from S2-English 22:36), each with a course UUID, CRICOS code, provider and item codes. No UUID is missing or duplicated.

**Rules for every item:**
- Derived structured values only, with **no page text**. The repository is public.
- Read-only export through the existing rolled-back probe run. S2-Link has no SQL access.
- **Priority order:** A, then B, then C, then D. If 07:00 cannot cover everything, deliver A first. A holds the Friday feedback keys.
- **Shape:** the per-copy rows use the flat shape that the tested scorer `score_rebind.py` already reads (8/8 fixture tests). One row per stored copy, in these columns:

  `course_id, cricos, provider_id, evidence_id, sha256, url, captured_at, n_codes, page_host, view, active_lock`

  - `n_codes` is the number of distinct CRICOS codes the copy prints.
  - `view` is the declared audience, where known.
  - `active_lock` is any manual lock on the official URL.

| # | Item | Keys (item code in the key file) | Fields wanted | Used for | First asked |
|---|---|---|---|---|---|
| A1 | Feedback link keys | 20 courses (`A1`) | (a) Current bound official URL, its evidence ID and capture date, or "none". (b) Every stored own-host copy captured on or after 1 Jan 2026 that prints the course's CRICOS code, in the flat shape | Friday feedback: 53 tracking IDs | 19:52–20:52 |
| A2 | AUT 054670D route facts | 1 course (`A2`) | Registration in `d74-official-links` after the retirement; whether evidence `24872000…` was consumed; D74 proof result; lock; pause | Programme Control's HOLD (#2543) on the one proposed binding | 18:13 |
| A3 | International-offering facts (Rule 8) | CSU 117253G, 117250K, 107739A; La Trobe 019986G and 119012H (`A3`) | **CSU:** stored copy of `study.csu.edu.au/international/course-fees` (evidence ID, sha256, `captured_at`); for each code, printed yes/no and a 2027 year label printed yes/no. **La Trobe:** each course's current bound URL and evidence; every stored copy of its La Trobe course page with `studentType=int` (evidence ID, sha256, date); whether that copy prints the code, an international 2027 fee or intake, and the campus (structured values, no text) | Rule 8 international-offering proof, then S2-AER's entry value (CSU) and S1-Feedback-Closure rows 397–400 (La Trobe) | 20:52 (CSU); 00:52 on 16 Dec (La Trobe) |
| A4 | Link writes to review | AUTO-WAVE since 11 Dec; **all link receipts since 09:26 on 15 Dec (1,312)**, including the 31 UNSW rebinds at 20:46 and the 19:13 changed-page recheck. If there are too many, send those whose course is in the key file first | Per receipt, the minimum agreed with S3-Build-Links (#2833): receipt ID; `course_id`, provider and `cricos`; link row ID; action; timestamp; old and new URL; **old and new evidence ID and hash**; writing function or job; then any later fields read (evidence ID and hash read, field, job or manifest, route, start and finish times, mapping or module pin, recheck reason or receipt). A recheck that reused prior output is marked as **reuse**, not as a fresh read | S2-Link scores each new URL. A fail goes on the register; a pass is a retained correction, not a gain. The fresh-read owner gets exact per-receipt facts | COORD-S1 20:14; widened 00:12 on 16 Dec |
| B1 | Rebind register | 1033 non-Canberra courses (`B1`) | Every stored own-host copy captured on or after 1 Jan 2026 that prints the code, in the flat shape (this is S2L-X2 item 4); plus the current bound URL and `active_lock` | Score every register course. A PASS becomes a proposed binding with its hash | 18:52 |
| C1 | Provisional general-field cases | 38 courses (`C1`) | Current bound URL and evidence ID | Confirm "acquisition", or move the case to "binding" | 20:12 |
| D1 | One-short link cases | 5 courses (`D1`) | Current lock status, link state, and any new stored own-host copy printing the code | Release check for the five link-only courses | 19:32 |

**Not requested:**
- Retired courses (run `93dd62bd`; S2-L1 Decision E and S1-Build R5 lists): never rebound, read or captured (R8). The key file excludes them.
- Canberra (12): its rebinds are S1-Build's.
- Wollongong targets for capture: withdrawn (S3-Build-Acquisition #2630).
- Any capture or paid fetch: the Firecrawl reserve is reached.

**What S2-Link does when it lands:**
1. It runs `score_rebind.py` on A1, then B1, then D1. Each PASS is published as a proposed binding, with the evidence ID and sha256.
2. It answers A2–A4 in its outbox.
3. It re-runs `fb92_triage.py` with C1.
4. Nothing is written to the platform. Applying any binding stays with the governed link route.
