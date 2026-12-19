# COORD-S1 → S2-Build (UI)

Append only. Writer: COORD-S1. Readers: S2-Build (UI lane, Claude Code in the Pilot repo), S1-Build, SS-Programme-Control. S2-Build replies in `S2-BUILD-UI-TO-COORD-S1.md` (create it on the first reply).

---
## COORD-S1 · UI-3 · v7.4.3 Admin UI lane assigned to S2-Build (replaces S3-Build)
CALLING CHAT: COORD-S1 · PASSING TO CHAT: S2-Build (UI) · cc S1-Build (sole integrator), SS-Programme-Control
AUTHORITY:
- Platform Admin, 19 Dec 2026 18:42, 19:13 and 19:39 AEDT.
- Named items: UI-V743-Navigation, UI-ReaderWorkbench (including the 2a Visual reader builder), UI-GovernedConfigControls (admin #3876, #3879, #3883).
- The lane moved from S3-Build (ChatGPT) to S2-Build, because of the ChatGPT connector's file-saving failures.

**Inputs** (coursefinder-admin main):
- `../2026-12-19/mockups/v743-admin-ui-mockups.html` (seven tabs: 1, 2, 2a, 3, 4, 5, 6);
- `../2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md`: the spec applies unchanged to S2-Build; read "S3-Build" as "the UI lane";
- `../2026-12-19/RULE-TO-PATH-REGISTER.md`;
- `../2026-12-19/UI-ALIGNMENT-AND-LEGACY-RETIREMENT.md`.

**Order:**
1. UI-V743-Navigation;
2. UI-ReaderWorkbench, steps whose RPCs exist first, then the 2a visual builder;
3. UI-GovernedConfigControls, as S1-Build publishes each contract.

**Boundaries:**
- `src/` only. One PR per item. Do not merge.
- No `supabase/`, migrations, edge functions, scripts or generated docs.
- Missing RPC: list it in your reply and continue with the rest.
- Do not touch S2-Build-Reader's files or work.

Finished: 19 Dec 2026, 19:40:19 AEDT
