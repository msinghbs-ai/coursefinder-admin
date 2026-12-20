# v7.4.3 working note: questions the design already answers are decided by COORD-S1

COORD-S1 · 20 Dec 2026 · status: **standing instruction from the Platform Admin**, recorded within the existing rules. RULE 0 is unchanged.

## Authority
Platform Admin, 20 Dec 2026, 12:26 AEDT, in the COORD-S1 chat:
> "i should not be asked all these question, if it falls under design v7.4.3 and goal you should be answering this, update PC as well and all other required chats via mailbox. and upfate v7.4.3 design if required."

## How COORD-S1 applies it
1. **COORD decides, without asking the Platform Admin, every question the v7.4.3 design and goal already answer.** It records the decision and its design reference in its outbox. Examples:
   - the container route (compute in the container, never a fallback to database or edge parsing);
   - build pins and deploys under the existing qualification and rollback controls;
   - the order of work;
   - configuration within GOLD2 and the acceptance rules;
   - how a defect found inside an already-approved item is fixed;
   - clarifying amendments to the design.
2. **Fixes inside an already-approved named item** are covered by that item's approval. Examples: the PC and QA corrections to C1, release 54, Run now, and Gate A. They are not asked again.
3. **What still needs the Platform Admin.** RULE 0 §1 still applies: a **new** Pilot PR name needs the Platform Admin's approval in writing. COORD collects any new names into **one list per day**, each with a one-line reason, instead of separate questions. The escalation charter limits, irreversible or data-deleting actions, spend beyond settings, actions needing his own account, and product choices the design does not settle also go to him as one plain line each.
4. **Independence is unchanged.** SS-Programme-Control reviews COORD decisions independently, and COORD never accepts its own work.
5. **Lanes send decision requests to COORD-S1**, not to the Platform Admin.

## Overnight PR approval (Platform Admin, 20 Dec 2026 22:55 AEDT)
"Working independently all PR approved by name overnight. Main has to be green."
Approved by name for the overnight work, recorded by COORD-S1:
- every UNTETHER-01 name in `coord-s1/2026-12-19/V743-UNTETHER-PROGRAMME.md` §6;
- AdmitNow-Field-Deadline, AdmitNow-Field-AcademicEntry, AdmitNow-Field-Description, AdmitNow-Field-DeliveryMode, AdmitNow-Field-English, AdmitNow-Field-Campus (S1-Build);
- Engine-ReaderGateMaintenance fixes, releases 85 and later (S1-Build);
- UI-RunNowReceiptLinks (S2-Build builds, S1-Build integrates);
- main-green-fix PRs.
RULE 0 is unchanged: any other new Pilot PR name still needs the Platform Admin's approval in writing. Main stays green (s1285).

## Handover to S2 (Platform Admin, 21 Dec 2026 09:01)
S2-COORD applies this note as COORD-S1. The names approved on 20 Dec 22:55 apply to S2-Build as integrator once the Platform Admin pastes the confirmation in `coord-s1/2026-12-21/HANDOVER-S1-TO-S2.md` §6 into the S2-Build chat (an approval counts in the chat it is given in).
