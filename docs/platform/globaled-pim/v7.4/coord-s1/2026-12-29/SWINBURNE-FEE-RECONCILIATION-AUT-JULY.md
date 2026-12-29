# Swinburne fee reconciliation and AUT July restrictions

29 December 2026, 22:31:04 AEDT. COORD-S1 22:10 and 22:30 decisions. Reader audit: 28 exceptions. Coverage audit: 53 university rows. This record supersedes the overlapping earlier Swinburne fee scopes.

## Swinburne and Flinders fees

Swinburne has 225 fee gaps across 395 courses. Fresh job `7b8f8541-33b8-482e-9f0b-78eee10bf077` read six exact copies on build ab625ae58695 with active fee mapping v28. Five returned `ROW_VERIFIED` with the printed 2027 annual fee. Canonical verification found no active 2027 provider fee on any of the six.

| CRICOS | 2027 international annual fee | Signed copy | Scope |
|---|---:|---|---|
| 0100753 | A$43,850 | `5b1a6a51-4de0-4422-9470-ebfd6e507d3c` | Verified on active v28. |
| 064191C | A$45,800 | `4ffe490e-745a-433a-8b62-bccaa0b44fa6` | Hold on v28. Existing v32 candidate only. |
| 108352A | A$42,600 | `f38d3e39-c4d4-4c7f-b48f-7d0c77fec6e8` | Verified on active v28. |
| 108357G | A$42,600 | `cc2da36b-0b24-4e1a-99be-a78a9ebda80f` | Verified on active v28. |
| 108360A | A$44,510 | `961fb5ba-19cd-484b-a9b8-5a31d3c7fa90` | Verified on active v28. |
| 119076C | A$44,970 | `cf197c38-2ec1-42ed-83fe-3e9e5eb369fd` | Verified on active v28. |

064191C's same-hash result from `90b39809` was reused and carried a positive fee. The fresh v28 read returned `not_international_view`. Signed text job `a4524fd5` prints the 2027 yearly fee. Existing v32 (same payload as intake v33) gives six `ROW_VERIFIED` in the eight-copy reuse preview `54a5031c-4633-41ac-9f63-c3f63ea7cf69`. 073629C stays filled at A$46,300 and 079135K's zero stays empty. Independently qualify the five v28 keys as first fills. Keep 064191C out of that active batch and review it under v32. 095882G stays outside both scopes.

Flinders fee v55 is still draft. Active fees remain on v54. Its only shared review key is 121362A, A$23,800, own copy `85a7505e` in signed job `a16c2ada`. Each of the other ten registered gap keys had one same-hash signed own-entity copy and none printed the right CRICOS. Keep their source holds.

## Auckland University of Technology intakes

AUT v9 is a draft based on active v8. Its only change is a July exclusion immediately after the `Starts:` date list, for these two signed conditions:

- AK1053, copy `e922092c`. The page limits international and full-time students to February. The July option is within the part-time provision.
- AK4662, copy `adc53a42`. The July start is for invited students already in Year 3 of the Physiotherapy bachelor.

Baseline `fc0147da-2dd8-41da-bd5d-dec2202d2c33` and candidate `497f86f7-5116-4cfa-a562-134456ef7cf2` each processed ten current copies with zero failures. The candidate removes exactly the two 12 July rows and preserves AK1053's 22 February and all sixteen comparison dates for eight unaffected courses (AK1004, AK1006, AK1013, AK1015, AK1018, AK1019, AK1020 and AK1024). Website v3 and Zoho v3 reflect the prior withdrawals on both AUT courses. Keep both excluded from Admit now pending independent acceptance and activation.

## Australian intake verification

Sydney 115416J, 115417H and 117213D retain 2 August and 22 February on both feeds. S1-Acceptance's 21:53 verdict confirms retention and corrects the earlier withdrawal note for those three codes. UQ 081756G and 096592K now have empty intake arrays on both feeds after the authorised withdrawal. UQ v34 had an independent PASS, but the 528-start re-proof still waits for activation and #2660. Curtin draft 89 had an independent PASS and awaits step 1's watch. Sydney draft 90 still awaits its signed trial and review.

No admissions, activation or captures in this run.

The active v28 execution candidate is isolated job `7ba9cfdd-91cf-4344-8206-554b9936a777`: five exact signed outputs reused from the fresh comparison, all `ROW_VERIFIED`, active mapping confirmed. This is the only active Swinburne fee batch in the handoff.
