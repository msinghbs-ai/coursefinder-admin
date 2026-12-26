# India and Nepal academic entry: the university's own source pages (COORD-S1, from 24 Dec 2026)

Each university's own page or PDF that states its India and/or Nepal requirement. Captured through Firecrawl on demand (stored evidence). When release 168 is LIVE these addresses are set as the university's `aer` `sources` rule (reader_rule_set_v1) and read by the container AER operations; UniFinder proposes the reading rules from them.

| University | Page | States | Captured |
|---|---|---|---|
| Charles Sturt | sydneymelbourne.csu.edu.au/how-apply/international-students/journey/academic-entry-requirements | India (CBSE and metro state boards, 60% in 4 academic subjects); Nepal (HSEC, 65% average) | stored (crawl 7b6d6408); 16 IN and 3 NP rows proposed, in Layer 4 |
| Monash | www.monash.edu/india/study/monash-application-process | India: CBSE, ISC and four approved state boards, percentage ranges by faculty | 24 Dec |
| Melbourne | study.unimelb.edu.au/connect-with-us/international/india; …/entry-requirements/recognised-international-qualifications | India: CBSE AISSC and CISCE ISC accepted; scores on qualification pages | 24 Dec |
| Deakin | deakin.edu.au/international-students/entry-requirements/previous-study-academic-requirements | Country selector (India, Nepal) | 24 Dec |
| UNE | www.une.edu.au/psc/yr12eq/india; …/nepal | India; Nepal (HSC through HSEB or NEB) | 24 Dec |
| Adelaide | adelaide.edu.au/…/AU_Undergraduate_Admission_By_Country.pdf | Nepal NEB Class XII GPA 2.81 of 4; India | 24 Dec |

Next (hourly runs, one university at a time): Newcastle (country pages), La Trobe, Griffith, QUT (PDFs), James Cook, Southern Cross, Notre Dame, UWA, Murdoch, Edith Cowan, Bond, Torrens, UniSQ, Sunshine Coast; then Nepal for ANU, Sydney, UNSW, UQ, Swinburne, Canberra, Charles Darwin.

## Set as `aer.sources` (COORD-S1, 24 Dec 2026, 22:22 AEDT, after Pilot #2532 LIVE)
| University | Rule id | Addresses set (stored copy) | Not set |
|---|---|---|---|
| Monash | 496 | www.monash.edu/india/study/monash-application-process (2f7a1a67) | |
| UNE | 497 | www.une.edu.au/psc/yr12eq/india (e19b9662), …/nepal (038f1ed7) | |
| Adelaide | 498 | AU_Undergraduate_Admission_By_Country.pdf (69c448a0) | |
| Melbourne | 499 | study.unimelb.edu.au/connect-with-us/international/india (9f121fe9) | recognised-international-qualifications: 404 on 24 Dec 22:22 (crawl 0d07ed9f) |
| Deakin | none | | previous-study-academic-requirements redirects to the general entry-requirements page (stored b787bf2d); the country selector needs a capture that selects India and Nepal |

Admit now `aer` `f0d3e7de` (22:23 to 22:25): every source read `ok` in the container, every item held `NOT_PROVEN` (no table mapping yet); filled 0. Next: table mappings, authored by UniFinder (prompt v3) once its route is enabled, or by COORD-S1.

## Curtin (COORD-S1, 26 Dec 2026, 09:33 AEDT)
Curtin publishes India and Nepal only in "2026 Overseas qualifications recognised by Curtin University" (s30991.pcdn.co PDF), linked from a page headed "Domestic applicants with overseas qualifications"; the `?region=int` view (evidence 8517efe3) serves the same domestic text. No international source found, so no `aer.sources` rule is set. The 4 live rows (CBSE 60%, CISCE 60%, Indian HSC 65%, Nepal HSEB 68%) stay. Platform Admin choice (55): may this list serve international applicants?

## UNSW Sydney (COORD-S1, 27 Dec 2026, 04:27 AEDT)
UNSW states India in its own "2027 International UG entry table" PDF: one score per course in three columns, India AISSCE, India ISC and India State Board (for example, B Commerce 85, 85 and 88). The PDF says the figures are indicative. **Nepal is not printed** in the table or on the international admissions page (`study/international-students/admissions-info`), so Nepal's outcome is "absent on the page". Fresh copies: table `09adaedc` (crawl 916e763d, Firecrawl fallback, 2 credits) and admissions page `93af287c` (crawl 62e0b130, 1 credit); window 65b38e1b, opened 04:23:55 and closed 04:24:53 (plan 40,774 → 40,771). **`aer.sources` rule 539** = the table; it was already registered as matrix source b1222e5d. The 128 active India rows (coverage sweep, copy eacb595d of 28 October) stay. Next: the Admit now `aer` read on S1-UniAdmit's key, then a table mapping (three India columns, one row per course) if the read holds `NOT_PROVEN`.
