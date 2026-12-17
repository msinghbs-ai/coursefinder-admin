// COORD-S1 independent qualification sets for the five PC reference modules (#3519, b17f2a9).
// Expected results come from COORD-S1's own evidence review (#3482, PC-V743-AU53-10), not from module output.
// Run: node --experimental-strip-types qualify.mjs  (reads ../draft/pages.json; writes panels.json, results.json)
import fs from 'node:fs'
import {createHash} from 'node:crypto'
import {selectCentral} from './central.mjs'
import {planPass,planWindow} from './passes.mjs'
import {proposeRepair} from './repair.mjs'
import {verifyBulk} from './bulk.mjs'
import {recogniseTemplate} from './templates.mjs'
import {scopedDeadlineRows} from './reader.mts'

const sha = t => createHash('sha256').update(t).digest('hex')
const results = []
const check = (module, id, split, category, expected, actual, note='') => {
  const pass = JSON.stringify(expected) === JSON.stringify(actual)
  results.push({module, id, split, category, expected, actual, pass, note})
}

// ---------- 1. repair.mjs: Melbourne deadline literal slot (D1 narrowed) ----------
const pages = JSON.parse(fs.readFileSync('/home/claude/draft/pages.json', 'utf8'))
const byEv = Object.fromEntries(pages.map(p => [p.id.slice(0, 8), p]))
const full = JSON.parse(fs.readFileSync('fullpages.json','utf8'))
const block = ev => full[ev]?.text ?? byEv[ev].lines
const scope = {provider:'00116K', module:'intakes', slot:'deadline_due_phrases', role:'companion_how_to_apply', audience:'international', template:'mel-how-to-apply', year:2027}
const PANEL = 'COORD-S1-MEL-DEADLINE-20261218'
// Expected keys: ordinal|intake month|intake year|deadline, from COORD #3482 and the stored lines (not reader output)
const feb = n => `${n}|February|2027|2027-01-02`, jul = n => `${n}|July|2027|2027-05-31`
const repairCases = [
  // train: four July keys held DEADLINE_TOO_FAR_BEFORE_START / not scoped under rule 358
  {id:'031145D', ev:'8f99813f', split:'train', expected:[jul(2)]},
  {id:'049598E', ev:'70127712', split:'train', expected:[jul(2)]},
  {id:'061634E', ev:'cdef5af9', split:'train', expected:[jul(2)]},
  {id:'068099M', ev:'bc147149', split:'train', expected:[jul(2)]},
  // held-out validation: remaining July keys plus previously successful pages (Feb 'due' rows already read)
  {id:'096334F', ev:'749d1f09', split:'validation', expected:[jul(2)]},
  {id:'085102B', ev:'2e4c4968', split:'validation', expected:[jul(2)]},
  {id:'073305A', ev:'f689e77d', split:'validation', expected:[jul(2)]},
  {id:'020385A', ev:'05ae681b', split:'validation', expected:[jul(2)], note:'source match only; D74 keeps OFFICIAL_COURSE_BINDING_MISSING'},
  {id:'085948M-prev', ev:'0e7c2fac', split:'validation', expected:[feb(2), jul(3)], note:'July already retained (FIELD_ALREADY_FILLED); Feb has no Feb 2027 intake'},
  {id:'023190K-prev', ev:'c0163d27', split:'validation', expected:[feb(2), jul(3)], note:'July already retained'},
  // negatives: nothing may be read
  {id:'neg-feb-close', text:'Start year 2027 (February intake) applications close 2 January 2027', split:'negative', expected:[], note:'broad phrase would read a February round'},
  {id:'neg-domestic-page', ev:'1091c0ca', split:'negative', expected:[], note:'domestic view: CSP and Australian full fee rounds'},
  {id:'neg-late-window', text:'2027 Start Year (March intake): Late applications being accepted until 2 January 2027', split:'negative', expected:[]},
  {id:'neg-domestic-fee-type', text:'Start-year (March intake) - Australian full fee Place applications close: 12 February 2027', split:'negative', expected:[]},
  {id:'neg-direct-round', text:'Mid-year intake 2027 - direct applications close 31 March 2027', split:'negative', expected:[]},
  {id:'neg-wrong-year', text:'Start-year (March intake) applications due: 15 September 2027', split:'negative', expected:[], note:'096348M: March 2028 start; no intake year'},
  {id:'neg-summer-january', text:'Summer (January intake) applications close: 31 May 2027', split:'negative', expected:[], note:'January exception (094596M family) kept separate'},
].map(c => { const text = c.text ?? block(c.ev); return {...c, text, sha256:sha(text), scope, panel:PANEL, reviewer:'COORD-S1'} })
const read = (text, phrases) => scopedDeadlineRows(text, null, 2027,
  {year:2027, deadline:{due_phrases:phrases, audience_markers:[]}, intakes:{date_formats:['FMDD FMMonth YYYY','DD FMMonth YYYY']}})
  .map(r => `${r.ordinal}|${['','January','February','March','April','May','June','July','August','September','October','November','December'][r.fact.intake_month]}|${r.fact.intake_year}|${r.fact.date}`)
