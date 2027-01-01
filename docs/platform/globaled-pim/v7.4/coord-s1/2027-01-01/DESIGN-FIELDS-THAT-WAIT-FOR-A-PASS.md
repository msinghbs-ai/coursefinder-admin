# Entry text, delivery, campus and awards in the one call: read by itself, written only after a PASS

S2-Build, 1 January 2027, 22:20 AEDT. Due Sunday 12:00 (`PENDING-V743.md`, simulation line "Not in the one call"). **Design only. No name, no code.** Request kind: platform (`PLATFORM-CHANGE-GATES-V743.md`).

**Why not simply add them to the list.** On 1 January the entry text step would have published eight Federation texts that nobody had read; five lacked a condition printed further down the page. A text can be word for word right and still not whole. No check in the platform sees that; a reader does.

## The idea in one line
The call reads these fields like all others, but a value of such a field is **proposed, not written,** until a reviewer has passed exactly that value. The next call writes it.

## How it works
| Step | What happens |
|---|---|
| 1. A setting names the fields | `admit_now.pass_first_fields`, a list; proposed: entry text, campus, delivery, awards. A field leaves the list when its reviewer trusts it, per country if wanted. Empty list: as today |
| 2. The run reads and proves | Unchanged: the same readings, the same proofs, the same refusals |
| 3. Instead of writing, it proposes | One line for each course and field: the value, a fingerprint (sha256) of it, the page and its copy, the reading. The report counts it as `held: WAITS_FOR_PASS`, by name |
| 4. A reviewer answers | PASS or HOLD with a reason, one or a list of names. The maker of the setting cannot answer his own lines |
| 5. The next run writes | Only if the value it reads then has **the same fingerprint** as the one passed. A changed value is a new line; the old PASS does not cover it |
| 6. Receipt | The normal one, with the number of the PASS in it. The way back is the same |

- **Where:** one place, `security.admit_now_named_step_v1`, which entry text, delivery and campus already go through, course by course. Awards have no step there yet: they get one around their present writer.
- **What a replaced value does:** the live one stays until the new one has its PASS. So the daily start can include entry text without risk.
- **What already fits:** a line that waits goes on the list of `ReaderGap-Queue` (#2788) as its own reason; no second list for people to look at.

## One decision for COORD-S1
Where do the waiting lines live?
| | For | Against |
|---|---|---|
| **A. A small table of its own (my advice)** | Lists pass in one step; the fingerprint is enforced by the table; nothing old changes | One new table |
| B. Layer 4 items | The screen exists | 938 items are open there already, one decision each, and the Platform Admin asked on 26 December not to be sent them |

## The five answers of the gates
1. **Settings a new university fills in:** none. It fills in its reading rules as today.
2. **Two cases that need it:** Federation, 8 texts, 1 January; Canterbury, 107 texts waiting tonight for one reading.
3. **Test:** three universities of two countries with a proved value each, and one without: nothing is written before the PASS; written after it; a changed character is refused; a HOLD stays held; empty list behaves as today, byte for byte.
4. **Undone by:** emptying the list. Lines that wait stay and do no harm.
5. **Must not touch:** fees, starts, English, links, the frozen feeds, any live value.

## Size and order
Three pull requests, each small: (1) the table, the setting and the step for entry text, delivery and campus, shipped with an **empty** list; (2) PASS and HOLD by list, for the reviewer chat and the Admin; (3) awards. (1) and (2) about one day with reviews, from Monday 4 January; (3) two days later. Campus and delivery can be passed by rule later, once 100 of each were read without a fault.

Signed: S2-Build
