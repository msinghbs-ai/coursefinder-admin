# University records (v7.4.3)

One file per university: `<provider id first 8>-<short-name>.md`, for example `fec52f92-torrens.md`. It is the durable memory for that university ([`MANDATE-UNIVERSITY-COMPLETION-V743.md`](../MANDATE-UNIVERSITY-COMPLETION-V743.md) §3). The chat that claims a university creates the file from the template below if it does not exist, and keeps its own lane's section current. Each lane writes only its own section; COORD writes the header and the switch-on log; S3-UniAdmit writes the admission log. Append, do not rewrite other lanes' text. The next chat reads this file first and resumes from "Next step"; nobody re-scans the database to find out where a university stands.

## Template

```markdown
# <University> (<provider id>)

Courses (active): <n> · Target year: <yyyy> · Board row: <#>
Switched-on version: v<n> serving <fees, intakes, english, entry> (target: one version) · Older versions retired: yes/no

## Claims
| Lane | Chat | Claimed | State (claimed / handed-on / closed / closed with blockers) | Closed |
|---|---|---|---|---|

## Picture at claim and at close (FIELD-PICTURE.sql; gaps from UNIVERSITY-BOARD.sql)
| Field | At claim: admitted / 2 / 3 / 4 / 5 / 6 | At close: admitted / 2 / 3 / 4 / 5 / 6 | Gain (courses) |
|---|---|---|---|

## Sources (stored evidence by role)
| Role | Address | Evidence id | Edition / year | Used for |
|---|---|---|---|---|
(course page family, international companion, fee list, calendar, English policy, entry table)

## <Lane> section (one per lane: FieldConfig, EN, AE)
- Fields: …
- Drafts and tests: v<n> · test job <id> · positives / must-be-empty / conflict / unchanged · all proof checks true?
- Hand-over: <time> · v<n> · modules changed
- Blockers (MANDATE-UNIVERSITY-COMPLETION §4 format):
  - BLOCKER · <university> · <field> · <courses> · <class> · <evidence or request id> · <owner> · <retry when>
- Next step (always current): …

## Switch-on log (COORD)
| Time | Version | Modules | Qualification | Retired |
|---|---|---|---|---|

## Admission log (S3-UniAdmit)
| Time | Request | Fields | Filled / replaced / unchanged / held (reason) / failed | Receipts | Website v3 / Zoho v3 |
|---|---|---|---|---|---|
```
