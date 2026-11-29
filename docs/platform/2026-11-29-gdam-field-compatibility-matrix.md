# GDAM field compatibility matrix (PC-20261129-GDAM-FULL-FIELD-EXPANSION)

S1-Build, 29 Nov 2026 23:25 AEDT, under globalED PIM v7.0. Read from the live database (`fxcwkweaxjtknorudmwp`, migration head `20261201213000`).

## Purpose

GDAM (governed data admission, s1386) is the one producer route: a scoped capability, the `dot-intake` endpoint and MCP tools, private staging, the structured intake writer (`security.structured_intake_submit_v1`), quote proof on stored copies (`security.structured_intake_record_v1`) and the existing admission rules. This matrix shows, for every active field in `pipeline.field_register` (24 fields), which existing writer owns it and what GDAM may do with it. It is the build order for the minimal typed adapters.

## How GDAM stands today

| Item | Live state |
|---|---|
| Domains the writer accepts | `aer`, `scholarship` (closed list in `structured_intake_submit_v1`) |
| Structured intake items | AER: 17 proposed, 4 compared, 3 held, 2 rejected. Scholarship: 5 held (proved, waiting for the scholarship writers) |
| Live producer capabilities | 0 (the acceptance capability was revoked) |
| Any other domain | Refused by the endpoint with `HELD:UNSUPPORTED_DOMAIN` |

## Route classes

| Class | Meaning |
|---|---|
| **A. Supported admission** | GDAM hands a proven candidate to the field's existing writer, which applies its own gates (identity, lock, Layer 4, no overwrite) and admits or proposes. |
| **B. Adapter needed** | An existing writer owns the field and can take GDAM input. A small typed adapter maps the candidate to the writer's input. At most a small, md5-guarded writer extension. |
| **C. Evidence only** | GDAM may supply a source page or a quote as evidence. The value itself stays with its existing owner (a pinned cascade or a binder). GDAM never writes the value. |
| **D. Protected** | Regulator-owned or protected decision. GDAM is refused. |

## Matrix

| Priority | Field (`field_register`) | Existing writer | Class | What GDAM does | Minimal change |
|---|---|---|---|---|---|
| live | `academic_entry` (AER) | `structured_intake_record_v1` → proposed `course_entry_requirements` + Layer 4 first read, `aer_machine_admit_v1` | A | Preview, submit, receipt, proof, admission | None (s1386) |
| 1 | `english` (ELR) | `security.elr_det_record_v1(pages, run)`: bound read page, identity for English, value in quote, agreement, completeness, no overwrite, `english` locks, Layer 4 `course_english`, audit sample | B | Proven readings `{key, value, quote, strength}` on the course's bound page go to the writer | The writer stamps every reading `elr-det-v1.0` and promotes on its own gates. A GDAM reading must carry its own extractor (`gdam-elr-v1`) and go to Layer 4 until the domain qualifies. This needs an extractor argument on the writer (default unchanged, md5-guarded) plus a setting `data_intake.elr_promote` (0 until qualified). |
| 2 | `provider_tuition` (fees) | `security.fid_det_record_v1(run, body)`: quote on page, bound page identity, country currency, complete value, no lock, Layer 4 for fees needing a person (`fid.layer4_per_run`) | B | Proven readings `kind = fee` with amount, currency, basis, year and audience | No writer change: `extractor` comes from the call and `run_id` is nullable with no foreign key. Adapter only. Admission follows the writer's existing per-extractor qualification. |
| 3 | `intakes` | `fid_det_record_v1` (`kind = intake`); Rule B and the international calendar rule held by the writer and the calendar readers | B | Proven intake months or dates | Adapter only (same as fees) |
| 3 | `deadline` | `fid_det_record_v1` (`kind = deadline`, dated window settings), `enrich_course_text_record_v1` | B | Proven explicit dates tied to an intake | Adapter only |
| 4 | `level`, `field_of_study`, `duration`, `delivery`, `campus`, `campus_city`, `international` (course) | Register first (Australia); `enrich_apply_v1` / `enrich_campus_list_apply_v1` through `field_enrich_items` | B | Proven facts as Enrich fields readings | Adapter to the `field_enrich_items` reply shape; register values are never overwritten |
| 4 | `p_address`, `p_campuses`, `p_website`, `p_contact`, `p_logo` (provider) | Register (Australia), coverage sweep, Enrich fields | C now, B later | Evidence page for the existing reader | None until course fields qualify |
| 5 | `description` (course) | Pinned cascade, `enrich_course_text_record_v1`, Layer 4 for a provider's first descriptions | C | Source page only; the text stays with the pinned cascade | None |
| 5 | `p_description` (provider) | `provider_description_machine_admit_v1` (pinned tiers) | C | Source page only | None |
| 5 | `official_url` (source binding) | `coverage_bind_v2` and the binding tick (s1363) | C | Candidate page as evidence; the binder decides | None |
| 5 | `p_scholarships` (scholarship lifecycle) | `scholarship_admit_from_provider_page_v1`, `scholarship_readmit_v1`, `scholarship_admission_withdraw_v1` | B | Proved today, held as `HELD:SCHOLARSHIP` | Adapter from a proved candidate to the scholarship page candidates; activation stays with the Platform Admin |
| — | `registered_tuition` | CRICOS register | D | Refused | None |
| — | `p_type`, `p_international` | Register and institution type rules (CRICOS, NZQA, IRCC DLI) | D | Refused | None |