const active = {scope, version:358, digest:sha(JSON.stringify(['applications? due'])), gate:'d74-719137ef', image:'ac30cc2eddfd', panel:PANEL,
  rules:['applications? due'], supported:['- applications close']}
// per-case reader expectation with the narrow literal
for (const c of repairCases) check('repair', c.id, c.split, 'reader_with_narrow_literal', c.expected, read(c.text, ['applications? due', '- applications close']), c.note)
for (const c of repairCases) check('repair', c.id+'/broad', c.split, 'reader_with_broad_literal_must_differ_only_on_negatives',
  c.id==='neg-feb-close' ? ['2|February|2027|2027-01-02'] : (['031145D','049598E','061634E','068099M','096334F','085102B','073305A','020385A'].includes(c.id) ? [feb(2), jul(3)] : c.expected),
  read(c.text, ['applications? due', 'applications close']))
const narrow = proposeRepair({active, current:active, cases:repairCases, read, author:'S1-Build'})
check('repair', 'proposeRepair-narrow', 'all', 'draft', {hold:null, append:'- applications close', recovered:['031145D','049598E','061634E','068099M','096334F','085102B','073305A','020385A']},
  {hold:narrow.hold, append:narrow.draft?.append, recovered:narrow.draft?.recovered})
const broadOnly = proposeRepair({active:{...active, supported:['applications close']}, current:{...active, supported:['applications close']}, cases:repairCases, read, author:'S1-Build'})
check('repair', 'proposeRepair-broad-only', 'all', 'regression', 'regression_or_incomplete', broadOnly.hold)
const noPrev = repairCases.filter(c=>!c.id.endsWith('-prev'))
const narrow2 = proposeRepair({active, current:active, cases:noPrev, read, author:'S1-Build'})
check('repair', 'proposeRepair-narrow-without-prev', 'all', 'draft', {hold:null, append:'- applications close', recovered:['031145D','049598E','061634E','068099M','096334F','085102B','073305A','020385A']},
  {hold:narrow2.hold, append:narrow2.draft?.append, recovered:narrow2.draft?.recovered}, 'module accepts only empty-or-equal baselines')
const broad2 = proposeRepair({active:{...active, supported:['applications close']}, current:{...active, supported:['applications close']}, cases:noPrev, read, author:'S1-Build'})
check('repair', 'proposeRepair-broad-only-without-prev', 'all', 'regression', 'regression_or_incomplete', broad2.hold)
const selfReview = proposeRepair({active, current:active, cases:repairCases.map(c=>({...c, reviewer:'S1-Build'})), read, author:'S1-Build'})
check('repair', 'self-certification', 'all', 'independence', 'invalid_panel', selfReview.hold)

