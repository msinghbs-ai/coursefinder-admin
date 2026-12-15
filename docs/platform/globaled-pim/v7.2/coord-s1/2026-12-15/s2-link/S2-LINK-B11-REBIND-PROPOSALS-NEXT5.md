# S2-Link B11 · rebind proposals by provider (next five of the register)

PC-V74-PARALLEL-01 · records only · built from `S2-LINK-REBIND-REGISTER.csv` (660 courses) and the link, fee and intake addresses in the 15 Dec planning pack (`v7.4/evidence/au-dispatch/2026-12-15/`, commit `8986c5f`). **No capture, fetch or write.**
- **The binding rule and the three dependencies are as in B10:**
  1. a live route;
  2. stored copies;
  3. a fresh fields read after a rebind.
- **Where to get the address (L4):** a site map or stored link first, a built address only as the last resort.
- **Target shapes** are those already present in the pack for the same provider. Counts in brackets are pack occurrences.

| Provider | Courses | Current link pattern | Fault | Target shape (evidence) | Positive test | Negative tests |
|---|---:|---|---|---|---|---|
| ACU | 29 | `acu.edu.au/handbook/handbook-2023…2025/…` (20); 9 read from another variant | Earlier handbook editions; variant pages (double degree, generic MPhil or PhD, Foundation) | `acu.edu.au/course/<slug>` (pack: `acu.edu.au/course/master-of-philosophy` ×4) printing the course's own CRICOS | A stored `/course/<slug>` copy with exactly the course's code | A `handbook-20xx` copy for 2027 fields. A generic research page printing several codes is evidence for nothing |
| ANU | 28 | `programsandcourses.anu.edu.au/<2021…2026>/program/<code>` (22); 4 faculty marketing pages (`cass.`, `cbe.`, `asiapacific.`, `bellschool.`) | Earlier or 2026 editions; non-course pages | The undated current `programsandcourses.anu.edu.au/program/<code>` (S2-Fee: `dpubp`, `denvi`), or the 2027 edition once published and stored | A stored copy printing the code with the international view | Any faculty marketing page; a year before 2027 for 2027 fields |
| Melbourne | 166 (24 + 142 added 19:1x from S2-Calendar batch 3) | `handbook.unimelb.edu.au/2026/courses/<code>` (21 + 138); 4 read from another variant's page (e.g. Master of Medicine read from the MPhil page); 3 Study Abroad fee pages | 2026 handbook edition for 2027 fields | `study.unimelb.edu.au/find/courses/{graduate,undergraduate,honours}/<slug>` (pack: 318 + 51 + 17) printing the CRICOS | A stored `find/courses` copy with the code | A Master's page for a Graduate Certificate or Diploma (E16, NEG-3). The 3 Study Abroad pages **stay** (programme page) |
| Macquarie | 23 | `coursehandbook.mq.edu.au/2026/courses/<code>` (14), `handbook.mq.edu.au/2019/…` (4) | 2026 or 2019 handbook | `mq.edu.au/study/find-a-course/courses/<slug>` (pack: 26) printing the CRICOS | A stored copy with the code | A 2019 handbook. A page with no code or an inexact title (021498F, NEG-5). **The 2 manual removal locks (021498F, 092682G) stay untouched** |
| SCU | 24 | `handbook.scu.edu.au/study/courses/<slug>/2024` (22); 2 articulation pages (in the 4-link decision) | 2024 handbook; non-course pages | `scu.edu.au/study/courses/<slug>-<id>` (pack: e.g. `bachelor-of-business-3007255` ×5) printing the CRICOS | A stored copy with the code | `bluelotus.edu.au` pathway pages (X1: not SCU's own host); the 2024 handbook |
| Federation (S2-Calendar batch 11) | 2 | 114809M General English bound to `federation.edu.au/units/<unit>`. 119294D Doctor of Philosophy read from another variant (`courses/dso0-doctor-of-philosophy`) | A unit (subject) page, not a course page; a variant page | Federation's own course page printing exactly the course's CRICOS | A stored copy with the code | A unit page never proves a course; a variant's page never proves a sibling (GOLD2) |

B10 and B11 together cover the providers holding **543 of the 660** register courses (UNSW, UWA, WSU, Monash, Flinders, CDU, ACU, ANU, Melbourne, Macquarie, SCU, plus the 2 Federation batch 11 courses).
