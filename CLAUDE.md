# Working rules for this repository (coursefinder-admin)

## RULE 0: Code or configuration (Platform Admin, 8 Dec 2026 21:52 AEDT). Overrides every other rule in this file.

1. **A pull request is only for UI or generic engine work.**
   - UI: Admin, Portal and other screens.
   - Generic engine: dispatch, the D74 check machinery, writing, read-back, Layer 4, publishing, and the reader container's general routes.
   - The Platform Admin approves each Pilot pull request **by name, in writing, before it is opened**. No approval, no branch, no pull request.
2. **Data admission is never a pull request.** Everything about a university, a course or a field is a row in the database, changed live through the existing service routes and never through a migration or code. That includes:
   - adapters (`pipeline.uni_adapter_mapping_versions`);
   - reader rules (`pipeline.reader_rules`, set with `security.reader_rule_set_v1`: patterns, word lists, year sources, band detail, period phrases, table layouts);
   - calendars, English policies and fee schedules;
   - captured pages and their evidence;
   - Layer 4 decisions.
   **Readers, adapters and plugins are these rule sets, not code.**
3. **GOLD1:** the engine is built. University work is configuration, done the same hour.
   **GOLD2:** every value comes from the university's own stored document.
   - Match a course by its CRICOS code, then by the university's own course code, then by its exact unique title. A partial title goes to Layer 4.
   - Capture pages only from the university's own website.
4. **If configuration cannot express a case** (no rule key exists for it), write it as one line to the Platform Admin and stop. Write no code. Open no branch or pull request. The value stays unwritten: a gap is better than a wrong value.
5. **Never put a catalogue value into engine code or a migration.** That means no university name, URL, course code, word list, pattern, amount, date or period phrase.
6. **What this rule overrides:**
   - "Immediate Live Activation" applies to configuration only. A reported data fix ships as configuration, never as a pull request.
   - "Merging is automatic" applies only to Pilot pull requests the Platform Admin has approved, and to admin-repository records.
   - "AER v2 readers are pre-authorised" means AER v2 *mappings and rule rows* only. Reader code is not pre-authorised.
   - "Migration pre-flight" and "live dry run" apply only to an approved engine or UI pull request.
7. **Built for many countries (Platform Admin, 8 Dec 2026 22:11 AEDT).** No rule in engine code is specific to a country, university or course. Everything country-, university- or course-related is configuration. The engine holds only how to read (readers, adapters and plugins as general routes) and how it works with the other layers of the platform.
8. **One admittance flow for every case (Platform Admin, 9 Dec 2026 14:05 AEDT).** Exceptions go through the same flow as everything else: the university's own page stored as evidence, the reader its settings name, the GOLD2 match, the validator, then one recorded outcome (admitted, held in Layer 4, absent on the page, not offered through a Layer 4 item, or not for international students read from the university's own international page). Registers and sheets only mirror those outcomes; no status is set by hand.

This repository is the live single source of truth for StudySearch (formerly CourseFinder). The code is in `msinghbs-ai/Coursefinder-Pilot`; its `CLAUDE.md` holds the engineering rules (G1 to G4, housekeeping, cron dispatchers).

**Start with `docs/CURRENT-STATE.md`, then `docs/README.md` and `PROJECT_INSTRUCTIONS.md`.**

