// StudySearch AU review export. Node 22+. Reads the two aggregate SELECT results only.
// Usage: node AU-refresh.mjs coverage.json components.json NEW_OUTPUT_DIRECTORY
// This command has no network access and performs no database calls.
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {join} from 'node:path'
const [a,b,destination]=process.argv.slice(2)
if(!a||!b||!destination)throw Error('Supply two JSON aggregate arrays and a fresh output directory.')
const main=JSON.parse(readFileSync(a,'utf8')),parts=JSON.parse(readFileSync(b,'utf8'))
const descriptors="fee_y|Provider fee in 2027|courses|fees|Positive active international provider tuition for 2027|stored_fee_gaps\ndated_y|Dated intake in 2027|courses|intakes|Intake year 2027 and an actual start date in that year|stored_date_gaps\nenglish|English requirement|courses|english|Any active test requirement. A missing named test is not automatically a gap|stored_english_gaps\naer|Academic entry resolver|courses|entry|Covered by the AER resolver including applicable central matrix coverage|stored_aer_gaps\ndescription|Course description|courses|description|Nonblank course description|stored_desc_gaps\ndeadline_y|Application deadline for 2027|courses|deadline|Non-null deadline on a 2027 intake even if the deadline falls in 2026|stored_deadline_gaps\nofficial_url|Official course link|courses|official_link|Active official course link\nstored|Stored course page|courses|official_link|Bound page with a storage pointer and content hash. Check usability before replay\nintake_y|Intake record for 2027|courses|intakes|Active 2027 intake row including undated labels\nintakes|Intake record in any year|courses|intakes|Any active intake row including undated labels\ndeadline|Deadline in any year|courses|deadline|Any active intake with a deadline\nprovider_tuition|Provider tuition in any year|courses|fees|Any active provider current tuition row\nannual_y|Annual fee in 2027|courses|fees|2027 fee with annual or indicative annual basis. Other fee bases can be valid\ntotal_y|Total fee in 2027|courses|fees|2027 fee with total or indicative total basis. A course may have more than one basis\nregistered_tuition|Registered tuition|courses|Registration|Active tuition row from the registration category\nielts|IELTS overall|courses|english|Active IELTS requirement with numeric overall score\nbands|IELTS component data|courses|english|Active IELTS with a populated component payload. Completeness of each band is untested\npte|PTE|courses|english|Active PTE requirement\ntoefl|TOEFL iBT|courses|english|Active TOEFL iBT requirement\nacademic_entry|Academic entry coverage metric|courses|entry|AER resolver or academic options. The overview uses the narrower AER result\ndirect_aer|Quoted academic requirement|courses|entry|Active all or international core academic requirement or override with evidence and quote. Distinct from matrix coverage\nduration|Course duration|courses|duration|Duration value recorded\nduration_unit|Duration with unit|courses|duration|Both duration value and unit\ncampus|Linked campus|courses|Campus links|At least one campus relationship\ncampus_city|Campus city|courses|Campus links|At least one linked campus has a city\nlevel|Study level|courses|Catalogue|Study level ID\nfield_of_study|Field of study|courses|Catalogue|Primary field ID\ndelivery|Delivery mode|courses|Catalogue|Nonblank delivery mode\ninternational|International flag|courses|Catalogue|Recorded international flag. Courses are selected on this flag\nv3_study_load|Study load|courses|Catalogue|Study load recorded\nv3_empty_reason|Reason for no campus|no_campus|Campus links|Reason recorded among courses without campus links\ncourse_code|Course code|courses|Registration|Nonblank course code\np_website|Website|institution|Provider profile|Official website present\np_address|Street address|institution|Provider profile|Street address line present\np_contact|Contact details|institution|Provider profile|Phone or email present\np_description|Institution description|institution|Provider profile|Nonblank institution description\np_type|Provider type|institution|Provider profile|Provider type present by cohort definition\np_international|International enrolment flag|institution|Provider profile|Enrolment flag recorded including false\np_logo|Logo|institution|Provider profile|Logo URL or asset\np_campuses|Campus inventory|institution|Campus links|At least one campus record\nv3_campus_primary|Primary campus|active_campus|Campus links|Primary active campus where an active campus exists\nv3_accreditations|Accreditation|institution|Provider profile|At least one active accreditation\np_registrations|Registration history|institution|Registration|At least one registration on record\np_entry_matrix|Academic entry matrix|institution|entry|At least one active matrix row\np_scholarships|Scholarship inventory|institution|scholarships|At least one active award. Zero is a discovery review rather than evidence of no awards\ns_published|Published awards|awards|scholarships|Published among active award records. Publication alone does not establish accuracy\ns_award_value|Numerical award value|awards|scholarships|Amount or percentage. The range and maximum still need validation\ns_close_date|Closing date|awards|scholarships|Closing date recorded. Automatic or rolling awards may have none\ns_course_links|Award course link|awards|scholarships|At least one course mapping on record\ns_open|Opening date|awards|scholarships|Application open date recorded\ns_apply|Application requirement|awards|scholarships|Explicit true or false\ns_year|Academic year|awards|scholarships|Academic year recorded. Recurring awards may be undated\ns_audience|Audience|awards|scholarships|Audience set and not unknown\ns_evidence|Award evidence|awards|scholarships|Award record has evidence ID\ns_url|Award source URL|awards|scholarships|Nonblank source URL\ns_duration|Award duration basis|awards|scholarships|Duration basis populated\ns_detail|Award page evidence|awards|scholarships|Detail page has evidence ID. Confirm it matches the current award\ns_components|Award components|awards|scholarships|At least one coverage component\nraw_url|Course URL column|course_rows|official_link|Course URL column populated separately from verified official links\nf_year|Provider fee year|fee_rows|fees|Year recorded on active international provider fee rows across all editions\nf_basis|Fee basis|fee_rows|fees|Nonblank basis on those fee rows\nf_currency|Fee currency|fee_rows|fees|Currency on those fee rows\ni_year|Intake year|intake_rows|intakes|Year on active intake rows across all editions\ni_label|Intake label|intake_rows|intakes|Intake label present. A label alone does not prove a calendar month\ni_date|Intake start date|intake_rows|intakes|Start date on an active intake row across all editions\ntest_id|English test identifier|test_rows|english|Test ID on active English rows\ntest_score|Overall score|test_rows|english|Numeric overall. Grade-only tests can be valid\ntest_bands|Component scores|test_rows|english|Nonempty component score payload\ntest_grade|Overall grade|test_rows|english|Grade recorded for grade-based tests\ntest_subgrades|Subtest grades|test_rows|english|Nonempty subtest grade payload\na_country|Entry country|entry_rows|entry|Country code on active matrix records\na_qualification|Entry qualification|entry_rows|entry|Qualification name on active matrix records\na_grade|Minimum grade|entry_rows|entry|Minimum grade text on active matrix records\na_scale|Grade scale|entry_rows|entry|Scale populated and different from none\na_routes|Entry pathways|entry_rows|entry|Nonempty routes on active matrix rows\nv3_grade_normalised|Normalised grade|entry_rows|entry|Unknown. The platform metric returns a constant zero. Verify independently\na_heading|Curriculum heading|entry_rows|entry|Unknown. No dedicated canonical curriculum heading column was found\na_key|Stable award key|award_rows|scholarships|Stable identifier populated\na_amount|Award amount|award_rows|scholarships|Numerical amount recorded. Percentage-only awards can be valid\na_pct|Award percentage|award_rows|scholarships|Numerical percentage recorded. Fixed awards can be valid\na_currency|Award currency|a_amount|scholarships|Award currency among records with a numerical amount\na_maxflag|Maximum flag|award_rows|scholarships|Recorded boolean. Does not verify caps or ranges\na_basis|Award fee basis|award_rows|scholarships|Award fee basis column populated. Other benefits may be unrelated to fees\na_text|Award value wording|award_rows|scholarships|Nonblank award value narrative. Structured values can be sufficient\ni_month|Standalone intake month|intake_rows|intakes|Unknown. Labels and dates are measured separately without inferring a month"
function generate(main,parts,descriptors) {
  const assert = (x,m) => {if(!x) throw new Error(m)}
  assert(main.length>0 && main.length===parts.length,'Unequal provider counts')
  const byId=new Map(parts.map(x=>[x.id,x]))
  const registry=main.find(r=>r.registry)?.registry
  assert(registry && new Set(main.map(x=>x.id)).size===main.length && byId.size===main.length,'Provider or module list is incomplete')
  const definitions=descriptors.trim().split(/\r?\n/).map(line=>line.split('|'))
  assert(new Set(definitions.map(x=>x[0])).size===definitions.length,'Duplicate field key')
  const names={courses:'Courses',course_rows:'Courses',no_campus:'Courses without campus',active_campus:'Provider with active campus',institution:'Institution',awards:'Active awards',award_rows:'Active awards',entry_rows:'Entry rows',test_rows:'English rows',fee_rows:'Fee rows',intake_rows:'Intake rows',a_amount:'Amount awards'}
  const fields=[],readers=[],overview=[],glossary=[],summary=new Map()
  const year=main[0].yr
  assert(year===2027,'Recheck the cycle and field definitions on edition change')
  const stamp=main[0].stamp,check=parts[0].stamp
  const ver=v=>v?'v'+v:''
  const lookup=(p,f)=>ver(p.active?.[f]?.[0])||'Unassigned'
  for (const p of main) {
    const d=byId.get(p.id)
    assert(d && p.stamp===stamp && d.stamp===check && p.yr===year,'Inconsistent snapshots')
    const m={...p.metrics,...d.metrics}
    assert(m.courses===m.course_rows && (m.awards||0)===(m.award_rows||0) && m.matrix_rows===(m.entry_rows||0),'Cohort or matrix changed between extracts')
    Object.assign(m,{institution:1,no_campus:m.courses-m.campus,p_entry_matrix:+(m.matrix_rows>0),p_scholarships:+(m.awards>0)})
    const label=p.name.split(';')[0].split(' (UoN),')[0],key=p.id.slice(0,8)
    const gaps=['fee_y','dated_y','english','aer','description'].map(k=>m.courses-m[k])
    overview.push([p.name,p.typ==='university'?'University':'University college',m.courses,...gaps,m.awards||0,m.s_published||0,...['fees','intakes','english'].map(k=>lookup(p,k)),m.stored_fee_gaps,m.stored_date_gaps,m.stored_english_gaps,m.stored_aer_gaps,m.stored_desc_gaps,m.matrix_rows,m.s_auto||0,m.s_closed_published||0,p.scout?.profile?.state||'No profile',p.confirmed,p.id,stamp])
    for(const module of Object.keys(registry).sort()) {
      const [route,state,targets]=registry[module]
      const [active,tested,bound,build,,changed]=p.active?.[module]||[]
      const scout=p.scout?.fields?.[module]
      const [outcome,reason,at]=p.judgements?.[module]||[]
      const overrides=p.overrides?.[module==='entry'?'aer':module]
      const binding=!active?'No pointer':!bound?'Check binding':!build||!p.confirmed?'Unknown':build===p.confirmed?'Build matches':'Compare builds'
      const extra=module==='entry'?(p.aer_tables||''):(module==='scholarships'&&p.scholarship?
        [p.scholarship[0],String(p.scholarship[2]??'?')+' of '+String(p.scholarship[1]??'?')+' read',p.scholarship[3],p.scholarship[4]].join(' / '):'')
      const verdict=scout?(!p.scout.profile?'No profile':scout.passed?'Passed':'Not passed'):'Not assessed'
      readers.push([label,module,route,state,lookup(p,module),ver(tested),binding,build||'',p.confirmed||'',verdict,ver(scout?.mapping_version),overrides||'',outcome||'',reason||'',at||'',key+'/'+module,p.overrides?.all||'',extra,changed||'',targets.join(', '),p.id])
    }
    for(const [k,title,unit,route,definition,stored] of definitions) {
      const n=m[unit]??0
      const known=!['v3_grade_normalised','a_heading','i_month'].includes(k)
      if(known&&n>0) assert(k in m,'Missing measurement '+k)
      const yes=known?m[k]??0:''
      const no=known?n-yes:''
      assert(Number.isInteger(n) && n>=0 && (!known||Number.isInteger(yes)&&yes>=0&&no>=0),'Field range error '+p.name+' '+k)
      const state=!n?'No base':!known?'Unmeasured':yes===n?'Present':!yes?'Missing':'Partial'
      const onfile=stored?m[stored]:''
      if(stored)assert(Number.isInteger(onfile)&&onfile>=0&&onfile<=no,'Stored subset '+k)
      const module=registry[route]
      assert(module||['Registration','Campus links','Catalogue','Provider profile'].includes(route),'Unrecognised route')
      fields.push([label,title,state,yes,no,n,names[unit],onfile,module?key+'/'+route:route,module?lookup(p,route):'N/A',k,route])
      if(!summary.has(k))summary.set(k,[k,title,names[unit],route,0,0,0,0,0,0,0,0,definition])
      const row=summary.get(k)
      row[4]+=n
      if(known){row[5]+=yes;row[6]+=no}else{row[5]='';row[6]=''}
      row[{Present:7,Partial:8,Missing:9,'No base':10,Unmeasured:11}[state]]++
    }
  }
  assert(new Set(main.map(p=>p.id.slice(0,8))).size===main.length,'Provider prefix collision')
  assert(readers.length===main.length*Object.keys(registry).length && fields.length===definitions.length*main.length,'Missing rows')
  for(const row of summary.values()){
    assert(row.slice(7,12).reduce((a,b)=>a+b,0)===main.length,'Status reconciliation')
    if(row[5]!=='')assert(row[4]===row[5]+row[6],'Total reconciliation')
    glossary.push(row)
  }
  const sheets=[
    {name:'Fields',headers:['Institution','Field','Status','Present','Missing','Base','Unit','Gaps with page','Reader key or source','Mapping','Field key','Module or source'],rows:fields},
    {name:'Readers',headers:['Institution','Module','Route','Registry','Active','Tested','Binding','Bound build','Confirmed build','Scout verdict','Scout version','Provider rules','Latest result','Reason','Judged Melbourne','Reader key','Shared provider rules','Other route evidence','Mapping changed','Target fields','Provider ID'],rows:readers},
    {name:'Definitions',headers:['Field key','Field','Unit','Module or source','Base','Present','Missing','All present','Partial','All missing','No base','Unmeasured','Measurement'],rows:glossary}
  ]
  return {stamp,check,sheets,overview:{name:'Universities',headers:['Institution','Type','Courses','Fee gaps 2027','Dated intake gaps 2027','English gaps','AER gaps','Description gaps','Active awards','Published awards','Fees mapping','Intakes mapping','English mapping','Fee gaps with page','Intake gaps with page','English gaps with page','AER gaps with page','Description gaps with page','Active matrix rows','No application required','Published with closed round','Scout profile','Confirmed build','Provider ID','Snapshot Melbourne'],rows:overview}}
}
function csv(table) {
  const escape = v => {
    if (typeof v==='number') { if (!Number.isFinite(v)) throw Error('Invalid number');return String(v) }
    if(typeof v!=='string'||/^[\s]*[=@+\-]/.test(v)||/[\r\n]/.test(v)) throw Error('Unsafe or missing cell in '+table.name+': '+String(v).slice(0,24))
    return /[",]/.test(v)?'"'+v.replaceAll('"','""')+'"':v
  }
  return [table.headers,...table.rows].map(row=>{if(row.length!==table.headers.length)throw Error('Column mismatch');return row.map(escape).join(',')}).join('\n')+'\n'
}
const result=generate(main,parts,descriptors)
const tables=[result.overview,...result.sheets]
const files=tables.map(t=>['AU-'+t.name+'.csv',csv(t)])
mkdirSync(destination,{recursive:false})
for(const [name,body] of files)writeFileSync(join(destination,name),body,{flag:'wx'})
const view={stamp:result.stamp+' Melbourne',rows:result.overview.rows.map(r=>r.slice(0,13))}
writeFileSync(join(destination,'input.json'),JSON.stringify(view),{flag:'wx'})
writeFileSync(join(destination,'details.json'),JSON.stringify({sheets:result.sheets}),{flag:'wx'})
console.log(JSON.stringify({snapshots:[result.stamp,result.check],universities:main.length,courses:main.reduce((n,p)=>n+p.metrics.courses,0),rows:tables.map(t=>[t.name,t.rows.length])}))
