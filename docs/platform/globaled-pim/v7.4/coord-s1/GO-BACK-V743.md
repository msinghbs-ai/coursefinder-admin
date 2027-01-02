# Release v7.4.3: how to go back

S2-Build, 1 January 2027, 16:40 AEDT. Item D2 of `PRODUCTION-RELEASE-V743.md`. Read live at 16:35. Checked again on Saturday 2 January, 12:02: migration head 20261217231105, reader and rollback build unchanged.

**The Platform Admin decides every step below.** S2-Build carries it out and reads it back. COORD-S1 may stop new writes at once by asking the lanes to stop; that changes nothing live.

## First: stop, then look
| What is wrong | Do first | Then |
|---|---|---|
| The daily start writes something wrong | Turn the daily start off (1) | Take the wrong values off by their receipts (4) |
| The reader reads pages wrongly | Turn the daily start off (1); no lane writes fees, starts or English | Go back to the earlier reader (2) |
| One university's field is wrong | Go back one version for that field (3) | Take the wrong values off by their receipts (4) |
| A merge broke something | No further merge | A repair forward (5) |

## 1. The daily start
Two settings, Settings › Pipeline settings, each with a reason: `cycle.daily_on` to 0 and `cycle.update_on` to 0. Both are 0 today, and `cycle.daily_universities` is empty. On Saturday at 18:00 the list gets Federation only. Off means: the next start does not happen. A run that is under way ends by itself.

## 2. The reader
- **Live and confirmed:** build `24c8a16be9c8`, image code `750402cf2cebcb8d`, confirmation 30, 1 January 14:43.
- **Back to:** build `7f3a3edb9bc5`, image code `f94ac5ca71915fef`, confirmation 29.
- **Steps:** (a) deploy the earlier build with the deploy workflow, keys not changed; (b) `security.reader_build_confirm_v1('7f3a3edb9bc5', <his words>)`; (c) `security.reader_build_image_code_set_v1('7f3a3edb9bc5', 'f94ac5ca71915fef', <deploy run>, <his words>)`. The deploy and the confirm each need his own yes.
- **Time:** the last deploy took about 2 minutes. After the last confirm, 89 reading jobs (3,599 pages) ran from 14:43 and were finished by 15:05.
- **What is lost:** readings made only on the new build no longer count: the English of Charles Sturt's policy page and the entry reading of 117557B are two of them. Values already live stay.

## 3. One field of one university
- `security.mapping_module_rollback_v2(<provider>, <field>, <version now on>, <reason>)`. It needs the Platform Admin's own account. It refuses when the version has changed since, and when there is no earlier one.
- **157 field settings are on (2 January, 12:02; entry text rules not counted). 87 have an earlier version to go back to, 70 have none:** for these the way back is to stop writing that field and take its wrong values off.
- **Federation, the first university on the daily start:** fees 28, back to 25; starts 25, back to 23; **English 31, no earlier version.**
- The list, always current:
```sql
select p.display_name, s.module, s.active_version, h.previous_version, h.at
  from pipeline.mapping_module_state s join catalogue.providers p on p.id = s.provider_id
  left join lateral (select * from pipeline.mapping_module_activations h where h.provider_id = s.provider_id and h.module = s.module
                      and h.action = 'activate' and h.version = s.active_version order by h.id desc limit 1) h on true
 where s.active_version is not null order by 1, 2;
```
- Going back a version changes what is read next. It takes no live value off.

## 4. Values
Every value written has a receipt with the row before and after. A wrong value comes off by its receipt through the lane that wrote it, by name, after S2-Acceptance has read it against the page. More than 20 of one kind: the Platform Admin's own yes.

## 5. Database and functions
- **A migration is not undone; it is repaired by a new one** that puts the earlier function back. The earlier text of every function is in the repository (3,277 of 3,277 applied migrations by version, 2 January 12:02).
- **Point of delivery:** the tag `v7.4.3` on Saturday 18:00 in both repositories, with the migration head, the reader build and the build to go back to.
- **The whole database back to an earlier day** is the last step, not the first: no restore has ever been tried (B5), the stored files are in no backup (B10), and everything written since would be gone.

## 6. Website and Zoho
Nothing here changes the frozen version 2 of either feed. Version 3 reads the same live rows, so a value that comes off is gone from both feeds at their next read.

Signed: S2-Build