// ---------- 2. central.mjs: Melbourne 2027 International Fee Tables ----------
const gates = {applyState:'none', authorised:true, exceptionsCleared:true}
const proof = {approved:true, audience:'international', audienceProved:true}
const t6 = {provider:'00116K', module:'fees', scope:'Table 6: 2027 Study Abroad Tuition Fees', year:2027, format:'pdf', period:'semester', currency:'AUD'}
const pin = {id:'c929065c-dcc4-46de-bf76-ebe6401ecb57', hash:'0ba87c03887b2959fcc2a9ec9f53a00a83947ba04e71d43751ebf86b780bd872'}
const row = (code, extra={}) => ({...t6, ...proof, id:pin.id, hash:pin.hash, locator:'Table 6 · Undergraduate · All discipline areas · 4 subjects', code, amount:13000, ...extra})
const sa = [row('045532M'), row('112852B')]
const req = (code, extra={}) => ({...t6, ...gates, key:`00116K/${code}/2027/fees`, code, pinned:pin, ...extra})
const cand = r => r.candidate ? {amount:r.candidate.amount, period:r.candidate.period, currency:r.candidate.currency, id:r.candidate.id} : {hold:r.hold}
const C = (id, split, cat, exp, q, rows, note='') => check('central', id, split, cat, exp, cand(selectCentral(q, rows)), note)
C('045532M', 'train', 'positive', {amount:13000, period:'semester', currency:'AUD', id:pin.id}, req('045532M'), sa, 'never annualised; standard 4-subject load')
C('112852B', 'validation', 'positive', {amount:13000, period:'semester', currency:'AUD', id:pin.id}, req('112852B'), sa, 'same row prints both codes')
C('pro-rata-3-subjects', 'negative', 'ambiguous_fee_period', {hold:'conflicting_values'}, req('045532M'), [...sa, row('045532M', {amount:9750, locator:'Table 6 · pro-rata 3 subjects'})], 'load variant must not be chosen silently')
C('annual-request', 'negative', 'ambiguous_fee_period', {hold:'pinned_source_unavailable'}, req('045532M', {period:'annual'}), sa)
C('domestic-row', 'negative', 'domestic_variation', {hold:'pinned_source_unavailable'}, req('045532M'), [row('045532M', {audience:'domestic'})])
C('year-2026', 'negative', 'incorrect_year', {hold:'pinned_source_unavailable'}, req('045532M'), [row('045532M', {year:2026})])
C('wrong-code', 'negative', 'incorrect_identity', {hold:'pinned_source_unavailable'}, req('069663B'), sa, 'GD-COMMGT prints no CRICOS in Table 3')
C('gd-commgt-no-cricos', 'negative', 'restricted_eligibility', {hold:'pinned_source_unavailable'}, req('069663B', {scope:'Table 3: 2027 International graduate course tuition fees', period:'annual'}),
  [{...row(null, {scope:'Table 3: 2027 International graduate course tuition fees', period:'annual', amount:64640, locator:'Table 3 · GD-COMMGT · CRICOS -'})}], 'row CRICOS is "-"; never bind by title from a central table')
