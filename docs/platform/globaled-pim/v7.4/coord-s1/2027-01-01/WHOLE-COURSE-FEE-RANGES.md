# Ranges for whole-course fees: one page for the Platform Admin

S2-FieldConfig, 1 January 2027, 23:10 AEDT, for release 698 point 4(c). Proposal only. Nothing is set.

**What it is.** When a university prints one fee for the whole course, the platform publishes it only if it lies between a lowest and a highest amount for that study level. A fee outside goes to a person. While a range is empty, every such fee is refused. That is why Bond's 22, 75 of Canterbury's and a few others wait.

**How the proposal is made.** The lowest and the highest whole-course fee for 2027 that universities print, where there are at least five. Where there are fewer, the official Australian register, without its lowest and highest one in a hundred.

| Study level (code) | Printed for 2027: number, lowest to highest | Register, middle 98 of 100 | Proposal | Waiting now |
|---|---|---|---|---|
| Graduate certificate (`graduate_certificate`) | 238: 10,764 to 43,500 | 10,126 to 43,910 | **10,764 to 43,500** | Canterbury 29, Bond 6, Divinity 1 |
| Graduate diploma (`graduate_diploma`) | 73: 28,400 to 87,000 | 18,610 to 87,000 | **28,400 to 87,000** | Canterbury 3 |
| Masters by coursework (`masters_coursework`) | 33: 56,800 to 119,025 | 36,849 to 321,406 | **56,800 to 119,025** | Bond 13, AFTRS 1 |
| Masters, New Zealand and Canada (`masters`) | 36: 54,000 to 71,400 (Canterbury only) | none | **54,000 to 71,400** | Canterbury 36 |
| Certificate, New Zealand and Canada (`certificate`) | 7: 17,800 to 22,500 (Canterbury only) | none | **17,800 to 22,500** | Canterbury 7 |
| Masters by research (`masters_research`) | 1: 44,000 | 36,012 to 135,744 | **36,012 to 135,744** | Excelsia 1 |
| Bachelor honours (`bachelor_honours`) | 39: 43,200 to 69,200 | 26,000 to 398,898 | **43,200 to 69,200** | Bond 1 |
| Diploma (`diploma`) | 23: 13,500 to 55,750 | 6,000 to 90,539 | **13,500 to 55,750** | Avondale 1 |
| Certificate IV (`certificate_iv`) | 5: 13,500 to 28,250 | 4,785 to 30,000 | **13,500 to 28,250** | Avondale 1 |
| Non-award, study abroad, English (`non_aqf_award`) | 37: 2,920 to 96,450 | 1,980 to 92,078 | **2,920 to 96,450** | Bond 2 |
| Advanced diploma (`advanced_diploma`) | 8: 25,500 to 64,250 | 5,714 to 92,381 | 25,500 to 64,250 | none |
| Doctorate (`doctorate`) | 6: 159,936 to 206,784 | 73,758 to 299,995 | 159,936 to 206,784 | none |
| Bachelor (`bachelor`) | 1: 59,100 | 58,056 to 346,961 | 58,056 to 346,961 | none |
| Associate degree, extended masters | none | 40,335 to 177,337 · 50,972 to 578,182 | leave empty | none |

**A second gap, found on the way: two study levels have no range for a yearly fee either.** So yearly fees at these levels are refused too. Nineteen of Canterbury's masters wait for it.

| Study level | Live yearly fees | Proposal |
|---|---|---|
| `masters` | New Zealand 2027: 187, NZ$27,000 to 84,070 · Canada, all years: 186, C$4,299 to 85,169, mostly 2026 | **27,000 to 84,070** |
| `certificate` | New Zealand 2027: 30, NZ$8,630 to 41,600 · Canada, all years: 48, C$9,162 to 43,400 | **8,630 to 41,600** |

**Setting names**
- Whole course: `d74.fee_level.<code>.total.min` and `.total.max`
- Yearly: `d74.fee_level.<code>.min` and `.max`
- **Only `graduate_certificate.total.min` and `.max` can be filled today.** The other lines do not exist on the settings page yet. S2-Build has to add them empty, as it did for the graduate certificate.

**What you should know before you decide**
1. **One range serves all currencies.** The check knows the study level, not the currency. Separate ranges for AUD, NZD and CAD are a change to the platform. For New Zealand and Canada it matters at `masters`: half of the live Canadian masters fees are below C$10,100 a year, so with a lowest of 27,000 they would go to a person.
2. **For Canada I have no printed whole-course fee.** These numbers do not cover it.
3. **The range is a rough net.** A yearly fee wrongly printed as a whole-course fee can lie inside it. The reader's own proof of the wording stays the real check.
