import fs from 'node:fs'; import path from 'node:path'; import { PGlite } from '@electric-sql/pglite'
process.on('uncaughtException',e=>{console.error('ERR',e.message);process.exit(1)})
const W=process.argv[2], mdir=path.join(W,'supabase/migrations'), mig=fs.readFileSync(path.join(mdir,fs.readdirSync(mdir).find(x=>x.includes('s1967'))),'utf8'), db=new PGlite(); await db.exec('create schema security; create role anon; create role authenticated')
const i=mig.indexOf('create function security.d74_period_quote_owned_v1'); await db.exec(mig.slice(i,mig.indexOf('end $fn$;',i)+9))
const t=await import(path.join(W,'supabase/functions/coverage-sweep/d74-proof.ts')), AUD='(A?[$][[:space:]]*|AUD[[:space:]]*)', q='2027 tuition fee A$30,000', f='first year'
const sql=async(a)=>(await db.query('select security.d74_period_quote_owned_v1($1,$2,$3,$4) r',a)).rows[0].r
const C=[ // [name, page, expect, quote, period words]
 ['QA F10: the other course\'s label after',`Course A: ${q}. Course B: first year fee A$25,000.`,false],
 ['same on two lines',`Course A: ${q}\nCourse B: first year fee A$25,000`,false],
 ['the other course first',`Course B: first year fee A$25,000. Course A: ${q}`,false],
 ['the other course first, label after its amount',`Course B: A$25,000 first year. Course A: ${q}`,false],
 ['the other course first, label in brackets',`Course B: A$25,000 (first year) Course A: ${q}`,false],
 ['other label, amount without marker',`Course B first year fee 25,000\nCourse A ${q}`,false],
 ['other label, spaced amount',`Course B first year fee 25 000\nCourse A ${q}`,false],
 ['two amounts in one sentence',`${q} and first year fee A$25,000`,false],
 ['other course with no amount, full stop',`Course B first year fee: contact us. Course A: ${q}`,false],
 ['label on the next line',`${q}\nFirst year units are listed below`,false],
 ['label far away',`First year${' x'.repeat(150)}\n${q}`,false],
 ['label not on the page',q,false],
 ['label in the quote',`2027 first year fee A$30,000`,true,'2027 first year fee A$30,000'],
 ['label just before',`First year: ${q}`,true],
 ['table header above',`First year\n${q}`,true],
 ['header and row label',`First year fee\nCourse A: ${q}`,true],
 ['header cells',`Course | First year\nA | ${q}`,true],
 ['label in brackets after',`${q} (first year)`,true],
 ['label in brackets after, then another fee',`${q} (first year), A$90,000 (total)`,true],
 ['label after, same clause',`${q} for the first year`,true],
 ['label after, then a new line with a fee',`${q} first year\nCourse B A$25,000`,true],
 ['repeated fee, one labelled',`${q}\nFirst year: ${q}`,true],
 ['course code between',`First year fee\n012345A ${q}`,true],
]
let bad=0; for(const [n,p,w,qq=q,pq=f] of C){ const a=t.periodQuoteOwned(p,qq,pq,AUD), b=await sql([p,qq,pq,AUD]); if(a!==w||b!==w){bad++; console.log('WRONG',n,'want',w,'ts',a,'sql',b)} } console.log(`named cases ${C.length-bad}/${C.length}`)
let seed=7; const R=()=>(seed=(seed*1103515245+12345)&0x7fffffff)/0x7fffffff, pick=a=>a[Math.floor(R()*a.length)], P=[q,q,f,'First Year','Course B','A$25,000','$ 9,500','25 000','25000','AUD 9500','(',')','. ','.','\n',' \n\t','; ',': ',' | ',', ','and','1.5','012345A','  ','\t','—','!','? ','100%']
let n=0,d=0,y=0; for(let k=0;k<12000;k++){ const page=Array.from({length:2+Math.floor(R()*9)},()=>pick(P)).join(pick(['',' ',' '])), aud=pick([AUD,AUD,null]), a=t.periodQuoteOwned(page,q,f,aud), b=await sql([page,q,f,aud]); n++; y+=a; if(a!==b){ d++; if(d<5) console.log('DIFF',JSON.stringify(page),a,b) } } console.log(`random ${n}, true ${y}, different ${d}`)
// through the whole fee check
const s={fees:{period_patterns:['first_year=first[- ]year|1st[- ]year'],basis_rx:'\\m(annual|per year)\\M',allowed_periods:['year','first_year'],aud_rx:AUD,year_sources:['quote'],amount_forms:['{trim}']}}
for(const [n,p] of [C[0],C[14]]) console.log('feeChecks basis',n,t.feeChecks({fee:{amount:'30000',quote:q,period:'first_year',period_quote:f,year:2027}},p,'https://u.invalid/c',2027,s).checks.basis_proved)
const o=await import(path.join(W,'supabase/functions/coverage-sweep/ondemand.ts')); console.log('real reader label on the F10 page:',JSON.stringify(o.periodByLabel(C[0][1],C[0][1].indexOf(q),q.length,{fee:{period_by_label:[{re:'first[- ]year',period:'first_year'}]}})))
const big=('Lorem first year text. '+q+' ').repeat(3000); let t0=performance.now(); t.periodQuoteOwned(big,q,f,AUD); const a=performance.now()-t0; t0=performance.now(); await sql([big,q,f,AUD]); console.log('150k-character page: ts',a.toFixed(0),'ms, sql',(performance.now()-t0).toFixed(0),'ms')
