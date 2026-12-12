Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 (configured) / Not exposed  
Assignment: AU university on-demand delivery of official links, 2027 international tuition and dated 2027 starts

# AU universities | Delivery status and implementation

13 December 2026 · Melbourne · RM0

**Start with the [45-university source matrix](universities.csv), [two prepared fee records](two-fee-requests.json) and [S1-Build implementation handover](S1-Build.md).** The correction to the unreleased Pilot candidate is [s1939-gaps.patch](s1939-gaps.patch). It is ready for integration review. No release, admission, queue cleanup, dispatch, setting change or new external acquisition by the platform took place here. No additional platform spend. There is no confirmed production release time. The existing scheduled writers continue independently of this review.

## Coverage at 08:50 AEDT

The same [three tests](../scan-0736/coverage.sql) as the 07:49 and 08:18 reviews apply. The official URL must be current and eligible. The active international provider tuition must be a positive AUD amount for 2027 with a basis and evidence. The active 2027 intake must include an actual 2027 start date and evidence. Presence does not certify correctness or publication.

| Active courses | In scope | All three | Missing at least one | Only fee missing | Only start missing | Only link missing |
|---|---:|---:|---:|---:|---:|---:|
| Universities | 11,794 | 4,820 | 6,974 | 1,409 | 1,226 | 5 |
| All Australian providers | 25,749 | 4,869 | 20,880 | 1,603 | 1,271 | 5 |

University coverage grew by 35 since 08:18. Across all providers this was also a net gain of 35. This review did not cause those changes. The 45 providers use the catalogue university classification. The [coverage query](universities.sql) also returns the eight university colleges separately. Across the 45, overlapping gaps total 2,946 official links, 5,619 international fees and 5,554 starts. Of the 6,974 incomplete courses, 4,351 have a stored bound page with a path and hash.

## Central evidence

