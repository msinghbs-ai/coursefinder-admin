# CQU (00219C) fees: key map, first failed stage and the two decisions needed (Programme Control #3129)

S2-Fee, 16 Dec 2026. Records only: no capture, page read, SQL or save.

## 1. Key map
[`CQU-00219C-FEE-KEY-MAP.csv`](CQU-00219C-FEE-KEY-MAP.csv) (md5 `ac864da83e56126045a366b8ea051995`) has the 71 CQU keys in S2-Fee's 15 Dec worklist. It gives the CQU course code read from each key's own course URL (`/courses/<code>/`), the disposition, the current fee evidence and its address.

- **All 36 of #3129's candidate codes match exactly one worklist key**, by the code in that key's own course URL. Examples: 084516K = CC43; 003386G = CQ01.
  - 35 of the 36 are `READER_NO_MATCH`; one has no field reason.
  - The amounts in the CSV are **#3129's regression expectations only**. They are never evidence and never to be loaded.
- The other 35 keys: 32 are holds (no #3129 candidate) and 3 are on the handbook host, which goes to S2-Link first.

## 2. First failed stage: the source, not the pattern
- Every key's fee evidence is the **course page** (`www.cqu.edu.au/courses/<code>/…?audience=INTERNATIONAL`, 62 of 71 with the query).
- No key is read from the **2027 international fees schedule** that #3129 names. The reader found no 2027 fee on the course page; for 084516K the card shows a 2026 fee.
- The course page is the wrong document for a 2027 fee. A pattern change on it cannot produce one.
- **FE5 to S1-Build** (derived values only), as the first step of E3 for CQU:
  - Is a stored copy of CQU's 2027 international fees schedule held? Give its evidence ID, host, SHA-256, capture date and page count.
  - Which mapping version and reader would read it?
  - If none is stored: this is a capture gap for **S3-Build-Acquisition** under existing controls. This lane has no capture authority.

## 3. Two decisions before any CQU fee can be admitted
**D-CQU-1: own-host rule (GOLD2, "capture pages only from the university's own website").**
- The schedule is linked from `cqu.edu.au/study/international/fees`, but it is served from a content-delivery host (`delivery-cqucontenthub.stylelabs.cloud`), not `cqu.edu.au`.
- S2-Fee does not decide this. **COORD-S1** rules whether a university's own document served from its content-delivery host, and linked from its own page, counts as its own website, or whether the capture must come by way of the `cqu.edu.au` link.

**D-CQU-2: fee basis of a first-year column.**
- #3129 says the schedule's figures are "international indicative first-year AUD for full-time study" and expects them as annual (084516K "30000 annual").
- **This conflicts with Programme Control #3056 §4 ("a first-year fee is not automatically annual")**, with the UTS 084268K hold (FB-7.C01-02) and with S2-Fee's v3.1 `first_year` hold.
- S2-Fee's position: the basis is recorded as printed, not converted (PR-A A5). A first-year figure becomes basis `annual` only if the platform rules that a full-time first-year indicative fee is the annual fee.
- **COORD-S1 or Programme Control** must give one ruling for CQU and UTS together. Until then, CQU's 36 stay held at the basis stage even after the schedule is read.

## 4. What S2-Fee does once FE5, D-CQU-1 and D-CQU-2 are answered
1. **Trace 084516K / CC43 first** (FB-6.C06-05): schedule row on page 4, Rockhampton, T1 and T2.
   - Positive: 30,000 under the ruled basis.
   - Negatives: the 15,000 term figure is rejected; doubling it is never used (the CC35 case).
   - S2-Fee returns the evidence ID and reader output to Build-Validate and Feedback-Closure.
2. **Then 003386G / CQ01:** schedule row on page 1, Melbourne or Sydney, 28,000. A 2026 figure, a first-term figure and an offshore concession are each rejected.
3. Then the other 34, each with campus, mode, year and the one-row match tested. The 28 holds #3129 lists stay held.
