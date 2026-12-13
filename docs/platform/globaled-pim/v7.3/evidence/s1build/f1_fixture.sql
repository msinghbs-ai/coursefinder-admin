-- F1 selector cases (local synthetic fixture). The two rests are copied from d9a35920ff: security.admit_row_take_v1 (s1944, step 2) and
-- security.d74_row_unchanged_v1 (PR-A A11). The judgement key and the official-link recheck are stubs; settings are the live-recorded values.
drop schema if exists f1 cascade; create schema f1;
create table f1.settings(key text primary key, value numeric);
insert into f1.settings values ('admit.filled_recheck_hours', 72), ('d74.rejudge_unchanged_after_hours', 3);
create function f1.num(k text, d numeric) returns numeric language sql as $$ select coalesce((select value from f1.settings where key = k), d) $$;
create table f1.judgements(evidence text, row_number int, reason text, judged_at timestamptz, judgement_key text, primary key (evidence, row_number));
create table f1.inputs(evidence text, row_number int, key_now text, link_recheck_due boolean default false, primary key (evidence, row_number));
-- s1944 step 2: true = judged, false = rests
create function f1.s1944_take(p_ev text, p_row int) returns boolean language plpgsql as $$
declare v record; i record; begin
  select * into i from f1.inputs where (evidence, row_number) = (p_ev, p_row);
  select * into v from f1.judgements where (evidence, row_number) = (p_ev, p_row);
  if found and v.reason = 'FIELD_ALREADY_FILLED' and v.judged_at > now() - make_interval(hours => f1.num('admit.filled_recheck_hours', 72)::int)
     and v.judgement_key = i.key_now and not i.link_recheck_due then return false; end if;
  return true; end $$;
-- A11: true = unchanged within the re-judge time (skipped)
create function f1.a11_unchanged(p_ev text, p_row int) returns boolean language plpgsql as $$
declare held text; i record; begin
  select * into i from f1.inputs where (evidence, row_number) = (p_ev, p_row);
  select j.judgement_key into held from f1.judgements j where (j.evidence, j.row_number) = (p_ev, p_row)
     and j.judged_at > now() - make_interval(hours => greatest(1, f1.num('d74.rejudge_unchanged_after_hours', 24)::int));
  if held is null then return false; end if; return held = i.key_now and not i.link_recheck_due; end $$;
-- cases
insert into f1.judgements values
 ('E1',1,'FIELD_ALREADY_FILLED', now() - interval '10 hours','K1'),   -- filled, unchanged, 10 h
 ('E2',1,'FIELD_ALREADY_FILLED', now() - interval '10 hours','K2'),   -- filled, input changed
 ('E3',1,'FIELD_ALREADY_FILLED', now() - interval '10 hours','K3'),   -- filled, official-link recheck due
 ('E4',1,'FIELD_ALREADY_FILLED', now() - interval '73 hours','K4'),   -- filled, past the 72 h rest (late)
 ('E5',1,'TARGET_YEAR_UNPROVED', now() - interval '4 hours','K5'),    -- held, unchanged, 4 h
 ('E6',1,'TARGET_YEAR_UNPROVED', now() - interval '2 hours','K6'),    -- held, unchanged, 2 h
 ('E7',1,'FIELD_ALREADY_FILLED', now() - interval '5 minutes','K7');  -- replay: judged 5 min ago, unchanged
insert into f1.inputs values ('E1',1,'K1',false),('E2',1,'K2-changed',false),('E3',1,'K3',true),('E4',1,'K4',false),('E5',1,'K5',false),('E6',1,'K6',false),('E7',1,'K7',false),
 ('E8',1,'K1',false);   -- a new capture of E1's unchanged page: new evidence id, no judgement under it yet
