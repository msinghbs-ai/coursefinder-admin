# B3: the eight live functions that name a university, one by one

S2-Build-2, 1 January 2027, 23:50 AEDT. `PENDING-V743.md` B3, IR-038. Read live at 23:40, read only. **Nothing is changed; this asks for names.** The count is that of `UNIVERSITY-FREE-CHECK.sql`: 8.

**Short: five can go, three need a small repair.** After both the count is nought.

## Five to remove: nothing live needs them
| Function | What it names | Why it can go |
|---|---|---|
| `security.lean_entry_qualify_start_v1` | 41 institutions by id, in one test list | a test of November; no function, job or screen calls it; only the database owner may run it |
| `security.admin_a15_acceptance_status` | contact addresses of universities | an acceptance check long passed; no function, job or screen calls it |
| `public.admin_governed_action` | RMIT, Western Sydney, UTS by id | knows one single action, done once on 27 October |
| `security.governed_aer_close_snapshot_v1` | the same three | only the function above calls it |
| `security.admin_layer2_ops_read` | Federation, RMIT, Queensland by name | two parts of `public.admin_read` and one unused function call it; no screen in the code asks for those parts |

**Order:** first the screen and the callers, then, 14 days later, the functions by a paste file with the Platform Admin's yes to the count.
- The card `GovernedActions` on the operations screen still shows to the Platform Admin. It goes in the same pull request.
- `admin_read` loses two branches, `layer2_ops_overview` and `layer2_ops_run_detail`.
- **Not proved:** that no person or outside tool calls these by hand. Signed-in users may call three of the five. The 14 days are for that.

## Three to repair
| Function | What it names | Repair | The two cases (check 2) |
|---|---|---|---|
| `security.fc_sch_held_v1` | four New Zealand universities by id | **Take the branch out.** It let one recovery of November go past the scholarship limit, for one request by its exact text. That request is over; no setting is needed | the ordinary limit then holds for all, as it does everywhere else |
| `security.entry_course_link_v1` | Auckland and Victoria University of Wellington by id | They are left out of one way of matching a course by its label. **The exception becomes a reader rule of the university,** read where the two ids stand now, and both get the rule in the same step | Auckland, Wellington |
| `security.consumer_api_snapshot_v1` | two course codes, Australia and New Zealand | The sample by which the frozen feeds are compared. **The sample becomes a setting.** With the same values the answer must be the same, byte for byte | one code of each country; a new country adds its own |

**The third is the delicate one.** Seven functions call it, among them the admission of values. It does not change the frozen API, it watches it. It goes last and alone.

## Names asked for, all after the sign-off
| # | Name | What | New university fills in |
|---|---|---|---|
| 1 | `Retire-NamedUniversityParts` | screen card, two branches of `admin_read`, the branch in `fc_sch_held_v1`; the five marked as retiring | nothing |
| 2 | `EntryLabel-MatchRule` | the exception as a reader rule | one rule, only if its labels need it |
| 3 | `ConsumerSnapshot-SampleSetting` | the sample as a setting | nothing; a new country adds one code |
| 4 | paste file, 14 days after 1 | the five functions removed | |

Signed: S2-Build-2
