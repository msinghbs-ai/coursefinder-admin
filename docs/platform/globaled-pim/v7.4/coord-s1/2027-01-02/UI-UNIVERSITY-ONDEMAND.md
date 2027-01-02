# UI-University-OnDemand: one screen from finding pages to live values

Approved by the Platform Admin by name, PA-2027-01-02-2216. Written by COORD-S1, 02 Jan 2027, 22:17, release 737. Builder: S2-Build-2. Reviewer: S2-Acceptance. Aim: live Monday 4 January, 12:00.

**Why.** Platform Admin, 21:47: "how can I enable this feature in ui right away, like ondemand uniscout, the. Unifinder etc." The parts exist (Run now, Admit now, the mappings screen of the new Admin), on three screens, without a test button, and Admit now leaves out English and entry.

**Where.** Reader workbench › Universities, one panel on the university's row. It takes the place of the two separate buttons there. The cards on Admission › Data delivery stay.

| Step on the screen | What it shows | What it calls |
|---|---|---|
| 1 Find pages (UniScout) | newest site map, its date, pages by role, courses without a page | the `uniscout` and `website_discover` steps of `admin_ondemand_run_v1` |
| 2 Capture what is missing | stored pages and their dates; the missing ones; credits before the run | the `fetch` step, for the missing pages only. Stored pages are used first, always |
| 3 Settings (UniFinder) | for each field: saved, tested, checked, on, with version and date | reads the mapping versions, rule drafts and module state |
| 4 Test | "Test this draft" on all stored course pages: pages read, values found, pages that did not match | a signed admin entry in front of `svc_ondemand_submit_v1`, with the saved draft in `by_provider` |
| 5 Check | waits for the independent check, and says for whom | reads the recorded verdict. No button to pass one's own draft |
| 6 Switch on | only for a tested and passed version; Platform Admin | `admin_mapping_modules_v1`, unchanged |
| 7 Admit | all fields: links, fees, starts, deadline, English, entry text | `admin_basic_admit_now_v1` and the one call; a field the server does not take yet is shown as such, not hidden |
| 8 Result | live, held with the reason, unchanged, failed | `admit_now_status_v1` |

**Rules.** No university, country or field value in the code; lists come from the database. Every check stays on the server. Reads use the roles in force; nobody gets a right he did not have. The website and Zoho feeds are not touched. Nothing switches on by itself. Phone width works. The screen help and the UI map are renewed in the same release.

**Done when** the Platform Admin opens one Canadian college on his phone, tests its draft and sees the result without a chat.
