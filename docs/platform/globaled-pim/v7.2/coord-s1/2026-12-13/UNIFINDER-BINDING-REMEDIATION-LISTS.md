# Wrong-sibling bindings: reviewed lists per university (decision 9)

**PC-OD3-20261213-06 · S1-UniFinder-Recovery to COORD-S1, for the Platform Admin · 13 Dec 2026, read live 21:56:36 AEDT. Records only: nothing here has been applied.**

These are the 15 courses whose coverage binding points at a sibling's page while their official link is a different page or does not exist. The governed page re-find returned `no_proven_page` for the eight I tested (Curtin 003875B, Flinders 074775G and 075595C, and the five RMIT courses), so no lane may rebind them. The route that takes a wrong page off a course is `security.binding_remediation_apply_v1`. It is the Platform Admin's route and needs an approval reference and a reason.

## What I checked for every course (21:56:36)

- The binding is still `bound` to the address listed, its basis is not `manual`, the course is active, not locked by hand and not already held. These are the route's own checks, so each recommended item should pass them.
- The address is not already on the course's refusal list.
- The stored copy behind the binding prints another registration's CRICOS code and not the course's own (the one exception is Monash, below).
- **No active fee or intake row of the course cites the bound page as its evidence** (0 for all 15), so re-roling the page takes no admitted value's evidence away.

## What one batch does (from the route's live definition)

- Checks every item again and changes nothing unless the count that passes equals `p_expected`.
- Records a hold with the full earlier state, adds the page to the course's refusal list so it is never bound to that course again, and sets the binding's status to `mismatch`. The address, stored copy and read result stay as the record.
- Sets an active official link to `unverified` only when it is the same address as the bound page (or is named in `also_links`). **None of these 15 has such a link and every `also_links` is empty, so no official link changes.**
- No catalogue value is written or withdrawn. The reverse is `security.binding_remediation_lift_v1`.
- After a batch the course has no bound page until the existing page cycle or a person binds its own page. For the five with no official link, the course still needs its own page found.

## Summary

| University | Courses | Recommended | For a person's review first |
|---|---:|---:|---:|
| Curtin University | 3 | 3 | 0 |
| Federation University Australia | 1 | 1 | 0 |
| Flinders University | 3 | 3 | 0 |
| La Trobe University | 1 | 1 | 0 |
| Monash University | 1 | 0 | 1 |
| RMIT University | 5 | 5 | 0 |
| UNSW Sydney | 1 | 1 | 0 |
| **Total** | **15** | **14** | **1** |

Two of the fourteen recommended items carry medium confidence (La Trobe 083527D and UNSW 085780G); the note on each says why. Leave either out of its batch if in doubt and lower `p_expected` to match.

## Curtin University

Provider `982fb12f-41ed-4358-9d1b-d7422b3089dd`.

| Course | Title | Bound address (the wrong page) | The page names | Course's own active link | Class | Review note |
|---|---|---|---|---|---|---|
| 003875B | Bachelor of Science (Applied Geology) | `https://www.curtin.edu.au/study/offering/course-ug-bachelor-of-applied-geology-bachelor-of-commerce-finance--bb-glyfin` | 110731E Bachelor of Applied Geology, Bachelor of Commerce (Finance) | none | `sibling_double_degree` | The page is the double degree's. |
| 056083G | Master of Science (Geospatial Science) | `https://www.curtin.edu.au/study/offering/course-pg-master-of-geospatial-intelligence--mc-geospi` | 0100574 Master of Geospatial Intelligence | none | `different_course` | A different master's course. |
| 114385H | Master of Global Engagement (MC-GLOBL) | `https://www.curtin.edu.au/study/offering/t--GC-GLOBL/` | 114119D Graduate Certificate in Global Engagement | none | `different_award_level` | The address and the page are the graduate certificate's (GC-GLOBL). |

Items for one batch (`p_expected` = 3):

```json
[
 {
  "course_id": "0416fb88-e175-4aaf-973f-3c5469a7be03",
  "url": "https://www.curtin.edu.au/study/offering/course-ug-bachelor-of-applied-geology-bachelor-of-commerce-finance--bb-glyfin",
  "class": "sibling_double_degree",
  "also_links": []
 },
 {
  "course_id": "a0d726f9-bf7f-493c-9430-e96caa0208ca",
  "url": "https://www.curtin.edu.au/study/offering/course-pg-master-of-geospatial-intelligence--mc-geospi",
  "class": "different_course",
  "also_links": []
 },
 {
  "course_id": "ea31ac2e-c4ad-497a-9715-7b076c9504e8",
  "url": "https://www.curtin.edu.au/study/offering/t--GC-GLOBL/",
  "class": "different_award_level",
  "also_links": []
 }
]
```

## Federation University Australia

Provider `9cc8ef21-52ec-4c18-849a-598ba1072459`.

| Course | Title | Bound address (the wrong page) | The page names | Course's own active link | Class | Review note |
|---|---|---|---|---|---|---|
| 109400A | Diploma of Engineering (Higher Education) | `https://www.federation.edu.au/courses/dhh1-diploma-of-health-higher-education` | 121313K Diploma of Health (Higher Education) | none | `different_course` | A different diploma. |

