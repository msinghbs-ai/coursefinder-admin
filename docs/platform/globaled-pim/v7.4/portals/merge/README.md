# Merging the CourseFinder Admin into StudySearch Admin

**When:** after step 1 of the v7.4.3 cutover (30 December at the earliest). Data gap work keeps first place, so each step below is small and stands alone.

| Step | What | Done when |
|---|---|---|
| 1. Repair | The four StudySearch Admin screens that do not work: three missing reads and the user service's address | Each opens with live data, signed in |
| 2. One menu | StudySearch Admin takes the [merged menu](../studysearch-admin-ui/target-menu.md) and the v7.4.3 names | No old name left on a screen |
| 3. Carry over | Catalogue, then Admission, then Sources and Readers, then Operations, settings and guides | Every row in [screens.csv](../coursefinder-admin-ui/screens.csv) reads `works` |
| 4. Stakeholders | The view-only role and its Home page | A stakeholder signs in and can change nothing |
| 5. Close | The CourseFinder Admin's address opens StudySearch Admin | 14 days with no one needing the old one |

The Portal runs beside this: branches and the subagent limits first, then partner accounts, then reporting an issue.

## How a page closes in the old Admin
1. The same component is drawn in both, on the same reads.
2. S1-Acceptance checks it signed in, at computer and phone width, for each role that uses it.
3. The old address opens the new page, and invitations and guides point to it.
4. The old page is removed after 14 days. Nothing is dropped from the database by it.

## Who decides
- **COORD-S1:** the order, the menu, what joins what, and the missing reads (general engine work, named and logged).
- **The Platform Admin, by name, when each is ready to build:** screen changes, the user service's address (security), the stakeholder role and the subagent limits (who can see what).

No lane starts any of this before step 1 of the cutover is live (release 331).

Signed: COORD-S1
