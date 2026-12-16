// Container proof against database proof, end to end, on invented pages. Real code on both sides; only the page list, the course binding and the live
// course rows are stubbed (both paths read those the same way). Run: node equiv.mjs <Pilot checkout>
import path from 'node:path'; import { PGlite } from '@electric-sql/pglite'; import {migrations,fullDefs,rebuild} from './live-bodies.mjs'
const W=process.argv[2], ms=migrations(path.join(W,'supabase/migrations')), defs=fullDefs(ms), db=new PGlite(), P='00000000-0000-0000-0000-00000000000a', J='00000000-0000-0000-0000-0000000000b1', C='00000000-0000-0000-0000-0000000000c1', Y=2027
const orr=s=>s.replace(/create\s+(or\s+replace\s+)?function/i,'create or replace function'), ex=async s=>{try{await db.exec(s)}catch(e){console.error('SQL',String(e.message).slice(0,200),'\n',s.slice(0,160)); throw e}}
const last=async n=>{ if(!defs[n]) throw Error('no definition '+n); await ex(defs[n].at(-1).sql) }
await ex(`create schema security; create schema pipeline; create schema catalogue; create schema ref; create role anon; create role authenticated; create role service_role; set check_function_bodies=off;
 create table public.rules(p uuid,f text,k text,v jsonb);
 create function security.reader_rule_v1(p uuid,f text,k text,d jsonb) returns jsonb language sql stable as $$ select coalesce((select r.v from public.rules r where r.f=$2 and r.k=$3 and (r.p=$1 or r.p is null) order by r.p nulls last limit 1),d) $$;
 create function security.pipeline_num_v1(k text,d numeric) returns numeric language sql stable as $$ select d $$;
 create table pipeline.calendar_qualify_decisions(provider_id uuid,verdict text,withdrawn_at timestamptz,edition_year int);
 create table pipeline.reader_job_manifests(job_id uuid,year_context jsonb);
 create table pipeline.mapping_module_state(provider_id uuid,module text,active_version int); create table pipeline.uni_adapter_mapping_versions(provider_id uuid,version int,mapping jsonb);
 create table catalogue.campuses(id uuid,provider_id uuid,status text,name text);
 create table catalogue.courses(id uuid,provider_id uuid,lifecycle_status text,duration_value numeric,duration_unit text,study_level_id uuid,duration_source text); create table catalogue.course_registrations(course_id uuid,scheme text,registration_code text);
 create table catalogue.course_fees(course_id uuid,status text,fee_year int,audience text,fee_type text,amount numeric,basis text);
 create table catalogue.course_intakes(id uuid,course_id uuid,status text,intake_year int,start_date date,intake_label text,campus_id uuid,application_deadline date);
 create table catalogue.course_english_requirements(course_id uuid,status text,english_test_id uuid,overall_score numeric,component_scores jsonb); create table ref.english_tests(id uuid,code text);
 create table pipeline.manual_locks(entity text,entity_id uuid,entity_key text,field text,field_name text,released_at timestamptz,active boolean,table_name text,row_id uuid,course_id uuid,state text,status text,target_table text,target_id uuid);
 create table pipeline.evidence_artifacts(id uuid primary key,entity_id uuid,metadata jsonb);
 create function pipeline.evidence_provider_v1(a uuid,b jsonb,c uuid) returns uuid language sql as $$ select '${P}'::uuid $$;
 create table public.pages(sn serial,label text,evidence_id uuid primary key,content_hash text,source_url text,storage_path text,evidence_sha256 text,printed text,output jsonb,course_id uuid,bound boolean);
 create function security.d74_course_pages_v1(a uuid,b uuid) returns setof public.pages language sql stable as $$ select * from public.pages $$;
 create table public.results(evidence_id uuid,route text,reader_version text,job_id uuid,status text,output jsonb,evidence_sha256 text,reader_build text);
 create function security.d74_fee_level_reason_v2(a uuid,b numeric,c text) returns text language sql as $$ select 'OK'::text $$;
 create function security.d74_rule_b_v1(a uuid,b int,c text,d text,e text,f date) returns jsonb language sql as $$ select jsonb_build_object('reason',case when f is null then 'RULE_B_NO_DATE' end) $$;
 create function security.d74_calendar_default_v1(a uuid,b int,c jsonb) returns jsonb language sql as $$ select '{}'::jsonb $$;`)
