// Node 24: node fee-boundary.mjs /trusted/Pilot/supabase/functions/fee-schedule-etl/index.ts
// Execute only trusted local Pilot source. Extract the actual PDF retained-only path
// through selection immediately before registration. Supply synthetic decoded rows
// and read rules. No PDF parsing, RPC, course lookup, writes or live qualification.
// Nonzero exit = caller shape changed, execution error, or a failed boundary test.
// Add --shadow to test the proposed guard on independently labelled fixture
// table offsets. Default is always the unmodified Pilot source.
import {scopedRows} from './fee-table-scope.mjs'
import { readFileSync } from 'node:fs'
import { stripTypeScriptTypes } from 'node:module'
import { runInNewContext } from 'node:vm'
import { createHash } from 'node:crypto'

if (!process.argv[2]) throw Error('Pass the trusted Pilot fee-schedule-etl/index.ts path')
const src=readFileSync(process.argv[2],'utf8')
console.log('Pilot source SHA256',createHash('sha256').update(src).digest('hex'))
function section(start,end){
  const i=src.indexOf(start),j=src.indexOf(end,i+start.length)
  if(i<0 || j<=i || src.lastIndexOf(start)!==i) throw Error('Review Pilot source boundary '+start)
  return src.slice(i,j)
}
const helpers=section('export function documentAudienceLine','type EnglishTable')+
  section('const CODE_CELL','const j = (b: unknown')
const caller=section('const pageRows: string[] = d.pages.flatMap','if (registerSource)')
const lookup='const readRules = await scheduleReadRules(c, sc.provider_cricos);'
if(caller.split(lookup).length!==2) throw Error('Review Pilot rule lookup')
const snippet=helpers.replace(/export function/g,'function')+
  '\nfunction select(d,sc,readRules){\n'+
  'const body={}, retainedOnly=true, isHtml=false, isMd=false, capture=null, mode="preview", VERSION="offline";\n'+
  'const t=v=>String(v??"").trim(), j=(result,status)=>({result,status});\n'+
  caller.replace(lookup,'')+
  '\nreturn {parsed,yearContext,period:parsedAll.period}; }\nselect(d,sc,rules)'
const shadow=process.argv.includes('--shadow')
const js=stripTypeScriptTypes(snippet)
const context=runInNewContext(stripTypeScriptTypes(helpers.replace(/export function/g,'function')+'\nretainedScheduleYearContext'),{},{timeout:1000})
const rules={cells:[/^\$\d{1,3}(,\d{3})+$/], range:[1000,100000],exclude:[],
  docAudience:[/^International tuition tables\b/i], otherAudience:[/\bdomestic\b/i]}
const A='012345A',B='067890B',C='054321C'
const row=c=>'Graduate | All disciplines | '+c+' | $13,000 | $9,750'
const doc='International tuition tables', title='2027 tuition fees per semester'
const own='International '+title, pair=row(A+', '+B)
const sibling='Domestic 2027 tuition fees per semester'
const cases=[
  ['explicit audience and two listed codes',[own,pair],[A,B]],
  ['clean document fallback',[doc,'Table 6',title,pair],[A,B]],
  ['domestic heading',[doc,sibling,pair],[]],
  ['wrong year heading',[doc,'2026 tuition fees per semester',pair],[]],
  ['split domestic heading',[doc,'Domestic students',title,pair],[]],
  ['split conflicting year',[doc,'2026',title,pair],[]],
  ['domestic sibling cannot borrow international heading',[own,row(C),'Table 6',sibling,pair],[]],
  ['wrong period cannot borrow semester heading',[own,row(C),'Table 6','International 2027 tuition fees per year',pair],[]],
  ['other table cannot veto a valid listed row',[sibling,row(A),'Table 6',own,pair],[A,B]],
  ['duplicate in one cell',[own,row(A+', '+A)],[]],
  ['duplicate token preserves unique sibling',[own,row(A+', '+B+', '+A)],[B]],
  ['duplicate on separate line',[own,pair,row(A)],[B]],
  ['mixed text held',[own,row(A+', '+B+' (conditional)')],[]],
  ['document audience below multi-code data is not a heading',[title,pair,doc],[]],
]
let failed=0
for(const [name,rows,expected] of cases){
  const input={d:{pages:[{rows}]},sc:{codes:[A,B],fee_year:2027,fee_period:'semester'},rules}
  let excluded=[]
  if(shadow){
    // Fixture labels only. Live table spans must be authenticated independently.
    const span={start:Math.max(0,rows.indexOf('Table 6')),end:rows.length,
      documentLine:rows[0]===doc?0:null}
    const g=scopedRows(rows,span,input.sc,rules,context)
    input.d.pages[0].rows=g.hold?[]:[...g.prefix,...g.body]
    excluded=g.excluded??[]
  }
  const out=runInNewContext(js,input,{timeout:1000})
  if(!out.parsed && !(out.status===422 && out.result?.reason==='FEE_SCHEDULE_YEAR_OR_AUDIENCE_UNPROVED'))
    throw Error('Unexpected caller response for '+name)
  const got=(out.parsed?.rows??[]).filter(r=>!excluded.includes(r.course_cricos)).map(r=>[r.course_cricos,r.amount,out.period])
  const want=expected.map(code=>[code,13000,'semester'])
  if(JSON.stringify(got)===JSON.stringify(want)) console.log('PASS',name)
  else {failed++;console.error('FAIL',name,JSON.stringify({want,got,heading:out.yearContext}))}
}
console.log({passed:cases.length-failed,failed,total:cases.length})
if(failed) process.exitCode=1
