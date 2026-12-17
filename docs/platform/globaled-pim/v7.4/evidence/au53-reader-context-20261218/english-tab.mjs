// Offline only. Literal anchors from a registered label set. Supply complete
// prepared text in the production caller. Excerpt tests prove extraction only.
// Never interpret a provider registration number as a course identity.
const hold=reason=>({hold:reason,candidate:null})
const fields=['writing','speaking','reading','listening']
const names=['overall',...fields]
const valid=x=>Number.isFinite(x)&&x>0&&x<=9&&Number.isInteger(2*x)
const literal=x=>typeof x==='string' && x.trim()===x && x.length>0 && !/[\r\n]/.test(x)
const token=x=>/^\d(?:\.[05])?$/.test(x) && valid(Number(x))
export function readBands(text,layout) {
  if(typeof text!=='string'||!Array.isArray(layout?.labels)||!layout.labels.length||
     !layout.labels.every(literal)||!literal(layout.minimum))return hold('layout')
  const lines=text.split(/\r?\n/).map(l=>l.trim().replace(/\s+/g,' '))
  const scores=[]
  for(const line of lines){
    const label=layout.labels.find(x=>line.toLowerCase().startsWith(x.toLowerCase()))
    if(!label)continue
    const rest=line.slice(label.length).trim()
    if(!rest.startsWith(layout.minimum+' '))return hold('unsupported_clause')
    const m=/^(\d(?:\.[05])?) overall \(([^()]+)\)$/i.exec(rest.slice(layout.minimum.length+1))
    if(!m||!token(m[1]))return hold('overall_or_format')
    const result={overall:Number(m[1])}
    for(const pair of m[2].split(';')){
      const [field,v,...extra]=pair.trim().toLowerCase().split(' ')
      if(!fields.includes(field)||Object.hasOwn(result,field)||extra.length||!token(v))return hold('ambiguous_band')
      result[field]=Number(v)
    }
    if(!fields.every(x=>valid(result[x])))return hold('missing_band')
    scores.push(result)
  }
  if(!scores.length)return hold('not_printed')
  if(scores.some(s=>names.some(n=>s[n]!==scores[0][n])))return hold('conflicting_scores')
  return {hold:null,candidate:scores[0],mode:'extraction_only'}
}
// Verified bindings and signed expected values are supplied by the existing
// proof service. Do not let the page, a draft or browser assert these flags.
export function compareBands({binding:b,expected,retained,reads}={}){
  if (!b||b.exactCourse!==true||b.audienceProved!==true||b.currentEdition!==true||
    b.authorised!==true||b.guard!=='clear'||b.applyState!=='none'||b.conditionCleared!==true||
    !Array.isArray(b.courseIds)||b.courseIds.length!==1||!literal(b.courseId)||
    b.courseIds[0]!==b.courseId)return hold('binding')
  if(!names.every(n=>valid(expected?.[n]))||!Array.isArray(reads)||!reads.length||
    reads.some(r=>r?.hold!==null||names.some(n=>r.candidate?.[n]!==expected[n])))return hold('target_or_copy')
  if(retained!==null && (!retained||typeof retained!=='object'||!names.every(n=>Object.hasOwn(retained,n))))
    return hold('unknown_existing')
  if(retained && names.some(n=>retained[n]!==null && retained[n]!==expected[n]))return hold('existing_conflict')
  const missing=names.filter(n=>!retained||retained[n]===null)
  return {hold:null,mode:'verify_only',kind:missing.length===0?'equal':
    missing.length===names.length?'first_fill':'completion',missing}
}