for(const [f,t,n] of [['20261214170000','pipeline.d74_proved_candidates','d74_proved_candidates'],['20261214190000','pipeline.d74_proved_rows','d74_proved_rows']]) { const m=ms.find(x=>x.f.startsWith(f)).t, i=m.indexOf('create table if not exists '+t); await ex(m.slice(i,m.indexOf('\n);',i)+3)) }
for(const n of ['security.gdam_printed_v1','security.reader_rule_regex_v1','security.fee_amount_forms_rx_v1','security.fee_basis_family_v1','security.d74_fee_period_proved_v1','security.d74_active_mapping_v1','security.d74_mapping_year_context_v1','security.d74_year_source_v2','security.d74_year_source_v1','security.d74_domestic_course_url_v2','security.d74_calendar_intakes_v1','security.d74_intake_on_filled_v1','security.d74_quote_other_year_only_v1']) await last(n)
await ex(defs['security.d74_english_on_filled_v2'].at(-1).sql)
// English block rules: v1 as it was, then the release that split it, then its later edits
const before=(n,f)=>defs[n].filter(x=>x.f<f).at(-1); await ex(before('security.ielts_named_block_v1','20261214020200').sql); await ex(before('security.english_test_named_block_v1','20261214020200').sql)
{ const t=ms.find(m=>m.f.startsWith('20261214020200')).t; const bl=[...t.matchAll(/do \$do\$[\s\S]*?\n\$do\$;/g)].map(m=>m[0]); for(const x of bl.slice(0,2)) await ex(x) }
const L=ms.find(m=>m.f.startsWith('20261214210000')).t; await last('security.ielts_block_rules_v1'); await ex(`create or replace function security.ielts_named_block_v2(p_text text, p_rules jsonb) returns jsonb language sql as $$ select null::jsonb $$`)
{ const i=L.indexOf('security.ielts_named_block_v1(p_text text)'), s=L.lastIndexOf('do $',i), tag=L.slice(s+3,L.indexOf('$',s+4)+1); const e=L.indexOf(tag+';',s); await ex(L.slice(s,e+tag.length+1)) }
const v2={f:'20261214210000',sql:(await db.query(`select pg_get_functiondef(oid) d from pg_proc where proname='ielts_named_block_v2'`)).rows[0].d}
const md=[]; const R=async(n,from)=>{ const r=await rebuild(db,ms,defs,n,from); md.push([n.split('.')[1],r.hits.filter(h=>h.includes('recorded md5')).map(h=>h.slice(0,14)+' '+h.split('md5 ')[1]),r.hits.filter(h=>h.includes('refused'))]) }
await R('security.ielts_named_block_v2',v2); await R('security.ielts_block_rules_v1')
await rebuild(db,ms.filter(m=>m.f<'20261213291600'),defs,'security.d74_english_proofs_v1',defs['security.d74_english_proofs_v1'].find(x=>x.f.startsWith('20261213241000')))
{ const t=ms.find(m=>m.f.startsWith('20261213291600')).t; await ex(t.slice(t.indexOf('do $v2$'),t.indexOf('end $v2$;')+9)) }
await R('security.d74_english_proofs_v2',{f:'20261213291600',sql:(await db.query(`select pg_get_functiondef(oid) d from pg_proc where proname='d74_english_proofs_v2'`)).rows[0].d})
for(const n of ['security.d74_fee_proofs_v2','security.d74_intake_proofs_v1','security.d74_deadline_proofs_v1','security.d74_duration_proofs_v1','security.d74_proof_snapshot_v1']) await R(n)
await ex(`create function security.d74_candidate_pages_v1(a uuid,b uuid,f text,y int) returns table(evidence_id uuid,content_hash text,source_url text,storage_path text,evidence_sha256 text,printed_exists boolean,course_id uuid,bound boolean,cand pipeline.d74_proved_candidates) language sql stable as $$ select p.evidence_id,p.content_hash,p.source_url,p.storage_path,p.evidence_sha256,p.printed is not null,p.course_id,p.bound,c from public.pages p join pipeline.d74_proved_candidates c on c.evidence_id=p.evidence_id and c.field=$3 and c.reporting_year=$4 $$;
 create function security.d74_candidate_rows_pages_v1(a uuid,b uuid,f text,y int) returns table(evidence_id uuid,content_hash text,source_url text,storage_path text,evidence_sha256 text,printed_exists boolean,course_id uuid,bound boolean,cand pipeline.d74_proved_rows) language sql stable as $$ select p.evidence_id,p.content_hash,p.source_url,p.storage_path,p.evidence_sha256,p.printed is not null,p.course_id,p.bound,c from public.pages p join pipeline.d74_proved_rows c on c.evidence_id=p.evidence_id and c.field=$3 and c.reporting_year=$4 and c.ordinal>0 $$;`)
