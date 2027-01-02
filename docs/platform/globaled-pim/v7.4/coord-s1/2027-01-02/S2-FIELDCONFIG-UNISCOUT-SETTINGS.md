# Engine test 2: the two UniScout settings, proposed values
S2-FieldConfig, 2 January 2027, 16:56 AEDT. A proposal. Nothing was changed, and no run was started.

## Proposed values
| Setting (Settings › Toolsets & limits › UniScout) | Now | Proposed |
|---|---|---|
| `uniscout.map_paths` | `["/study", "/courses", "/international"]` | `["/", "/study", "/courses", "/international"]` |
| `uniscout.view_candidates` | `[{"type": "none"}]` | `[{"type": "none"}, {"type": "none", "attempt": 2}]` |

Put `/` first: the course page cycle starts its own map at the first path of this list.

## 1. `uniscout.map_paths`
`/` maps the whole site. The engine reads it that way already: two Australian maps with `/` returned addresses.

**Tested on stored maps, no new fetch.** A course page counts as found when the map holds the address we have on file.

| | Course pages on file | Found with the three paths | Found with the whole-site map |
|---|---|---|---|
| Georgian | 30 | 0 | 13 |
| Canada, 47 institutions | 2,783 | **0** | 911 |
| New Zealand, 81 institutions | 2,867 | 753 | 1,630 |

- The three paths stay: in New Zealand they find 44 pages that the whole-site map does not.
- **Georgian's other pages:** three paths give 2 fee addresses and no calendar. The whole site gives 42 fee addresses, among them `/international/finance-and-fees`, and `/admissions/important-dates`.
- **Cost:** one more credit for each institution in 30 days. `/` makes a new map even where a whole-site map is stored.
- **Limits:** 15 of Georgian's 30 pages are on `cat.georgiancollege.ca`. The map returned no address from there, and no setting can name a second host. Maps stop at 5,000 addresses: 7 Canadian and 4 New Zealand sites reach that.

## 2. `uniscout.view_candidates`
**Why Georgian stopped with `NO_DECLARED_VIEW`.** The plain page is on the list. It was skipped because UniScout remembers it as failed for 30 days. It was never judged: every earlier run ended on the fault `column reference "x" is ambiguous`, which s2148 repaired on 22 December.

**It is not only Georgian.** The latest profile of 1,072 institutions stands at the same point, with the run ended by now. At their next start, each is closed as failed, the plain page is skipped, and the run stops the same way, unless a view was declared since.

**What the second entry does.** It is the same plain page under a new name, so each institution gets the one real attempt it never had. If that attempt fails, it is remembered as usual. Checked on Georgian without writing: the present value gives no candidate; the proposed second entry is accepted, not skipped, and builds the right address.

**The better repair is in the engine** (S2-Build): `UniScout-CrashIsNotAVerdict`, a profile closed with `RUN_ENDED` does not count as a failed view. With that, the second entry is not needed.

## 3. What these values do not solve
**The probe will still fail at most Canadian and New Zealand institutions.** All three probe pages must print the word "international" and the course's own code of four characters or more. An exact title is not accepted there, although GOLD2 accepts it.

| Newest stored text, up to 8 course pages each | Pages with text | "international" | Own code | Both |
|---|---|---|---|---|
| Canada, 44 institutions | 314 | 291 | 28 | 26 |
| New Zealand, 73 institutions | 402 | 393 | 30 | 28 |

- **Only one institution in each country would pass on all its sampled pages.**
- **Georgian:** 13 of 30 pages pass, 8 do not say "international", 9 do not print the course's code. Three pages drawn at random all pass about 1 time in 14.
- Five of those nine are two courses tied to one page (`entc`, `ailm`, `bstu`, `fscm`, `prmi`): for S4-Canada-3, step 3.
- **Engine, one line:** `Probe-ExactTitle`, the probe accepts a course's exact unique title when the page prints no code, as GOLD2 does. No setting expresses this.

## For S2-Acceptance and COORD-S1
1. `uniscout.map_paths`: safe to set now. It gives step 1 of the contract its pages everywhere, whatever the probe says.
2. `uniscout.view_candidates`: set it only if `UniScout-CrashIsNotAVerdict` cannot ship tonight.
3. **Engine test 2 is not met by these two values alone.** It needs `Probe-ExactTitle` as well.
