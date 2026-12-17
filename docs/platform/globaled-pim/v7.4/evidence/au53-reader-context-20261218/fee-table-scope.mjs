// Shadow guard for a listed-code PDF registration. The signed upstream table
// locator supplies [start,end) offsets into decoded rows and a document-level
// audience line index if available. No heading discovery by fuzzy similarity.
// Check the pinned evidence, provider, digest, period and code authority in the
// real caller. This helper never authorises inheritance, registration or apply.
export function scopedRows(rows,span,schedule,rules,context) {
  const fail=reason=>({hold:reason,rows:[]})
  if (!Array.isArray(rows) || !span || !Array.isArray(schedule?.codes) || !schedule.codes.length ||
      !Number.isSafeInteger(span.start) || !Number.isSafeInteger(span.end) || span.start<0 ||
      span.end>rows.length || span.end<=span.start || !rows.every(x=>typeof x==='string'))
    return fail('scope')
  const code=/\b\d{6}[A-Z0-9]\b/g
  const data=s=>!!s.match(code) || /\$\s*\d/.test(s)
  const table=rows.slice(span.start,span.end)
  const first=table.findIndex(data)
  if(first<1) return fail('no_header')
  const prefix=table.slice(0,first)
  const body=table.slice(first)
  const doc=span.documentLine
  if(doc!=null){
    if(!Number.isSafeInteger(doc) || doc<0 || doc>=span.start+first ||
      rows.slice(0,doc+1).some(data) || !rules.docAudience?.some(r=>rows[doc].search(r)>=0))
      return fail('document_line')
    if(doc<span.start) prefix.unshift(rows[doc])
  }
  const header=prefix.join('\n')
  const bad=s=>(rules.otherAudience||[]).some(r=>s.search(r)>=0) ||
    (s.match(/\b20\d{2}\b/g)||[]).some(y=>y!==String(schedule.fee_year))
  if (bad(header) || prefix.some(bad) || body.some(s=>!data(s) &&
        (bad(s) || /\b(table\s+\d+|(?:tuition|fees?).*per\s+(year|semester|trimester|term|session))\b/i.test(s))))
    return fail('conflicting_heading')
  const units=header.match(/\bper\s+(?:semester|trimester|term|session|year|annum|eftsl)\b|\bannual(?:ly)?\b/gi)||[]
  const norm=u=>u.toLowerCase().replace(/^per\s+/,'').replace(/^(annum|eftsl|annually|annual)$/,'year')
  if (units.some(u=>norm(u)!==schedule.fee_period)) return fail('period')
  const yearContext=context(prefix,schedule,rules.docAudience||[],rules.otherAudience||[])
  if(!yearContext) return fail('context')
  const counts=new Map()
  for(const line of table) for(const c of line.match(code)||[]) counts.set(c,(counts.get(c)||0)+1)
  return {hold:null,rows:table,prefix,body,yearContext,span:{...span},
    excluded:schedule.codes.filter(c=>counts.get(c)!==1)}
}