- **Two repositories, one source of truth (Platform Admin, 16 Nov 2026 09:20; mirrored from Pilot `CLAUDE.md`).** Pilot is code: migrations, edge functions, the frontend, scripts, tests and their fixtures, and documents a script generates and a spec guards. Everything a person or a new session reads is here.
  - Paste files go to `docs/paste/`; audits and scope documents to `docs/platform/` (UI audits to `docs/platform/ui-audit/`); runbooks beside the existing ones in `docs/platform/`. None of these is committed to Pilot from 16 Nov 2026.
  - Existing files (paste split, 18 Nov 2026, Pilot #1248): Pilot has no `docs/paste/` folder. The paste files a Pilot spec, database fixture, workflow trigger or evidence classifier reads are byte-for-byte test fixtures in Pilot `tests/fixtures/paste/` (Pilot spec `s616`); every other paste file is here only. `docs/paste/README.md` lists every pending paste file with its md5, and names the two pending files that also have a Pilot fixture copy.
  - Every version bump, migration, or UI or scheduler change updates and merges its documents here in the same release cycle: the design document, the SOP mirror (`docs/sops/`), `docs/UI-MAP.md`, the paste file if there is one, the test register (`docs/platform/TEST-REGISTER.md`), the component register, and `docs/CURRENT-STATE.md`. A release is not finished until that PR is merged and read back.
  - A new session starts from `docs/CURRENT-STATE.md` and the live system, not from chat history.
- **UI map and screen help (Platform Admin, 16 Nov 2026 09:04).** `docs/UI-MAP.md` is generated in Pilot (`node scripts/ui-map.mjs --mirror <this repository>`) and never edited by hand. A PR that moves, renames or folds UI controls updates the inline screen help text and regenerates the map in the same release.
- Generated documents here (`docs/UI-MAP.md`, `docs/platform/TEST-REGISTER.md`, `docs/sops/`) are replaced by their generator, never edited.
- **Merging is automatic; never ask a person to merge or clean up (Platform Admin, 20 Nov 2026 17:00; s880; mirrored from Pilot `CLAUDE.md`).** Never stop and ask the user to merge a pull request or delete a branch.
  - **This repository first.** Merge the `coursefinder-admin` pull request before the Pilot one. Try `gh pr merge <n> --auto --squash --delete-branch`; when the session proxy refuses it (`HTTP 403`, GraphQL is blocked, and GitHub's own auto-merge is off in both repositories), add the `automerge` label instead (`gh pr edit <n> --add-label automerge`, or by REST `gh api repos/<owner>/<repo>/issues/<n>/labels -f "labels[]=automerge"`). Poll `gh pr view <n> --json state` (by REST `gh api repos/<owner>/<repo>/pulls/<n> --jq .merged`) until it is `MERGED` before touching Pilot.
  - **Then Pilot**, the same way, and wait until it is `MERGED` before the post-merge live checks and the Drive `Monitoring` sync.
  - **What the label does** (`.github/workflows/auto-merge.yml` and `scripts/ci/auto-merge.sh`, the script byte for byte the same in both repositories): once the pull request is mergeable and every check is green, it is squash-merged and its branch deleted; a failing check or a conflict stops the wait with a comment. Here the script then starts `Security gates` (a `GITHUB_TOKEN` merge does not start push workflows); in Pilot it also starts `Deploy on merge`, `Deployed UAT` and `Release Currentness Deployed`.
  - **Probe branches.** Never leave a throwaway branch behind. Pilot's Auto-merge workflow deletes `…-probe` and `…-diag` branches after their dry run and sweeps idle `…-probe` branches; delete any other throwaway branch yourself when you are done with it.
- Do not create duplicate "current", "final" or "latest" copies of a document; `docs/README.md` names the current one.
- The Supabase project is `fxcwkweaxjtknorudmwp`. The organisation's `coursefinder-demo` project is unrelated and is never targeted.

### Standing Mandate: Immediate Live Activation (No Unrequested Shadow or Future Deferrals)

Platform Admin, 21 Nov 2026 10:07 AEDT. Non-negotiable; it applies to every change in both repositories.

1. **Reported Bugs & Verified Fixes Ship Live Immediately:** Every reported bug fix, UI/filter fix, parser fix, or verified deterministic admission rule MUST take effect **immediately upon deploy** in the same PR.
2. **Zero Unrequested Shadow Soaks or Delayed Cutovers:** NEVER place a bug fix or verified admission rule into shadow-only mode, behind an off-by-default flag, or on a 24-hour / next-day cutover timer unless the user explicitly instructs a shadow period first.
3. **No Assumed Future Work:** NEVER defer a reported fix to "tomorrow", "a future lane", or "a follow-up PR" without explicit user confirmation. Either ship and activate the complete fix immediately in the current PR, or—if a hard guardrail conflict exists—ask the user for an immediate decision before writing deferred code.

### Standing Rule: Dynamic Database-Driven Lookups (No Static Lists or Cut Subsets)

Platform Admin, 21 Nov 2026 11:55 AEDT (S1-Dynamic-Lookups, s930). It applies to every change in both repositories.

1. **Every dropdown, filter option, pill set and picker reads the live database.** Providers, destination and source countries, study levels, campuses, qualifications, grade scales, English tests and bands, and currencies come from the `ref` tables and the live rows (active and Layer 4 pending), never from a list written into the code.
2. **No inner-joined or cut subsets.** A provider list holds every active provider (and any provider with rows of the kind shown), whatever it already has admitted. A list is never cut by an unordered `limit`; a long list is searched or paged on the server.
3. **Rolling years.** Intake-year lists and year-rollover rules use the current year (Melbourne time) to the setting `lookups.intake_years_ahead`, beside the years the data holds. No year is written into a filter or a rule.
4. **Shared source.** Screens read `public.admin_lookups_v1` through `src/lib/lookups.js` (`useLookups`), or the screen's own server read; coverage figures in the guide are read live, never typed. Guard: `tests/uat/cf-247-s930-dynamic-lookups-contract.spec.mjs`.

### Standing Rule: Self-Sustaining API & Key Governance (Independent Keys per Consumer and Version)

Platform Admin, 21 Nov 2026 13:11 AEDT (S1-RM-Design, s935). It applies to every change in both repositories.

1. **One key per (consumer, API version).** Every new API version, consumer endpoint, or key issue or rotation uses its own key, scoped to one consumer and one version. A key is never shared across versions or consumers. A new version signs in with `pipeline.api_key_auth_v1(platform, version, hash)` and logs with `pipeline.api_request_log_v1`, so its calls carry its own version and key.
2. **Registered in the database, shown with no screen change.** A new version is a row in `pipeline.api_versions` (platform, version, endpoint, key store, frozen), and its keys are rows in its key store (`private.api_keys`). Settings › API usage reads `public.admin_api_usage` › `versions` (`security.api_usage_versions_v1`): every version, each key's status (Active, Rotating / Grace, Not issued, Revoked), its masked prefix, created, rotated and last-used dates, and live 24 h / 7 d / 30 d usage (calls, 2xx, 4xx, 5xx, error rate, 95th-percentile time). A version or key the register does not name yet is listed too, marked "not registered". No version, key or count is written into the screen.
3. **Rotation without disruption.** Keys rotate with a dual-key overlap (`api.key_rotate_overlap_hours`): the new key is shown once; the old key keeps working as the previous key until the overlap ends. A new version's key starts "Not issued". Where a consumer already calls that version with an earlier version's key, that key works as its previous key for `api.new_key_bridge_days`, until the new key is issued.
4. **Guard.** `security.api_usage_coverage_v1()` lists any active registered version or key the read path misses; each change that adds one checks that it is empty. `tests/uat/cf-247-s935-api-usage-versions-keys-contract.spec.mjs` fails the build otherwise. A frozen version (G3) keeps its own sign-in; it is registered and shown, never changed.

### Standing Rule: Attributed Public Rankings (THE, ARWU and QS)

Platform Admin, 22 Nov 2026 09:22 AEDT (IR-005, RM1J): "We can attribute and use both Times Higher Education (THE) and QS World University Rankings directly. Do NOT gate them behind a manual publisher file upload or a terms = restricted hold." Amended 22 Nov 2026 14:22 (IR-011): QS stays on the annual file upload, and ARWU is the third ranking.

- **How each ranking arrives:**

  | Ranking | How it arrives |
  |---|---|
  | THE World University Rankings | Automated Layer 1 reader of the public ranking JSON (`ranking-layer1-etl`) |
  | ARWU (Academic Ranking of World Universities, ShanghaiRanking) | Automated Layer 1 reader of the public ShanghaiRanking ranking API |
  | QS World University Rankings | Annual file upload in Administration › Sources & Imports (Rankings & statistics › Datasets › Ranking imports) |

- The automated readers use a plain HTTP GET. robots.txt and its crawl-delay are honoured. No Firecrawl, browser automation or AI is used, so the spend is $0.
- QS's public endpoint answers the platform with a bot challenge. It is never read automatically. No proxy, alternative route or challenge bypass is ever used for it, or for any other site.
- **Publishing:**
  - Each edition is published with its attribution (`ranking.editions.licensing_note`) and its source page. No `terms = restricted` hold or draft step is needed.
  - An edition read by a reader is held while it loads and published live as soon as it is complete. An uploaded file is applied when it is checked.
  - The Platform Admin publishes an edition, or unpublishes it to roll back, with a reason, on Rankings & statistics › Datasets › Ranking editions (`public.admin_ranking_editions_v1`, logged in `ranking.edition_status_changes`).
- **Matching:** institutions are matched to providers deterministically:
  1. accepted mappings;
  2. ranking aliases;
  3. the normalised name with its country;
  4. one part of the provider's register name ("A/B", "X, including Y"; a leading "The" and a trailing country are ignored), with exactly one provider matching.

  Rows that still match no provider are listed for review and never fail the run.
- A challenge page is reported and never bypassed. The edition already held stays live.

### Standing Rule: Migration Pre-flight Before Any Push (s980)

Platform Admin, 23 Nov 2026 08:47 AEDT (S2-Build). It applies to every session in both repositories.

1. **Pre-flight before pushing.** Never push a branch that adds or changes a migration until `node scripts/ci/migration-preflight.mjs --base origin/main` passes locally (the hook `.githooks/pre-push` runs it; turn it on once per clone with `git config core.hooksPath .githooks`). It checks the name, a version strictly above every migration on main, the `Replaces:` and `Retires:` lines, and that the file can run inside one transaction.
2. **Rehearse, then open the pull request.** Read the live head, and rehearse a new migration with the hand-started rolled-back run (`workflow_dispatch`, job `rehearsal`) before labelling its pull request `live-dry-run`. The rehearsal runs the same pre-flight against the live migration head. It reports a failure as a warning and in its summary, and never fails the run, so a rehearsal or read-back typo sends no failed-run notice. A read-back probe that errors prints `PROBE-ERROR` and does not fail a migration that passed.
3. **The gate stays strict and scoped.** The `dry-run` job runs only for pull requests to `main` that add `supabase/migrations/*.sql` and carry the `live-dry-run` label (there is no push trigger). It fails on any pre-flight or dry-run failure, and auto-merge counts only this check. Guard: `tests/uat/cf-247-s980-migration-preflight-contract.spec.mjs`.

### Standing Authority Charter: Gate Upgrades (Exception-Only Escalation)

Platform Admin, 23 Nov 2026 18:52 AEDT. It applies to every lane in both repositories, and replaces per-batch and micro-spend sign-offs. Design detail: admin `docs/platform/2026-11-23-file-driven-continuous-delivery-design.md` section 10.

1. **AER v2 readers are pre-authorised (Decision 276 clarified).**
   - AER v1 stays frozen.
   - Every AER v2 proven-structure source (`PDF_TABLE` cell-grid matchers, `HTML_TABLE`, `HTML_ACCORDION`) is permanently pre-authorised.
   - So are deterministic degree-abbreviation expansions: `B` → Bachelor, `M` → Master, `Hons` → Honours, `GradDip` → Graduate Diploma.
   - A course matched through an expanded title goes to Layer 4 for a person. It is never admitted by the machine.
   - Lanes do not ask per batch.
2. **Two-tier fetch; limits are settings (amended by D51 and D52, 5 Dec 2026).**
   - **Tier 1 fetch, $0, always authorised.** Use the stored artifact first. Then make a $0 plain-HTTP direct read of a page with no stored copy. This retires the 3 Nov 2026 stored-first block for $0 HTTP reads. robots.txt and site policies still apply, and a challenge page is never bypassed.
   - **Tier 2 paid fetch and AI, no spend gate on pilot and on-demand work (D51, D52, Platform Admin 5 Dec 2026 12:32 and 12:53).** Pilot lanes and on-demand jobs run paid Firecrawl fetches, crawls, container jobs and AI reads without asking, at any size. The only limits are the settings on Settings › Toolsets & limits (switches, daily limits, crawl size), which the Platform Admin or Coordination change at any time with a reason; spend is reported, not pre-approved.
   - A limit that stops work is a setting, raised on Settings at once. It is never a pull request, a release, a paste file or a wait (D52).
3. **Downstream work is enqueued automatically.**
   - When `S2-CF` admits an official course URL, the Descriptions, AER, Intakes and Scholarships items for that course are enqueued in the same change.
   - The same applies when `S2-CF` saves a snapshot to `aer-artifacts/<provider>/`.
   - No course sits unqueued as an orphan.
4. **Intake Rule B is global, and international courses inherit the calendar.**
   - Rule B (the stated month equals the calendar start month) is permanent for every provider. A day is never inferred from a month.
   - A university's official International Academic Calendar dates apply to its international courses, even when a course page does not say "international".
5. **Escalation is by exception only.**
   - Never pause mid-loop to ask the Platform Admin for a batch approval.
   - Halt and escalate, as `HELD:<reason>` in the 08:00 AEDT `docs/monitoring/DAILY-EXECUTIVE-STATUS.md`, only when a change would:
     - (a) touch the frozen G3 v2 surface (75 functions / 48 relations);
     - (b) touch the 7,585 manual locks;
     - (c) take active cron jobs above 140;
     - (d) (retired by D51/D52: spend is not an escalation; limits are settings);
     - (e) delete or withdraw live admitted records in bulk without replacements.
   - Every other rule in this file still applies: G1 to G4, the single-writer domains, Layer 4 human decisions, no drop or delete by an applied migration, and live dry runs.

### Standing Rule: Continuous Delivery Master Plan (Read at Start, Update Before Parking)

Platform Admin, 21 Nov 2026 21:15 AEDT (S1-API-Frontend-Delivery). It applies to every session in both repositories.

1. **Read it at start.** Every session reads `docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md` in `coursefinder-admin` after `docs/CURRENT-STATE.md`, finds its lane, and keeps to that lane's touch boundaries. A session not named in the plan asks the Platform Admin which lane it is in before changing anything.
2. **Follow its order.** Work the lane's items in the order the plan gives. Work found for another lane is written into the plan for that lane, not done.
3. **Update it before parking.** Before parking, the session updates its lane's status table and adds a line to the plan's status log, in the same admin pull request that records the release, then refreshes the Google Drive copy (`M3 / CONTINUOUS-DELIVERY-MASTER-PLAN.md`). The repository file is the source of truth; the Drive copy is a mirror.
