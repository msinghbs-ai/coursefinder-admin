// PC-V74-PARALLEL-01, COORD #3233: one offline pass at exact Pilot #2273 51bf8052a662ccae1b73b17f336e0620433dee84.
// Pure JS selected SQL source predicate models and actual local TypeScript reader/gate.
// No SQL execution, real API/UI, DB or capture; no claim of release acceptance.
import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import './tests/fixtures/aer-minimum-rules.mjs';
import {aerTableMapRead,aerTableMappingProblem} from './supabase/functions/coverage-sweep/aer-table-map.ts';
import {entryMatrixParsed} from './supabase/functions/coverage-sweep/entry.ts';
const pins={
  "source/AER-53-END-TO-END-CLOSEOUT.md":"55ef2b55869d0a1ffaa99039f495f0b411bb4360",
  "src/AerWorkspace.jsx": "d82736209bd62f1d1cfaa7f58618204ecabc58fb",
  "src/CorrelatedBlade.jsx": "1e7b5be173a31be0de39547a6c49af43e0cee66e",
  "src/EntryRequirements.jsx": "fcd390c597123a1e43670d55f38fb2dd4a6c74ab",
  "supabase/functions/coverage-sweep/aer-table-map.ts": "bfa62d05520f24a8eead441a21071059a7f6dbbc",
  "supabase/migrations/20261217171800_cf247_s1968_engine_aer53.sql": "3657adc520ef0ddab94accd6c5d964a08994f96c",
  "tests/fixtures/s1968/aer-resolver-27-sql-test.sql": "5afed9a9714c01d329700ece26bf6ce76e00d3d2",
  "tests/uat/cf-247-s1968-engine-aer53-contract.spec.mjs": "0b02eb12762ad9bdd00899636ee9d6ba5bc23e13",
  "tests/uat/cf-247-s957-india-feedback-course-detail-contract.spec.mjs": "e91494069a845b33c69582fedefe25c4e6333502",
  "source/PC-AER-RESOLVER-TESTS.csv": "3f1432a97cea056f4f989ee9474fcef9dfd1ce92",
  "supabase/functions/coverage-sweep/entry-cells.ts": "b5c6a61ea99245daf9b84a489a60db1569bbc7df",
  "tests/fixtures/aer-minimum-rules.mjs": "9bcc0721cad3318b68d99e7ef46cbd8dc08d8743",
  "supabase/functions/coverage-sweep/entry.ts": "5b75827de5792a51b730cae94accca0f3768f529",
  "supabase/migrations/20261123100000_cf247_s1000_aer_course_rows_v3_resolver_coverage.sql": "61ff02f96929ff5434d5836915f18adbd3c1afed",
  "supabase/functions/coverage-sweep/entry-html-table.ts": "c9813a21bc746b9d2b971554564b761c83b63946",
  "source/PC-AER-SOURCE-CHECKS.csv": "18adc878ffe5a74218670dcdf850101b2a0aba73",
  "source/AER53-CURRENT-MANIFEST.csv": "01ee51e06d5be500bc7ee7dce3eaf1028bc85b8e",
  "supabase/migrations/20261201213000_cf247_s1387_entry_sector_applicability.sql": "c4b98811c1ec346c53f77a19cf0edd86fd95878b",
  "supabase/migrations/20261211006000_cf247_s1286_consumer_entry_projection.sql": "ef525d376d208db0e9061616b7795603edeb707d",
  "supabase/migrations/20261213237000_cf247_s1799_aer_global_qualifications_read.sql": "4a116f4bda23dd1353460e6995cec4a76fe867e1",
  "supabase/migrations/20261122030000_cf247_s955_zoho_v3_export_english_tests_sync_countries.sql": "97aa826c7e7d2c9960f2f9df6aafa07260957c1a"
};
const read=p=>fs.readFileSync(new URL(p,import.meta.url),'utf8');
const get=(part)=>read(Object.keys(pins).find(p=>p.includes(part)));
const mig=get('s1968_engine_aer53.sql'),v1src=get('s1387_entry_sector'),v1286=get('s1286_consumer_entry'),globalSrc=get('s1799_aer_global'),ui=get('src/CorrelatedBlade.jsx'),sql27=get('aer-resolver-27-sql-test.sql');
const csv=(file)=>{
 let rows=[],row=[],field='',q=false;
 for(let i=0,s=read(file);i<s.length;i++){
  const c=s[i];if(c==='"'){if(q&&s[i+1]==='"'){field+='"';i++}else q=!q}
  else if(!q&&c===','){row.push(field);field=''}
  else if(!q&&c==='\n'){row.push(field.replace(/\r$/,''));rows.push(row);row=[];field=''}
  else field+=c;
 }
 if(field||row.length){row.push(field.replace(/\r$/,''));rows.push(row)}
 const [header,...rest]=rows;return rest.map(r=>Object.fromEntries(header.map((h,i)=>[h,r[i]])));
};
test('21 exact source and owner evidence Git object hashes',()=>{
 for(const [p,h] of Object.entries(pins)){
   const b=fs.readFileSync(new URL(p,import.meta.url));assert.equal(createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex'),h,p);
 }
});
const scenarios=[...sql27.matchAll(/^ \(\s*(\d+), '([^']+)', '([^']+)', '([^']*)', '([^']*)', '([^']+)'\)[,;]/gm)].map(m=>({n:+m[1],label:m[2],cc:m[3],matrix:JSON.parse(m[4]),course:JSON.parse(m[5]),want:m[6]}));
const active=r=>(r.status??'active')==='active', intl=r=>['international','all'].includes(r.audience??'international');
const sameCountry=(r,cc)=>!r.cc||r.cc===cc, sameCourse=r=>r.courseId!=='other';
const empty=/^[\s\p{P}]*(none|nil|n\/?a|not applicable|no (specific |subject |course |additional )?(prerequisites?|requirements?)( (are )?(required|apply|applicable))?)[\s\p{P}]*$/iu;
const courseRow=x=>({text:x.text,quote:x.quote??x.text,kind:x.kind,score:x.score??null,basis:x.basis??null,scale:x.scale??null});
const matrixRow=x=>({qualification:x.q,quote:x.quote??x.q,score:x.score??null,scale:x.scale??null,band:x.band??null,conditions:x.conditions??null});
const name=z=>z.qualification??z.text;
const result=(step,rows,extra={})=>({step,rule:['','course_override','course_country_row','band_ladder','provider_minimum','contact_provider'][step],rows,...extra});
function v1({cc,matrix,course},general=true){
 const c=course.filter(x=>active(x)&&sameCourse(x)&&intl(x)&&sameCountry(x,cc));
 const overrides=c.filter(x=>x.kind==='override');
 if(overrides.length)return result(1,overrides.map(courseRow));
 // s1387 band carrier is latest active international/all course row with a band,
 // NOT country-filtered. Fixture order represents increasing updated_at.
 const band=course.filter(x=>sameCourse(x)&&active(x)&&intl(x)&&x.band).at(-1)?.band;
 const m=matrix.filter(x=>active(x)&&x.cc===cc&&sameCourse(x));
 for(let step=2;step<=4;step++){
  const z=m.filter(x=>step===2?x.course===true:step===3?!x.course&&!!band&&x.band===band&&x.level!=='other':!x.course&&!x.band&&x.level!=='other');
  if(z.length)return result(step,z.map(matrixRow));
 }
 const gr=c.filter(x=>!x.cc&&['minimum_grade','prior_qualification'].includes(x.kind)&&!/pathways?|duration|may be considered|advanced standing/i.test(x.text));
 return general&&gr.length?result(5,gr.map(courseRow),{rule:'course_general'}):result(5,[]);
}
function v3(s,r=v1(s)){
 if(r.step===1)return r;
 const {cc,matrix,course}=s;
 const ctx=course.filter(x=>sameCourse(x)&&active(x)&&intl(x)&&sameCountry(x,cc)&&['minimum_grade','prior_qualification','subject_prerequisite'].includes(x.kind)&&x.evidence!==false&&String(x.quote??x.text).trim()&&!empty.test(x.text)&&!(x.score!=null&&/\bage\b|years old|years of age/i.test((x.basis??'')+' '+(x.quote??x.text)))).map(courseRow);
 if([2,3,4].includes(r.step)){
  const matches=(x,z)=>active(x)&&x.cc===cc&&(x.quote??x.q)===z.quote&&x.q===z.qualification;
  const kept=r.rows.filter(z=>!matrix.some(x=>matches(x,z)&&!intl(x))||matrix.some(x=>matches(x,z)&&intl(x)));
  if(kept.length)return {...r,rows:[...kept,...ctx.map(z=>({...z,context:true}))],...(ctx.length?{composed:true,course_rows:ctx.length}:{})};
  r=result(5,[]);
 }
 if(!ctx.length)return r.rule==='course_general'?{...r,rows:r.rows.filter(x=>!empty.test(x.text))}:r;
 return result(1,ctx);
}
// Exact s1968 Website wrapper branch: v2 row list retained for step 2..4;
// only context rows appended if composed. Zoho v3 copy is modelled per owner.
function website(s,r=v1(s),vr=v3(s,r)){
 if(r.step===5&&vr.step!==5)return vr;
 if([2,3,4].includes(r.step)&&vr.composed===true)return {...r,rows:[...r.rows,...vr.rows.filter(x=>x.context===true)],composed:true,course_rows:vr.course_rows};
 return r;
}
const view=r=>r.rows.map(name).sort().join(' + ')||'No rows';
test('27 owner scenario definitions and PC source expectations agree; v3 selected model 27/27, Website 25/27',()=>{
 const rows=csv('source/PC-AER-RESOLVER-TESTS.csv');assert.equal(rows.length,54);assert.equal(scenarios.length,27);
 for(const [i,s] of scenarios.entries()){
  assert.equal(rows[i]['Synthetic fixture'],s.label);assert.equal(rows[i]['Country'],s.cc);assert.equal(rows[i]['Expected context'],s.want);
  assert.equal(view(v3(s)),s.want,'v3 '+s.n);
 }
 const misses=scenarios.filter(s=>view(website(s))!==s.want).map(s=>s.n);assert.deepEqual(misses,[11,12]);
 console.log('27 PC source shapes: modeled v3 27/27; Website 25/27 (domestic 11,12); no executed SQL/API.');
});
test('59 numeric exact PC source cases: modeled first minimum and additive context preserve grade/basis 59/59; 5 nonnumeric excluded',()=>{
 const rows=csv('source/PC-AER-SOURCE-CHECKS.csv');assert.equal(rows.length,64);
 const numeric=rows.filter(r=>/^\d+(\.\d+)?$/.test(r.expected_value));assert.equal(numeric.length,59);
 assert.deepEqual(Object.fromEntries(['India','Nepal','Global'].map(k=>[k,numeric.filter(x=>x.system===k).length])),{India:25,Nepal:12,Global:22});
 for(const x of numeric){
  const score=Number(x.expected_value),scale=x.scale_or_method, cc=x.system==='India'?'IN':x.system==='Nepal'?'NP':'GB';
  const m={q:x.qualification,cc,score,scale}, maths={kind:'subject_prerequisite',text:'Synthetic maths required'}, courseMinimum={kind:'minimum_grade',text:x.qualification,score,basis:scale,scale};
  // PC uses 37 country provider-minimum and 22 global course-minimum controls.
  // GB is a fixture country only, NOT proof of global applicability.
  const s=x.system==='Global'?{cc,matrix:[],course:[courseMinimum,maths]}:{cc,matrix:[m],course:[maths]};
  const r=v3(s),w=website(s);
  for(const z of [r,w]){assert.equal(z.rows[0].score,score);assert.equal(z.rows[0].scale,scale);assert.equal(z.rows.filter(y=>y.text===maths.text).length,1);assert.equal(z.rows.length,2)}
 }
 console.log('59/59 synthetic score+basis and context retention on modeled resolver and wrapper, not production approvals.');
});
test('domestic minimum with no surviving row, and mixed audience: Website can retain excluded row',()=>{
 const domestic={q:'Domestic minimum',cc:'IN',audience:'domestic'},foreign={q:'International minimum',cc:'IN',audience:'international'},maths={kind:'subject_prerequisite',text:'Maths required'};
 let s={cc:'IN',matrix:[domestic],course:[maths]};
 assert.equal(view(v3(s)),'Maths required');assert.equal(view(website(s)),'Domestic minimum');
 s={...s,matrix:[domestic,foreign]};
 assert.equal(view(v3(s)),'International minimum + Maths required');
 assert.equal(view(website(s)),'Domestic minimum + International minimum + Maths required');
 assert.match(mig,/\(v #> '\{item,entry,resolution,rows\}'\) \|\| coalesce/);
 assert.match(mig,/v_res->>'composed'/);
 // Mixed same qualification+quote across scopes can also satisfy OR exists.
 const same={...domestic,q:'Same quote'},other={...foreign,q:'Same quote'};
 s={...s,matrix:[same,other]};assert.equal(v3(s).rows.filter(x=>x.qualification==='Same quote').length,2);
 // Matching by provider+country+quote+qualification, not exact selected row identity.
 assert.ok(mig.includes("m.quote is not distinct from z->>'quote' and m.qualification_name is not distinct from z->>'qualification'"));
});
test('scope/negative controls: proposed, other course/country, no evidence, age, placeholder, override and exact score partition',()=>{
 const good={kind:'subject_prerequisite',text:'Maths required'},m={q:'Country minimum',cc:'IN',score:70,scale:'percentage'};
 const cases=[{...good,status:'proposed'},{...good,status:'inactive'},{...good,courseId:'other'},{...good,cc:'NP'},{...good,audience:'domestic'},{...good,evidence:false},{...good,text:'None'},{kind:'minimum_grade',text:'Minimum age 18',score:18,basis:'age'}];
 for(const x of cases)assert.equal(view(v3({cc:'IN',matrix:[m],course:[x]})),'Country minimum');
 assert.equal(view(v3({cc:'IN',matrix:[m],course:[good,{kind:'override',text:'Explicit override'}]})),'Explicit override');
 const zz=v3({cc:'IN',matrix:[m],course:[{kind:'minimum_grade',text:'Course threshold',score:80,basis:'percentage'},good]});
 assert.deepEqual(zz.rows.filter(x=>x.score!=null).map(x=>x.score),[70,80]);
 assert.equal(zz.rows[1].context,true);
});
test('band carrier country mismatch remains in v1 source; model unrelated latest band picks incorrect group',()=>{
 const s={cc:'IN',matrix:[{cc:'IN',q:'Group 1 minimum',band:'Group 1',score:77},{cc:'IN',q:'Group 3 minimum',band:'Group 3',score:88}],course:[{kind:'other',text:'IN group 3',band:'Group 3',cc:'IN'},{kind:'other',text:'NP group 1',band:'Group 1',cc:'NP'}]};
 assert.equal(view(v3(s)),'Group 1 minimum');
 const carrier=v1src.slice(v1src.indexOf('select r.benchmark_band into v_band'),v1src.indexOf('if v_band is null then continue'));
 assert.ok(!carrier.includes('country_id'));assert.ok(!carrier.includes('evidence_id'));
 // This is a conditional source-model negative, not an observed live wrong-group row.
});
const refs=[{a2:'IN',a3:'IND',name:'India',official:null},{a2:'NP',a3:'NPL',name:'Nepal',official:null}];
const parse=m=>entryMatrixParsed(m.answer,m.text,Object.assign([],{forms:[]}),{});
const reader=(header,value,fields)=>aerTableMapRead('<table><tr><th>Country</th><th>'+header+'</th></tr><tr><td>Nepal</td><td>'+value+'</td></tr></table>','https://example.invalid/entry',{shape:'label_by_level',label_column:0,levels:[{header_contains:header,study_level:'Bachelor',...fields}]},refs,[]);
test('actual TS positive discipline groups, dash, and header GPA, plus gate preserves exact evidence',()=>{
 const html='<table><tr><th>Country</th><th>Group 1</th><th>Group 2</th><th>Group 3</th></tr><tr><td>India</td><td>77%</td><td>84%</td><td>88%</td></tr><tr><td>Nepal</td><td>3.0</td><td>3.4</td><td>-</td></tr></table>';
 const mapping={shape:'label_by_level',label_column:0,levels:[1,2,3].map(n=>({header_contains:'Group '+n,study_level:'Bachelor',band:'Group '+n}))};
 const a=aerTableMapRead(html,'https://example.invalid/entry',mapping,refs,[]);
 assert.deepEqual(a.answer.rows.filter(r=>r.country_code==='IN').map(r=>[r.benchmark_band,r.min_value]),[['Group 1',77],['Group 2',84],['Group 3',88]]);
 assert.deepEqual(a.answer.rows.filter(r=>r.country_code==='NP').map(r=>r.benchmark_band),['Group 1','Group 2']);
 assert.equal(parse(a).rows.length,5);
 const b=parse(reader('Bachelor (GPA out of 4)','3.4',{value_scale:'gpa',scale_words:'GPA'}));
 assert.deepEqual(b.rows.map(r=>[r.min_value,r.grade_scale]),[[3.4,'gpa']]);
 assert.deepEqual(parse(reader('Bachelor','3.4',{value_scale:'gpa',scale_words:'GPA'})).rows.map(r=>[r.min_value,r.grade_scale]),[[null,'none']]);
 assert.ok(aerTableMappingProblem({...mapping,levels:[{header_contains:'Group 1',study_level:'Bachelor',band:''}]}));
});
test('actual TS negative proofs: wrong scale, negation and substring band/scale are retained by entryMatrixParsed',()=>{
 const cases=[
  ['contradictory scale','Bachelor (GPA out of 4)','3.4',{value_scale:'percentage',scale_words:'GPA'},[3.4,'percentage',null]],
  ['not GPA','Bachelor (not GPA; positional grades)','3.4',{value_scale:'gpa',scale_words:'GPA'},[3.4,'gpa',null]],
  ['substring PA','Bachelor (GPA out of 4)','3.4',{value_scale:'gpa',scale_words:'PA'},[3.4,'gpa',null]],
  ['Group 10 as Group 1','Group 10','77%',{band:'Group 1'},[77,'percentage','Group 1']]
 ];
 for(const [n,h,v,f,expected] of cases){
  const x=parse(reader(h,v,f));assert.deepEqual(x.rows.map(r=>[r.min_value,r.grade_scale,r.benchmark_band]),[expected],n);
 }
 const hold=parse(reader('Group 1','77%',{band:'Group 3'}));assert.equal(hold.rows.length,0);assert.equal(hold.dropped[0].reason,'band_not_in_quote');
 console.log('4 actual synthetic unsafe mapping candidates survive local reader+entryMatrixParsed; downstream governance reachability not tested.');
});
test('UI source mount and country union; active/proposed Global status still separate, rendering not executed',()=>{
 assert.ok(ui.includes('{uwA.done&&!uwA.err&&<UniversityEntryForCountry'));
 assert.ok(!ui.includes('!entry.some(r=>STUDENT_FACING_ENTRY.has(String(r.status)))&&<UniversityEntryForCountry'));
 assert.ok(ui.includes('countries=orderAerCountries([...own,...(gq.data?.countries||[]).filter(c=>!ownCodes.has(c.code))])'));
 assert.ok(ui.includes('data-cb-entry-country-more='));
 assert.ok(ui.includes('{cc&&<GlobalQualifications'));
 assert.ok(globalSrc.includes("r.status in ('active', 'proposed')"));
 const merged=(own,g)=>[...new Set([...own,...g])];
 assert.deepEqual(merged(['GB'],['IN','NP','GB']),['GB','IN','NP']);
 // A source-only mount is not a rendered accessibility proof or a new stored row.
});
test('53 provider owner manifest arithmetic independently recomputed, no current live access',()=>{
 const a=csv('source/AER53-CURRENT-MANIFEST.csv');assert.equal(a.length,53);assert.equal(new Set(a.map(x=>x.provider_id)).size,53);
 const baseline=[...read('source/AER-53-END-TO-END-CLOSEOUT.md').matchAll(/^\| [^|]+ \| ([\da-f]{8}(?:-[\da-f]{4}){3}-[\da-f]{12}) \|/gm)].map(x=>x[1]);assert.equal(new Set(baseline).size,53);assert.deepEqual(a.map(x=>x.provider_id).sort(),baseline.sort());
 const sum=k=>a.reduce((n,x)=>n+Number(x[k]),0);
 for(const x of a){assert.equal(+x.active_courses,+x.with_course_aer + +x.missing_course_aer,x.provider_id);assert.ok(+x.missing_but_proposed<=+x.missing_course_aer,x.provider_id)}
 assert.deepEqual(['base_courses','active_courses','with_course_aer','missing_course_aer','missing_but_proposed','prov_rows_proposed','innp_proposed','global_active','global_proposed','countries_lost_no_active'].map(sum),[12065,11641,5530,6111,149,962,100,18,40,182]);
 assert.deepEqual(['in_active','np_active','global_active','prov_rows_active'].map(k=>a.filter(x=>+x[k]===0).length),[33,40,49,28]);
 console.log('53 owner-export UUIDs/rows; baseline 11641=5530+6111, 149 proposals, 182 provider-country loss leads; no new live count.');
});
