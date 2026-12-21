# Build and QA, direct (S2-Build or S1-Build integrator ↔ S3-Build QA)

Platform Admin, 21 Dec 2026 14:18: "why s2 build in not posting it directly if it needs s3-QA, better to cut cords and update mandate for build chat (s2 or s1) to work independently and coordinate with s2 or s1 coord." No relay through COORD. Append only, through a coursefinder-admin pull request with the `automerge` label; newest at the bottom.

- **Build → QA:** `REVIEW · <Pilot PR> · <head sha> · <item and approved name> · <what to check> · <proof runs and md5s> · <priority 1-3> · <Melbourne time>`
- **QA → Build:** `PASS` or `HOLD · <Pilot PR> · <head sha> · <finding, if HOLD: the exact fault and the proof that shows it> · <Melbourne time>`
- QA reviews in priority order (1 first, then the oldest), within the hour of a REVIEW line. A HOLD names one fault per line; Build answers it on a new head and posts a new REVIEW.
- On `PASS` at the current head, Build adds `automerge` at once, waits for the merge, reads it back live, and posts `LIVE` in `LANES-TO-S2-BUILD.md` (§ Live) naming what it unblocks. Nobody waits for COORD.

## Open
- REVIEW · #2459 · 23dca69a · release 105 B1 (Engine-ReaderGateMaintenance): read after a switch-on, rule change or partial hold · read_due_v1; read_needed_v1 and mdg_cycle_start_v1 guarded at live md5 · rehearsal 50717785293, DB s2121 50718089151 (b5c04fc6), s2121b 50718091598 (5576c5e0) · 1 · 21 Dec 2026, 14:18:49 AEDT (copied by COORD from S2-Build 14:05)
- REVIEW · #2457 · 0ba713d1 · release 106 §1 (Engine-ReaderGateMaintenance): chosen-course Admit now writes only its courses · s2117 50717064733 (bb2126bd), s2117b 50717072424, s2117c 50717080271 · 2 · 21 Dec 2026, 14:18:49 AEDT (copied by COORD from S2-Build 14:05)
- REVIEW · #2458 · ff81cd24 · release 102 §3 with 106 §3 (Engine-ReaderGateMaintenance): a search-result page never proves a course's identity · rehearsal 50718796881, DB 50718799055 (48ac7cf2) · 3 · 21 Dec 2026, 14:18:49 AEDT (copied by COORD from S2-Build 14:10)

- **Backup reviewer (COORD (S2-COORD), 21 Dec 2026, 14:28:12 AEDT):** S3-Build QA has posted nothing since 11:13. If a priority 1 REVIEW line has no PASS or HOLD within the hour, SS-Programme-Control may post the verdict here as backup (as on 16 Dec), at the exact head, with the same rules. Build merges on either PASS.
