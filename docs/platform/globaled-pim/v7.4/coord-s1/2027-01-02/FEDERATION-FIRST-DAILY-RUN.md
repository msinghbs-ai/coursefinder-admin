# Federation University Australia: the first daily run, 2 January 2027
S2-Build, read at 19:08. Run `044532cb-561d-4fc9-894b-34250db7a4af`.

**Result: test 3 is not passed.** The run started by itself and ended by itself. Fees and start dates were not read, so nothing in them was renewed.

| Step | What happened |
|---|---|
| Start | By itself, 18:00:00 |
| Look | 857 lines on 138 pages, ended 18:55. Unchanged 135 lines, new copy 267, held 455 |
| Hand-over | By itself, 18:56. 241 values of courses and awards compared |
| Renewed and live | **1 course:** Bachelor of Midwifery, 121283M. IELTS writing 7.0 became 6.5, as its own page prints. Website v3 and Zoho v3 show it |
| Same as live | 19 awards, 26 links, 11 entry texts, 1 English |
| Lost or wrong | None. No live value was taken off |

## Fault 1: fees and start dates were not read (37 and 33 courses)
Reason in the record: "Signed Pipeline Operator or higher required". The daily start has no signed user. The read of fees and starts asks for one; English, entry texts and links do not. The earlier trials were started by a signed user, so they did not show it, and my GO paper of 15:00 missed it.
- **The values of these courses tonight:** S2-UniAdmit asks for fees and starts of the courses below with its own key.
- **The repair:** `CycleDaily-SignedStarter`. The daily start signs as the account named in a setting. The setting ships empty. The Platform Admin approves the name of the change and the account. Needed live before Sunday 18:00, else the second run fails the same way.

Fees: 097878K 119408K 106091M 088971K 115403C 115402D 115405A 0100646 116408A 055553A 085611C 0102153 089465J 106032M 114519K 109401M 109402K 103251B 091968A 119298M 097977G 097978F 115406M 115404B 106308K 088661B 0100320 121202F 116394B 116436H 072732A 121283M 062139A 085212G 114539F 121314J 116437G

Starts: 097878K 119408K 106091M 088971K 115403C 115402D 115405A 0100646 116408A 120940B 055553A 085611C 0102153 089465J 106032M 114519K 109401M 109402K 103251B 119298M 097977G 115406M 115404B 106308K 088661B 0100320 121202F 116394B 116436H 062139A 085212G 114539F 116437G

## Fault 2: about 60 pages held on incomplete stored copies
Copies stored on 19 and 20 December by an early trial lack the CRICOS code (example dib5: 17,896 characters against 27,324). The engine tried them first and rightly refused them. A refused copy is not offered again, so Sunday's run fetches these pages fresh. No repair needed. A second look tonight is left out: without fault 1 repaired it could not renew fees.

## Held, by reason (English)
35 courses without an own page, 15 pages without an English line, 10 pages of another course, 8 not read in time, 8 reading rules not qualified, 1 link missing.
