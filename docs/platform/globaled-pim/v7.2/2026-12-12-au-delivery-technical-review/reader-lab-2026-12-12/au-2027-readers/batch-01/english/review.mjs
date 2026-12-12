// Offline evidence comparison only. No client, no submission and no policy changes.
export function review(r){
  const k={course_id:r.course_id,code:r.course_code,title:r.title};
  const hold=reason=>({...k,reason});
  if(r.provider_id!=='6f5cb7f7-7c70-4c06-970f-f368c3a786e2'||r.outcome!=='other_value'||r.plan!=='default') return hold('OUTSIDE_TARGET');
  if(r.prior_ielts!==0||r.history!==0||r.locked!==false||r.review!==false||r.existing?.IELTS!=null) return hold('PROTECTED_OR_EXISTING');
  if(!r.stored||!r.reader_build||!r.field_build||!r.field_job||!r.job_id||!r.evidence_id||r.truncated!=='false'||
     !/^[a-f0-9]{64}$/.test(r.content_hash)||r.read_sha!==r.content_hash) return hold('TEXT_OR_HASH');
  if(r.status!=='bound'||r.read_status!=='read'||r.url!==r.source_url||r.url!==r.official||
     !/^https:\/\/www\.cdu\.edu\.au\/study\/course\/[\w-]+$/.test(r.url)||
     r.printed?.length!==1||r.printed[0]!==r.course_code||r.owners!==1||r.registered!==true) return hold('IDENTITY');
  if(!r.pgtitle?.startsWith(r.title+' (')||!r.pgtitle.endsWith(' - 2027) | Charles Darwin University')||r.international_view!==true) return hold('EDITION_OR_VIEW');
  const lines=r.proof??[];
  const match=rx=>lines.filter(([n,s])=>rx.test(s));
  const view=match(/^INTERNATIONAL STUDENTS$/);
  const header=match(/^Accepted Test International (undergraduate|postgraduate) requirement$/);
  if(view.length!==1||header.length!==1||header[0][0]!==view[0][0]+10) return hold('SECTION');
  const head=header[0][0];
  const table=lines.filter(([n,s])=>n===head-1&&s==='^English tests - approved tests and minimum scores');
  const post=header[0][1].includes('postgraduate');
  if(!table.length||!(post?['graduate_certificate','graduate_diploma','masters_coursework']:['bachelor','bachelor_honours']).includes(r.study_level)) return hold('STUDY_LEVEL');
  const scores=lines.filter(([n,s])=>n>view[0][0]&&/^(?:International English Language Testing System|IELTS |DOMESTIC STUDENTS)/.test(s));
  if(scores.length!==1||scores[0][0]!==head+2) return hold('AMBIGUOUS');
  const [line,quote]=scores[0];
  const m=quote.match(/^International English Language Testing System \(IELTS\) Academic test Overall minimum: ([4-9]\.[05]) No band below: ([4-9]\.[05])$/);
  if(!m) return hold('LAYOUT');
  const overall=Number(m[1]),minimum_band=Number(m[2]);
  const scoped=r.scoped?.find(s=>s.line===line);
  if(!scoped?.quote_ok||scoped.block?.overall!==overall||minimum_band>overall||overall>9||
    (scoped.block.complete&&(!['reading','writing','listening','speaking'].every(b=>scoped.block[b]===minimum_band)||scoped.block.lowest!==minimum_band))||
    (!scoped.block.complete&&scoped.block.reason!=='IELTS_BLOCK_INCOMPLETE')) return hold('NATIVE_CHECK');
  const policy=r.requirements?.find(q=>q.test_code==='IELTS');
  const agree=policy?.overall_score===overall&&['reading','writing','listening','speaking'].every(b=>policy.component_scores?.[b]===minimum_band);
  return {...k,reason:agree?'REVIEW_POLICY_AGREES':'HOLD_COURSE_EXCEPTION',url:r.url,evidence_id:r.evidence_id,
    sha256:r.content_hash,captured_at:r.captured_at,page_text_job:r.job_id,page_text_build:r.reader_build,
    fields_job:r.field_job,fields_build:r.field_build,view_line:view[0][0],header:header[0][1],line,quote,
    native_section:scoped.block.complete?'COMPLETE':scoped.block.reason,native_full_page_overall:r.native_block?.overall??null,approved_default:policy?.overall_score??null,
    overall,minimum_band,components:{listening:minimum_band,reading:minimum_band,writing:minimum_band,speaking:minimum_band}};
}
export function replay(input){
  if(!Array.isArray(input)||new Set(input.map(r=>r.course_id)).size!==input.length) throw Error('Duplicate or invalid course input');
  const checks=input.map(review);
  const counts={};
  for (const x of checks) counts[x.reason]=(counts[x.reason]||0)+1;
  return {review_only:true,year:2027,scanned:input.length,counts,checks:checks.filter(x=>x.quote)};
}
