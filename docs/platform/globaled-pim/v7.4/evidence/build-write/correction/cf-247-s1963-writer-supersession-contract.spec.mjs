// Guards: Engine-V74-WriterSupersession (PC-V74-FEEDBACK-SPRINT-01, admin #2737), s1805 (a live value is never removed without its replacement), s1957 (bounded transient retry), G2, G3
// CF-247 s1963. supabase/migrations/20261217171100_cf247_s1963_writer_supersession.sql. Behaviour is shown on a disposable rebuild (admin evidence v7.4/evidence/build-write); this spec holds the reviewed shape.
import { test, expect } from '@playwright/test'
import fs from 'node:fs'

const M = fs.readFileSync('supabase/migrations/20261217171100_cf247_s1963_writer_supersession.sql', 'utf8')
const check = M.slice(M.indexOf('create or replace function security.d74_supersede_check_v1('), M.indexOf('comment on function security.d74_supersede_check_v1'))
const intake = M.slice(M.indexOf('-- 1. the intake writer'), M.indexOf('-- 2. the fee writer'))
const fee = M.slice(M.indexOf('-- 2. the fee writer'), M.indexOf('insert into pipeline.component_register'))

test('guarded forward migration: only the s1959 bodies, every anchor once, the build key unmoved, nothing dropped, no consumer object', () => {
  expect(M).toMatch(/^-- Replaces: security\.d74_intake_batch_v1 and security\.d74_fee_batch_v1/m)
  expect(M).toMatch(/^-- Retires: nothing$/m)
  for (const md5 of ['b87860b62ee9ef6a427b6e5d9f74e90c', '980cf9b7b702165af32e457f5ea5b027']) expect(M).toContain(`v <> '${md5}' then raise exception`)
  expect(M).toContain("raise exception 's1963: anchor % of % not found exactly once'")
  expect(M).toContain("raise exception 's1963: the D74 build key moved'")
  expect(M).toContain("raise exception 's1963: this release left its own bodies undeclared'")
  expect(M).not.toMatch(/^\s*(drop|truncate|delete|alter table)\b/im)
  expect(M).not.toMatch(/website_v2_|website_v3_|website_edge_|zoho_edge_|zoho_v3|\bapi\./)
  expect(M).not.toMatch(/insert into pipeline\.platform_toolset_settings|cron\.schedule/)
  expect(M).not.toContain('d74_job_mapping_qualified_v1')  // the module gate of s1959 is never rewritten here
})

test('one shared check holds a paused provider, a withdrawn value and an older page; a retired date returns only from a page as new as the one that retired it', () => {
  expect(check).toContain("when not security.engine_pick_ok_v1(p_provider) then 'provider_paused'")
  expect(check).toContain("f.status = 'inactive' and f.amount = p_amount) then 'withdrawn_value'")
  expect(check).toContain("i.status = 'withdrawn' and i.start_date = p_start")
  expect(check).toContain("e.captured_at > page.captured_at) then 'newer_page_kept'")
  expect(check).toContain('bool_and(a.captured_at <= page.captured_at)')
  expect(check).toContain("i.status = 'inactive'")
  expect(M).toContain('from public, anon, authenticated, service_role;')
  expect(intake).toContain("chk:=security.d74_supersede_check_v1(p_provider,'intakes'")
  expect(fee).toContain("sup_one:=security.d74_supersede_check_v1(p_provider,'fees'")
})

test('the intake writer keeps a date the same page prints, fails a refused row alone, retries a passing failure and records why', () => {
  expect(intake).toContain('where p.e=item.evidence_id and p.c=item.course_id and p.k is not distinct from item.campus_id and p.d=i.start_date)')
  expect(intake).toContain("else case when sup_ids is null then 'ROW_VERIFIED' else disposition end end;")
  expect(intake).toContain('exception when others then  -- s1963')
  expect(intake).toContain("security.admit_row_rewrite_due_v1(p_provider,'intakes'")
  expect(intake.match(/security\.admit_write_transient_v1\(sqlstate\)/g)).toHaveLength(2)
  expect(intake).toContain("why:='course_leased'")
  expect(intake).toContain("item.start_date is null then disposition:='NATIVE_ROW_REFUSED'")
  expect(intake).toContain('proposed_value,writer_reason)')
})

test('the fee writer replaces in the intake writer\'s row order and retries a passing failure; a withdrawn fee keeps its existing hold', () => {
  expect(fee).toContain('order by p.evidence_id  -- s1963')
  expect(fee).toContain("when security.admit_write_transient_v1(sup_one->>'sqlstate')")
  expect(fee).toContain("when sup_one->>'reason'='withdrawn_value' then 'NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING'")
  expect(fee).toContain("case sup_one->>'hold' when 'newer_page_kept' then 'unchanged' else 'held' end")
})