C('conflicting-hash', 'negative', 'conflicting_central_evidence', {hold:'conflicting_evidence'}, {...req('045532M'), pinned:null}, [row('045532M'), row('045532M', {hash:'other', locator:'Table 6 · copy'})])
C('pinned-elsewhere', 'negative', 'pinned_source', {hold:'pinned_source_unavailable'}, req('045532M'), [row('045532M', {id:'22e73be3-6b61-4179-8445-8aa508294004', hash:'bbccdb1724779e06'})], 'text copy of 6 Dec is not the pinned PDF')
C('missing-target', 'negative', 'missing_target', {hold:'incomplete_scope'}, req('045532M', {year:undefined}), sa)
C('uncertain-receipt', 'negative', 'duplicate_or_uncertain_receipt', {hold:'reconcile_receipt'}, req('045532M', {uncertainWrite:true}), sa)
C('already-applied', 'negative', 'duplicate_or_uncertain_receipt', {hold:'reconcile_receipt'}, req('045532M', {applyState:'applied'}), sa)
C('conditional', 'negative', 'conditional_intake', {hold:'protected_or_exception'}, req('045532M', {conditional:true}), sa)
C('056961K-duplicate-row', 'negative', 'conflicting_central_evidence', {hold:'conflicting_values'},
  {...req('056961K', {scope:'Table 3', period:'annual'}), pinned:null},
  [{...row('056961K', {scope:'Table 3', period:'annual', amount:59840, locator:'Table 3 · DR-PHILABP'})}, {...row('056961K', {scope:'Table 3', period:'annual', amount:60384, locator:'Table 3 · 051AA'})}], 'same CRICOS printed twice with different amounts')
C('095994M-two-courses', 'negative', 'incorrect_identity', {hold:'conflicting_values'},
  {...req('095994M', {scope:'Table 3', period:'annual'}), pinned:null},
  [{...row('095994M', {scope:'Table 3', period:'annual', amount:64640, locator:'Table 3 · GD-DATASC'})}, {...row('095994M', {scope:'Table 3', period:'annual', amount:61440, locator:'Table 3 · GD-FDATASC'})}], 'one CRICOS on two different courses')
// deadline from a central calendar needs a verified course start
const term = {provider:'00109J', module:'deadlines', scope:'international key dates 2027', year:2027, format:'html', term:'Semester 2'}
C('uon-s2-unproved-start', 'negative', 'unsupported_commencement', {hold:'course_start_unproved'},
  {...term, ...gates, key:'00109J/0100473/S2/2027/deadline', code:'0100473', coursePageVerified:false, courseStart:'2027-08-16'},
  [{...term, ...proof, shared:true, id:'cal', hash:'h', locator:'S2', start:'2027-08-16', close:'2027-05-14'}], 'international section prints Semester 1 only')

// ---------- 3. passes.mjs: PC-09 controls and the existing path ----------
const key = {provider:'00116K', key:'00116K/121224M/2027/fees', module:'fees', year:2027}
const sc = {...key, role:'companion_fee_page', view:'international'}
const src = {...sc, id:'24835699-57b3-4989-b168-153018e0d5f9', hash:'f2c4a4504f28d2cd', approved:true, roleAllowed:true}
const act = {...sc, version:30, digest:'fees-v30'}
const base = {...sc, guard:'clear', applyState:'none', authorised:true, dependency:'dep-1', active:act, source:src, history:[], gate:'d74', image:'ac30cc2eddfd', actualImage:'ac30cc2eddfd', code:'121224M'}
const P = (id, split, cat, exp, x, note='') => { const r = planPass(x); check('passes', id, split, cat, exp, {action:r.action, reason:r.reason ?? null, pass:r.pass ?? null}, note) }
P('fresh-key', 'train', 'positive', {action:'read_stored', reason:null, pass:1}, base)
P('image-mismatch', 'negative', 'attestation', {action:'hold', reason:'image_mismatch', pass:null}, {...base, actualImage:'dc863dfc2a0b'})
P('uncertain-receipt', 'negative', 'duplicate_or_uncertain_receipt', {action:'hold', reason:'reconcile_receipt', pass:null}, {...base, uncertainWrite:true})
P('legacy-old-digest-equal', 'negative', 'previously_successful', {action:'hold', reason:'baseline_only', pass:null}, {...base, legacy:true, previous:'old-schema-digest', legacyEqual:true}, 'PC-09: must seed baseline, not read')
P('legacy-old-digest-unknown', 'negative', 'previously_successful', {action:'hold', reason:'await_comparable_evidence', pass:null}, {...base, legacy:true, previous:'old-schema-digest'}, 'PC-09')
P('legacy-no-digest-equal', 'validation', 'previously_successful', {action:'hold', reason:'baseline_only', pass:null}, {...base, legacy:true, legacyEqual:true})
const h1 = {...base, history:[{...planPass(base), outcome:'no_match'}]}
P('alternate-domestic-view', 'negative', 'domestic_variation', {action:'hold', reason:'no_qualified_draft', pass:null},
  {...h1, alternates:[{...src, view:'domestic', id:'dom', hash:'d1', role:'companion_fee_page'}]}, 'PC-09: a domestic alternate must never be pass 2')
