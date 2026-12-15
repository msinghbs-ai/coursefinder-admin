# JCU 2027 international fees: bundled tuition and amenities charge

PC-V74-FEEDBACK-SPRINT-01 · S2-Fee · 15 Dec 2026. Records only.

## Facts (Build-Validate #2756, `JCU-2027-FEE-ROWS-70.csv`, md5 `dd98fb97…`)

- There are 70 active JCU international fee rows, all for 2027, written between 7 and 11 Dec.
- **66** quote "2027 estimated annual tuition **and student services and amenities fee**".
- **4** have no stored quote: 074894M, 076291M, 081132F, 085458G.
- None of the 66 stored quotes holds a tuition-only figure. Whether the full stored pages print one elsewhere is **not established**.

## First failed transition

**Proof → admit.** The amount is the university's own printed figure, but it is not tuition alone. The generic bundled-charge hold, s1807 (recorded 8 Dec), is not in the live proof function, so the reader's match was admitted as tuition.

This is a generic engine gap, not a JCU rule (Rule 0 item 7).

## What S2-Fee will and will not do

**S2-Fee will not:**
- subtract the amenities fee (no conversion without evidence);
- relabel the bundled figure as tuition;
- propose any withdrawal (bulk withdrawal is an escalation case, and COORD-S1 owns the ruling).

**The decision path:**

1. **Build-Validate or S1-Build (read-only):** for three JCU stored page copies (evidence of 084823K, 010438J and one more course), report whether the full stored text prints a **tuition-only** annual international figure, and its label (derived line only, at most 300 characters).
2. **If a tuition-only line exists:**
   - S2-Fee stages a JCU fee configuration (new version; the active one is untouched) whose pattern anchors on that tuition-only label, with positive and negative tests (the bundled line must not match).
   - The save waits for max(version) isolation and the authorised owner.
   - Values are then re-read through the governed route; D57 read-back decides gains.
3. **If no tuition-only line exists anywhere on JCU's own pages:** JCU's tuition fee stays unwritten as a gap. COORD-S1 rules what happens to the 66 shown values (provider-wide, not two feedback IDs).
4. **S1-Build:** restore s1807's generic hold in the live proof, so a bundled charge is held as `FEE_BUNDLED_CHARGE` (or equivalent) for every provider.

## Feedback IDs

FB-9.C08-02 (084823K) and FB-9.C17-02 (010438J) stay **not accepted** until step 2 or 3 completes.
