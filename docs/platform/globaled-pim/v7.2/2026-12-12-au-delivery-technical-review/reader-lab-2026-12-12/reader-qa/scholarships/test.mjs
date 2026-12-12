import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { review } from './reader.mjs';

const cfg = JSON.parse(readFileSync(new URL('./unsw.json', import.meta.url)));
const synthetic = { id: 's', name: 'Sample Grant', provider_id: 'u', url: 'https://example.org/award',
  title: 'Grant', sha256: 'a'.repeat(64), read_status: 'name_mismatch', gate: 'CHECK_SCOPE',
  fields: { identity: '^Sample Grant$', deadline: '^Close (.+)$', eligibility: '^Requires a project$' },
  labels: { deadline: ['close_date'] } };
const base = { scholarship_id: 's', provider_id: 'u', source_url: synthetic.url, name: synthetic.name,
  title: 'Grant', read_status: 'name_mismatch', publication_status: 'published', mappings: 0, round_state: 'no_dates',
  evidence_id: 'a', linked_evidence_id: 'a', artifact_hash: synthetic.sha256, result_hash: synthetic.sha256,
  truncated: false, reader_build: 'x', body: 'Sample Grant\nClose 1 July 2026\nRequires a project' };
const run = (edit = {}, day = '2026-12-12') => review({ ...base, ...edit }, [synthetic], day);

test('past round only, line-level evidence, no automatic publication', () => {
  const r = run();
  assert.equal(r.reason, 'PAST_STATED_DEADLINE_CHECK_NEW_ROUND');
  assert.equal(r.admissible, false);
  assert.equal(r.proof.eligibility.line, 3);
  assert.equal(run({}, '2026-07-01').reason, 'CHECK_SCOPE');
});
test('duplicates and ambiguous pages fail closed', () => {
  assert.equal(run({body: base.body + '\nClose 1 July 2027'}).reason, 'RECHECK_deadline');
  assert.equal(run({body: base.body.split('\n')[0]}).reason, 'RECHECK_deadline');
  assert.equal(run({body: 'Related awards\n' + base.body.replace('Sample Grant', 'Other Grant')}).reason, 'RECHECK_identity');
});
test('source, provider, binding, hash, round, status, mapping and truncation checks', () => {
  for (const edit of [{source_url:'https://example.org/other'}, {name:'Other'}, {provider_id:'other'},
    {evidence_id:'b'}, {artifact_hash:'c'.repeat(64)}, {result_hash:'b'.repeat(64)}, {reader_build:null},
    {round_state:'closed_round'}, {mappings:1}, {publication_status:'withdrawn'}, {truncated:true}]) {
    const r = run(edit);
    assert.equal(r.admissible, false);
    assert.equal(r.proof, undefined);
  }
});
test('all four pinned profiles require identity and scope, reject unrelated evidence', () => {
  assert.equal(cfg.length, 4);
  assert.equal(new Set(cfg.map(x=>x.id)).size, 4);
  for (const p of cfg) {
    assert.ok(p.fields.identity && Object.keys(p.fields).length >= 4);
    for (const re of Object.values(p.fields)) assert.ok(!new RegExp(re).test('Apply now'));
    assert.equal(review(base, [p], '2026-12-12').reason, 'OUTSIDE_PROFILE');
  }
});
