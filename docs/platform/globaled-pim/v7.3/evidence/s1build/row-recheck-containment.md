# Temporary row recheck control: instructions for the Platform Admin, and the deferred recheck register (S1-Build, 15 Dec 2026 10:50 AEDT)

**Authority:** Platform Admin consolidated decision of 15 Dec 2026, part C. The change is made **only in the Platform Admin's own signed-in session**. S1-Build does not make it.

## The change

| | |
|---|---|
| Setting | `admit.row_recheck_per_run`, "Admission: NO_WRITER_ROW keys offered again per run" (section **D74 checks**, used by `security.admit_ready_tick_v1`) |
| From → to | **50 → 0** |
| Keep unchanged | `admit.presence_wake_per_run` = 0 (set 15 Dec 09:08 AEDT) |

### Steps (StudySearch admin, signed in as the Platform Admin)

1. Open **Settings**, the page at `#environment`, then its **Settings** tab (Platform Admin and above).
2. In the box **"Find a setting (name, key or what uses it)"**, type `admit.row_recheck_per_run`. The row is in the **Pipeline steps** group, section **D74 checks**.
3. Change the value from **50** to **0**.
4. In **"Reason (kept in the log)"**, paste:

   > Platform Admin consolidated decision 15 Dec 2026, part C (temporary containment): admit.row_recheck_per_run 50 -> 0. The s1957 NO_WRITER_ROW recheck re-offers the same 26 Victoria University intake keys every tick (66 attempts each by 10:45 AEDT), because the settlement rewrites settle_detail and drops the once-only row_recheck marker. No wrong writes; wasted claims every minute. Restore only after Engine-BoundedIntakePresenceWake carries a durable retry marker and is validated. admit.presence_wake_per_run stays 0. Deferred keys are recorded in the S1-Build deferred recheck register.

5. Select **Save**. Then tell S1-Build the time.

### What S1-Build checks afterwards (read-only)

- The setting reads 0, with the Platform Admin's own change event.
- The next ticks report `woken` 0 and `claimed` 0 for these keys.
- The 26 keys' `attempts` stop rising.
- Every other provider's admission continues.

## Deferred recheck register (live at 10:45 AEDT)

These are every key held `NO_WRITER_ROW` today. They are what the recheck would keep offering, and what the containment defers.

| Provider | Field, year | Keys | Courses | Proof kind | Writer result | Dates already held | Attempts |
|---|---|---:|---:|---|---|---:|---:|
| Victoria University | intakes, 2027 | 26 | 9 | `dated` (for example "07 February 2027") | `NO_STRUCTURED_INTAKE_ROWS` | 0 | 66 each |

- **Courses:** 083311J, 091513K, 092493A, 092498G, 103258F, 111750E, 115012G, 121412G, 121414E.
- **Keys:** 35324, 35326, 35328, 35330, 35379, 35386, 35388, 35390, 35392, 35411, 35422, 35424, 35426, 35428, 35438, 35440, 35442, 35450, 35452, 35454, 35456, 35468, 35470, 35472, 35474, 35484.

**Why these could be legitimate:** none of the 26 dates is held on its course.

**Why they cannot be written today:** the intake writer finds no structured row for them on its own proof source.

**Two questions must be answered before any recovery:**
1. Does the writer's proof source differ from the proved rows (a reader-version or route mismatch)?
2. Is each date a VU block or teaching-period commencement, not an application, census or event date?

The second question is the part F semantic test. These 26 are regression cases for it, beside Curtin's.

## Controlled recovery plan (when the permanent fix is deployed)

1. Engine-BoundedIntakePresenceWake is deployed with:
   - a durable per-key retry marker (`row_recheck`) that survives re-hold and settlement;
   - a key reconsidered only when its evidence, identity or canonical intake data has changed (a revision stamp);
   - bounded selection.

   Its acceptance (part D) includes these 26 keys and the 13,201 previously checked keys.
2. With the fix live and the setting still 0, S1-Build runs the read-only diagnosis on each of the 26 keys:
   - the writer's proof source against the proved row;
   - the semantic test of each date against its own stored page.

   Each key is classed as one of:
   - recoverable (a genuine commencement, with a writer route available);
   - a configuration gap (reader or mapping);
   - not a commencement (to stay held, with that reason).
3. The Platform Admin restores `admit.row_recheck_per_run` 0 → 50 in their own session; the reason text is provided at the time. Each deferred key with an unchanged revision is offered **once**.
4. S1-Build reports the outcome of each of the 26 keys individually (admitted with receipt and read-back, or held with the exact reason). It confirms:
   - no key is offered a second time without a new revision;
   - ticks stay within `admit.ready_seconds`;
   - no other provider's progress is slowed (part D conditions 1–7).
5. `admit.presence_wake_per_run` is restored 0 → 50 the same way, separately, after its own validation against the 13,201 keys.
