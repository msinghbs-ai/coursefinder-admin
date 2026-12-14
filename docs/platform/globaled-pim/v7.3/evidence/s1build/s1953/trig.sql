create or replace function security.entry_row_keep_last_v1()
returns trigger language plpgsql security definer set search_path = '' as $f$
-- s1953 Engine-EntryRowPersistence: an approved (active) provider entry row that a machine path took out of service is put back at commit
-- when no active row of the same identity (university and row: country, level, qualification, band) is left, so the last approved value
-- stays live until a replacement is admitted. A person's decision (a signed-in session) is never reverted, so approvals, rejections and
-- withdrawals by a person stand. Row values are never changed: only status, status_reason and a provenance marker.
begin
  if auth.uid() is not null then return null; end if;
  if security.pipeline_num_v1('aer.keep_last_approved_on', 1) < 1 then return null; end if;
  if exists (select 1 from catalogue.provider_entry_matrix x where x.id = new.id and x.status = 'active') then return null; end if;
  if exists (select 1 from catalogue.provider_entry_matrix x where x.provider_id = new.provider_id and x.row_hash = new.row_hash and x.status = 'active') then return null; end if;
  update catalogue.provider_entry_matrix x
     set status = 'active',
         status_reason = left('kept: last approved row until a replacement is admitted (was ' || coalesce(x.status, '') || ': ' || coalesce(x.status_reason, '') || ')', 500),
         provenance = coalesce(x.provenance, '{}'::jsonb) || jsonb_build_object('kept_last_approved', true, 'kept_at', now(), 'kept_from_status', x.status),
         updated_at = now()
   where x.id = new.id and x.status is distinct from 'active';
  if found then
    insert into pipeline.admin_control_events (area, action, target, detail, actor)
    values ('entry_matrix', 'keep_last_approved', 'catalogue.provider_entry_matrix',
            jsonb_build_object('row', new.id, 'provider', new.provider_id, 'country', new.country_code, 'from_status', new.status, 'by', 's1953 Engine-EntryRowPersistence'), 'engine');
  end if;
  return null;
end $f$;
drop trigger if exists entry_row_keep_last on catalogue.provider_entry_matrix;
create constraint trigger entry_row_keep_last after update of status on catalogue.provider_entry_matrix
  deferrable initially deferred for each row
  when (old.status = 'active' and new.status is distinct from 'active')
  execute function security.entry_row_keep_last_v1();
