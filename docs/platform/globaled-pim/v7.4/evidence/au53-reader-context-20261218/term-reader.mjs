// Shadow adapter. Use a course-bound application section, including qualifiers
// and neighbouring audience headings. No acquisition, activation or admission.
// Trusted caller verifies full hashes, source role and eligibility, resolves
// the current offering, supplies all active siblings, and checks signed gates.
// Never derive audience, scope or calendar from a URL, title or intake label.
const monthNames='January February March April May June July August September October November December'.toLowerCase().split(' ')
const real=s=>typeof s==='string' && /^20\d\d-\d\d-\d\d$/.test(s) &&
 Number.isFinite(Date.parse(s)) && new Date(s).toISOString().slice(0,10)===s
const tidy=s=>s.trim().replace(/\s+/g,' ')
const named=s=>typeof s==='string' && !!s.trim()
function parse(s){
 const m=/^(\d{1,2})(st|nd|rd|th)? ([a-z]+) (20\d\d)$/i.exec(s)
 if(!m)return null
 const n=Number(m[1]),month=monthNames.indexOf(m[3].toLowerCase())+1
 const ordinal=n>=11&&n<=13?'th':({1:'st',2:'nd',3:'rd'}[n%10]||'th')
 if(m[2]&&m[2].toLowerCase()!==ordinal)return null
 const iso=m[4]+'-'+String(month).padStart(2,'0')+'-'+String(n).padStart(2,'0')
 return real(iso)?iso:null
}
const stop=hold=>({mode:'shadow_only',hold,row:null})
// Scan every copy of the requested term in a scoped section. Repeated
// identical lines are evidence of one value. Reject disagreement, extra text,
// invalid ordinals, a different edition, or a date from a later heading.
export function extractTerm(text,cfg,term,year){
 const a=cfg?.inline
 if(!named(text) || !Number.isInteger(year) || ![cfg?.heading,a?.prefix,a?.close,a?.start,term].every(named) ||
    ![cfg.terms,cfg.excluded,cfg.suffixes].every(v=>Array.isArray(v)&&v.every(named)) ||
    !cfg.terms.includes(term) || !cfg.excluded.length)return stop('missing_context')
 const lines=text.split(/\r?\n/).map(tidy)
 if(cfg.excluded.some(s=>text.toLowerCase().includes(s.toLowerCase())))return stop('qualifier')
 let inBlock=false, row=null
 for(const [index,line] of lines.entries()){
   if(line===cfg.heading || line===cfg.heading+':'){inBlock=true;continue}
   let start=null, date, early=false
   if(line.startsWith(a.prefix+' ')){
     inBlock=false
     const lead=a.prefix+' '+term+' '
     if(!line.startsWith(lead))continue
     if(!line.startsWith(lead+a.close+' '))return stop('unrecognised_row')
     const fields=line.slice((lead+a.close+' ').length).split(' '+a.start+' ')
     if(fields.length!==2 || !real(start=parse(fields[1])) || Number(start.slice(0,4))!==year)return stop('start')
     early=fields[0].endsWith('*')
     date=early?fields[0].slice(0,-1).trim():fields[0]
   }else{
     if(!inBlock)continue
     if(!cfg.terms.some(t=>line.startsWith(t+' '))){inBlock=false;continue}
     if(!line.startsWith(term+' '))continue
     const lead=term+' '+year+': '
     if(!line.startsWith(lead))return stop('term_year')
     date=line.slice(lead.length).replace(/\.$/,'')
     for(const s of cfg.suffixes)if(date.endsWith(' '+s)){ date=date.slice(0,-s.length-1); break }
   }
   const deadline=parse(date)
   if(!deadline || ![year-1,year].includes(Number(deadline.slice(0,4))) ||
     (start && deadline>=start))return stop('deadline')
   if(row && (deadline!==row.deadline || start!==row.start || early!==row.early))return stop('conflict')
   row??={term,year,start,deadline,early,line:index+1,quote:line}
 }
 return row?{mode:'shadow_only',hold:null,row}:stop('missing_row')
}
// This result is suitable for comparison with a labelled target only.
// A heading without printed start needs independent provider-calendar proof.
export function shadowTerm(input={}){
 const {text,cfg,term,year,source:s,calendar:c,siblings,target:t,asOf}=input
 const parsed=extractTerm(text,cfg,term,year)
 if(parsed.hold)return parsed
 const {row}=parsed
 if(![t?.provider,t?.course,t?.id,t?.label,s?.id].every(named) || !real(t.start) || !real(asOf) ||
   t.guard!=='clear' || t.deadline!==null || t.year!==year || t.term!==term || t.exceptionsCleared!==true ||
   s.provider!==t.provider || s.course!==t.course || s.verified!==true || s.audience!=='international' ||
   s.edition!==year || t.start.slice(0,4)!==String(year))return stop('unproved_scope')
 if(row.early && s.earlyClosingVerified!==true)return stop('footnote')
 if(row.start && (row.start!==t.start || t.label!==term))return stop('term_or_start')
 if(!row.start && (!named(c?.id) || c.id===s.id || c.verified!==true || c.independent!==true ||
    c.provider!==t.provider || c.year!==year || c.audience!=='international' || c.term!==term ||
    c.start!==t.start || (t.label!==term && c.approvedAlias!==t.label)))return stop('calendar')
 if(!Array.isArray(siblings))return stop('siblings')
 const same=siblings.filter(i=>i?.provider===t.provider && i.course===t.course && i.start===t.start)
 if(same.length!==1 || same[0].id!==t.id || same[0].active!==true)return stop('ambiguous_intake')
 if(row.deadline>=t.start || row.deadline!==t.expected)return stop('target_mismatch')
 if(row.deadline<asOf && t.expiredDisplayVerified!==true)return stop('expired_display')
 return {...parsed,row:{...row,intakeId:t.id,sourceId:s.id,calendarId:row.start?null:c.id}}
}