## Rules every adapter keeps

- One adapter per domain inside the existing record step, not a new writer, queue, job, table or engine.
- The candidate is proved first, on the course's bound stored page: course active, exact course, course code printed, quote on the bound page.
- The domain writer then applies its own gates unchanged: edition, country, audience, campus, currency, fee basis, manual locks, Layer 4, G3 and D11.
- Each domain carries its own extractor label, so admissions are attributed to the producer and the qualified readers stay separate.
- Each domain is qualified on its own before any of its readings can be admitted without a person. Qualification covers at least two positive fixtures and the negative ones: duplicate, hash mismatch, wrong scope, expired and revoked capability, manual lock, unsupported value, idempotent replay, and rollback.
- The capability's `domains` list decides which adapters a producer may use. A domain is added to `structured_intake_submit_v1`'s accepted list only in the same change as its adapter.

## Operationalising the first producer (P0)

The token is never written to GitHub, M3, Drive or a log.

1. The Platform Admin issues the capability in the Supabase SQL editor, so the token appears only on their screen. Scope: producer `s3-aer-chatgpt`, country `AU`, one allocated provider from the RM1 cohort (Admin #1408), domain `aer`, its claimed courses, and a short expiry.

   ```sql
   select public.admin_data_intake_capability_issue_v2(
     's3-aer-chatgpt', 'AU', '<provider_id>'::uuid, array['aer'],
     array['<course_id>'::uuid], null, true, 24, 'S3 first governed AER package');
   ```

2. The Platform Admin pastes the token into S3's connector settings (the `dot-intake` MCP URL or its authorisation header).
3. S3 previews, then submits one genuinely qualified package from its allocated cohort. LCB 109462J is not replayed. The three UWA ATAR candidates stay held, outside the allocation.
4. S1-Build verifies the preview, receipt, proof, admission and consumer readback, then revokes or lets the capability expire.

## Exact next action

1. Build the ELR adapter: the extractor argument on `elr_det_record_v1` (md5-guarded, default unchanged), `data_intake.elr_promote` = 0, `english` added to the accepted domains, and the dispatch in the record step.
2. Qualify it on two TAFE NSW or allocated-cohort courses whose bound pages print an IELTS value, plus the negative fixtures. Rehearse rolled back, then release.
3. Then build the fee, intake and deadline adapter on `fid_det_record_v1` (no writer change).