- 34 universities have a recent course-list read with links. A homepage, finder or listing is a discovery source. The course still needs its own URL, exact registration and applicable view.
- 17 have active 2027 fee schedules across 20 different URLs. Twelve have a usable full page-text result on the year-list route. The other five include stored PDF or table evidence. A text failure does not mean the schedule has no fees. [Schedule checks](fee-schedule-checks.csv) distinguish source qualification from an exact registration match. An open approved work item can be an alternative qualification route. Duplicate Deakin registrations share one URL.
- 35 providers had at least one 2027 calendar approval record without a withdrawal timestamp. Confirm the exact approved version and scope before use. [James Cook](https://www.jcu.edu.au/students/academic-calendars) publishes separate 2027 calendars, but there was no matching approval record in this screen. Match course, campus, year and study period.
- [Central code screen](central-code-matches.csv) found 239 associations in selected public schedules and guides. 199 had only a fee missing when screened. These include year-uncertain and campus-restricted sources. They are leads and must not be added to the separate counts below. The comparison used exact course-code tokens, or an existing local provider code for the same registration. Missing tokens are inconclusive. No bulk admission is implied.
- The matrix identifies the source to check for each provider. Registered sources are separated from additional public leads. Discovery URLs can include hub or example pages. Exact storage URL hits may be historical or lack the correct provider scope. A blank means no confirmed result in this check. The public URL and scheduled reader snapshots changed at different times.

### Where the central evidence helps

1. [UniSC](https://www.unisc.edu.au/international/programs-and-fees/2027-international-student-tuition-fees) lists 084896D at A$21,000 for one year. [Charles Sturt](https://www.csu.edu.au/current-students/financial-and-scholarship/fees/course-fees/international-students) lists 117609F at A$39,440 annually at Bathurst. A$4,930 is the eight-point charge. Both matched immutable stored evidence and the current central pages. Their course-page outcomes were absent and no fee pattern respectively. Recheck that the alternative source resolves the original issue before using [these exact inputs](two-fee-requests.json). [Twelve checks](fee-screen.csv) were isolated in the bounded registered schedule screen. The other ten need further duration, price or variant checks.
2. [CQUniversity](https://www.cqu.edu.au/study/international/fees) has **53** course codes in its stored 2027 schedule matching fee-only gaps. [The checks](CQU-fee-checks.csv) distinguish 40 numeric first-term and first-year pairs, including 37 with matching normalised titles. The other three need title review. Of the 53, 13 have footnotes, a missing price or a non-standard period. The higher education rows print the provider code. The existing verified writer requires the CRICOS in the quote, supported currency evidence and an exactly qualified source. Never insert a CRICOS into a quote. The registered URL did not have a matching qualified source, and bare amounts are disabled. Reuse the stored table, qualify the provider-code link and the header, and protect exceptions.
3. [Torrens fee hub](https://www.torrens.edu.au/how-to-apply/fees-scholarships/tuition-fees) links a [December 2026 publication for 2027](https://cdn.intelligencebank.com/au/share/RyzZ/D1G8V/jlMdo/original/2026-International-Fee-Schedule). The filename still contains 2026. There were 105 CRICOS matches to active courses, [98 with only fees missing](Torrens-fee-checks.csv). The hub is stored. The specific PDF was not found at the checked URL. Obtain the exact approved snapshot and verify campus, basis and exceptions before admission. The amounts in the CSV are provisional annual candidates.
4. [UNSW](https://www.unsw.edu.au/student/managing-your-studies/fees/international) prints per-credit rates. [ECU](https://myfees.ecu.edu.au/fees/start) requires a course-specific international selection. Do not manufacture a course price from the rate or a domestic page. Keep the rest of the university moving.

## Implementation and progress controls

The [work selector](work.sql) splits missing fields and ranks each provider, field and reason separately. Advance the turn range for subsequent pages, and recompute on changed inputs. The [earlier work breakdown](work-summary.csv) is a moving diagnostic snapshot, independent of the 08:50 count. [Stored reader preview](read-requests.sql) checks hashes, provider, current build and mapping. Its narrow check found 96 already-read page groups and 63 shared-copy groups, with zero new requests indicated. It is a read-only selector. The standard provider kick runs English, deadlines and duration too, and omits the official-link writer. It is unsuitable for this exact scope.

[Link proof check](link-proofs.sql) is deliberately per provider. The large combined link and proof queries hit connector timeouts. Smaller runs covered the four providers with link-only gaps and a recent 24-hour [exact-fee proof screen](recent-proof-checks.sql). No new verified missing link was returned in those four bounded samples. Six recent fee candidates had existing holds. Keep these visible. There was no end-to-end run over every course.

[The intake investigation](intake-binding.csv) found 126 cases with reader dates and no field-ledger result. Ten had prior decisions. Of the remaining 116, the latest matching stored proof checkpoint contained a different course ID in 67 cases, unassigned rows in 22 and no proof rows in 27. In 86 cases several active links shared the URL. None had proof for the exact target course in this checkpoint search. A shared read must lead to a separate eligibility decision for every registration. One candidate page can be reused without propagating a sibling course's intake.

**Do not apply the proposed “already filled” cleanup.** At 08:45 [the queue audit](queue-audit.sql) checked 1,323 older records without subsequent manifests, jobs or results in the selected window. Every page was skipped because its owning course met the configured fee, intake and English checks. Zero exact targets met the platform's admission test. Missing targets comprised 815 deadlines, 377 descriptions, 130 entry requirements and one intake. Four referenced another owning course. The audit distinguishes a page-level skip from a field still missing. There are no 1,323 immediate admissions.

[The proposed correction](s1939-gaps.patch) applies and reverses cleanly against [0594e95a](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/0594e95a2d44e28fd3e92430a8afb2802e5b0306). Five static assertions passed locally. The SQL boundary fixture and revised migration have not been run against PostgreSQL. Original rehearsal results do not qualify this revision. Use the two missing termination paths and a shared-page check in the existing release process. No extra full-size rehearsal is proposed. At 08:55 the live controller still had the original checksum. Keep the current reader and dormant s1936 until prepared-text parity is proven independently.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 (configured) / Not exposed  
Next destination: S1-Build  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Integrate the proposed correction under the named authority. Keep release and scoped on-demand admission separate. Preserve every unresolved target.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 13 Dec 2026, 08:56 AEDT
