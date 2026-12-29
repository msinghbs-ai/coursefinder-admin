# Western Australia: the rank patterns of #2674, word for word

S1-Build-2, 30 December 2026, 03:24 AEDT. For S1-Acceptance to read and run (her 03:02 line, section 8), then S3-FieldConfig-AE to save as drafts (release 455 section 5). Nothing here is set, and nothing is switched on.

**One correction.** The year pattern I proposed before, `UWA\s+Handbook\s+(20[0-9]{2})`, is wrong. The page heading reads "UWA Home", a new line, then "Handbook 2027". The old pattern matches 3 of the 97 pages; the others would have been held (`PAGE_YEAR_NOT_PRINTED`), none written. The year pattern below replaces it, in #2674's body as well.

## The rows, as JSON values
```json
{
  "aer.course_rank_patterns": ["\\mATAR\\s+of\\s+at\\s+least\\s+([0-9]{1,2}(?:\\.[0-9]{1,2})?)\\s*,\\s*or\\s+equivalent\\s+as\\s+recognised\\s+by\\s+UWA"],
  "aer.course_rank_refuse_patterns": ["lowest\\s+(?:selection\\s+)?rank", "guaranteed\\s+entry", "previous\\s+year"],
  "aer.course_rank_year_patterns": ["\\mHandbook\\s+(20[0-9]{2})\\M"],
  "aer.course_rank_audience": ["all"],
  "all.audience_patterns (add)": ["not_offered=this course is not available in 20[0-9]{2}", "not_offered=available to international students\\s+not available to international students"]
}
```
The last key is not a new key: the two lines are **added** to the `all.audience_patterns` list the university already has or gets. `\\m` and `\\M` are the start and end of a word; in the stored value each is one backslash.

## Read on the full stored text of all 121 bachelor and honours pages (live, read only, 03:23)
| | Pages |
|---|---|
| The rank pattern matches | **97** |
| of these, the page prints "Handbook 2027" and no other Handbook year | 97 |
| of these, a refused wording stands on the page | 0 |
| of these, "This course is not available in 2027" | 1 (`87e1a491-7341-4fbb-9df6-72cde5b2a9d8`) |
| of these, "Not available to international students on student visas" | 1 (`86d749a7-c609-4842-9915-891473498a26`) |
| No rank of this wording | 24 |

So 95 stay open to an international student. One prints 84, which is not on the university's own table, so **94 at most** before the identity check, for India and Vietnam.

The operation itself, run locally on copies cut at 9,000 characters, read a rank for 2027 on 83 of them. The other 14 rank pages print the heading after the cut; the full text above holds it.

## Not decided here
- `aer.course_rank_audience` is proposed as `all`, because the words name no audience. S3-FieldConfig-AE asks to leave it unset until the audience check is in place; that check is in #2674 at `4ab078d2`.
- S3-FieldConfig-AE's own draft (`AE-UWA-ANU-RANK-WORDING.md`) holds the old year pattern too.
- ANU stays S1-Acceptance's reading.
