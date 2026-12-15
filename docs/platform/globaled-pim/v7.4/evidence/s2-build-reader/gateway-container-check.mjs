// S2-Build-Reader, 15 Dec 2026 (23:45 wake): the real gateway readItem() calling the real container /fields-v1 handler, in Node. No network: the stored copy, the port and
// the PDF library are stand-ins; the container image is not built. Run: node gateway-container-check.mjs <checkout> <folder holding esbuild's node_modules>
import path from 'node:path'; import zlib from 'node:zlib'; import crypto from 'node:crypto'; import { pathToFileURL } from 'node:url'
const root = path.resolve(process.argv[2]); const { build } = await import(pathToFileURL(path.resolve(process.argv[3]) + '/node_modules/esbuild/lib/main.js').href)
const b = (entry, out, plugins) => build({ entryPoints: [entry], bundle: true, format: 'esm', platform: 'node', outfile: out, logLevel: 'error', plugins: [{ name: 'x', setup: plugins }] })
await b(root + '/cloudflare/reader-burst/container/server.ts', '/tmp/e2e-server.mjs', (x) => { x.onResolve({ filter: /^\.\/reader\// }, (a) => ({ path: path.join(root, 'supabase/functions/coverage-sweep', a.path.slice(9)) })); x.onResolve({ filter: /^npm:/ }, (a) => ({ path: a.path, namespace: 's' })); x.onLoad({ filter: /.*/, namespace: 's' }, () => ({ contents: 'export const getDocumentProxy=()=>{throw new Error("stub")}, getResolvedPDFJS=getDocumentProxy' })) })
await b(root + '/cloudflare/reader-burst/src/index.ts', '/tmp/e2e-gateway.mjs', (x) => { x.onResolve({ filter: /^cloudflare:workers$/ }, (a) => ({ path: a.path, namespace: 'c' })); x.onLoad({ filter: /.*/, namespace: 'c' }, () => ({ contents: 'export class DurableObject { constructor(c,e){this.ctx=c;this.env=e} }' })) })
let h; globalThis.Deno = { serve: (_o, f) => { h = f } }; await import('/tmp/e2e-server.mjs'); const { ReaderContainer } = await import('/tmp/e2e-gateway.mjs')
const { PAGES, DATED, RULES, FEE } = await import(pathToFileURL(root + '/tests/fixtures/reader-typed-candidates/cases.mjs').href)
const raw = zlib.gzipSync(Buffer.from(PAGES.mixed)), sha = crypto.createHash('sha256').update(Buffer.from(PAGES.mixed)).digest('hex'), sent = []
globalThis.fetch = async () => new Response(raw)
const gw = Object.create(ReaderContainer.prototype); gw.env = { READER_BUILD: 'build-real', MAX_PAGES: '9', MAX_BODY_BYTES: '9999999' }; gw.ctx = { container: { running: true, getTcpPort: () => ({ fetch: (u, i) => { sent.push(JSON.parse(i.body)); return h(new Request(u, i)) } }) } }
gw.ready = async () => {}  // starting the real container is not part of this check
const m = { ...DATED, patterns: { ...DATED.patterns, fee: FEE('{year}') }, fee: { period: 'annual' } }, forged = { provider_id: 'FORGED', evidence_id: 'FORGED', reader_build: 'FORGED', source_sha256: 'FORGED', evidence_role: 'course_page', mapping_id: 'map-1', mapping_version: 3, mapping_digest: 'dig' }
const settings = { fee_year: 2027, mappings: { A: m, B: m }, typed: { A: { context: forged, rules: RULES } } }, item = (p) => ({ evidence_id: 'ev-' + p, provider_id: p, sha256: sha, url: 'https://storage.invalid/x', page_url: 'https://example.org/c' })
const ok = (n, v) => console.log(v ? 'ok   ' : 'FAIL ', n)
const a = await gw.readItem({ route: 'fields_v1', settings }, item('A')), z = await gw.readItem({ route: 'fields_v1', settings }, item('B')), plain = await gw.readItem({ route: 'fields_v1', settings: { ...settings, typed: undefined } }, item('A'))
const t = a.output?.typed_candidates ?? []
ok('both items read', a.status === 'ok' && z.status === 'ok'); ok('university A, with typed settings, gets records: ' + t.length, t.length > 0)
ok('university B, without them, gets none, and none is sent', z.output.typed_candidates === undefined && sent[1].typed === undefined)
ok('evidence, university, build and hash are the gateway\'s and the container\'s own', t.every((c) => c.evidence.evidence_id === 'ev-A' && c.identity.provider_id === 'A' && c.reader.build === 'build-real' && c.evidence.source_sha256 === sha))
const { typed_candidates, ...rest } = a.output; ok('the reading beside the records is unchanged', JSON.stringify(rest) === JSON.stringify(plain.output))
const cal = await gw.readItem({ route: 'reparse', settings }, item('A')); ok('another route never sends typed settings', sent.at(-1).typed === undefined)
const noCtx = await gw.readItem({ route: 'fields_v1', settings: { ...settings, typed: { A: { rules: RULES } } } }, item('A')); ok('no mapping details: every record held as lineage_missing', noCtx.output.typed_candidates.every((c) => c.disposition === 'hold' && c.holds.includes('lineage_missing')))
console.log(t.map((c) => `${c.field} ${c.value.amount ?? c.value.date} ${c.disposition} ${c.holds}`).join('\n'))