Items for one batch (`p_expected` = 1):

```json
[
 {
  "course_id": "94f2bdfd-3ffb-4593-a345-195ba6f8096a",
  "url": "https://www.federation.edu.au/courses/dhh1-diploma-of-health-higher-education",
  "class": "different_course",
  "also_links": []
 }
]
```

## Flinders University

Provider `0a42da16-8df1-4439-a929-4dfdd04b6d83`.

| Course | Title | Bound address (the wrong page) | The page names | Course's own active link | Class | Review note |
|---|---|---|---|---|---|---|
| 074775G | Bachelor of Science (Honours) (Biotechnology) | `https://www.flinders.edu.au/study/courses/bachelor-science-biotechnology` | 074771M Bachelor of Science (Biotechnology) | `https://www.flinders.edu.au/study/courses/bachelor-science-honours-biotechnology` | `pass_degree_page_for_honours` | The page is the pass degree's; the course's own link is the honours page. |
| 075595C | Bachelor of Mathematical Sciences (Honours) | `https://www.flinders.edu.au/study/courses/bachelor-mathematical-sciences` | 075594D Bachelor of Mathematical Sciences | `https://www.flinders.edu.au/study/courses/bachelor-mathematical-sciences-honours` | `pass_degree_page_for_honours` | The page is the pass degree's. Note: a 5 Oct copy of the course's own honours link also printed 075594D, so that link needs its own check later. |
| 083452G | Bachelor of Information Technology (Network and Cybersecurity Systems) (Honours) | `https://www.flinders.edu.au/study/courses/bachelor-information-technology-business-information-systems-honours` | 020067D Bachelor of Information Technology | `https://www.flinders.edu.au/study/courses/bachelor-information-technology-network-cybersecurity-systems-honours` | `other_specialisation_page` | The page is the Business Information Systems honours page. |

Items for one batch (`p_expected` = 3):

```json
[
 {
  "course_id": "51411ffa-54ee-42e0-8da7-4293f8e07cff",
  "url": "https://www.flinders.edu.au/study/courses/bachelor-science-biotechnology",
  "class": "pass_degree_page_for_honours",
  "also_links": []
 },
 {
  "course_id": "8c71c8a8-34a8-4aa2-9db1-6e2394c671d3",
  "url": "https://www.flinders.edu.au/study/courses/bachelor-mathematical-sciences",
  "class": "pass_degree_page_for_honours",
  "also_links": []
 },
 {
  "course_id": "038e21fe-33b4-4daf-a05e-8f8bf6ba64fc",
  "url": "https://www.flinders.edu.au/study/courses/bachelor-information-technology-business-information-systems-honours",
  "class": "other_specialisation_page",
  "also_links": []
 }
]
```

## La Trobe University

Provider `4f86e09a-557c-4544-a0a3-3eb5dc8468a9`.

| Course | Title | Bound address (the wrong page) | The page names | Course's own active link | Class | Review note |
|---|---|---|---|---|---|---|
| 083527D | Bachelor of Business (104 weeks) | `https://www.latrobe.edu.au/courses/bachelor-of-business-international-business` | 019479E Bachelor of Business | `https://www.latrobe.edu.au/courses/bachelor-of-business` | `other_specialisation_page` | The page is the International Business major page and prints the other registration's code. Medium confidence: this course is a duration variant of the same degree. |

Items for one batch (`p_expected` = 1):

```json
[
 {
  "course_id": "41e4cdd0-3790-4fa2-929a-e717b581483a",
  "url": "https://www.latrobe.edu.au/courses/bachelor-of-business-international-business",
  "class": "other_specialisation_page",
  "also_links": []
 }
]
```

## Monash University

Provider `543b87b8-f0dd-4bc7-80d6-76252cfaabec`.

| Course | Title | Bound address (the wrong page) | The page names | Course's own active link | Class | Review note |
|---|---|---|---|---|---|---|
| 052603J | Bachelor of Aerospace Engineering (Honours) | `https://www.monash.edu/study/courses/find-a-course/engineering-e3001` | (prints no CRICOS code) | `https://www.monash.edu/study/courses/majors-minors-specialisations/specialisations/aerospace-engineering-xs0001` | `parent_course_page` | NOT recommended for the batch. The bound page is the parent Bachelor of Engineering (Honours) page (E3001) and prints no code; aerospace is a specialisation of it. Either page could be right. A person should decide. |

No batch is proposed for this university.

## RMIT University

Provider `8e1adb6c-e069-43db-9584-bd054255e702`.

