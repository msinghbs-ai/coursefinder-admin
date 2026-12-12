// Offline audit of the existing grid reader. No fetch, writes or import output.
import {createHash} from 'node:crypto';
import {readFileSync} from 'node:fs';
import {pathToFileURL} from 'node:url';
const read = p => JSON.parse(readFileSync(p,'utf8').replace(/^\uFEFF/,''));
export const profile = read(new URL('./profile.json', import.meta.url));
function requireCheck(ok, name) { if (!ok) throw new Error(name); }
function one(a) { return a.length===1 ? a[0] : undefined; }

export function grid(g,p=profile) {
  requireCheck(g?.source_url===p.source && g.id===p.artifact && g.sha256===p.sha256 &&
    g.reader_version===p.reader && g.truncated==='false', 'wrong or incomplete capture');
  requireCheck(createHash('sha256').update(g.body).digest('hex')===p.bodySHA,'prepared text drift');
  const lines=g.body.split('\n');
  requireCheck(lines[0]==='Undergraduate entry requirements for '+p.year && lines[1]===p.notice &&
    lines[6]===p.heading && lines.indexOf(p.end)===7+p.rows, 'scope or header drift');
  const labels=new Set();
  return lines.slice(7,7+p.rows).map((line,i)=>{
    const match=line.match(/^(.*?)((?: (?:\d+(?:\.\d+)?|N\/A))+)$/);
    requireCheck(match,'malformed row');
    const raw=match[1], prefix=p.programPrefixes.find(v=>raw.startsWith(v)) || '';
    const label=raw.slice(prefix.length).replace(/ \u2610$/,'');
    const cells=match[2].trim().split(' ');
    requireCheck(label.startsWith('B ') && !labels.has(label) && cells.length===p.columns.length,'ambiguous or shifted row');
    labels.add(label);
    return {label,line:i+8,marker:raw.endsWith('\u2610'),cells:Object.fromEntries(p.columns.map((col,k)=>
      [col,cells[k]==='N/A'?null:Number(cells[k])]))};
  });
}

// Only explicit one-to-one controls. No title expansion or propagation to double degrees.
export function checkBinding(b, courses, rows, p=profile) {
  const row=one(rows.filter(x=>x.label===b.label));
  const c=one(courses.filter(x=>x.provider_id===p.provider &&
    (x.code===b.code || x.program===b.program || x.title===b.title)));
  const base={code:b.code,program:b.program,authority:'NONE'};
  if(!row || !c || c.code!==b.code || c.program!==b.program || c.title!==b.title ||
     c.printed!==c.code || c.level!=='Bachelor' || c.status!=='bound' || !c.official ||
     c.official!==c.source || !c.course_evidence || !/^[a-f0-9]{64}$/.test(c.course_sha) ||
     b.title.includes('/') || b.label.includes('/')) return {...base,state:'IDENTITY_HOLD'};
  const value=row.cells['INT ATAR'];
  if(!(value>0 && value<=99.95)) return {...base,state:'CELL_HOLD'};
  return {...base,state:c.covered?'COVERED_CONTROL':'INDICATIVE_REVIEW',line:row.line,
    label:row.label,has_marker:row.marker,qualification:'INT ATAR',indicative:value,
    year:p.year,central:p.artifact,course_evidence:c.course_evidence};
}
export function compare(prior,rows,p=profile,expected) {
  const checks={compared:0,equal:0,issues:[]};
  const seen=new Set();
  for(const item of prior) {
    const label=p.legacyLabels[item.course_label] || item.course_label.replace(/\/ +/g,'/');
    const row=one(rows.filter(r=>r.label===label));
    requireCheck(row && !seen.has(label),'ambiguous or unmatched legacy label');
    seen.add(label);
    for(const [q,v] of Object.entries(item.scores)){
      const k=p.priorHeaders[q]||q;
      const observed=row.cells[k];
      checks.compared++;
      if(typeof observed==='number' && v!=null && v!=='' && observed===Number(v)) checks.equal++;
      else checks.issues.push({label,q,v,observed});
    }
  }
  requireCheck(seen.size===rows.length,'incomplete legacy coverage');
  if (expected!==undefined) requireCheck(checks.compared===expected,'legacy cell count changed');
  return checks;
}
export function replay({guide,courses,matrix,qualifications},p=profile) {
  const rows=grid(guide,p);
  return {rows:rows.length,columns:p.columns.length,priorMatrix:compare(matrix,rows,p,p.expectedMatrix),
    priorQualifications:compare(qualifications,rows,p,p.expectedQualifications),
    review:p.bindings.map(b=>checkBinding(b,courses,rows,p))};
}
if(process.argv[1] && import.meta.url===pathToFileURL(process.argv[1]).href) {
  const result=replay(read(process.argv[2]));
  console.log(JSON.stringify(result,null,2));
  if(result.priorMatrix.issues.length || result.priorQualifications.issues.length) process.exitCode=1;
}
