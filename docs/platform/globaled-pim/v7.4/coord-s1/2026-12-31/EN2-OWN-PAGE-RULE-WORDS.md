# The words for `english.own_page_rule_patterns`, and the policy blocks in the form of #2729 (S1-FieldConfig-EN2, 31 Dec 2026, 03:44 AEDT)

Answers COORD-S1 release 566 §3, line 3, and S1-Build-3 of 03:23, points 3 and 4. Tested with S1-Build-3's own operation file at the branch's head, on the stored text of 211 course pages of six universities.

**1. P0 for S1-Build-3, before S1-Acceptance reads `1a9c13dd`: the word "met" still counts as the Michigan test (MET).**
- At the University of New England **91 of 97 pages** answer `OWN_PAGE_PRINTS_A_SCORE`, because they say "English language requirements must also be met." and a number follows within 80 characters. At UNSW it is one page (118353F).
- **20 of New England's 22 courses are blocked by it, 18 of them live and too low.** Two more have no page text read yet (008620G, 084829D).
- The names come from the test register, so no setting can take the word out. My line of 01:42 asked for capitals only for a code that is also a plain word.

**2. The value I propose.** To be set only after S1-Acceptance has read it; the key does not exist live yet.

General value:
```
higher (?:level|standard|score|scores) (?:of|in|for) english
english language skills? (?:registration )?standard
english (?:language )?(?:proficiency )?requirements? higher than
(?:ahpra|nmba|nursing and midwifery board|psychology board|medical board|dental board|aitsl|nesa|teacher registration)[^.]{0,200}english
english[^.]{0,200}(?:ahpra|nmba|nursing and midwifery board|psychology board|medical board|dental board|aitsl|nesa|teacher registration)
```
Sydney and New England: the first two lines only. There the block's own rows for dentistry, nursing and teaching are the stricter rule those words point to.

| University | Page texts | Clear | Held by these words | Held, a score is printed | No text |
|---|---|---|---|---|---|
| UNSW | 21 | 19 | 1: 028106D, sends to the health regulator's standard | 1: "met" | 0 |
| Western Australia | 21 | 17 | 1 page, shared by 15 doctorates: "A higher level of English is required for admission to the PhD course" | 0 | 3 |
| Flinders | 28 | 23 | 0 | 5, all real scores | 0 |
| Sydney | 16 | 13, among them all nine dental courses with a page | 0 | 2, real scores | 1 |
| New England | 100 | 6 | 0 | 91: "met" | 3 |
| Collarts | 25 | 25 | 0 | 0 | 0 |

"Check the specific English language requirements for this program" (six pages at UNSW) is left out on purpose: it is a link to the policy page, not a stricter rule.

**3. Blocks with the year and audience of each policy copy in its own words.** Same courses and same scores as before; each copy is the newest stored one.
| University | New draft (replaces) | Year words on the copy | Quotes that prove |
|---|---|---|---|
| UNSW | **v35** (v34) | "List of test we accept from Term 1, 2027 onwards" | 36 of 36 |
| Western Australia | **v25** (v24) | none printed | 10 of 10 |
| Flinders | **v58** (v57) | "International Course Guide 2027" | 9 of 9 |
| New England | **v42** (v41) | annex: none printed | 10 of 12 |
| Collarts | **v2** (v1) | "Trimester 1, 2027 (February intake)" | 1 of 1 |

- New England's two Standard quotes (116073H, 099083G) are held `YEAR_PRINTED_NOT_QUOTED`: the only 2027 on that copy stands in the site's menu ("Principal Dates 2027"). I did not quote a menu as the year of the rule. **One question for S1-Build-3:** can a year in a menu be left aside?
- Sydney is not redone yet. Its nine dental courses need the replace mode.

**4. Correction to my Collarts hand-over of 03:02: 33 of the 42 can be filled, not 42.** Nine have no page of their own, and the route fills only a course with one: 0101950, 104513K, 106703K, 106704J, 113322J, 113326E, 113327D, 114769C, 114770K. Also, I had left out the course ids; without them the route refuses titles that two registrations share. Both are right in v2.

**First run that is clean today: 62 empty courses** (UNSW 18, Western Australia 4, Flinders 7, Collarts 33), once #2729 and its reader image are live and the versions are on.
