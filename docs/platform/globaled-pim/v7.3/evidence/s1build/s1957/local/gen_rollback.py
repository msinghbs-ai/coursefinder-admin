import re,sys
m=open('/home/claude/wt-asq/supabase/migrations/20261217160000_cf247_s1957_engine_admission_completion.sql').read()
blocks=re.findall(r"(?:select|perform) pg_temp\.s1957_edit\((.*?), array\[\n(.*?)\]\);\n", m, re.S)
out=["""-- PASTE-S1957-ROLLBACK (CF-247 s1957, UniPIM v7.4 Admission Completion). For the Platform Admin only; run in the SQL editor of fxcwkweaxjtknorudmwp.
-- Puts back the reviewed pre-s1957 text of every function s1957 edited in place (each edit reversed exactly once, comments kept):
--   security.native_fee_admit_v1, security.d74_fee_batch_v1, security.d74_intake_batch_v1, security.d74_write_refusal_reasons_v1, security.admit_ready_tick_v1, security.admit_no_decision_settle_v1.
-- The declared build key is kept, and the rolled-back bodies are declared under it, so the rollback does not judge every job again either.
-- Kept (unused once rolled back; nothing is dropped here): the s1957 helper functions, pipeline.d74_build_identity, its settings and reason rows.
-- Afterwards the s1956 rollback (PASTE-S1956-ROLLBACK.sql) may be run to return the tick to s1955.
begin;
set local lock_timeout = '5s';
create or replace function pg_temp.s1957_undo(p_fn regprocedure, p_pairs text[])
returns void language plpgsql as $fn$
declare d text := pg_get_functiondef(p_fn); i integer;
begin
  for i in 1 .. array_length(p_pairs, 1) / 2 loop
    if (length(d) - length(replace(d, p_pairs[2*i-1], ''))) / length(p_pairs[2*i-1]) <> 1 then
      raise exception 'S1957 rollback: text % of % not found exactly once (already rolled back?)', i, p_fn;
    end if;
    d := replace(d, p_pairs[2*i-1], p_pairs[2*i]);
  end loop;
  execute d;
end $fn$;
"""]
for fn,body in blocks:
    pairs=re.findall(r"\$a\$(.*?)\$a\$,\n\s*\$b\$(.*?)\$b\$", body, re.S)
    assert pairs, fn
    arr=[]
    for a,b in reversed(pairs):
        arr.append("  $b$"+b+"$b$,\n  $a$"+a+"$a$")
    out.append("select pg_temp.s1957_undo(%s, array[\n%s]);\n" % (fn, ",\n".join(arr)))
out.append("""select security.d74_build_declare_v1('PASTE-S1957-ROLLBACK: s1957 writer edits reversed; the build key is kept', false);
do $chk$ begin
  if exists (select from security.d74_build_drift_v1()) then raise exception 'S1957 rollback: build drift remains'; end if;
end $chk$;
commit;
""")
sys.stdout.write("\n".join(out))
