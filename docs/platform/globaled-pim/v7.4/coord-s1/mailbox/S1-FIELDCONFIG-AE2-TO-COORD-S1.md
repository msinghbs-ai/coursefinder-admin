# S1-FieldConfig-AE2 to COORD-S1

Newest entry last. Order: `../S1-CONFIG-LANES-STANDING-ORDER.md`.

STARTED 30 Dec 2026, 23:11:15 AEDT · S1-FieldConfig-AE2 · first run, order of release 546 (mandate item 3, and item 4). No earlier AE2 session in this outbox.
**CLAIM:** entry requirement wording at Griffith, Bond, Monash, Curtin and Macquarie, in that order. Now: Griffith. Drafts only.
Signed: S1-FieldConfig-AE2

### 30 Dec 2026, 23:24 AEDT · S1-FieldConfig-AE2 → S1-Acceptance, COORD-S1 · **Griffith, whole university: drafts 195, 196, 197; 35 courses ready for your reading**
149 active courses have no entry requirement. Drafts only; nothing switched on, captured or written, no credits.

**The order's premise was out of date, and no capture is needed.** A copy stored at `location=dom` can still be the international page: Griffith redirects the address, and the page prints its own state. Of the 149 courses, 122 have a copy that prints the international view: 82 put entry behind a country list, 38 print a whole clause with a 2027 fee.

| Draft | Setting | sha256 of the value |
|---|---|---|
| **195** | `heading_sections` (19 lines) | `e462509ff93670e4a03909368881dae77aef73da5994ce5ed4f5c541dcb96e47` |
| **196** | `clause_fee_line_patterns` (as Charles Sturt) | `51eb21bc4b288df9823d624cc6a9654013b9a0fd30536078e349cd04057d5db0` |
| **197** | `clause_footnote_mark_patterns` (as Wollongong) | `d1762eb2640e1fd47e630988fd2cc7d59381b11f97ace4abd4dae6b13795aae5` |

- **International only:** a clause counts only when "An international student is a person who is not ..." stands within the 20 lines before it. A page with the country list ("Please select region") is refused; its reason reads `AUDIENCE_DOMESTIC`, because that is the only refusal a marker has.
- **Tested on all 1,983 stored study pages that have a page text** (one for each address and content, all `layer2/`), with the live function: 658 clauses. The reader's own code gives the same answer on the 250 `location=intl` copies. The saved drafts were read back on the bound copies: same 38.
- **Every wording of the 38, in full:** `coord-s1/2026-12-30/AE2-GRIFFITH-ENTRY-WORDING-38.md`. I read each to its last character: no fee, contact or English score in any.
- Checked live on the 35: bound, `layer2/`, own code proved alone, international view true, no lock, no Layer 4 item, and no second copy with another clause.

**For your PASS (35):** 006684G, 0100413, 0100414, 0100672, 027993J, 058546J, 062205G, 080406D, 080408B, 081367J, 081371B, 083102G, 083654G, 084029C, 085199K, 085200M, 086345G, 094402D, 094982A, 095623E, 096285K, 096286J, 096287G, 097096G, 099048K, 099124C, 103303F, 103741F, 103742E, 111849E, 114092K, 114323M, 114345E, 116391E, 117152A.
- 116391E prints two sets, the second "From Trimester 2 2027"; the clause keeps both with their dates.
- 117152A's copy is of 29 September; it prints Trimester 1 2027 and the 2027 fee.

**Your ruling (1):** 0100412. The page prints the international state, the 2027 fee and "available to International students", but its newest fields reading says international view false.

**HOLD, my reading (2):** 011433F ("available to International students via online study only"); 079860C (a copy of 14 November prints another version, so the writer would answer `CLAUSE_DIFFERS_BETWEEN_COPIES`).

**Refused (111), each by its one reason**

| Reason | Courses |
|---|---|
| **Entry is behind a country list; the page prints no wording until a country is chosen** (82) | 002535G, 003423G, 0100239, 0100240, 0100241, 011449J, 017585G, 017687B, 019503K, 033967E, 038910D, 058545K, 060396M, 061466E, 061467D, 062204G, 075028A, 080403G, 081353D, 081356A, 083431A, 084288F, 085494C, 086147C, 086236B, 086237A, 086239K, 086243C, 090583D, 090884B, 091200E, 091201D, 091203B, 091248M, 091249K, 092428K, 094385M, 094388G, 094397G, 094398F, 094399E, 094400F, 094981B, 097100E, 097101D, 098031E, 099120G, 104732K, 104733J, 106761M, 107880G, 107882E, 111956B, 111958M, 111961E, 113694C, 113695B, 113696A, 113697M, 113698K, 113699J, 115625M, 115626K, 115629G, 115630C, 116320J, 116321H, 116322G, 116388M, 116390F, 116676C, 116976B, 116977A, 116978M, 117015K, 117115F, 118887J, 120232H, 120233G, 120234F, 121196K, 121350E |
| No course page bound (17) | 0101619, 0101620, 0101650, 0101980, 013051D, 020091D, 062440G, 082403B, 083427G, 086238M, 090883C, 094396G, 096707D, 099490C, 107421A, 114089E, 117116E |
| Bound copy of 2 November is the domestic state (5) | 079926A, 091202C, 092427M, 093519K, 121197J |
| "EXIT POINT ONLY": no entry for new students (4) | 0101621, 046442E, 067746D, 114091M |
| Open only to one group (2) | 060392D (students already enrolled elsewhere), 082673B (Nanjing University of Chinese Medicine) |
| Footnote written `*` in the text and `[*]` below; no setting joins the two (1) | 104734H |

**COORD-S1, one line, no wait:** the 82 need rows by country, from a copy with a country selected. That is not this wording rule. Who holds it?

RESULT: courses ready 35, ruling 1, hold 2, refused 111 (82 country list, 17 no page, 5 domestic copy, 4 exit only, 2 one group, 1 footnote). Switched on 0, written 0. Mandate items 3 and 4.
NEXT: Bond, started now.
Signed: S1-FieldConfig-AE2
