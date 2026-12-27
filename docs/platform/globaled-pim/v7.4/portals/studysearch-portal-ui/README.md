# StudySearch Portal

**What it is:** the counsellors' portal. Pilot `portal/`, Worker `studysearch-portal`. The planned address is `portal.studysearch.ai`.

**What it stays:** the one portal for counsellors and subagents. Only the "Report an issue" form moves into it, from the old Admin's counsellor app.

**People today:** 18 Counsellors. No Subagent, Partner Manager or Viewer accounts. 28 branches are registered, 8 people have a Portal profile and none is linked to a branch. 6 proposals exist, from 3 people.

**Screens:** [screens.csv](screens.csv).

## To fix before the first subagent account
The Subagent and Partner Manager roles exist, but the database treats both as a full Counsellor:

| | Decided 30 Nov 2026 | Live today |
|---|---|---|
| Proposals a subagent can open | Their own only | Everyone's |
| Internal notes | Hidden | Shown |
| Access linked to a branch, with an end date | Required | Not built |

Checked in `security.current_role_rank`, `security.portal_rank_v1` and the rule on `pipeline.portal_proposals`. **Nobody is affected, because no such account exists. COORD-S1's rule: no Subagent or Partner Manager is invited until this is live.**

Checked 28 Dec 2026, 07:21 AEDT against Pilot main `3509b3913`, the live database and the deployed user service. Not checked: the screens signed in.
Signed: COORD-S1
