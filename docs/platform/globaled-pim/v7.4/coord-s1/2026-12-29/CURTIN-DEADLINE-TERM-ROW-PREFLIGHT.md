# Curtin 2027 application close columns — held configuration preflight

29 Dec 2026, 17:15:35 AEDT · Provider `982fb12f-41ed-4358-9d1b-d7422b3089dd`. Live count: 365 active courses, 331 without any deadline. 152 have a dated 2027 start and no deadline. COORD-S1 identified 122 visible course-row leads, pending exact stage and audience proof.

The signed page table prints one line per term with `Intake Applications open Applications close`. The close column is the last cell. The guard must retain the stated campus, distinct special study periods and year; the start comes from that course's active intake.

```text
scope=Intake Applications open Applications close
row={term}, {year} {note} {close}
start=intake
exclude=Applications now closed
exclude=TBC
```

Prototype only. The existing helper accepts the syntax but greedy `{note}` consumes the closing day and month. Each of the ten positive rows leaves `2027` alone in the close token, which the configured date formats refuse. A literal opening-status template yielded one raw date on 003868A, omitted its Semester 2 deadline and missed all four other positive pages. It cannot represent both opening-column forms as a single rule.

| Code | Signed source reader job / evidence | Two-column prototype |
|---|---|---|
| 003868A | `0fe4f1b7-638c-40d5-a632-d8fd91961db9` / `cb700ca6-6250-4d66-b934-23d514cd0d38` | Semester 1 → 2027 → no date; Semester 2 → 2027 → no date |
| 003967J | `bbfddbcf-7f93-4c6a-887c-17b81b544a70` / `0c7a581b-58bc-42e4-8d0a-488bbd8925a7` | Semester 1 → 2027 → no date; Semester 2 → 2027 → no date |
| 004005G | `0fe1c2e8-a5d4-4584-90b3-03c14049106e` / `7603c8f4-86cd-41f9-9548-cc8be856b42c` | Special Study Period 1 → 2027 → no date; Special Study Period 3 → 2027 → no date |
| 006110A | `9df70a3a-06f4-4fd8-9059-a34c66cd641a` / `0cac197b-f597-4cbd-8668-d7d71010f367` | Semester 1 → 2027 → no date; Semester 2 → 2027 → no date |
| 007289K | `7363110b-4b79-4ca9-bd0b-fec75a64d354` / `f5b3d14f-9e1f-4c80-9ce3-c8f8c8478cea` | Semester 1 → 2027 → no date; Semester 2 → 2027 → no date |
| 0100022 | `aef87a3f-ffe1-4240-8947-2d55fd8cd0f7` / `3b39cd8c-2748-47eb-a604-281622ec3f5a` | no_scope |
| 0100657 | `45ff33be-520f-42aa-b606-8316cddf4716` / `84d5398e-a821-44c4-b648-4840b2b1e060` | ambiguous_scope |
| 018007A | `42051937-46f2-4308-bef1-3aa311b62d8c` / `7eb6c74a-92ca-4ebd-901f-a2ba078d95ee` | ambiguous_scope |

Negative text fixtures also proved that 2026 and 2028 rows remain out and 2027 Closed or TBC stays excluded. No draft version or provider rule was saved. No admission. The deadline writer is separately held under release 422 §4, pending live-build comparison evidence and independent acceptance.
