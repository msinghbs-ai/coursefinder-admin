# UWA official course-link preference draft 118

30 Dec 2026, 05:30:33 AEDT · COORD-S1 05:05, rule 236. Draft saved through the registered rules route and read back. Active 236 is still the base. Keep the published link and intake holds in effect until their owners clear them.

```json
[
  "^https://www\\.handbooks\\.uwa\\.edu\\.au/coursedetails\\?code=[A-Za-z0-9]+$",
  "(?i)^https://www\\.uwa\\.edu\\.au/study/courses/[a-z0-9]+(?:-[a-z0-9]+)*/?$"
]
```

The existing chooser stops at the first preference with exactly one proved address. It also stops when an earlier pattern ambiguously matches multiple addresses. The Handbook retains first priority. Only the university's specific student course paths can be a fallback. Proof uses the existing identity and page checks before ordering. The test is a selection rehearsal on existing stored evidence and conflict controls; no active re-find or write was run.

| Case | Expected and observed |
| --- | --- |
| 0100157 | https://www.uwa.edu.au/study/courses/master-of-commerce-and-master-of-translation-studies |
| fallback 102863D | https://www.uwa.edu.au/study/courses/bachelor-of-environmental-design |
| fallback 102864C | https://www.uwa.edu.au/study/courses/bachelor-of-music |
| fallback 052111G | https://www.uwa.edu.au/study/courses/doctor-of-social-work |
| fallback 114339C | https://www.uwa.edu.au/study/courses/bachelor-of-social-work-honours |
| retained 102863D | https://www.handbooks.uwa.edu.au/coursedetails?code=BP011 |
| retained 102864C | https://www.handbooks.uwa.edu.au/coursedetails?code=BP008 |
| retained 052111G | https://www.handbooks.uwa.edu.au/coursedetails?code=10970 |
| retained 114339C | https://www.handbooks.uwa.edu.au/coursedetails?code=BH017 |
| two handbook matches | No selected address |
| two student matches | No selected address |
| outside course path or external domain | No selected address |

Direct live course identity checks passed for 102863D (3a0d2c31), 102864C (ca9b5405), 052111G (94b64a2b), 0100157 (fc63e384), 114339C (cacb33c5). 078203M (b23feab8) and 003311E (f73f7da9) did not pass the exact course-identity stage and were excluded from positive selection cases. 114339C remains held for intake-year proof. The student link test does not change its Handbook link or prove a dated intake.
