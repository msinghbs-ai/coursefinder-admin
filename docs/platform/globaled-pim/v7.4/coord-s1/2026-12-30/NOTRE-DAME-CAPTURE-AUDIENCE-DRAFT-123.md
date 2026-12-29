# Notre Dame domestic capture rule 123 — activation held

30 Dec 2026, 06:43:03 AEDT · COORD-S1 06:31 and S1-Acceptance 06:22 §1. Saved draft 123 through the registered rule route; the saved exact value read back as SHA-256 `5ec90b481c543834df943f7f6069fd5f518c46d5dffea81e3d6d20f4665b0788`. Draft 122 is still inactive. No activation, writes or acquisitions.

```text
^(?!.*international full fees).*(commonwealth supported place|domestic full fees|research training program)
```

## Exact intake-row test

The live planner gives 69 first starts for 15 February. The test took the evidence ID from each planner-selected existing February intake row, followed the gate's own newest hash-matched stored text selection, and tested the saved effective regex. It refused all 10 independently held rows and none of the 59 passed rows. 116674E and 117113H are both positive matches on the intake's own copy, even though that was not established in the 06:25 check. The result is a regex rehearsal, not a replay of the production writer.

| Held CRICOS | Existing intake row | Exact evidence | Stored text job |
| --- | --- | --- | --- |
| 061750A | `29fe51f7-60df-47aa-b51b-21a3fd18cbef` | `bcdf1584-07b6-493e-be9b-3d56310d33dc` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 073036F | `30f33426-344e-4e29-b0cb-6b7559cf7b37` | `aa7f751a-dd29-4dde-a61f-00da09b66de2` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 078922B | `1b17932e-9078-444f-bbfb-0a0451fa55e8` | `e1311316-b1c3-45ce-8200-0038317cbd77` | `4bae91e0-a1ee-4491-b0a7-cc0ffbeceeea` |
| 115568D | `37981597-f325-4e88-b9f9-a50c147290ff` | `3edaf88f-1c26-4fdb-8eda-166ad16ce7fe` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 116101J | `5eeaa736-24b7-42ea-8c2c-fb655e7986bc` | `3e1b7b7f-5f2c-4eea-8470-318311aabe0d` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 116674E | `c6f00ca2-c260-46a2-820c-f89a220a945d` | `e84138ba-8bdf-4230-8a4d-a0f4a5d7c3ba` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 116749B | `4d780fea-88a8-4017-8926-e7e91106f356` | `2dcbb5bf-5f47-4ed4-9915-fdc5546834c5` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 117078F | `6635ff11-e5d8-4763-a3f1-8862e6221b1a` | `f77c68c3-fce5-43df-b6b1-9ce7c6f1c971` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 117113H | `f0118cbe-1dd0-481d-8ba2-92885cf7758e` | `f701e4c7-0bd6-4ea6-b5e8-13a3d3934716` | `eab7c6be-a36f-466b-9847-242dcc1f6c35` |
| 119003J | `44f44223-760e-4d04-994c-6fdc8a382f30` | `04875d04-1ecd-4938-92ae-d8376dfb1d68` | `f6544ecc-c891-4ee3-9b1b-f4af656c6947` |

## Impact outside intake validation

| Courses checked | Distinct course/copy pairs | Hash-matched text available | Regex refusals |
| --- | --- | --- | --- |
| Active Notre Dame courses with selected bindings or active links, English, entry, dated starts or 2027 fees | 293 | 264 | 18 on 13 courses |

The proposed rule also runs in capture vet. Eleven refused pairs are evidence for an active link and seven for an active entry row. Five of these include the very same evidence IDs requiring intake refusal. A provider-wide regex cannot distinguish the same page by field. The 29 pairs without hash-matched text remain unclassified, and already-identified conflicts are sufficient to hold activation. No affected course has a stored signed same-course alternate printing “International Full Fees” in the inspected inventory (62 copies). Preserve the exact field and link records for independent review.

| CRICOS | Evidence | Existing use | Also the exact held intake copy |
| --- | --- | --- | --- |
| 061750A | `1c2f08b1-1cfc-4dd3-85a7-c3cf1167eeb9` | bound, entry, link | No |
| 073035G | `3b9eeb8a-0258-4a9f-b6bd-dc390a480663` | bound | No |
| 073036F | `8c2e52a5-97ad-41ae-936d-51810253422f` | bound, entry, link | No |
| 078922B | `e1311316-b1c3-45ce-8200-0038317cbd77` | bound, entry | Yes |
| 083619M | `c491120a-5afa-46f4-885e-380286c36c0a` | bound | No |
| 083619M | `d3d0b3f6-cc05-4e5b-8aec-defe37c9d68a` | link | No |
| 109029D | `c151161f-9bd4-43db-8a2f-0945b97d08e0` | bound | No |
| 109029D | `3cff5c0c-d9fb-47d4-b814-a5bb346cc7cc` | link | No |
| 115568D | `8f4fecea-0083-470c-a5b2-90c001bff240` | bound, entry | No |
| 115568D | `3edaf88f-1c26-4fdb-8eda-166ad16ce7fe` | link | Yes |
| 116101J | `d5bd2dec-72ea-4247-b0d6-89b6b5a36c95` | bound, entry, link | No |
| 116674E | `e84138ba-8bdf-4230-8a4d-a0f4a5d7c3ba` | link | Yes |
| 116674E | `90b44401-0011-417a-a983-f4b817a11249` | bound, entry | No |
| 116749B | `60df05a8-70d9-4852-808f-89cc9f6c94d2` | bound, link | No |
| 117078F | `f29f2d35-7503-4683-a2e0-53b9363b304f` | bound, entry, link | No |
| 117113H | `5e6850d2-b173-4b06-a938-438f4b7a9f99` | bound | No |
| 117113H | `f701e4c7-0bd6-4ea6-b5e8-13a3d3934716` | link | Yes |
| 119003J | `04875d04-1ecd-4938-92ae-d8376dfb1d68` | bound, link | Yes |

Keep 122 and 123 inactive. Review whether the identified existing links and entries can be retained with approved replacement evidence, or use an intake-specific audience decision if an authorised route is available.