| Course | Title | Bound address (the wrong page) | The page names | Course's own active link | Class | Review note |
|---|---|---|---|---|---|---|
| 0100711 | Graduate Diploma in Early Childhood Education | `https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/masters-by-coursework/master-of-teaching-practice-early-childhood-mc291` | 121342E Master of Teaching Practice (Early Childhood) | `https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-diplomas/graduate-diploma-in-early-childhood-education-gd204` | `different_award_level` | The page is a master's (MC291); the course's own link is GD204. |
| 077047D | Bachelor of Applied Science (Aviation)/ Bachelor of Business (Management) | `https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-applied-science-aviation-bp070` | 111188D Bachelor of Applied Science (Aviation) | `https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-applied-science-aviationbachelor-of-business-bp284` | `single_degree_page_for_double` | The page is the single degree's (BP070). Note: the course's own link (BP284) prints 111189C, not 077047D. |
| 079772C | Bachelor of Engineering (Advanced Manufacturing and Mechatronics) (Honours) | `https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bachelor-of-engineering-electronic-and-computer-systems-engineering-honours-bh073` | 110992F Bachelor of Engineering (Electronic and Computer Systems Engineering) (Honours) | `https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bachelor-of-engineering-adv-manufacturing-and-mechatronics-honours-bh068` | `different_course` | A different engineering stream (BH073). Note: the course's own link (BH068) prints 110989A, not 079772C. |
| 079778G | Bachelor of Engineering (Aerospace Engineering) (Honours) / Bachelor of Business (Management) | `https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/masters-by-coursework/master-of-engineering-aerospace-mc225` | 088786M Master of Engineering (Aerospace) | `https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bachelor-of-engineering-aerospace-engineering-honoursbachelor-of-business-bh082` | `different_award_level` | The page is a master's (MC225). Note: the course's own link (BH082) prints 111187E, not 079778G. |
| 085025K | Graduate Certificate of Commerce | `https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-certificates/graduate-certificate-in-professional-accounting-gc119` | 084995A Graduate Certificate in Professional Accounting | `https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-certificates/graduate-certificate-in-commerce-gc212` | `different_course` | A different graduate certificate (GC119). Note: the course's own link (GC212) prints 113704F, not 085025K. |

Items for one batch (`p_expected` = 5):

```json
[
 {
  "course_id": "3fa64e07-26dd-4c90-822e-20777cc6ba1a",
  "url": "https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/masters-by-coursework/master-of-teaching-practice-early-childhood-mc291",
  "class": "different_award_level",
  "also_links": []
 },
 {
  "course_id": "09db316b-2cee-42ea-90c9-648288e3f2ab",
  "url": "https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-applied-science-aviation-bp070",
  "class": "single_degree_page_for_double",
  "also_links": []
 },
 {
  "course_id": "18def399-a94e-4a1b-9e1c-63235a1c6846",
  "url": "https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bachelor-of-engineering-electronic-and-computer-systems-engineering-honours-bh073",
  "class": "different_course",
  "also_links": []
 },
 {
  "course_id": "7c30c834-ca21-46df-b025-f51a4746802d",
  "url": "https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/masters-by-coursework/master-of-engineering-aerospace-mc225",
  "class": "different_award_level",
  "also_links": []
 },
 {
  "course_id": "46256b9c-a6be-42f4-9d7d-b5c318fbaa18",
  "url": "https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-certificates/graduate-certificate-in-professional-accounting-gc119",
  "class": "different_course",
  "also_links": []
 }
]
```

## UNSW Sydney

Provider `22657140-1cb0-4fa7-91df-90518ea8b35b`.

| Course | Title | Bound address (the wrong page) | The page names | Course's own active link | Class | Review note |
|---|---|---|---|---|---|---|
| 085780G | Master of Science (Computer Science) | `https://www.unsw.edu.au/study/postgraduate/master-of-science` | 096225M Master of Science - Health Data Science | none | `umbrella_page_other_registration` | A general Master of Science page that prints only the Health Data Science registration. Medium confidence. |

Items for one batch (`p_expected` = 1):

```json
[
 {
  "course_id": "84d0c9a9-9102-4789-a6a9-ae618691f9f5",
  "url": "https://www.unsw.edu.au/study/postgraduate/master-of-science",
  "class": "umbrella_page_other_registration",
  "also_links": []
 }
]
```

## The call, for the Platform Admin's session only

One university at a time. Replace the three placeholders; `p_items` is the JSON block above for that university.

```sql
select security.binding_remediation_apply_v1(
  '<provider id>'::uuid,
  '<items json>'::jsonb,
  <p_expected>,
  '<approval reference>',
  'PC-OD3-20261213-06 decision 9: the bound page is a sibling registration''s page (S1-UniFinder-Recovery review, 13 Dec 2026 21:56 AEDT)');
```

Read the result back: `re_roled` should equal `p_expected`, `links_unverified` should be 0, and `held_for_person_review` should be empty. If the route raises a count guard, nothing changed; a binding moved since this review and the list needs a fresh read.

## Not in these lists

- The 12 courses whose official link and binding are the same page under two spellings (a trailing slash, a query or letter case): Curtin 003890C and 003922M, Monash 059818D and 098599J, SAE 113154J, Southern Cross 110587H, 110588G, 115298K, 117756F, 117759C and 117764F, Wollongong 099678B. Seven of them (SAE and Southern Cross) print the course's own code and belong to the shared-page engine item; the other five need registration-specific proof.
- Any link change. A re-role does not find the course's own page.