for(const n of ['fee','english','intake','deadline','duration']) await last(`security.d74_${n}_proofs_from_candidates_v1`)
await last('security.d74_candidate_capture_tg_v1'); await ex('create trigger cap after insert on public.results for each row execute function security.d74_candidate_capture_tg_v1()')
export const rule=async(f,k,v)=>{ await db.query('delete from public.rules where f=$1 and k=$2',[f,k]); await db.query('insert into public.rules values (null,$1,$2,$3)',[f,k,JSON.stringify(v)]) }
export const RULES=[['fees','allowed_periods',['year','annual','first_year','semester','total']],['fees','basis_patterns',['annual','per year','yearly']],['fees','aud_markers',['A?[$][[:space:]]*','AUD[[:space:]]*']],['fees','foreign_currency_codes',['NZD','USD']],
 ['fees','year_sources',['quote','url_path','page_heading']],['fees','amount_forms',['{trim}','{whole}.00']],['fees','period_patterns',['semester=per[[:space:]]+semester','total=total[[:space:]]+course','first_year=first[[:space:]]+year']],['fees','year_disclaimer_patterns',['not[[:space:]]+yet[[:space:]]+set[[:space:]]+for[[:space:]]+{year}']],
 ['english','year_sources',['not_required']],['english','tests',['IELTS']],['english','band_detail','per_band'],['english','quote_len',[10,600]],['english','overall_range',[4,9]],['english','exclude_patterns',['pathway']],['english','non_academic_patterns',['general training']],
 ['english','overall_patterns',['overall[^0-9]{0,40}{n}']],['english','minimum_patterns',['no[[:space:]]+band[[:space:]]+(?:below|less[[:space:]]+than)[[:space:]]+{n}']],['english','sources',['course_page']],
 ['english','ielts_band_group_patterns',[]],['english','band_list_connectors',['and',',']],['english','ielts_label_skip_patterns',[]],['english','ielts_block_end_names',['TOEFL','PTE']],['english','score_lead_patterns',[]],['english','score_lead_owner_patterns',[]],
 ['intakes','date_formats',['FMDD FMMonth YYYY','DD/MM/YYYY']],['intakes','year_sources',['quote','url_path']],['all','domestic_view_patterns',['[?&]audience=domestic']],['all','duration_patterns',['([0-9.]+)[[:space:]]+(years?|months?)[[:space:]]+full[- ]time']],['all','duration_unit_words',['years=years','year=years','months=months','month=months']]]
