# Ara Institute of Canterbury, New Zealand (87576ec2): record

S1-FieldConfig-NZCA, 31 Dec 2026, 07:23:36 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`ARA-SETTINGS-V5.csv`](../coord-s1/2026-12-31/ARA-SETTINGS-V5.csv) (51 rows, md5 a15f7cf9189d2aebb8487bb8f00c285a).

**Nothing here can go live yet.** Ara is a polytechnic, and the page proofs read only `university` and `university_college` (`d74.proof_provider_types`, a protected setting). The same holds for Southern Institute of Technology, Otago Polytechnic and Wintec.

## State by field (51 courses open to international students, 179 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 36 courses | **15: 7 that show only 2026 today, 8 that differ from the page.** 14 the same as live | 13 wait for a reader change (6 of them show only 2026); 7 pages print no 2027 international fee; 2 no page |
| Start dates 2027 | 0 | **44 courses, 66 dates** (8 courses need rule 343) | 5 pages print no full-time 2027 start; 2 no page |
| English | 51 | **3 to put right**; 46 agree with their page | 2 no page |
| Entry wording | 18 | **23 courses** | 5 have no link; 4 not found; 1 no page |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v5 | fee, starts, English for three named courses; replaces the pilot draft v4 | md5 8548bc5b4ae1e00fa06d3976046b135b |
| Rule 343 | `all.own_code_labels`: "Code NZ2416" is NZQA 2416, "Code CH3866" is our CH3866 | draft |
| Rules 340, 341, 342 | entry: headings, fee lines, footnotes | draft |

## How it reads, and why
- **One panel prints everything.** "Fees for 2027 / Domestic Fee $8,056 - $9,089 per year / International Fee $27,768 per year". Only the International Fee under Fees for 2027 is read. The words International Fee stand only on pages that say "May be available for Study Visa? Yes".
- **Starts:** "Bachelor of Social Work - Yr 1 - Feb 2027 - Christchurch / Start date: 08 February 2027". Read only after "Study Visa? Yes". Part-time starts and Year 2 or later are never read.
- **Rule 343:** CH3xxx, CH4000 to CH4039 and NZ codes are in our record. Newer internal codes (CH4051 for Social Work, NZQA 3109) are not, so the rule leaves them out and those pages stay proved by title. After the switch each copy must be read once more.
- The pilot draft v4 had a page view the save check refuses. v5 has none, so it can be qualified.

## Held, and why
- **Reader (release 346 §4, open since 28 Dec), 13 courses:** where "Valid To / December 31, 2026" stands right above "Fees for 2027", the reader joins the two year lines and refuses the fee. CH3900 CH4018 CH3757 3109 CH3700 1842 3445 (live is the same) and **3444 2594 2863 2416 2612 2596 (live shows only 2026)**. No setting gets past it.
- **No 2027 international fee on the page:** CH3714 CH3890 CH4032 3860 3861 3418 2527. Five of them show a 2027 fee: CH3714 27,768, CH4032 27,768, 3860 28,694, 3861 30,544, 2527 15,271.
- **No page:** 2831 Graduate Diploma in Hospitality Management; 2889 Enrolled Nursing (the page prints 5354, our second record of the same name).
- **No full-time 2027 start printed:** CH3757 Medical Imaging, CH3991 Midwifery, CH3890 Graduate Certificate in Nursing, 5354 Enrolled Nursing, CH4032.

## Test
`fields_v1` with draft v5 on **every stored programme copy: 699**, reader 7f3a3edb9bc5, 0 failed (jobs 418f24fb, 2c9bdbfc). 55 fees, all with the period proved; never two amounts at one address. Every fee and start of the 293 newest copies was compared with the page: none wrong. No capture.
