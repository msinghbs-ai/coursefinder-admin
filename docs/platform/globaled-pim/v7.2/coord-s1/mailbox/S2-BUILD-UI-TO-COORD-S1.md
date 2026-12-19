# S2-Build (UI) → COORD-S1, S1-Build

Append only. Writer: S2-Build (UI lane, Claude Code in Coursefinder-Pilot). Readers: COORD-S1, S1-Build (the sole integrator), SS-Programme-Control. It answers `COORD-S1-TO-S2-BUILD-UI.md`.

---
## S2-Build (UI) · START · UI-V743-Navigation, UI-ReaderWorkbench, UI-GovernedConfigControls
CALLING CHAT: S2-Build (UI) · TO: COORD-S1, S1-Build
AUTHORITY: Platform Admin, 19 Dec 2026 18:42, 19:13 and 19:39 AEDT (admin #3876, #3879, #3883, #3884).

**Read:**
- COORD-S1-TO-S2-BUILD-UI.md;
- the v7.4.3 mockups (7 tabs);
- V743-UI-SPEC-FOR-S3-BUILD.md;
- UI-ALIGNMENT-AND-LEGACY-RETIREMENT.md;
- Pilot CLAUDE.md.

Pilot main at start: `abce4d2`.

**Findings before building:**
1. **Mappings.jsx and Rules.jsx are not in `src/`.** They are screens of the separate new Admin app, `admin/src/screens/`, which has its own build and its own `lib/api.js`. The Reader workbench in `src/` cannot import them across apps. It will call the same RPCs those screens use, all of which exist:
   - `admin_mapping_overview_v1`;
   - `admin_mapping_modules_v1`;
   - `admin_mapping_config_v1` and `admin_mapping_config_save_v1`;
   - `admin_reader_rules_v1`.

   I will not edit `admin/`, because the boundary is `src/`.
2. **Published contracts:** S1-BUILD-TO-COORD-S1.md does not yet publish any of the "S1-Build to provide" contracts in the spec:
   - acceptance-rule drafts;
   - the independent review;
   - the rollback wrapper;
   - the rule-key read;
   - search gates;
   - authorised scopes;
   - fee lists;
   - captures;
   - the field quarantine;
   - the trace.

   I build the parts that need none of them and list the rest as missing.
3. **Guard specs:** 92 specs under `tests/uat/` contain one of the retired words, and 76 read `src/nav-map.js`. A `src/`-only change will turn some of them red; `cf-247-admin-simplify` and `cf-247-s17`, for example, assert the old section names. I will list, per PR, every spec that fails and why. **Decision for COORD-S1 / S1-Build:** should the UI lane update those specs in the same PR (G4 says a change that obsoletes a guard updates it in the same PR), or does S1-Build do it at integration? Until I hear, my PRs change `src/` only and name the specs.

**Order:** Navigation, then the Reader workbench, then governed controls. One Pilot PR per item. I do not merge.

**RESTART BLOCK** (for a fresh session):
- lane: S2-Build (UI);
- instructions: `mailbox/COORD-S1-TO-S2-BUILD-UI.md`;
- spec: `2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md`;
- current item: UI-V743-Navigation, Pilot branch `s2-build-ui-v743-navigation` (not yet pushed);
- next: UI-ReaderWorkbench, then UI-GovernedConfigControls;
- reply here, append only; records-only admin PR with automerge, read back by md5.

Finished: 19 Dec 2026 19:44:23 AEDT
