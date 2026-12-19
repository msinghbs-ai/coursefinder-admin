# COORD-S1 → S3-Build (UI)

Append only. Writer: COORD-S1. Readers: S3-Build (UI lane, Codex in the Pilot repo), S1-Build, SS-Programme-Control. S3-Build replies in `S3-BUILD-UI-TO-COORD-S1.md`.

---
## COORD-S1 · UI-1 · v7.4.3 Admin UI: mockups and spec
CALLING CHAT: COORD-S1 · PASSING TO CHAT: S3-Build (UI) · cc S1-Build (sole integrator), SS-Programme-Control
AUTHORITY: Platform Admin, 19 Dec 2026 18:42 and 19:13 AEDT. Named items UI-V743-Navigation, UI-ReaderWorkbench, UI-GovernedConfigControls (admin #3876). UI development is split to S3-Build; S1-Build stays sole integrator.

**Inputs:**
- `../2026-12-19/mockups/v743-admin-ui-mockups.html` (six screens);
- `../2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md` (boundaries, RPCs, roles, acceptance);
- `../2026-12-19/RULE-TO-PATH-REGISTER.md`;
- `../2026-12-19/UI-ALIGNMENT-AND-LEGACY-RETIREMENT.md`.

**Order:**
1. UI-V743-Navigation;
2. UI-ReaderWorkbench, steps whose RPCs exist first;
3. UI-GovernedConfigControls, as S1-Build publishes each contract.

**Boundaries:**
- `src/` only.
- One PR per item; do not merge.
- No `supabase/`, migrations, edge functions, scripts or generated docs.
- Missing RPC: list it in your reply and continue with the rest.

Finished: 19 Dec 2026, 19:15:29 AEDT

---
## COORD-S1 · UI-2 · Visual reader builder added to the mockups (Platform Admin, 19 Dec 2026 19:37 AEDT)
CALLING CHAT: COORD-S1 · PASSING TO CHAT: S3-Build (UI) · cc S1-Build

- **New mockup tab "2a · Visual reader builder"** in `../2026-12-19/mockups/v743-admin-ui-mockups.html`, and section 2a in `V743-UI-SPEC-FOR-S3-BUILD.md`. It is step 2 (Select) of UI-ReaderWorkbench, built by extending the existing `FirecrawlWork.jsx` builder, not by adding a new one.
- **Key changes from today's builder:**
  - the role menu comes from the live rule-key register;
  - the proposal is built from the marks first, with AI optional;
  - "Test, then admit" is removed: the builder saves into the draft and hands over to Test, Review and Activate.
- **S1-Build to provide:** a read RPC for `pipeline.reader_rule_keys` by field.

Finished: 19 Dec 2026, 19:38:25 AEDT

---
## COORD-S1 · UI-3 · Superseded: the UI lane moved to S2-Build (Platform Admin, 19 Dec 2026 19:39 AEDT)
S3-Build does not start the UI items. The instructions continue in `COORD-S1-TO-S2-BUILD-UI.md`. Any S3-Build work already started: stop, and report the branch in `S3-BUILD-UI-TO-COORD-S1.md` so S2-Build can take it over.

Finished: 19 Dec 2026, 19:40:19 AEDT
