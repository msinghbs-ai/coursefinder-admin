-- PASTE-20261207-evidence-purge-mark.sql
-- Purpose: step 3 of the evidence purge plan v1.0 (project claude/evidence-purge-plan-v1.0-2026-12-07.md).
-- Marks the evidence records whose stored page bodies will be removed as retention_class = 'purged'.
-- It deletes nothing. Each record keeps its source_url, captured_at and content_hash (retention.raw_hash_keep_years = 7).
-- Prepared by COORD, 07 Dec 2026 09:45 AEDT, on the Platform Admin's approval of 09:32 ("yes"). Project fxcwkweaxjtknorudmwp only.
-- Frozen manifest (cutoff 07 Dec 2026 09:30 AEDT):
--   114,012 stored objects (older duplicate captures 104,731 = 7.4 GB; old-year pages 9,281 = 0.28 GB), 114,868 evidence records.
--   md5 of the sorted object paths = 0aa2e549b2d8a7bc94293240511d4af5
-- Never included: evidence behind any fee, intake, English or entry row (any status) or a D74 decision; any record with a retention class or a
-- future retain_until; anything captured in the 7 days before the cutoff; the newest capture of each current-year URL.
-- Guard: the manifest is recomputed when the file runs, with the same protective rules, so anything referenced since the freeze is kept.
-- It stops, changing nothing, if the recomputed set is larger than the frozen count (114,012) or below 95% of it; the run's own md5 is logged.
-- Orphan objects (31,699, 0.99 GB, no record) are removed in step 4 by their own listing; they need no marking.
begin;
set local statement_timeout = '20min';
do $$
declare v_n bigint; v_md5 text; v_rows bigint;
begin
  create temp table purge_manifest on commit drop as
  with ref as (
    select evidence_id id from catalogue.course_fees where evidence_id is not null
    union select evidence_id from catalogue.course_intakes where evidence_id is not null
    union select evidence_id from catalogue.course_english_requirements where evidence_id is not null
    union select evidence_id from catalogue.course_entry_requirements where evidence_id is not null
    union select evidence_id from pipeline.d74_row_dispositions where evidence_id is not null
  ),
  e as (select a.storage_path,
     (a.source_url ~ '/(20(1[0-9]|2[0-6]))(/|-|$)' or a.source_url ~ '[?&](year|y)=20(1[0-9]|2[0-6])') old_year_url,
     exists(select 1 from ref where ref.id = a.id)
       or a.retention_class is not null
       or coalesce(a.retain_until, '-infinity') > timestamptz '2026-12-07 09:30+11'
       or a.captured_at > timestamptz '2026-12-07 09:30+11' - interval '7 days' protect,
     row_number() over (partition by a.source_url order by a.captured_at desc) rn
   from pipeline.evidence_artifacts a where a.storage_path is not null and a.captured_at < timestamptz '2026-12-07 09:30+11'),
  o as (select storage_path, case when bool_or(protect) then 'keep' when bool_or(rn = 1 and not old_year_url) then 'keep_latest'
                                  when bool_or(old_year_url) then 'purge_old_year' else 'purge_duplicate' end cls from e group by 1),
  s as (select name from storage.objects where bucket_id = 'evidence' and created_at < timestamptz '2026-12-07 09:30+11')
  select o.storage_path name, o.cls from o join s on s.name = o.storage_path where o.cls like 'purge%';

  create index on purge_manifest (name);
  analyze purge_manifest;
  select count(*), md5(string_agg(name, E'\n' order by name)) into v_n, v_md5 from purge_manifest;
  if v_n > 114012 or v_n < 108311 then
    raise exception 'STOP: the manifest moved outside the approved range (count %, md5 %). Nothing was changed; ask COORD to re-freeze.', v_n, v_md5;
  end if;

  update pipeline.evidence_artifacts a set retention_class = 'purged'
    from purge_manifest m where a.storage_path = m.name and a.retention_class is null;
  get diagnostics v_rows = row_count;
  if v_rows > 114868 then
    raise exception 'STOP: would mark % records, more than the approved 114,868. Rolled back.', v_rows;
  end if;

  insert into pipeline.admin_control_events(area, action, target, detail)
  values ('retention', 'evidence_purge_mark', 'evidence bucket',
          jsonb_build_object('objects', v_n, 'records', v_rows, 'manifest_md5', v_md5, 'frozen_md5', '0aa2e549b2d8a7bc94293240511d4af5', 'cutoff', '2026-12-07 09:30+11',
                             'plan', 'claude/evidence-purge-plan-v1.0-2026-12-07.md', 'reason', 'Platform Admin approved 07 Dec 2026 09:32'));
  raise notice 'Marked % records for % objects (md5 %).', v_rows, v_n, v_md5;
end $$;
commit;
-- Read back: select count(*) from pipeline.evidence_artifacts where retention_class = 'purged';  -- at most 114,868 (the notice gives the exact number)