P('alternate-conditional', 'negative', 'conditional_intake', {action:'hold', reason:'no_qualified_draft', pass:null},
  {...h1, alternates:[{...src, id:'alt', hash:'a1', conditional:true}]}, 'PC-09')
P('alternate-protected', 'validation', 'protected', {action:'hold', reason:'no_qualified_draft', pass:null}, {...h1, alternates:[{...src, id:'alt', hash:'a2', protected:true}]})
P('candidate-verify', 'validation', 'previously_successful', {action:'verify_existing_candidate', reason:null, pass:null}, {...base, history:[{...planPass(base), outcome:'candidate'}]})
const w = planWindow([base, {...base}, {...base, key:'00116K/120886C/2027/fees', code:'120886C', source:{...src, key:'00116K/120886C/2027/fees', id:'18c26436-8110-470c-ac38-8f4c9615bdc1', hash:'c0acfce2193d9b0b'}}], 5).map(r => r.reason ?? r.action)
check('passes', 'duplicate-window', 'negative', 'duplicate_or_uncertain_receipt', ['duplicate_key', 'duplicate_key', 'read_stored'], w)

// ---------- 4. bulk.mjs: retained-gain verification ----------
const since = '2026-12-17T12:51:00Z', until = '2026-12-18T07:30:00+11:00'
const B = (id, split, cat, exp, input, note='') => { const r = verifyBulk(input); check('bulk', id, split, cat, exp, exp.counts===null ? {ok:r.ok, counts:null, reasons:r.results.flatMap(x => x.reasons)} : {ok:r.ok, counts:r.counts, reasons:r.results.flatMap(x => x.reasons)}, note) }
const kD = 'mel/031145D/d99febf0/2027/deadline'
B('deadline-first-fill', 'train', 'positive', {ok:true, counts:{firstFills:1, completions:0, corrections:0, published:1, unchanged:0, protected:0, failed:0}, reasons:[]},
  {since, until, expectedKeys:[kD], rows:[{key:kD, code:'031145D', guard:'clear', before:null, canonical:'2027-05-31', website:'2027-05-31', zoho:'2027-05-31', target:'2027-05-31'}],
   receipts:[{id:'r1', key:kD, appliedAt:'2026-12-17T13:30:00Z', before:null, after:'2027-05-31'}]})
const kI = 'uon/098562M/2027/ielts'
B('ielts-band-completion', 'validation', 'positive', {ok:true, counts:{firstFills:0, completions:1, corrections:0, published:1, unchanged:0, protected:0, failed:0}, reasons:[]},
  {since, until, expectedKeys:[kI], rows:[{key:kI, code:'098562M', guard:'clear', before:{overall:7, reading:null, writing:null, speaking:null, listening:null},
   canonical:{overall:7, reading:7, writing:7, speaking:7, listening:7}, website:{overall:7, reading:7, writing:7, speaking:7, listening:7}, zoho:{overall:7, reading:7, writing:7, speaking:7, listening:7},
   target:{overall:7, reading:7, writing:7, speaking:7, listening:7}}],
   receipts:[{id:'376590', key:kI, appliedAt:'2026-12-17T13:30:00Z', before:{overall:7, reading:null, writing:null, speaking:null, listening:null}, after:{overall:7, reading:7, writing:7, speaking:7, listening:7}}]}, 'counted as a completion, not a first fill')
