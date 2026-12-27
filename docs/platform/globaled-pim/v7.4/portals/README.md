# The three portals (v7.4.3)

Platform Admin, 28 Dec 2026, 06:56 AEDT: "I have worked 3 portals, ine is coursefidner admin ui, studysearch portal ui and studysearch admin ui. Verify what do you know about them and prepare file structure and artifact for them based on 7.4.3. Eventually I would merge coursefinder admin ui into studyseach admin ui for stakeholder and platform admins and ss portal ui for counsellor and subagents."

**Where it ends:** two portals. **StudySearch Admin** for stakeholders and platform admins (the CourseFinder Admin merges into it). **StudySearch Portal** for counsellors and subagents.

| | CourseFinder Admin | StudySearch Admin | StudySearch Portal |
|---|---|---|---|
| Used by today | Admin staff. A Counsellor who signs in here gets a small separate counsellor app | Curator and above | Viewers, Counsellors and above |
| Ends as | Merged into StudySearch Admin, then closed | The one Admin | The one Portal |
| Code (Pilot repository) | `src/` | `admin/` | `portal/` |
| Cloudflare Worker | `coursefinder-pilot` | `studysearch-admin` | `studysearch-portal` |
| Size | 23 pages, 59 tabs, about 35,900 lines | 39 screens listed, 19 work, about 5,200 lines | 7 menu items, about 4,800 lines |
| Last code change | 24 Dec 2026 | 14 Dec 2026 | 16 Dec 2026 |
| Follows the v7.4.3 menu | Yes, since 19 Dec | No, still the 4 to 9 Dec design | Not needed |
| Folder | [coursefinder-admin-ui](coursefinder-admin-ui/README.md) | [studysearch-admin-ui](studysearch-admin-ui/README.md) | [studysearch-portal-ui](studysearch-portal-ui/README.md) |

All three use one sign-in and one database. The database checks the role on every call.

## Files
```
portals/
├── README.md                      this page
├── coursefinder-admin-ui/
│   ├── README.md                  what it is and what happens to it
│   ├── screens.csv                59 tabs and where each one goes
│   └── files.csv                  every code file and its use
├── studysearch-admin-ui/
│   ├── README.md                  what works, what does not, and why
│   ├── screens.csv                39 screens and what each becomes
│   ├── files.csv                  every code file and its use
│   └── target-menu.md             the merged menu, by v7.4.3 module
├── studysearch-portal-ui/
│   ├── README.md                  counsellors and subagents
│   ├── screens.csv                screens, who sees them, what is missing
│   └── files.csv                  every code file and its use
├── behind-the-portals/
│   └── files.csv                  background workers, page reader, database, build and test jobs
└── merge/
    └── README.md                  the order of the merge and how each page closes
```
## The code files (Platform Admin, 07:26: "elaborate the file structure separately with actual files name")
Each `files.csv` gives the real file name in the Pilot repository, its use, the screen it appears on, its v7.4.3 module, its operation, the database functions it calls and where it goes in the merge.

| List | Entries |
|---|---|
| [CourseFinder Admin](coursefinder-admin-ui/files.csv) | 320 files |
| [StudySearch Admin](studysearch-admin-ui/files.csv) | 67 files |
| [StudySearch Portal](studysearch-portal-ui/files.csv) | 65 files |
| [Behind the portals](behind-the-portals/files.csv) | 200 files and folders |

Found while listing them:
- **Not used by any screen:** `src/EnrichPlan.jsx`, `src/lib/l4-preservation-map.js`, `src/m2-3-intelligence-entry.jsx`, `src/layer4-mass-operations-entry.jsx`, `src/layer4-mass-operations.css`, `src/m2-3-intelligence.css`, `src/provider-description-run.css`. Removal goes to the Platform Admin as one list.
- **A second counsellor app** sits in the CourseFinder Admin (`src/ui-v1/CounsellorApp.jsx`). It repeats the Portal, except for its "Report an issue" form, which should move to the Portal.
- **28 `supabase/functions/layer1-ca-…` folders** each hold code for one Canadian list. RULE 0 §7 wants settings in `layer1-declarative-runner/` instead.

**One home:** these files say where the three portals stand. The generated screen map stays `docs/UI-MAP.md`; the Portal's build history stays `docs/platform/STUDYSEARCH-PORTAL-BUILD-DOCUMENT.md`; the branch and subagent design stays `docs/platform/2026-11-30-portal-admin-config-branch-operations-design.md`.

Checked 28 Dec 2026, 07:21 AEDT against Pilot main `3509b3913`, the live database and the deployed user service. Not checked: the screens signed in.
Signed: COORD-S1
