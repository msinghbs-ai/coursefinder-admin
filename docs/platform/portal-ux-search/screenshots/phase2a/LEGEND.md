# Phase 2a build-target screenshots: legend

These were captured on 30 Nov 2026 with headless Chrome from boards P2A-1 to P2A-12. All data is sample data, and the providers are fictional.

- **Desktop:** 1440 × 900 window, full-page capture.
- **Phone:** 412 × 915 window at device pixel ratio 2.
- **Measurements:** the width and pixel ratio were measured on each page; they are in `MEASUREMENTS.json`. No board scrolls sideways.
- **Scope:** only the numbered elements are in Phase 2a. Everything else approximates the live Portal and stays as it is.

## P2A-1 Courses: Prompt F with a typo

1. The words are kept as typed.
2. "Must match" chips show every hard constraint, each removable. The corrected city reads "Sydney (you typed "Sydne")" and has Undo.
3. A count sentence names every applied constraint.
4. Sort: Best match is the default because a level was typed (D-PUX-2).
5. Each exact card has green "Meets" lines, checked against the values shown.
6. Intakes are listed in date order with the year (CR-C1).
7. Alternatives are separate and collapsed by default (shown open here), grouped by what they miss (D-PUX-6).
8. A red "Does not meet" line gives the actual values.

## P2A-2 Courses: Prompt E, no exact match

1. Four hard constraints, including the programme (D-PUX-1).
2. A plain statement that nothing matches.
3. Removal choices, each with its count. Nothing changes until one is chosen.
4. Grouped alternatives.
5. "Related programme (not Master of Data Science)": a course similar in meaning is never an exact match.

## P2A-3 Courses: Prompt D

1. The fee year (2027) and the length (1.5 years, which is 18 months) are constraints.
2. The count sentence.
3. The exact card shows its 2027 fee, labelled.
4. Alternatives.
5. An unmet length.
6. "No 2027 fee published".

## P2A-4 Courses: unclear place

1. A chooser for a word that could mean two places.
2. Nothing is listed as exact until the word is resolved.

## P2A-5 Courses: Prompt I

1. The programme chip.
2. The default sort is study level, then fee (lowest first), because no level was typed (D-PUX-2).
3. The order: Bachelor before Master, and the lowest fee first within each level.

## P2A-6 Courses at 412 px

1. The chips scroll in one row.
2. The count sentence.
3. Alternatives are collapsed.

## P2A-7 Course details

1. The fee carries its year (CR-C2).
2. Intakes in date order with year; a month with no year is placed at its next occurrence (CR-C1, FB-8A.04).
3. The student-country quick-select row: the person's own pins, then the Platform Admin list (S7a, FB-8A.02; order per S1-Portal-Admin-Config 24.5).

## P2A-8 Show all countries

1. A "Shown first" group (personal pins, then the Admin list), followed by every country A to Z.
2. Nepal also keeps its A to Z place between Nauru and Netherlands, which is where the reporter looked (FB-8A.02).
3. Pin and Unpin are saved to the account and limited by `portal.quick_select_max`.

## P2A-9 Dashboard

1. The greeting, date and time follow the person's time zone (S6a, FB-8A.01).
2. "Times shown in Kathmandu time · Change" (S1-Portal-Admin-Config 24.4); the offset is shown in the picker.

## P2A-10 and P2A-11 Time zone choice (desktop and 412 px)

1. A search box.
2. Zones come from the database list (`portal_timezones_v1`), each with its offset and current time, plus the Portal default.
3. (Desktop only) Intake and deadline dates are never shifted; only times change.

## P2A-12 Entry Requirements

1. The same quick-select row as on every other student-country list.
2. A note naming the lists it applies to.

## All search boxes (P2A-1 to P2A-6, P2A-9, P2A-10)

Under every course search box: "Describe the course, not the student. Don't type names or contact details." (S6c screen part, S1-Portal-Admin-Config 25.3 item 2). Built in Pilot #1822 (s1472).

## P2A-13 S6c notice and S7c Clear history (synthetic data only)

1. A typed search that includes a name, an email address and a phone number (synthetic).
2. "We left out something that looked like personal details." appears when the search reply's `removed_kinds` is not empty. The removed text is never echoed back (U-S6C-NOTICE; A11, A12, N59).
3. The Dashboard resume panel ("Pick up where you left off") with "Clear history".
4. The confirm step: "Clear your recent searches and opened items? Proposals, saved courses and reports are not affected." with Clear history and Cancel (U-S7C-CLEAR; A15, N63, N65).
5. Afterwards: "Cleared 37 recent items.", with the count taken from `portal_activity_clear_v1` (S2-Build).