const kX = 'uon/106657M/2027/ielts'
B('ielts-exclusion', 'validation', 'protected', {ok:true, counts:{firstFills:0, completions:0, corrections:0, published:0, unchanged:0, protected:1, failed:0}, reasons:[]},
  {since, until, expectedKeys:[kX], rows:[{key:kX, code:'106657M', guard:'held', before:{overall:7}, canonical:{overall:7}, website:{overall:7}, zoho:{overall:7}}], receipts:[]})
const kN = 'mel/069663B/2027/fees'
B('manifest-key-without-target', 'negative', 'missing_target', {ok:false, counts:null, reasons:['target_required']},
  {since, until, expectedKeys:[kN], rows:[{key:kN, code:'069663B', guard:'clear', before:null, canonical:null, website:null, zoho:null}], receipts:[]}, 'PC-09: every manifest key needs a target or explicit disposition')
const kL = 'uon/098563K/2027/ielts'
B('lost-component', 'negative', 'loss', {ok:false, counts:null, reasons:['component_lost']},
  {since, until, expectedKeys:[kL], rows:[{key:kL, code:'098563K', guard:'clear', before:{overall:7, listening:7}, canonical:{overall:7, listening:null}, website:{overall:7, listening:null}, zoho:{overall:7, listening:null}}],
   receipts:[{id:'r9', key:kL, appliedAt:'2026-12-17T13:30:00Z', before:{overall:7, listening:7}, after:{overall:7, listening:null}}]}, 'PC-09: a lost band is a loss, not a correction')
B('ledger-recheck-not-a-gain', 'negative', 'duplicate_or_uncertain_receipt', {ok:false, counts:null, reasons:['missing_receipt']},
  {since, until, expectedKeys:['uq/08574415/link'], rows:[{key:'uq/08574415/link', code:'x', guard:'clear', before:null, canonical:'u', website:'u', zoho:'u', target:'u'}],
   receipts:[{id:'275264', key:'uq/08574415/link', appliedAt:'2026-09-01T00:00:00Z', before:null, after:'u'}]}, 'receipt time, never ledger re-check time')
B('wrong-intake-target', 'negative', 'incorrect_identity', {ok:false, counts:null, reasons:['target_mismatch']},
  {since, until, expectedKeys:[kD], rows:[{key:kD, code:'031145D', guard:'clear', before:null, canonical:'2027-01-02', website:'2027-01-02', zoho:'2027-01-02', target:'2027-05-31'}],
   receipts:[{id:'r2', key:kD, appliedAt:'2026-12-17T13:30:00Z', before:null, after:'2027-01-02'}]})

// ---------- 5. templates.mjs: hint only ----------
const tFee = recogniseTemplate({provider:'00116K', role:'companion_fee_page', view:'international', year:2027, text:block('749d1f09')})
check('templates', 'scope-required', 'negative', 'missing_target', 'missing_scope', recogniseTemplate({text:'x'}).reason)
check('templates', 'hint-only', 'validation', 'positive', 'hint_only', tFee.mode)

// counts by module and split; only real "pass" mismatches are defects or expected PC-09 findings
const out = {}
for (const r of results) { const k = `${r.module}`; out[k] ??= {cases:0, pass:0, fail:[]}; out[k].cases++; r.pass ? out[k].pass++ : out[k].fail.push(r.id) }
fs.writeFileSync('results.json', JSON.stringify(results, null, 1))
fs.writeFileSync('panels.json', JSON.stringify({panel:PANEL, reader:'Pilot a7767eca d74-proof.ts scopedDeadlineRows', modules:'admin b17f2a9 (#3519)',
  repair_cases:repairCases.map(({text,...c}) => ({...c, text_chars:text.length})), splits:{train:results.filter(r=>r.split==='train').length, validation:results.filter(r=>r.split==='validation').length, negative:results.filter(r=>r.split==='negative').length}}, null, 1))
console.log(JSON.stringify(out, null, 1))
