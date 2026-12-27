# StudySearch Admin

**What it is:** the new Admin, started 4 December beside the old one. Pilot `admin/`, Worker `studysearch-admin`. It opens for Curator and above.

**What it becomes:** the one Admin, for stakeholders and platform admins.

**Its 39 screens today** ([screens.csv](screens.csv)): 19 work, 4 are built but do not work, 13 only link to the CourseFinder Admin, 3 have nothing behind them.

| Built, not working | Why (checked live) |
|---|---|
| Universities & mappings | The list reads `admin_mapping_overview_v1`, which is not in the database |
| Jobs, burst & spend | Reads `admin_jobs_overview_v1`, which is not in the database |
| Requests inbox | Reads `admin_inbox_v1`, which is not in the database |
| Users & roles | The user service `admin-user-management` accepts only the CourseFinder Admin's address |

Sign-in & email is affected by the last one too: its copy and test buttons use the same service. Invitations also bring people to the CourseFinder Admin, Counsellors included.

**What is out of date:** the menu and names are from 4 to 9 December. They still say "Layer 4 inbox", "Universities & mappings" and "Autonomy", and Data delivery, Platform health and the Reader workbench are missing. The new menu is in [target-menu.md](target-menu.md).

## Code layout to move to (Pilot `admin/`)
```
admin/src/
├── app/            sign-in, menu, access, themes
├── lib/            calls to the database, formats, personal settings
├── components/     shared parts of a screen
└── modules/        one folder per menu group
    ├── home/  catalogue/  sources/  readers/  admission/
    └── operations/  portal/  access/  settings/  guides/
shared/             parts both Admins draw until the old one closes
```
A page is carried over by moving its component to `shared/` and drawing it from both Admins. It is not rewritten, so nothing is lost or done twice.

**Mock-ups already made:** "StudySearch Admin v2.0 mockups" (6 Dec) and the v7.4.3 Admin mock-ups in `../../coord-s1/2026-12-19/mockups/`.

Checked 28 Dec 2026, 07:21 AEDT against Pilot main `3509b3913`, the live database and the deployed user service. Not checked: the screens signed in.
Signed: COORD-S1
