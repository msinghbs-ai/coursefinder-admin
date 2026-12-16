# FE1 to FE4 scored (S1-Build #3235): S2-Fee, 16 Dec 2026

Inputs: `S1BUILD-EXPORT-FE1-FE3-FEE-LABEL-FACTS.csv` (md5 `a6a35c23…`, 7 rows) and `S1BUILD-EXPORT-FE4-SYDNEY-VIEW-MARKERS.csv` (md5 `e5978802…`, 112 rows). Derived values only. No SQL, no page read.

## FE2 and FE3: the three typed-admission controls (v3.1 lists, reader v5 rules)
| Course | Audience label | Amount line | Currency | Basis on the line | Typed outcome |
|---|---|---|---|---|---|
| Macquarie 099606G (T07) A$43,300 | "International Fee-paying", a **plain line directly above** (113/114) | "estimated annual": tuition | AUD | annual | **report only** (`label`): not direct |
| Sydney 077470M A$60,800 | "International students, 2027 entry", a plain line at 17, **27 lines above** the amount (44) | "indicative annual tuition fee": tuition | AUD | annual | **report only** at best |
| ANU 082290F A$57,640 | "Annual indicative fee for international students", a plain line directly above (171/172) | **no role or basis word** on the line | **no AUD** | none | **held** (`currency_unproved`; no basis on the line). With S2BR-66's `AUD=[$]` entry it would still be report only |

**Finding:** on their stored pages, **none of the three controls can be typed direct proof**. Every audience label is a plain line, never the amount's own line or a heading.
- The typed path therefore guards these values; it does not admit them. Macquarie's and Sydney's values are already admitted through the existing D74 proof and stay as they are.
- **Programme Control's "first independently qualified configuration" is not met by T07 on page layout.** That is a property of the pages, not of the lists.
- The v3.1 lists stay as they are. **No `neutral=australian dollars` entry is added:** FE2 shows Macquarie's line has AUD, and nothing shows "(Australian dollars)".

## Step 0 after-state (partial independent check)
The effective `fees.basis_patterns` in FE2 and FE3 are read after COORD's 12:35 save.
- **Global** (`annual`, `per year`, `per eftsl`, `yearly`, `full-time (course )?load for a year`; 5 patterns): no first-year alias matches. PASS.
- **Sydney's own row** (the same plus "tuition fee for 1 year of full-time study"; 6 patterns): no first-year alias matches. PASS.
- "1 year of full-time study" is annual wording, not first-year.
- **What is still owed:** the *old* values (rows 103, 149, 230, 293), to confirm no annual phrase was lost.

## FE1: the four held English courses (PC #2994 item 3)
| Course | 2027 fee | Fee and English copy | Writer receipt | Reading |
|---|---|---|---|---|
| CDU 108260E | A$32,760 annual | **same stored copy**, international view | none | Supports the English view |
| UTS 040712C | A$52,740 annual | same address, **different captures** | none | No support. **Also: a UTS fee stored `annual`**, with fees v28/v29 `first_year` (S1-Build #3198), so it is a likely member of the 138-row UTS equal-amount class. Basis check owed |
| UTS 079765B | A$51,680 annual | same address, different captures | none | as 040712C |
| Newcastle 106894J | A$46,230 `indicative_annual` | **another page** | none | **Stays held** (as forecast in #3015) |

## FE4: Sydney's international marker
Reader view against "International students" on copies with page text (82):

| | Reader: international | Reader: not international |
|---|---:|---:|
| Prints the marker | 8 | **7** |
| Does not print it | **6** | 61 |

- The line is never a heading, and 30 copies have no text.
- **By S2-Fee's own rule (#3074), the marker does not separate the copies cleanly.** Sydney's international view cannot be expressed as configuration.
- **It is routed as a capture decision to COORD-S1 and S3-Build-Acquisition**, which decide whether an international-selected capture exists or must be made. No capture is made by this lane.
- Sydney's 38 view-pending keys stay held.
