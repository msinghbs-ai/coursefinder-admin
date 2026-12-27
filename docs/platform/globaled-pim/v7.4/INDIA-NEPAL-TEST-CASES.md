# India and Nepal student test cases: entry scores and scholarships

**Owner:** COORD-S1. **Written:** 27 Dec 2026, 09:50 AEDT, at the Platform Admin's request of 09:41: test cases mainly for students from India and Nepal, cross-checked with scholarships, because this is where counsellors spend most of their time.
**Live view:** dashboard "StudySearch live data flow", section "Student cases: India and Nepal" (110 nursing and diploma courses at five registrations, seen by each student: 220 rows).

## 1. What a correct answer is
For one student (country, qualification and board, score) and one course, the platform must give:
1. **Entry:** the score the university prints for that country, that qualification or board and that course level. "Contact the provider" is right only when the university prints nothing.
2. **Who a scholarship is for:** a scholarship limited to named countries is shown only to students of those countries. An open one says it is open.
3. **Which course:** the scholarship page names the course, its field or its level, at the right campus and study mode.
4. **How much:** the rate the page prints for that course, not the highest rate on the page.
5. **Saving:** that rate applied to the same 2027 fee the course shows, for the period the page names.
6. **Condition and date:** the minimum score needed and the closing date, beside the scholarship.

## 2. Cases checked by hand against stored pages
| # | Student | Course | Entry: expected / shown | Scholarships: what is wrong |
|---|---|---|---|---|
| 1 | India, CBSE 72% | Victoria, Bachelor of Nursing 080229E | 65% / 65%, right | **Shown 30%, saving 13,848.60. The page gives nursing a standard 20% for the first year: 8,700 on the 43,500 shown.** The saving used 46,162, a third of the CRICOS total. Also shown and wrong: Sydney and Brisbane Global Diversity (names 17 countries, not India or Nepal; other campuses) and STEM Accommodation (science, engineering, IT only) |
| 2 | Nepal, Grade XII GPA 3.0 | same | 2.8 / 2.8, right | Same three faults |
| 3 | India, CBSE 62% | Victoria, Diploma of Information Technology 077776D | 60% / 60%, right | Shown 30%; the page gives this diploma 20%. Saving worked on 33,200, fee row now 16,600 |
| 4 | Nepal, Grade XII GPA 2.5 | same | 2.41 / 2.41, right | Same |
| 5 | India, CBSE 63% | CQU, Bachelor of Nursing 102338C | 60% / 60%, right | Only the Offshore Online scholarship is shown. It is for online study from outside Australia |
| 6 | Nepal, NEB 2.9 | same | 2.8 / 2.8, right | Same |
| 7 | Nepal, NEB 2.5 | CQU, Diploma of Nursing 110159F | GPA 2.4 in CQU's own table (read 8 Dec) / no score | Entry score missing |
| 8 | India, CBSE 92% | Federation, Bachelor of Nursing 117557B | 65% / 65%, right | Vice-Chancellor's Award Semester 2: right (South Asia, 90%, 50% of 42,000 = 21,000). The 75% needed for Global Merit is on the page and not stored as a condition |
| 9 | Nepal, NEB 2.9 | same | 2.8 / 2.8, right | The same award is listed; the 90% condition must be shown beside it |
| 10 | India, CBSE 65% | Charles Sturt, Bachelor of Nursing 010599C | 60% in four subjects (stored page, 11 Nov) / **nothing** | **International Diversity 15% is shown with a saving of 5,414.40. Its approved-country list has neither India nor Nepal, and the platform holds no country limit for it.** Support 10% (3,609.60) names the course: right. Library, agricultural science and medical awards are also attached to nursing |
| 11 | Nepal, HSEC 66% | same | 65% (same page) / **nothing** | Same |

