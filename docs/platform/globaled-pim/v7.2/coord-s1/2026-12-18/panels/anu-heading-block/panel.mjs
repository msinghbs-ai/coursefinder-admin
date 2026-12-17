import fs from 'node:fs'; import {readHeadingBlock, bindToIntakes} from './heading_block.mjs';
const cfg = JSON.parse(fs.readFileSync('cfg.json','utf8'));
const pages = JSON.parse(fs.readFileSync('blocks.json','utf8'));
const cal = {'Semester 1 2027':'2027-02-22','Semester 2 2027':'2027-07-26'};
let pass=0, fail=0; const res=[];
const t=(name,ok)=>{ ok?pass++:fail++; if(!ok) console.log('FAIL',name); };
// Negative controls (synthetic, labelled)
const N = [
 ['notification only', 'Notification of outcome\nSemester 1 2027: 16th December 2026', 0],
 ['acceptance only', 'Acceptance deadline\nSemester 1 2027: 31st January 2027', 0],
 ['heading then prose', 'Application deadline\nApplications close on 1st December 2026 for Semester 1', 0],
 ['heading with trailing words', 'Application deadline for scholarships\nSemester 1 2027: 1st December 2026', 0],
 ['deadline after term year', 'Application deadline\nSemester 1 2027: 1st December 2028', 0],
 ['invalid date', 'Application deadline\nSemester 1 2027: 31st February 2027', 0],
 ['block stops at next heading', 'Application deadline\nSemester 1 2027: 1st December 2026\nNotification of outcome\nSemester 2 2027: 19th July 2027', 1],
 ['two terms', 'Application deadline\nSemester 1 2027: 1st December 2026 (11:55pm AEDT)\nSemester 2 2027: 1st July 2027 (11:55pm AET)', 2],
 ['no ordinal', 'Application deadline:\nSemester 1 2027: 1 December 2026', 1],
];
for (const [n,txt,k] of N) { const r=readHeadingBlock(txt,cfg); t(n, r.rows.length===k); }
// Binding negatives
const b1=bindToIntakes([{term:'Semester 1',term_year:2027,deadline:'2026-12-01'}],[{id:'a',lbl:'February',start:'2027-02-22',dl:null},{id:'b',lbl:'Semester 1',start:'2027-02-22',dl:null}],cal); t('two intakes same start held', b1.bound.length===0 && b1.held[0].reason==='MULTIPLE_INTAKES_SAME_START');
const b2=bindToIntakes([{term:'Semester 1',term_year:2027,deadline:'2026-12-01'}],[{id:'a',lbl:'February',start:'2027-02-22',dl:'2026-11-30'}],cal); t('filled held', b2.held[0].reason==='FIELD_ALREADY_FILLED');
const b3=bindToIntakes([{term:'Semester 1',term_year:2026,deadline:'2025-12-01'}],[{id:'a',lbl:'February',start:'2027-02-22',dl:null}],cal); t('2026 term not bound to 2027', b3.bound.length===0 && b3.held[0].reason==='TERM_NOT_IN_CALENDAR');
// Real stored pages
const rows=[];
for (const p of pages) {
  const r=readHeadingBlock(p.block,cfg); const b=bindToIntakes(r.rows,p.intakes,cal);
  for (const x of b.bound) rows.push({...x, code:p.code, course_id:p.course_id, ev:p.ev, sha:p.sha, url:p.source_url, verdict:'BOUND'});
  for (const x of b.held) rows.push({...x, code:p.code, course_id:p.course_id, ev:p.ev, sha:p.sha, url:p.source_url, verdict:'HELD:'+x.reason});
  for (const h of r.holds) rows.push({code:p.code, course_id:p.course_id, ev:p.ev, sha:p.sha, url:p.source_url, verdict:'HELD:'+h.reason});
  // no notification/acceptance dates may appear
  const leak = r.rows.some(x => /16th December|31st January|19th July|Notification|Acceptance/.test(x.quote)); t('no leak '+p.code, !leak);
}
fs.writeFileSync('rows.json', JSON.stringify(rows,null,1));
console.log({pass, fail, pages: pages.length, rows: rows.length});
const c={}; for (const r of rows) c[r.verdict]=(c[r.verdict]||0)+1; console.log(c);
const terms={}; for (const r of rows) if(r.term) terms[r.term+' '+r.term_year+' -> '+r.deadline]=(terms[r.term+' '+r.term_year+' -> '+r.deadline]||0)+1; console.log(terms);
