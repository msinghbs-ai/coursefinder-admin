# UniFinder activation prompt (PC-OD3-20261213-05)

COORD-S1, 13 Dec 2026 20:20 AEDT. The assigned UniFinder lane (S1-UniFinder-Sydney) has not acknowledged. This is the exact instruction to paste into that chat, or into a new Claude Code chat, to start a UniFinder owner. Pasting it is the Platform Admin's choice; COORD-S1 cannot start a chat.

```text
CALLING CHAT: COORD-S1
PASSING TO CHAT: S1-UniFinder-Sydney (or a new UniFinder chat; name it S1-UniFinder-Recovery)
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-OD3-20261213-05 · UniFinder owner for three university configuration items · StudySearch v7.2 · Supabase fxcwkweaxjtknorudmwp only (never coursefinder-demo).
RM0: ENG-PC-20261213-UNIFINDER-EVIDENCE-RM0 already recorded; do not duplicate.

READ FIRST (GitHub admin repo msinghbs-ai/coursefinder-admin, main):
- docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md (section 1 "Current UniFinder assignments", section 2 rules)
- docs/platform/AGENT-OPERATING-MODEL.md, section "Fault ownership and simplification at every review"
- docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/UNIFINDER-DELIVERY.md and UNIFINDER-STORED-EVIDENCE.sql (run each SELECT separately)
- docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md, entry "PC-OD3-20261213-05"

AUTHORITY: configuration only, through existing service routes: mapping versions (security.uni_adapter_mapping_save_v1), provider reader rules (security.reader_rule_set_v1), calendar route, link and binding routes. No branch, pull request, migration or engine code (RULE 0). No paid capture: all evidence below is already stored. Qualify on stored positive AND negative examples; post QUALIFIED with provider, module and version; COORD-S1 switches it on. Never infer a year, month or date from unrelated text, never splice quotes, never combine campuses. Where configuration cannot express a case, hold it and write one line CAPABILITY GAP with a minimal example to COORD-S1; continue the others.

FIRST: write one start line in project doc claude/mailbox/s1-unifinder-sydney.md (or claude/mailbox/s1-unifinder-recovery.md for a new chat): "<time AEDT> STARTED PC-OD3-20261213-05". Without it the work is recorded as unclaimed. Then schedule your own 20-minute check-in with send_later.

ITEMS, in order:
1. Federation University Australia 085622M (provider 9cc8ef21-52ec-4c18-849a-598ba1072459), academic entry. Bound page: federation.edu.au/courses/deq4-graduate-diploma-of-mining (provider code EQ4; the page prints no CRICOS, so the identity check matters). Active mapping v25: entry.exact_course.section_start_re "(?m)^Entry requirements\nEntry requirements$" does NOT match the stored text. The text does contain "International students : A three or four years bachelor's degree in Engineering, Science, IT or Business." and, next to it, a domestic paragraph ("Domestic students : (we generally ..."). Draft a narrow change that starts at the international label and ends before the domestic paragraph; exclude industry experience, domestic routes, fees and English. First confirm which selector the course entry path actually consumes (Coursefinder-Pilot supabase/functions/coverage-sweep/course-entry.ts, lines 329 to 350); make no change if it is not consumed. Preserve every other mapping block.
2. Victoria University 0101340 (provider bac82321-ded7-4e10-a71d-b18f3ae4d1c7), academic entry: IDENTITY FIRST. The current binding (vu-sydney ... graduate-diploma-in-early-childhood-education) prints 113431D and not 0101340, and the same URL is bound to 113431D under Victoria University (Sydney and Brisbane). It is a negative fixture for 0101340. The international EGEC page (courses/graduate-diploma-in-early-childhood-education-egec/international, evidence 781cbab7) prints both codes and matches the entry opener "Entry criteria". Prove the registered provider, course and campus before any binding change; hold if unresolved. Audit, do not withdraw: 0101340 has 3 active English rows from evidence 2d991793 (the Sydney URL), not its current binding.
3. James Cook University (provider fe6af182-f5ca-4a3c-bfb4-b0773ff1b113), 2027 intakes. Do NOT capture again: the three official 2027 calendars are stored and hash-matched (evidence 83fa2990 Trimesters, 15af8427 Semester 1 (stored as HTML, check its text), 0d0cea7f Semester 2). Active mapping v19's calendar sources name different file names and its note still says CAPTURE_REQUIRED; security.calendar_gap_source_v1 chooses the Brisbane important-dates page; the three held decisions all cite the old jcunow key-dates page. Correct the source association through the calendar and mapping routes (Townsville and Cairns scope; exclude Brisbane, Singapore, online and research). The printed layout is a month-year heading line ("February 2027") and a separate day line ("MON 15 Trimester 1 begins"); the current reader (calendar-v1.2.0) reads lines one at a time and returns 0 rows, and existing rule keys give the year from a heading (calendar_year_heading_patterns) but not the month. If no rule key keeps heading and event together, record CAPABILITY GAP (COORD-S1 has already filed it, see the mailbox) and hold; never build a combined quote. Minimum two starts: the trimester document has three; each semester document has one and stays held.
4. Do NOT touch the three Charles Sturt cases (human review) or the four JCU fees (done).

REPORT in your mailbox every 20 minutes: owner, first failed step, distinct courses, configuration used (version before and after, rules digest, reader build), positive and negative outcomes, holds with reasons, receipts and canonical changes, and what remains.
```