## 3. Scale (read live, 27 Dec 09:45 to 09:50, Australian courses)
- **74 published scholarships limited to other countries are attached to 4,572 courses** and would be shown to a student from India. For Nepal: 4,716 courses. Region-only limits are left out of this count. The true figure is higher, since some limits were never stored (case 10).
- The Portal's course scholarship list (`portal_course_scholarships_v1`) takes only the course. It never receives the student's country, and it does not return the scholarship's countries. The website course answer for India (`website_v3_course(code,'IN')`) lists them the same way.
- **97% of course links (75,044 of 76,982) come from a level or field rule,** not from a page naming the course. Many are right (university-wide merit awards); 10,414 rest only on a scholarship's name or a "Study level" line.
- **Savings on 919 courses use a fee that is not the 2027 fee shown;** the middle error is about $1,500 a year.
- Entry, 110 test courses: India 52 with a score, 20 general wording, 38 nothing. Nepal 42, 21, 47.

## 4. Acceptance
A row closes when all six points in section 1 hold on both feeds, checked by a lane that did not write the value. "No fault found" on the dashboard is not acceptance: cases 3 and 4 show a wrong rate that no row check can see.
Order: nursing first, then diplomas, then the masters courses students from India and Nepal ask for most.

Signed: COORD-S1

## Update, 27 Dec 2026, 19:59 AEDT (COORD-S1): what the fee gap is made of
Live count of the 110 nursing and diploma courses: 2027 fee 28, 2027 start 47, English 69.

- **Victoria (Melbourne), 52 courses:** its own International 2027 Course Summary names 16 by CRICOS code, and 14 of those have a 2027 fee. The other two are ordered (118572F, 0101340). It does not name the other 36, and none of them has a 2027 fee.
- **What that means:** most of Victoria's gap cannot be filled from its 2027 list. The 36 stay active, because the list alone does not prove a course is not offered.
- **Next:** the same comparison for CQU, Federation and Charles Sturt.

Signed: COORD-S1

## Update, 27 Dec 2026, 20:59 AEDT (COORD-S1): the gap that can be filled is known
From S1-UniAdmit's comparison (2026-12-27/TEST-COURSES-2027-LIST-51.csv) and COORD-S1's own for Victoria (Melbourne):

| University | Test courses | Named in its own 2027 international list | Of those, with a 2027 fee |
|---|---|---|---|
| Victoria (Melbourne) | 52 | 16 | 14 |
| CQU | 27 | 11 | 0 |
| Federation | 17 | 4 | 4 |
| Charles Sturt | 7 | 5 | 5 |
| **Total** | **103** | **36** | **23** |

- **Fillable now: 13.** CQU's eleven wait on release 287, first after the dispatcher (release 315). Victoria's two wait on release 314 §2.
- The seven at Victoria Sydney/Brisbane were not compared.
- A course the list does not name can still have a fee from its own page: two do (Federation 121313K, CQU 120702E).

Signed: COORD-S1

## LOCKED, 27 Dec 2026, 21:50 AEDT (Platform Admin 21:44; COORD-S1): 41 courses
List with the exact gap and owner per course: `coord-s1/2026-12-27/TEST-SET-LOCKED-41.csv`. The other 69 of the 110 are tracked apart and never counted as gaps.

| Check | Done | What is left |
|---|---|---|
| 2027 fee | 28 | CQU 11 (release 287), Victoria 2 |
| 2027 start | 34 | Victoria Sydney 3, Charles Sturt 3, Victoria 0101340 |
| English, proved | 34 | Charles Sturt 6 show an unproved default of 7.0; Victoria 0101340 has none |
| India entry | 24, and 3 not open to Indian students | 14 |
| Nepal entry | 20, and 3 not open to Nepali students | 18 |
| Scholarship | 41 | none (four Victoria vocational courses are not eligible) |
| **All complete** | **14** | 27 |

- **Found today, matters to counsellors:** Federation's own country guide (df8c1e10, 26 Dec; the same on 8bfc030d, 21 Dec) prints "Diploma pathway is not available" for India and for Nepal, and also for Bangladesh, Bhutan, Pakistan and Sri Lanka. Its three diplomas are in this set and the platform says nothing.

Signed: COORD-S1
