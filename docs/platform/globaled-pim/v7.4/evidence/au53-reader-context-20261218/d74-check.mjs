// Node 24. Offline source inspection only. No database, deployment or write.
// Run node d74-check.mjs PATH_TO_S2014_SQL [PATH_TO_S2014_CONTRACT]
// With --fixtures instead, print a SELECT for the owner's disposable test DB.
// A finding identifies a source pattern to review. Its absence is not acceptance.
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'

const fixture = String.raw`-- Read-only regression on the actual installed central parser (synthetic data).
-- Expected zero returned rows. A failing control is one row per scenario.
with cfg as (
  select jsonb_build_object(
    'separator',' — ','deadline_label','Last day to apply','start_label','Commencement date',
    'terms',jsonb_build_array('Term 1'),
    'months_full',to_jsonb(string_to_array('January February March April May June July August September October November December',' '))
  ) layout
), cases(name,closes,starts,expected) as (
  values
    ('single',array['1 March'],array['1 July'],1),
    ('duplicate_deadline',array['1 March','2 March'],array['1 July'],0),
    ('triple_deadline',array['1 March','2 March','3 March'],array['1 July'],0),
    ('triple_start',array['1 March'],array['1 July','2 July','3 July'],0),
    ('malformed_sibling',array['1 March','31 February'],array['1 July'],0),
    ('wrong_month',array['31 February'],array['1 July'],0)
), inputs as (
  select name,expected,concat_ws(E'\n','Term 1, 2030',
    (select string_agg(v||' 2030 — Last day to apply',E'\n' order by ord) from unnest(closes) with ordinality c(v,ord)),
    (select string_agg(v||' 2030 — Commencement date',E'\n' order by ord) from unnest(starts) with ordinality s(v,ord))
  ) body from cases
)
select name,expected,r.*
from inputs cross join cfg cross join lateral (
  select count(*) actual, min(deadline) deadline, min(start_date) start_date
  from security.central_term_dates_v1(body,layout,2030)
) r
where actual<>expected or (expected=1 and (deadline is distinct from date '2030-03-01'
  or start_date is distinct from date '2030-07-01'));
`
if (process.argv[2]==='--fixtures') {
  console.log(fixture)
} else {
  if(!process.argv[2]) throw Error('Pass a local copy of Pilot s2014 SQL, or --fixtures')
  const sql=readFileSync(process.argv[2],'utf8')
  const contract=process.argv[3]?readFileSync(process.argv[3],'utf8'):null
  console.log('SHA256',createHash('sha256').update(sql).digest('hex'))
  const inspect=(re,message)=>{
    const m=sql.match(re)
    if(!m) return
    console.log('Review line',sql.slice(0,m.index).split('\n').length,message)
  }
  if(!sql.includes('function security.d74_deadline_central_proofs_v1')) throw Error('Unexpected source')
  for (const field of ['d','s']) {
    const toggle=field+' := case when '+field+' is null then v else null end'
    if(!sql.includes(toggle)) continue
    // Counterexample to the assignment only. Confirm whole behaviour via --fixtures.
    const states=[]
    let stored=null
    for (const value of [1,2,3]) states.push(stored=stored===null?value:null)
    console.log('Duplicate label toggle',field,states,'Check exact cardinality, including malformed labels')
  }
  inspect(/if v is not null and lower\(f\[2\]\) = dl/,'Check malformed adjacent deadline labels before discarding invalid dates')
  inspect(/order by e\.captured_at desc nulls last, t\.recorded_at desc limit 1/,'Verify selected central ID and full digest against the qualified manifest')
  inspect(/join catalogue\.course_intakes i on i\.course_id = pg\.course_id/,'Verify exact intake IDs and offering scope on all eligible job siblings')
  inspect(/return query select \* from security\.d74_deadline_central_proofs_v1/,'Compare both proof sources for conflicting values before admission')
  inspect(/coalesce\(v_cen->'exclude_title_patterns', '\[\]'::jsonb\)/,'Confirm expected exclusions are complete and correctly scoped')
  inspect(/array_length\(v_pages\)/,'Check independent audience and edition proof for the selected table')
  if (contract!==null) console.log('Contract contains toContain:',contract.includes('.toContain('),'and query invocation:',/\.query\s*\(/.test(contract))
}