for(const r of RULES) await rule(...r)
// newer functions: those a pending release adds, when the checkout holds it
for(const n of Object.keys(defs)) { const d=defs[n].at(-1); if(d.f>'20261217170300'&&/^security\.(d74_|english_|fee_|ielts_)/.test(n)) { try{ await db.exec(d.sql) }catch(e){ console.log('not created',n,e.message) } } }
for(const n of ['security.fee_basis_family_v1','security.d74_fee_period_proved_v1','security.ielts_named_block_v1'].filter(n=>defs[n]&&n!=='security.ielts_named_block_v1')) await R(n)
const { d74Proof } = await import(path.join(W,'supabase/functions/coverage-sweep/d74-proof.ts'))
export const snapshot=async()=>(await db.query('select security.d74_proof_snapshot_v1($1,$2,null) s',[P,Y])).rows[0].s
export const SQL={fees:['d74_fee_proofs_v2','d74_fee_proofs_from_candidates_v1'],english:['d74_english_proofs_v2','d74_english_proofs_from_candidates_v1'],intakes:['d74_intake_proofs_v1','d74_intake_proofs_from_candidates_v1'],deadline:['d74_deadline_proofs_v1','d74_deadline_proofs_from_candidates_v1'],duration:['d74_duration_proofs_v1','d74_duration_proofs_from_candidates_v1']}
export async function compare(cases){ await ex('truncate public.pages, public.results, pipeline.d74_proved_candidates, pipeline.d74_proved_rows'); const s=await snapshot(); let n=0
  for(const c of cases){ const id='00000000-0000-0000-0001-'+String(++n).padStart(12,'0'), h='a'.repeat(64); await db.query('insert into pipeline.evidence_artifacts values($1,$2,$3) on conflict do nothing',[id,P,{}])
    await db.query('insert into public.pages(label,evidence_id,content_hash,source_url,storage_path,evidence_sha256,printed,output,course_id,bound) values($1,$2,$3,$4,$5,$6,$7,$8,$9,$10)',[c.label,id,h,c.url??'https://u.invalid/c',c.lost?null:'x',c.hash??h,c.page??null,c.out,C,c.bound??true])
    const proof=d74Proof(c.out,c.page??null,c.url??'https://u.invalid/c',s); c.why=(proof?.rows||[]).filter(r=>!r.portable).map(r=>r.field+': '+r.why)
    await db.query('insert into public.results values($1,$2,$3,$4,$5,$6,$7,$8)',[id,'fields_v1','v@build',J,'ok',{...c.out,d74_proof:proof},h,'build']) }
  const out=[]; for(const [f,[a,b]] of Object.entries(SQL)) { const cols=f==='fees'?'trim_scale(x.amount)::text v,x.period v2':f==='english'?'trim_scale(x.overall)::text v,trim_scale(x.minimum_band)::text||coalesce((select string_agg(k||trim_scale(z::numeric)::text,\',\' order by k) from jsonb_each_text(x.components) q(k,z)),\'\') v2':f==='intakes'?'x.start_date::text v,x.intake_label||coalesce(x.campus_id::text,\'\') v2':f==='deadline'?'x.deadline::text v,x.intake_id::text v2':'trim_scale(x.duration_value)::text v,x.duration_unit v2'
    const q=(fn)=>`select x.evidence_id,x.row_number,x.reason,x.quote,x.course_id,${cols} from security.${fn}('${P}','${J}',${Y}) x`
    for(const r of (await db.query(`select p.label,p.sn,coalesce(a.row_number,b.row_number) k,a.reason ra,b.reason rb,a.evidence_id is not null ha,b.evidence_id is not null hb,(a.reason,a.v,a.v2,a.quote,a.course_id) is not distinct from (b.reason,b.v,b.v2,b.quote,b.course_id) eq from (${q(a)}) a full join (${q(b)}) b on (a.evidence_id,a.row_number)=(b.evidence_id,b.row_number) join public.pages p on p.evidence_id=coalesce(a.evidence_id,b.evidence_id) order by p.sn`)).rows) out.push({field:f,...r}) }
  return out }
export { db, md, P, C, Y, d74Proof, W }
