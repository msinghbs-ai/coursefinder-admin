# Newcastle D13 quarantine: independent before and after consumer verification

S1-API-Frontend-Delivery, 30 Nov 2026 19:20 AEDT. Authority: Platform Admin decision D13 (`PC-20261130-D12-D13-AUTHORISED`, 30 Nov 2026 AEDT). S1-Build executes the data-only quarantine; this lane only reads the consumer surfaces before and after. No data, function, column or shape change is made here. G3 (Decision 266) and the publication layers are untouched.

## What is being verified

| Item | Value |
|---|---|
| Rows | Newcastle CRICOS 0100472 AER row `e40af1f6-f8b1-4ca1-87d9-fcd78507a9a4` (kind `general_note`, domestic, score 95); CRICOS 095149D AER row `9446f6a9-631b-4d73-9abf-8fca6bca732d` (kind `minimum_grade`, domestic, score 95) |
| Courses | 0100472 = `4bfb0074-0095-4592-a5d6-b27a26cfdc41`; 095149D = `0a61a615-6877-4c6e-808c-1ea001ed1fe1`; stable keys `course:cricos:00109j:0100472` and `course:cricos:00109j:095149d`; provider `provider:cricos:00109j` |
| Quote on both rows | "Starting an eligible undergraduate bachelor degree with a base ATAR of 95+? You could be eligible for a $5,000 scholarship." (scholarship threshold, not an entry score) |
| Publication layers before | provider switch published, course unpublished, consumer document unpublished (both courses). The consumer detail items still show `published` because they read the provider switch only. Do not change any layer. |
| Other state before | each course has 2 active entry rows (the quarantined row plus one other), `scholarship_options` = 4, 0 manual locks on either course, 7,588 locks in total |

## Before snapshot (taken 19:19 AEDT, before the quarantine)

The query is `docs/platform/2026-11-30-newcastle-d13-consumer-regression.sql`. Run the same text after the quarantine and compare the md5 per surface.

| Surface | 0100472 md5 (length) | 095149D md5 (length) | Carries the 95 now |
|---|---|---|---|
| `website_v2_course(code)` | `62bde128bb3a66827a1fa10226b99975` (23,803) | `9571e568c1ec35618cdd251c023d6b35` (24,367) | yes |
| `website_v2_course(code,'IN')` | `7589f9962df15f806f6e81e667ec132a` (23,995) | `9436d2996c193dd82a5fda9fa80dcef2` (24,559) | yes |
| `website_v2_course(code,'AU')` | `6d41256387b6bdcf6c557ca4bb6fc235` (23,995) | `25fd86de8de5de540ba0767dd0d4e6e4` (24,559) | yes |
| `website_v3_course(code)` | `d2c096ba86a6128143e45afbb9f8de76` (25,285) | `8f967cd3db78ac6484b9ad855156d372` (26,361) | yes |
| `website_v3_course(code,'IN')` | `2fc95d29b58b304548127f82918090ed` (25,825) | `cdf74f9949a19eb3aab3e671815abca0` (27,040) | yes |
| `website_v3_course(code,'AU')` | `631dcb62d8e2f1ac320cb72390043906` (25,825) | `98febdb2b0ea035adfe21bce5a0231b1` (27,040) | yes |
| `zoho_edge_course_lookup_v1(code)` and `api.zoho_course_lookup_v1(code)` | `3a893c42f1801bd1eebb8f2c29790442` (4,389) | `20228b49cff9d665226095fd04bf0669` (4,526) | no |
| `zoho_edge_scholarships_v1(code)` | `9b4cf3980d0a341b73700ae92d64874c` (NOT_FOUND) | same | no |
| `entry_course_payload_v1(course,null)` | `fc4a7eb72f60be18119607221bce3a80` (622) | `4db6f148e3d703ff5cb083ac8dbdd77d` (626) | yes |
| `entry_course_payload_v1(course,'IN')` | `f6f09dfa76f2065e60715bc66207f38c` (814) | `db4e210ef0ae15b0088c277ac7911815` (818) | yes |
| `entry_resolve_v3(course,'IN')` | `19ee5b74f1ff9ecf13cfbb6005b02b21` (457) | `de3a98925649f54f235b2253199dd2fb` (595) | no |
| `portal_course_snapshot_v1(course,'IN')` | `425c058ad24dde862417bf94d4082b7a` (895) | `cdc63d49b24321c2a3c4fb5ad00936ad` (935) | no |
| Website v2 and v3 search item (keyword plus provider key) | v2 `61b8ee684c5effe97a6b052c50752a82`, v3 `2f77ebe6403c6f5a9d9e3ed150fd5900` | v2 `eec1ac7bed28c2d84127647d62341b5e`, v3 `44e74c36e4602dab703662dbb03f18e4` | no (search items carry no `entry` key) |

