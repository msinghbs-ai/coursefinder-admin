# University of Otago, New Zealand (ab12c7f8): record

S1-FieldConfig-NZCA, 31 Dec 2026, 01:31:08 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row, with evidence, quote and entry wording: [`OTAGO-SETTINGS-V4.csv`](../coord-s1/2026-12-31/OTAGO-SETTINGS-V4.csv) (md5 d0b22bfda9e60347f53374e0bf8a0352).

## State by field (162 courses open to international students in our catalogue, 252 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 125 | **2 new** (OO0028 44,415; OO0507 43,785); 2 more once their page is linked (OO0212 54,530; OO0015 49,350) | 16 print a range; 13 "To be confirmed"; 6 health degrees change price by study year; 5 closed; 2 print 2026 only; 2 pages gone (404); 1 total or annual (OO0067) |
| Start dates 2027 | 0 | **10 from the newest copy, 8 more from the copy of 2 November** (1 March, 12 July) | 140 pages print no dated start: postgraduate pages have none, health pages say "Mid-February" |
| English | 131 | **126 courses, 18 of them empty today** | Dentistry 6 (7.0 in each band, no overall printed); teaching 2 (the page sends the reader to the Teaching Council); 5 closed; the rest have no page, no level or a shared page |
| Entry wording | 0 | **94 courses, plus 5 once their page is linked** | 26 print no admission block (bachelor degrees); 6 with a rule for domestic students; 6 with no qualification named; 8 refer to another clause or note; 5 dentistry courses print a further condition after the block (three of them a rule for overseas applicants) |
| India and Nepal | 0 | none | The entry page loads each country's rule from a drop-down ("Loading..."); no stored copy holds it |
| Description | 131 | Not drafted | 31 have none |
| Delivery mode | 121 | Not drafted | 41 have none |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v4 | fees, starts, English; replaces v1, v2 and v3 | md5 c5ec9bb54c8983deeaed6c44210bf9a2 |
| Rule 240 | entry: headings | sha256 08270e25f8b8e4e13198427287019e59b925f53ca68c7d5733dabacbb05fd606 |
| Rule 241 | entry: fee lines | sha256 730d1dd2452cec07931474d251b5a1260e7d3e602ec2dc0f3dd0e620818d504d |
| Rule 242 | entry: footnotes | sha256 fb8416d8ef9f18033ae494ac855a98579d36fe9a37d53ac257b506ecb90e46fd |
| Rule 246 | closed programmes, in the page's own words | sha256 490b644eaf1c43219b76559413a04bee7aae37dfc1c743522f8631d64068ee4c |
| Rule 247 | names: rule 1771 with four more short forms, (EdD), (GDip...), (MB ChB), BSW(Hons) | sha256 7f8acd1da1b3ba3ade2756bb2dedf85dfc2e571b9715ad8bc261afaa1408976e |

## How it reads, and why
- **The basis question of 26 December is answered by the page itself.** Under Fees and scholarships it prints "Estimated annual tuition fees ... International 2027", and below that "The yearly tuition fees listed above". The amount is read there and stored as a year. A programme of "1 semester" is read from the overview panel beside its duration, as the whole award (`total`).
- **The site serves two forms of the same page**, with and without the panel that holds the fee, the dates and the English line. All but a few copies of 11 December lack it. Of the 129 addresses whose newest text is tonight's, 53 have it and 76 do not. A second plain read of three gave the same short form. **A page without the panel is absent, not a contradiction** (COORD-S1, 27 Dec, QUESTION 46): the newest copy that prints 2027 is named in the list with its date.
- Of 48 pages where tonight's copy and an older one both print a fee, 46 agree. Two changed: Bachelor of Dental Surgery 117,915 to 114,535, Bachelor of Oral Health 52,605 to 51,955. In November these were an average of all years; the university's list prints each year.
- English: one page gives an undergraduate standard (6.0 / 5.5; PTE 50 / 42), a postgraduate one (6.5 / 6.0; PTE 58 / 50) and the programmes above it: social work (7.0 / 7.0; PTE 66 / 65), Master of Laws (7.5 / 7.0). Each course's own page prints its study level.
- Entry: every qualification page prints its regulations under "Admission to the Programme", closed by the next regulation heading.

## Test
- `fields_v1` on **every stored copy: 1,055 copies of 208 pages**, reader 8fd9acd95189, 0 failed (jobs 8a193780, 01b57738, draft v2). 246 fees, every container check true. Draft v4 again on the 266 copies that print a fee or a date (job 9144b8f9): same amounts, periods and dates; the start checks that failed under v2 because the quote was too long are now true.
- Entry rule on the same 1,055 copies: 790 blocks found, all opening at the first line; the wording changed over time on 9 pages, and the newest is used.
- Against the university's own four fee lists (21 October): 66 agree, 10 differ, 35 are not in them or are listed by subject.
- Captures: 143 pages stored, 147 Firecrawl credits, three windows, all closed. Two addresses answer 404.

## Tried and closed, do not repeat
- A read with a declared 6 second wait came back refused (NOT_ENGLISH), twice. Not tried again.
- A second plain read of a page that came without the panel gives the same page.
- Medicine, Dental Surgery, Pharmacy, Physiotherapy, Medical Laboratory Science, Oral Health: one figure on the page, a different price each study year in the list. A person decides which figure a student should see.
