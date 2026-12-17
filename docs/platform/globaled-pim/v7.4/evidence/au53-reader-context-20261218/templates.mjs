// S1-Build | Group prepared stored text by the order of recognisable field labels.
// This is a reader hint only. Never gate, reuse evidence, sign, or admit by this hash.
// The caller supplies trusted scope. A family can suggest a template across providers,
// but every provider still needs independent mapping, audience, year and proof checks.
import { createHash } from 'node:crypto'

const hash = value => createHash('sha256').update(JSON.stringify(value)).digest('hex')
const nonblank = s => typeof s === 'string' && s.trim().length > 0
const rules = [
  ['fees','first_year',/\bfirst year (?:tuition )?fees?\b/],
  ['fees','total',/\btotal (?:course |program |tuition )?fees?\b/],
  ['fees','semester',/\bfees? (?:per|each) semester\b|\bper semester fee\b/],
  ['fees','annual',/\bannual (?:tuition )?fees?\b(?! increases?)|\bfees? per (?:academic )?year\b/],
  ['fees','tuition',/\btuition fees?\b|\b(?:international|indicative) fees?\b|\b20\d\d fees?\b/],
  ['fees','audience',/\bshowing fees for (?:international|domestic) students\b/],
  ['intakes','study_begins',/\bstudy period (?:begins?|starts?)\b/],
  ['intakes','start',/\b(?:course|program|classes|teaching|semester|trimester) (?:commences?|starts?|begins?)\b|^(?:course )?(?:commencement|start) dates?\b/],
  ['intakes','intake_label',/^(?:available |next |course )?intakes?(?: dates?)?(?:$|:| \|)/],
  ['deadlines','close',/\bapplications? (?:closing dates?|close dates?|closes?|closing|deadlines?)\b|\bclosing dates? for applications?\b/],
  ['deadlines','due',/\bapplications? (?:are )?due\b|\bapply by\b/],
  ['ielts','ielts',/\bielts\b/],
  ['entry','academic',/^(?:minimum |academic |international |course )?(?:entry|admission) requirements?\b|^(?:academic )?prerequisites?\b/],
  ['entry','degree',/\b(?:completed?|hold|have) (?:an? )?(?:recognised )?(?:bachelor['’]?s?|undergraduate) degree\b/],
]

export function recogniseTemplate(input = {}) {
  const {text,provider,role,view,year} = input ?? {}
  const empty = reason => ({mode:'hint_only',fingerprint:null,family:null,fields:[],anchors:[],reason})
  if (![provider,role,view].every(nonblank) || !Number.isInteger(year) || year<1000 || year>9999)
    return empty('missing_scope')
  if (typeof text!=='string') return empty('empty_text')
  // Refuse oversized input rather than comparing a truncated prefix to a complete page.
  if (text.length>1_000_000) return empty('oversized_text')
  if (!text.trim()) return empty('empty_text')
  // Ignore fee teasers above an explicit fees panel. A previous-year teaser may be
  // absent on one course without changing the structure of the actual panel.
  const panel=text.search(/\bshowing fees for (?:international|domestic) students\b/i)
  let beforePanel=panel
  const seen=new Set(), fields=new Set(), anchors=[]
  for (const line of text.split(/[\r\n]/)) {
    const ignoreFee=beforePanel>=line.length
    beforePanel-=line.length+1
    const s=line.normalize('NFKC').toLowerCase().replace(/^[\s#>*•|\-]+/,'')
      .replace(/[\s–—-]+/g,' ').trim()
    if (!s) continue
    const hits=[]
    for (const [field,label,re] of rules) {
      if (seen.has(label) || (ignoreFee && field==='fees')) continue
      const offset=s.search(re)
      if (offset>=0) hits.push({offset,field,label})
    }
    for (const {field,label} of hits.sort((a,b)=>a.offset-b.offset)) {
      fields.add(field)
      seen.add(label)
      anchors.push(label)
    }
  }
  if (!anchors.length) return empty('no_supported_labels')
  const family=hash(['template-v1',anchors])
  return {mode:'hint_only',fingerprint:hash([family,provider,role,view,year]),
    family,fields:[...fields],anchors}
}
