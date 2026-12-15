# Curtin: what the 21 January 2027 "intake" dates mean (S2-Calendar, 16 Dec 2026 07:45 AEDT)

**Asked by:**
- COORD-S1 #3043 §1, which asks S2-Calendar for the intake meaning of the five 21 January dates.
- Programme Control #3038 item 1 and #3040: reconcile the manifest, rehearse the course-period and calendar check for 041070B, and escalate any continuing event-date exposure.

**How this was done:**
- Offline and records only. No SQL, no capture, no write.
- Curtin stays paused, `d74-promote` stays off, and the 488 stay held (#3010).

## 1. Answer: none of these is an intake date

- **Five named, one source.** All five named rows are D74 **inserts** of `2027-01-21`. The reviewed recovery manifest classes every one of them `event_carousel`, with no restore target. The manifest is [`PASTE-CURTIN-P0-INTAKE-RECOVERY.sql`](../../../../../../paste/PASTE-CURTIN-P0-INTAKE-RECOVERY.sql), md5 `3205ac65`, manifest id md5 `455f064f…`.

  | Code | Receipt | Manifest line |
  |---|---|---|
  | 041070B Psychology | 216820 | 481 |
  | 102741C Master of Taxation | 206883 | 455 |
  | 103850A Graduate Diploma in Health Studies | 208607 | 374 |
  | 107667A Graduate Diploma in Agriculture and Food Security | 208273 | 163 |
  | 110823A Master of Innovation and Entrepreneurship | 206933 | 319 |

- **What the date is.** S1-Build located the date in each row's own stored page and recorded the class as: "Upcoming events … 21 January 2027 Undergrad Discovery Day … Register now".
  - It is a **recruitment event**, not a teaching period, commencement or census date.
  - It sits next to no period label of the course.
  - The same date appears on postgraduate courses, which an undergraduate event cannot start.
- **Correct outcome for each of the five:**
  1. Withdraw the row. The paste's step A does this through `security.d74_receipt_withdraw_v1`.
  2. Leave the intake field **absent** until a start is proved. A proof needs two things:
     - the course's own printed period label;
     - an approved Curtin calendar decision for that label, edition 2027 (Rule B).
- **What must not be done:**
  - **Apply no replacement date.** Not 21 January, not a semester default, not a month.
  - Restore nothing. The manifest has no restore row for any of the five.

## 2. Exposure, to escalate now (PC #3040: "escalate continuing event-date exposure immediately")

- **Not just five.** In the manifest, the event-carousel class is **185 rows on 185 courses, all `2027-01-21`**.
  - 183 are inserts.
  - 2 are supersedes: 095949E (receipt 206385) and 120916B (206406). Their earlier rows were themselves wrong, so nothing is restored for them.
- **Still live.** COORD #3010 states that the 485 wrong rows are still live until the recovery paste runs in the Platform Admin's own session. These 185 are part of the 485, so **185 Curtin courses may currently show a 21 January 2027 "intake"** to counsellors and on both consumers.
- **Not checked by me.** S2-Calendar has not checked the live and served count. S1-Build's export item 1 (041070B, then the four) gives the current state per code.
- **The only thing that removes them** is the recovery paste (COORD #3010 §4 step 3). It is the Platform Admin's own action.

## 3. Rehearsal: does the released reader now hold this shape? (offline, synthetic)

- **What was run:**
  - Released Pilot main `7ea1ef132`, with the staged date-role rows (`\y`; staged only, not live).
  - The test-only audience rows.
  - Five synthetic cases built from the manifest's class description, not from stored page text.
  - Output: [`curtin-event-carousel-rehearsal-7ea1ef132.out.txt`](curtin-event-carousel-rehearsal-7ea1ef132.out.txt).

| Case | Shape | Result |
|---|---|---|
| EV1 | "Upcoming events" / "21 January 2027 Undergrad Discovery Day" / "Register now" | held, `date_role_event` |
| EV2 | the same text on one line | held, `date_role_event` |
| EV3 | the date line alone | held, `date_role_unproved` |
| EV4 | a real "Semester 1 starts 22 February 2027" above the carousel | 21 Jan held (`date_role_event`) |
| EV4b | the same page | 22 Feb kept as a candidate (the valid sibling survives) |

- **Score:** 16/16, including the 11 T06 cases. With the date rows alone and no audience rows, EV1 and EV3 are still held.
- **What this does not show:**
  - It does not show that live data is protected. The typed path is dormant (S1-Build #2980), and no date-role row is set anywhere.
  - The protection today is the Curtin pause and `d74-promote` off.

## 4. 041070B course-period and calendar check: what is needed

- **Two facts are required:**
  - which period labels Psychology's stored **international** copy prints;
  - which approved Curtin calendar decision for edition 2027 matches each label.
- **Semesters alone do not establish the year** (PC #3038).
- **Export item F4 for S1-Build** (derived values only), for 041070B:
  - the printed period labels on the stored international copy (labels only), with the evidence ID and capture date;
  - any line printing a 2027 year next to a period label (label and year only);
  - Curtin's approved, not-withdrawn calendar decisions for 2027: decision ID, period label, date and source address;
  - whether that source is registered.
- **S2-Calendar's verdict will be one of three:**
  - a proved start per label;
  - a hold, `calendar_missing` or `label_unmatched`;
  - absent on the page.

  There will be no inference.
