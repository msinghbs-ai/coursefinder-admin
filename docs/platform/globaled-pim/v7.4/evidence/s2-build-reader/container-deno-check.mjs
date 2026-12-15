// S2-Build-Reader, 16 Dec 2026. The container's own file set on its own Deno version and permission flags, called over HTTP, against the same modules in Node. Synthetic pages.
// Run: node container-deno-check.mjs <checkout> <deno 2.1.4 binary>. The image itself is not built (no Docker service here).
import { spawn, execFileSync } from 'node:child_process'; import fs from 'node:fs'; import path from 'node:path'; import zlib from 'node:zlib'; import crypto from 'node:crypto'; import { pathToFileURL } from 'node:url'
const root = path.resolve(process.argv[2]), deno = process.argv[3], app = fs.mkdtempSync('/tmp/ss-app-'); fs.mkdirSync(app + '/reader')
const docker = fs.readFileSync(root + '/cloudflare/reader-burst/container/Dockerfile', 'utf8')
for (const f of new Set(docker.match(/supabase\/functions\/coverage-sweep\/[\w-]+\.ts/g))) fs.copyFileSync(path.join(root, f), app + '/reader/' + path.basename(f))
fs.copyFileSync(root + '/cloudflare/reader-burst/container/server.ts', app + '/server.ts')
execFileSync(deno, ['cache', '--allow-import', 'server.ts'], { cwd: app, stdio: 'ignore' })
const cmd = JSON.parse(/CMD (\[.*\])/.exec(docker)[1]).map((x) => x.replace('=/app', '=' + app)); const p = spawn(deno, cmd, { cwd: app, stdio: 'ignore', detached: true })
const ok = (n, v) => { console.log(v ? 'ok   ' : 'FAIL ', n); if (!v) process.exitCode = 1 }, base = 'http://127.0.0.1:8080'
try {
  let died = false; p.on('exit', () => { died = true })  // a server left from an earlier run would answer in this one's place
  let up = false; for (let i = 0; i < 60 && !up; i++) { await new Promise((r) => setTimeout(r, 250)); up = await fetch(base + '/health').then((r) => r.ok, () => false) } ok('the server starts with only cached files', up && !died)
  const d = pathToFileURL(root + '/supabase/functions/coverage-sweep/').href, od = await import(d + 'ondemand.ts'), tc = await import(d + 'typed-candidates.ts'), { PAGES, DATED, RULES, FEE, page } = await import(pathToFileURL(root + '/tests/fixtures/reader-typed-candidates/cases.mjs').href)
  const m = { ...DATED, patterns: { ...DATED.patterns, fee: FEE('{year}') }, fee: { period: 'annual' } }, context = { provider_id: 'p', evidence_role: 'course_page', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b' }
  const call = async (html, typed) => { const raw = Buffer.from(html), sha = crypto.createHash('sha256').update(raw).digest('hex'), t0 = performance.now(), r = await fetch(base + '/fields-v1', { method: 'POST', headers: { 'content-type': 'application/json', 'x-ss-request-id': 'ev-1', 'x-ss-source-sha256': sha }, body: JSON.stringify({ mapping: m, fee_year: 2027, capture: zlib.gzipSync(raw).toString('base64'), ...(typed ? { typed } : {}) }) }); return { sha, status: r.status, j: await r.json(), ms: performance.now() - t0 } }
  const norm = (x) => JSON.stringify(x); let same = 0, n = 0, plain = 0
  for (const html of Object.values(PAGES)) { n++; const a = await call(html, { context, rules: RULES }), b = await call(html), text = od.plainText(html)
    const want = tc.typedCandidates(od.readFields(text, m, 2027, null, html), m, { ...context, url: null, source_sha256: a.sha, evidence_id: 'ev-1', target_year: 2027 }, RULES, { text, raw: html }), { typed_candidates, ...rest } = a.j
    same += norm(typed_candidates) === norm(want); plain += norm(rest) === norm(b.j) && b.j.typed_candidates === undefined }
  ok(`typed records equal the Node run on ${same} of ${n} pages`, same === n); ok(`without typed settings the reading is unchanged on ${plain} of ${n} pages`, plain === n)
  const bad = await call(PAGES.mixed, { context, rules: { ...RULES, audience_patterns: ['international=(?<broken'] } }); ok('a broken rule holds every record and the reading still returns', bad.status === 200 && bad.j.typed_candidates.length > 0 && bad.j.typed_candidates.every((c) => c.disposition === 'hold'))
  const row = '<tr><td>International classes start</td><td>1 March 2027</td></tr>', filler = '<p>International students study on campus with support from staff.</p>'
  for (const [name, html] of [['2 MB page, 300 dates', page(filler.repeat(28000) + `<table><tr><th>Item</th><th>Date</th></tr>${Array.from({ length: 300 }, (_, i) => row.replace('1 March', `${1 + i % 28} ${['March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December', 'January'][Math.floor(i / 28)]}`)).join('')}</table>`)], ['one date printed 5,000 times', page(row.replace(/<\/?t[dr]>/g, ' ').repeat(5000))]]) {
    const a = await call(html, { context, rules: RULES }), b = await call(html); console.log(`time  ${name}: ${Math.round(b.ms)} ms without typed records, ${Math.round(a.ms)} ms with ${a.j.typed_candidates?.length} (${html.length >> 10} KB)`) }
} finally { try { process.kill(-p.pid) } catch {} fs.rmSync(app, { recursive: true, force: true }) }
