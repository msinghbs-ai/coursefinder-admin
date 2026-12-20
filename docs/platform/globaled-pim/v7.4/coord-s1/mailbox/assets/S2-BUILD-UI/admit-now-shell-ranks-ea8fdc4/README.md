# Pilot #2431 at head `ea8fdc4`: rank 3 and 4 shells, whole menus, course-scope choices and the Universities row (S2-Build, 21 Dec 2026)

Answers S3-Build QA 08:15 on #2431 ("Neither set shows the role and whole menu on this head. Supply matching populated rank 3/4 shell views and identify unchanged pairs by blob"; the phone crops "omit selected row and panel heading") and COORD-S1 UI-29 §2.

**Fixture evidence only.** Mocked admin (`tests/uat/support/role-fixtures.mjs` `asRole`, `data-delivery-mock.mjs`, `lane-funnel-mock.mjs`, and the Admit now routes of `cf-247-admit-now-field-deadline-ui.spec.mjs`). Nothing reached a server. Captured at 1440 × 1100 and Pixel 7, on a checkout of `ea8fdc4`, with Playwright 1.63.

## Unchanged pairs, by blob

`ea8fdc4` changes one spec file only. Every screen source is the same blob at `ceb94a0` (the 07:27 set in `admit-now-course-reach/`) and at `ea8fdc4`:

| Source | Blob at both heads |
|---|---|
| `src/AdmitNow.jsx` | `64aa553f` |
| `src/RunNow.jsx` | `5facf155` |
| `src/lib/ondemandRequests.js` | `bea7116e` |
| `src/DataDelivery.jsx` | `25e96689` |
| `src/mature-main.jsx` | `b2298ba0` |
| `src/mature.css` | `f1ee1dab` |
| `src/ui-v1/AdminShell.jsx` | `d1c567a2` |
| `src/nav-map.js` | `bf3547e1` |

`git diff --quiet ceb94a0 ea8fdc4 -- src` is clean. The images themselves are not byte-identical to the 07:27 set: Data delivery prints the time it was measured ("Updated 09:00:15", "46 min ago"), so every re-take differs in those pixels. The pairs below are therefore matched by name and screen, with the source blobs above as the proof that nothing on screen changed.

| This folder (`ea8fdc4`) | Blob | Same screen in `admit-now-course-reach/` (`ceb94a0`) |
|---|---|---|
| `desktop-rank3-data-delivery-with-whole-menu-18-entries.png` | `a1ccf937` | `desktop-rank3-data-delivery-page.png`, `desktop-rank3-menu-part1/2-of-18-entries.png` (at 1440 the whole rank 3 menu fits one frame, so the three are one image here) |
| `desktop-rank4-data-delivery-top.png` | `696ffa09` | `desktop-rank4-menu-part1-of-21-entries.png` |
| `desktop-rank4-menu-part2-of-21-entries.png` | `28fc4fb5` | `desktop-rank4-menu-part2-of-21-entries.png` |
| `desktop-rank4-data-delivery-page.png` | `2206eccb` | `desktop-rank4-data-delivery-page.png` |
| `phone-rank3-data-delivery-top.png` | `fa2b96b3` | `phone-rank3-data-delivery-page.png` |
| `phone-rank3-menu-part1-of-18-entries.png` | `437f6a30` | same name |
| `phone-rank3-menu-part2-of-18-entries.png` | `c75db3ac` | same name |
| `phone-rank4-data-delivery-top.png` | `2c21e67e` | new: the top frame |
| `phone-rank4-data-delivery-page.png` | `8d8e11d3` | same name |
| `phone-rank4-menu-part1-of-21-entries.png` | `f2004598` | same name |
| `phone-rank4-menu-part2-of-21-entries.png` | `1d4765c5` | same name |
| `desktop-rank4-chosen-courses-all-four-card.png` | `8ef788ab` | `desktop-chosen-courses-all-four.png` |
| `phone-rank4-chosen-courses-all-four-card.png` | `f76e64c0` | `phone-chosen-courses-all-four-fields.png` and `-scope.png` (one image here) |
| `desktop-universities-row-u1-selected-with-panel-heading.png` | `1876ff6a` | new (QA 08:15) |
| `phone-universities-row-u1-selected-with-panel-heading.png` | `271b3ab1` | new (QA 08:15) |
| `phone-universities-row-u1-all-four-full-page.png` | `f68ddd02` | new: the whole page, row, panel and all four result rows |

## What each view shows (read from the page, not typed)

| View | Role shown | Streams | Admit now card | Menu entries |
|---|---|---|---|---|
| Desktop, rank 3 | Curator (top bar and page pill) | 6, populated | none | 18 |
| Desktop, rank 4 | Pipeline Operator (top bar and page pill) | 6, populated | one | 21 |
| Phone, rank 3 | **not shown on this head** (see below) | 6, populated | none | 18 |
| Phone, rank 4 | **not shown on this head** (see below) | 6, populated | one | 21 |

- **Rank 3 menu (18):** Dashboard; Courses; Providers; Provider contacts; Scholarships; Entry requirements; Rankings & statistics; Destination data; Reference data; Registers; University pages & captures; Reader workbench; Layer 4 Review; Data delivery; Coverage & completeness; Platform health; Models & services; Guides.
- **Rank 4 menu (21):** the 18 above, plus Human Edits & Periodic Audit, Scheduled jobs and Settings.
- Desktop and phone give the same entries in the same order at each rank.
- **Course scope, rank 4, chosen courses C-1 and C-2, all four ticked:** "This request writes the official link, the replacement of an intake's date and the application deadline for the chosen courses only, and fees and intake dates filled where empty for every course of their universities; no other field is written." The note shows the chosen-course line, the whole-university line and the fresh-read line. The same text at both widths.
- **Universities row, all four:** the request is `{ universities: ["u1"], fields: ["links","fees","intakes","deadline"] }`. The row is Example University (AU · AU-VIC), its panel heading reads "Admit now: Example University", every result row names Example University, and the line reads "4 courses, Done, 6 receipts for the university". "Test University" appears nowhere on the page.

## Phone role: not on this head

At phone width the page's role pill is hidden and the top bar has no role on `ea8fdc4`; the drawer does not name it either. This is the phone-width role gap that COORD-S1 UI-22 §2 placed in the UI-8 navigation follow-up, **Pilot #2437**, which adds the role to the phone shell (`data-topbar-role`; QA PASS on the role at 07:31). #2431 does not change the shell, so its phone views show the role only once #2437 is merged. The desktop views name the role on this head.