## Expected after (anything else is a regression)

1. **Changes expected, and only these:**
   - 0100472: `entry.min_scores` goes from 1 entry to empty. `entry.min_score` stays null. `entry.requirements_note` loses the tail " · High Achiever Scholarship for base ATAR of 95+" (it is built from the quarantined row's description) and keeps "HSC Mathematics Extension I and/or II recommended for advanced standing".
   - 095149D: `entry.min_score` goes from 95 to null and `entry.min_scores` from 1 entry to empty. `entry.requirements_note` is unchanged.
   - So the website v2 and v3 detail md5s change (12 surfaces) and so do the two `entry_course_payload_v1` md5s per course.
2. **No change expected (md5 must be identical):** both Zoho lookups, `zoho_edge_scholarships_v1`, `entry_resolve_v3`, `portal_course_snapshot_v1`, and all four search items.
3. **Scholarships preserved:** `scholarship_options` stays 4 on each course document, and the `scholarships` array and `scholarship_count` in the detail items are unchanged.
4. **Layers and counts:** provider switch, course and document statuses unchanged; the detail items still report `published` by the provider switch; locks still 7,588; the G3 count stays 75 functions and 48 relations; the only active entry row left on each course is its other row.
5. **Keys and shape:** the key set of every detail item is identical before and after (values may become null or empty, no key may appear or disappear). A null or empty value means "not held".

## Rendered consumers

| Consumer | Status |
|---|---|
| Website v2 and v3 (the live Wix site) | Not accessible from this lane. Verified at the API functions the site reads, which is exactly what the edge functions pass through. Reported as inaccessible, not as verified rendering. |
| Zoho (Creator and CRM) | Not accessible. Verified at `zoho_edge_*` and `api.zoho_*`; the entry route is absent, so no change is expected. |
| Portal | The snapshot function is verified; the Portal screen itself is not rendered here. |
| Admin app, Governed intake read-back block | Measured live at 412px in the signed-in built-in browser (see CURRENT-STATE). |

## Procedure and handover to S1-Build

1. S1-Build runs the quarantine through the existing `admin_aer` route as approved, with audit IDs and a rollback path.
2. S1-Build tells this lane (M3 line or Admin comment) when each row is quarantined.
3. This lane runs the query again, compares it with the table above, and records the exact results in M3 with the audit IDs S1-Build gives. Any difference outside the "expected" list is reported at once and the rollback path is S1-Build's.

## After results (20:09 AEDT, after S1-Build's quarantine at 19:26 AEDT)

S1-Build quarantined both rows (status `unverified`, reason "quarantined: PC-20261130-D12-D13-AUTHORISED D13 ..."; row `updated_at` 08:26:39 and 08:26:40 UTC). S1-Build's audit IDs and rollback path are S1-Build's to record; the rows still hold their evidence, quote and source, so setting each back to `active` through the same `admin_aer` route restores the entry.

| Check | Result |
|---|---|
| 12 Website v2/v3 detail results | all changed; each length fell by exactly the entry payload's fall (0100472 by 376 characters, 095149D by 340), so nothing else in the items moved |
| Entry payload | 0100472: `min_scores` empty, `min_score` null, requirements note now "HSC Mathematics Extension I and/or II recommended for advanced standing". 095149D: `min_score` null (was 95), `min_scores` empty, note unchanged. Matches the expected list. |
| Item and entry key sets | identical: 32 keys (v2), 36 (v3) and the 8 `entry` keys on both courses; null or empty values only |
| Search items (4) | byte-identical to the before hashes |
| Entry resolver | byte-identical |
| Scholarships | 4 on each course document, 4 in the v2 and v3 detail items, `scholarship_count` 4; unchanged |
| Layers | provider switch published, course and document unpublished; detail items still report `published` by the provider switch; unchanged |
| Locks, cron, G3 | locks 7,588; active cron 137; G3 75 functions (43 `api`, 32 public consumer); unchanged |
| Frozen regression | s57 consumer-api-frozen and the website-api-v2 contract spec: 8 of 8 pass on main `b485877f` |
| Remaining 95 text | none in any payload (no "base ATAR of 95", no "$5,000 scholarship" quote, no score 95) |

Correction to the before table: the Zoho lookups carry a top-level `generated_at` and the Portal snapshot a `snapshot_at`, both set to the call time, so their md5 above changes on every call and is not a valid fingerprint (their lengths are identical before and after, and neither payload has an entry or score field). The query now removes those two fields and hashes each search item for its course alone. Stable fingerprints after the quarantine, for the next comparison: Zoho 0100472 `8d7f8856b617c9e794cee9fe2111a184`, 095149D `efc763790d1428c2f8cbb768489c3422`; Portal 0100472 `a83c45d1c00c3e86cc375d369048f13c`, 095149D `b863176ca9560060fb673986f61c35b7`.

## Reconciliation of the v2/v3 and Zoho exposure claims (21:10 AEDT, PC-20261130-2006-OUTCOME)

Two owner claims differ: "v2 and v3 exposed the 95 before" and "v2 and Zoho never exposed it because the course is unpublished". Read from the functions the consumers call, on exact routes and stable keys:

| Route | Before the quarantine (19:19 snapshot) | Now (21:08) |
|---|---|---|
| `website_v2_course` and `website_v3_course` by course code (`0100472`, `095149D`) and by stable key (`course:cricos:00109j:0100472`, `course:cricos:00109j:095149d`), with and without a country | **Exposed.** The item's `entry` block carried the 95 (0100472: one `min_scores` entry; 095149D: `min_score` 95), and each detail result was 376 and 340 characters longer, exactly the entry payload's difference. | `min_score` null, `min_scores` empty on both routes and both courses |
| `website_v2_course_search` and `website_v3_course_search` items | Not exposed: search items carry no `entry` key; the courses still list (total 4 and 10) | Same, byte-identical |
| `zoho_edge_course_lookup_v1` and `api.zoho_course_lookup_v1` | Not exposed: the item keys are context, delivery, `english_requirements`, fees, intakes, scholarships and the like, with no entry or score key | Same keys; 4 scholarships kept |
| `entry_resolve_v3`, `zoho_edge_scholarships_v1`, Portal snapshot | Not exposed (no entry score field) | Same |

Why "unpublished" did not hide it: the detail functions look the course up by code or stable key and apply no course or document publication filter. The item's `publication_status` is the provider switch (published for Newcastle), so a course whose course and document layers are both unpublished is still returned, with its entry block. So the v3 owner report (now empty) and the earlier v2 and v3 exposure claim are both correct in their own time; the "v2 never exposed" claim holds for search and Zoho, not for the v2 detail route.

Limits: I read the database functions the Website edge function calls; I cannot call the live HTTP route (no consumer key is used here) or see a rendered Wix, Zoho or Portal screen. QUT: `9f523191` (course 102820D) is still active, last updated 14 Nov 2026 01:54 UTC, untouched by D13. No G3, publication-layer or lock change.
