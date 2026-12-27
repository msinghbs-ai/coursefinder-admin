# CourseFinder Admin

**What it is:** the working Admin, release 2.17.0. Everything the platform does is run and checked here. Pilot `src/`, Worker `coursefinder-pilot`.

**What happens to it:** it merges into StudySearch Admin page by page, then closes. Until a page has moved and been checked, it is changed here and nowhere else.

**Where its 59 tabs stand in StudySearch Admin** ([screens.csv](screens.csv)):

| State | Tabs |
|---|---|
| Works there | 1 |
| Partly there | 8 |
| Built there, not working | 3 |
| Only a link back here | 36 |
| Nothing there yet | 11 |

`works`: built, and what it reads is live. `partly`: some of the old page is there. `broken`: built, but something it needs is missing. `link`: the screen only opens the CourseFinder Admin. `none`: nothing there yet.

**Two things to keep in mind**
- Its menu already follows v7.4.3 (Sources, Readers, Admission). StudySearch Admin takes this menu, not the other way round.
- A Counsellor who signs in here never sees the Admin: they get a second counsellor app (`src/ui-v1/CounsellorApp.jsx`). It repeats the Portal, except for its "Report an issue" form. After the merge Counsellors use the Portal only, the form moves there, and this app goes.

Checked 28 Dec 2026, 07:21 AEDT against Pilot main `3509b3913`, the live database and the deployed user service. Not checked: the screens signed in.
Signed: COORD-S1
