// Pure candidate extraction for a registered section of prepared page text.
// Inputs are pre-bound evidence and an independently approved literal layout.
// Does not set course.verified. The caller authenticates the WHOLE stored copy,
// configuration digest, course, campus, offering, year, exceptions and locks.
// Tests over excerpts establish extraction only, not whole-document uniqueness.
const clean=s=>s.trim().replace(/\s+/g,' ').toLowerCase()
const present=x=>typeof x==='string' && x.trim().length>0
const hold=reason=>({hold:reason,proof:null})
export function sectionProof(text,layout,target){
  const {open,close,table,identity,stop,separators,months,deny,terms}=layout||{}
  if(![text,open,close,table,identity,target?.code,target?.start].every(present) ||
     ![stop,separators,months,deny,terms,target.terms].every(a=>Array.isArray(a)&&a.length&&a.every(present)) ||
     months.length!==12 || new Set(months.map(clean)).size!==12 ||
     !/^\d{4}-\d{2}-\d{2}$/.test(target.start) || !Number.isFinite(Date.parse(target.start)) ||
     new Date(target.start).toISOString().slice(0,10)!==target.start ||
     new Set(target.terms).size!==target.terms.length || target.terms.some(t=>!terms.includes(t) || layout.nonTarget?.includes(t)))return hold('invalid_scope')
  const lines=text.split(/\r?\n/).map(x=>x.trim())
  const indices=prefix=>lines.flatMap((s,i)=>clean(s).startsWith(clean(prefix))?[i]:[])
  const starts=indices(open)
  if(!starts.length)return hold('no_section')
  const proofs=[]
  for(const [n,start] of starts.entries()){
    const end=indices(close).find(i=>i>start && i<(starts[n+1]??lines.length))
    if(end===undefined){
      // A repeated footer label with no data is not an additional course card.
      if(n && lines.slice(start+1).every(l=>![identity,table].some(s=>clean(l).startsWith(clean(s)))))continue
      return hold('missing_boundary')
    }
    const card=lines.slice(start,end)
    if(card.some(l=>deny.some(d=>clean(l).includes(clean(d)))))return hold('contradiction')
    const ids=card.flatMap((l,i)=>clean(l)===clean(identity)?[i]:[])
    const tables=card.flatMap((l,i)=>clean(l).startsWith(clean(table))?[i]:[])
    if(ids.length!==1 || tables.length!==1 || card[ids[0]+1]!==target.code ||
       tables[0]>=ids[0])return hold('identity_or_table')
    const hits=new Map()
    for(let i=tables[0]+1;i<ids[0];i++){
      const line=card[i]
      if(stop.some(s=>clean(s)===clean(line)))break
      if(!line)continue
      const sep=separators.find(s=>line.includes(s))
      if(!sep)return hold('unknown_row')
      const fields=line.split(sep).map(s=>s.trim())
      if(fields.length!==2 || !terms.includes(fields[0]))return hold('unknown_row')
      const [term,date]=fields
      if(!target.terms.includes(term))continue
      const parts=date.split(/\s+/)
      const month=months.map(clean).indexOf(clean(parts[1]||''))+1
      if(parts.length!==3 || !/^\d{1,2}$/.test(parts[0]) || !month || !/^\d{4}$/.test(parts[2]))return hold('unproved_date')
      const iso=parts[2]+'-'+String(month).padStart(2,'0')+'-'+parts[0].padStart(2,'0')
      if(iso!==target.start)return hold('different_start')
      if(!hits.has(term))hits.set(term,{term,line:start+i+1,quote:line})
    }
    if(hits.size!==target.terms.length)return hold('missing_term')
    proofs.push({section:lines[start],code:target.code,rows:[...hits.values()]})
  }
  return proofs.length===1?{hold:null,proof:proofs[0]}:hold('ambiguous_section')
}
