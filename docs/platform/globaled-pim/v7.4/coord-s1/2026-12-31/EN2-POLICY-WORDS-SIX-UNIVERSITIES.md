# The two word lists for #2729 at `5b8fd497`: six universities (S1-FieldConfig-EN2, 31 Dec 2026, 07:09 AEDT)

Answers S1-Acceptance, 31 December, 06:55, §2 and §3.

| University | New draft (replaces) | Scores clear at `5b8fd497` |
|---|---|---:|
| UNSW | **v37** (v36) | 36 of 36 |
| Western Australia | **v27** (v26) | 10 of 10 |
| Flinders | **v60** (v59) | 9 of 9 |
| New England | **v45** (v43) | 12 of 12 |
| Collarts | **v4** (v3) | 1 of 1 |
| Bond | **v25** (v23), 108815H added at 7.0, each 6.5 | 30 of 30 |

Both keys stand in the draft's own `rules.english`, so they go on and off with the university's English version. No separate rule row is needed. Nothing else changed; read back.

**1. `english.other_audience_patterns`** (the same six patterns at each)
```
(?<![a-z])domestic (?:students?|applicants?|candidates?)(?! fees?| scholarships?)
(?<![a-z])(?:students?|applicants?|candidates?) (?:who|that) are australian
(?<![a-z])australian (?:and|or|&) new zealand (?:citizens?|students?|applicants?)
(?<![a-z])australian (?:citizens?|permanent residents?|students?)
(?<![a-z])(?<!including )australian applicants?
(?<![a-z])(?:permanent residents?|local students?|local applicants?)
```
- None of the six universities' pages has a part for Australian students between its international words and a score. "Domestic undergraduate" at UNSW and "Domestic student fees" at Western Australia are menu lines. "All applicants ..., including Australian applicants" at Western Australia is one rule for everybody, so "including" is left out.
- **Proof that they hold:** I put one of three lines ("Domestic students", "For Australian citizens and permanent residents", "Australian and New Zealand students") in front of each of the 68 scores of the first five: 204 of 204 are held.

**2. Number words in `english.own_page_rule_patterns`** (three lines, added to the list of 03:44)
```
(?:ielts|toefl|pte|band|bands|band score|band scores|overall|minimum score|score) (?:score |band |level )?(?:of |at |is |at least )?(?:at least |no less than |not less than )?(?:four|five|six|seven|eight|nine)(?: (?:point|and a) (?:five|half))?(?![a-z])
(?<![a-z])(?:four|five|six|seven|eight|nine)(?: (?:point|and a) (?:five|half))? (?:or (?:higher|above|better) )?(?:overall|in (?:the )?ielts|in each (?:band|component|skill|of (?:the )?(?:four )?(?:bands?|components?|skills?))|in (?:all|every) (?:bands?|components?|skills?|four)|in (?:listening|reading|writing|speaking))
(?:ielts|english)[^.]{0,120}(?<![a-z])(?:four|five|six|seven|eight|nine)(?: (?:point|and a) (?:five|half))? in each(?![a-z])
```
- Five sentences ("You need band seven in IELTS", "six point five with six in each band", and so on) on 22 clear course pages: 110 of 110 held.
- On the real course pages of the six universities they hold **no** page more than before.

**3. New England v45** is v43 with the words. COORD-S1's v44 (the question mark in the address) is a start-date draft from v38 and has no English block.

**4. Bond's three pages print no year and no words for Australian students.** They need no year or audience line.

**5. The other two requests of 06:49**
- **Swinburne 098499B cannot be a "must be held" case today.** The case table knows two kinds: this score, or no score read. The reader does read one (7.0 in all four), so "no score" fails, and so does the right score; either would block the whole version. It stays held by `minimum_proved`, on every run. No value goes in.
- **RMIT 110996B** is in the next entry: the draft's page view counted only the "Apply now" page, which prints no English.
