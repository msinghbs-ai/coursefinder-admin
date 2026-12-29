# Central deadline configuration drafts · release 426 §1

29 Dec 2026, 18:30:02 AEDT. Six provider specifications, calibrated against one exact signed central copy where available. These rules concern new deadlines on proven active starts. All scope counts below are ceilings before real receipts, applicant route, study level, exceptions, official binding, manual lock, dates already past and independent review. Deadline Admit now remains outside this work.

| University | Signed source (evidence / text job) | International deadline | Dated gap courses | Applicability and excludes |
|---|---|---|---:|---|
| UNSW | 497fcf84 / 13d44592 (release 60); newer 93af287c / 336e500a agrees | T1 15 Nov 2026; T2 25 Feb 2027; T3 10 Jun 2027 | 416 | 259 Term 2 starts on 31 May; 232 Term 3 starts on 13 September in this snapshot. First column after Offshore/Onshore only. Exclude Medicine/Medical Studies, special offer rounds, nonstandard calendars and course-level closes. |
| UQ | Public source checked at the international URL; no matching stored copy with signed text | S1 30 Nov 2026; S2 31 May 2027 | 306 | 231 July/semester 2 starts on 26 July. This URL is postgraduate coursework; use only masters_coursework, graduate_certificate and graduate_diploma once exact offerings are proved. The undergraduate URL gives the same dates but is a separate applicant route. Exclude alternate program closes, research, pathways, medicine and supplementary-application routes. |
| ANU | e4eb8665 / 3415d69c on ab625ae58695 | S2 15 May 2027. S1 held: stored 15 Dec 2026 versus live 31 Dec 2026. | 291 | 267 Semester 2 plus 4 July starts on 26 July. Out-of-band additional-selection programmes, UAC routes and course-level closes excluded; offer acceptance stays separate. For S1 refresh the same URL and select the exact international applicant block. |
| UTS | 04ad42f8 / 9e5474c9 | Outside Australia: Autumn 30 Nov 2026; Spring 30 Apr 2027 | 243 | 161 Spring Session starts on 26 July; four Spring B rows share the date but remain separate. Exclude block variants, research, course exceptions, and in-Australia dates. No summer scope in this draft. |
| Sydney | a7cbfec6 / c1dac009 | S1 1 Dec 2026; S2 29 May 2027 | 307 | 220 Semester 2/August starts on 2 August before restricting to bachelor and direct applications. Keep UAC, Honours, research, Sciences Po, medicine, dentistry and named alternate starts out. The horizontal postgraduate table is separate. |
| Melbourne | b0b549f6 / 9deedd7b | S1 30 Nov 2026; S2 31 May 2027 (central date only) | 102 | 92 standard semester 2 starts on 26 July before levels and exceptions. Direct undergraduate only. Hold courses with their own date or unresolved applicant route. Oral Health 053176D is March only; the previous seven-course 31 March banner conflicts with the central date. |

## Source selectors and first failed check

All six selectors match only the intended address in this test, and the database classifies each URL as provider-owned. Only Sydney's layout produced rows in the live central parser. UNSW, ANU, UTS and Melbourne were run against the live parser with provisional layout trials and each returned zero. UQ had no signed fixture at the checked source address. The planned admitted-start join does not itself make an unsupported signed source layout parse. Leave the five held layouts out of the runtime draft register until the supported shape and source are proved.

### UNSW

[Exact source](https://www.unsw.edu.au/study/international-students/admissions-info). `central_term_pages` value: `^https://www\.unsw\.edu\.au/study/international-students/admissions-info$`.

One row has both full dates and one weekday per column. The live fixed parser expects just one date field and one label. Keep labelled column and exact term-start rows. Ignore offer, acceptance, orientation and census.

### UQ

[Exact source](https://study.uq.edu.au/admissions/postgraduate-coursework/submit-your-application?studentType=international). `central_term_pages` value: `^https://study\.uq\.edu\.au/admissions/postgraduate-coursework/submit-your-application\?studentType=international$`.

Named relative close with no dated start table on the same page. The live relative parser requires both there. Fit sentence and year offset only after signed source and independently proved term start.

### ANU

[Exact source](https://study.anu.edu.au/apply/international-applications). `central_term_pages` value: `^https://study\.anu\.edu\.au/apply/international-applications$`.

Application-close clause and date span separate lines after a labelled year header. No matched dated start table in this block. Offer acceptance lines immediately follow and must be excluded.

### UTS

[Exact source](https://www.uts.edu.au/for-students/admissions-entry/application-dates). `central_term_pages` value: `^https://www\.uts\.edu\.au/for-students/admissions-entry/application-dates$`.

Two adjacent day/month cells, no edition on these rows. Scope to international coursework plus the applicants-based-outside-Australia header; bind year to exact admitted session start. Separate Autumn's prior-year offset from Spring's current year.

### Sydney

[Exact source](https://www.sydney.edu.au/study/applying/application-dates.html). `central_term_pages` value: `^https://www\.sydney\.edu\.au/study/applying/application-dates\.html$`.

Existing relative parser reads both rows from the undergraduate international block. Drafts 85 (source) and 86 (layout) saved and read back as draft. The admitted-start join and applicant-route qualification are still required.

### Melbourne

[Exact source](https://study.unimelb.edu.au/how-to-apply/undergraduate-study/international-applications/applications). `central_term_pages` value: `^https://study\.unimelb\.edu\.au/how-to-apply/undergraduate-study/international-applications/applications$`.

Fixed deadlines in year-labelled strings in the direct international block; no dated teaching start in the same block. Ignore 2026 row and stop before VTAC. Require explicit separate offered-term and course-level override checks.

### Sydney runnable layout (draft 86)

```json
[
  "audience_line=International students",
  "start_heading=### {year} start dates",
  "stop=Important notes and exceptions",
  "relative_term=Semester 1 (Feb)|Semester 1",
  "relative_term=Semester 2 (Aug)|Semester 2",
  "relative_offset=of the year prior to commencement|-1",
  "relative_offset=of the commencing year|0",
  "include_level=bachelor",
  "exclude_title=Sciences Po|Honours|Doctor of (Medicine|Dental Medicine|Clinical Dentistry|Physiotherapy|Veterinary Medicine)|Graduate Certificate in Pharmacy Practice|Master of (Speech Language Pathology|Indigenous Languages Education)"
]
```

The two parser outputs include their signed start labels and checkable relative closing dates. No rule activated, no catalogue or consumer write, no independent qualification and zero capture credits. The ANU re-read was stored-only (estimated US$0.0005).
