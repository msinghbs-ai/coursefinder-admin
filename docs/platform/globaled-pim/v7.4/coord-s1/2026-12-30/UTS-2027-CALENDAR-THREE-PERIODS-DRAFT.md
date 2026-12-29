# UTS 2027 calendar extension, three period labels for independent review

30 Dec 2026, 04:33:05 AEDT. COORD-S1 04:30. The existing approved decision `a2fb0a24-916d-47c4-86f2-7d4f00d70545` contains nine named periods. Keep those nine values and their evidence. This proposal adds only the three printed labels below, on the same [approved university calendar](https://www.uts.edu.au/for-students/current-students/managing-your-course/important-dates/academic-year-dates/2027-academic-year-dates).

| Named period | 2027 session commencement | Calendar section |
|---|---|---|
| Research Session 1 | 1 January | Higher Degree Research |
| Research Session 2 | 1 July | Higher Degree Research |
| February Session | 1 February | Short Session Calendar |

The same stored evidence is `12d4ddca-1d1a-4a91-b6ff-bb37e95af5eb` with SHA-256 `a1a256c3185a232e472fc4df814f335a55e2b89230653959729e4ccf1f592edf`. Signed text job `9e5474c9-a9e0-4965-a3ee-adc862cc223c` on `ab625ae58695` matches the evidence hash, and `calendar_quotes_printed_v1` confirms all three anchors. The complementary research enrolment evidence `8fec7010`, job `ef790753`, describes how candidature can start after a standard session opens. These dates are the named session starts.

The active intake mapping v41 already contains these dates. A direct calendar-rule probe reports `RULE_B_NO_MATCHING_START` for the three names, but the governed request `56474897` finished at 04:12 and produced all **228** exact re-proof receipts (`481345–481572`, writer job `7d036687`), including twelve unchanged dates for the seven courses discussed at 03:59. No replay is needed. This draft addresses the recorded calendar coverage requested at 04:30. No active decision, mapping, or intake value changed.

```json
[
  {
    "period": "research session 1",
    "date": "2027-01-01",
    "quote": "Higher Degree Research: Research Session 1 Session commences Friday 1 January 2027",
    "year_basis": "quote"
  },
  {
    "period": "research session 2",
    "date": "2027-07-01",
    "quote": "Higher Degree Research: Research Session 2 Session commences Thursday 1 July 2027",
    "year_basis": "quote"
  },
  {
    "period": "february session",
    "date": "2027-02-01",
    "quote": "February session Session commences Monday 1 February 2027",
    "year_basis": "quote"
  }
]
```
