import test from 'node:test';
import assert from 'node:assert/strict';
import { review, replay } from './reader.mjs';

const source = 'https://www.csu.edu.au/scholarships/scholarships-grants/find-scholarship/foundation/test';
const row = {scholarship_id:'a', provider_id:'f34fae5e-b5b9-4c82-a6ca-44bf0803020e',
  name:'Test', title:'Test - Scholarships', source_url:source, artifact_url:source,
  evidence_id:'e', linked_evidence_id:'e', artifact_hash:'1'.repeat(64), result_hash:'1'.repeat(64),
  truncated:false, reader_build:'qa', read_status:'read', round_state:'open', publication_status:'published',
  body:['Test - Scholarships','Test','Applications open','Closes: 11:59pm 3 Feb 2027',
    'Available to :','Continuing Students','Value: $1,000','Duration: One year','Foundation Scholarship',
    'Biography mentions unrelated course','Eligibility','Things you need to know','Guidelines','FAQ',
    'How to Apply','Who can apply','To be eligible you must be:', 'studying on campus','not an exchange student',
    'Guidelines for Charles Sturt University Foundation Trust','Trust introduction','Who can apply',
    'Any international students'].join('\n')};

test('only award-specific lines and original positions survive', () => {
  const out = review(row);
  assert.deepEqual(out.conditions,[{line:18,text:'studying on campus'},{line:19,text:'not an exchange student'}]);
  assert.equal(out.admissible,false);
  assert.equal(out.displayed_value.text,'Value: $1,000');
});

test('generic section, reordered headings and ambiguous boundaries fail closed', () => {
  for (const [a,b] of [['Guidelines for Charles','Updated guidelines for Charles'],['Who can apply',''],
    ['FAQ','FAQ\nEligibility'], ['Who can apply','Who can apply\nWho can apply'],
    ['studying on campus','Any international students'], ['Applications open','Applications closed']]) {
    assert.equal(review({...row,body:row.body.replace(a,b)}).conditions,undefined);
  }
});

test('conditions variant never falls through to generic Who can apply', () => {
  const out = review({...row,body:row.body.replace('Who can apply','Eligibility\nCONDITIONS:')});
  assert.equal(out.reason,'ALTERNATE_CONDITIONS_TEMPLATE');
  assert.equal(out.conditions,undefined);
});

test('binding drift, no prepared text and duplicate IDs', () => {
  for (const change of [{title:'Other'}, {artifact_url:source+'/wrong'}, {reader_build:null},
    {truncated:true},{linked_evidence_id:'x'},{result_hash:'2'.repeat(64)}, {provider_id:'other'}])
    assert.equal(review({...row,...change}).conditions,undefined);
  assert.equal(replay([{...row,body:null}]).counts.NEED_LINKED_TEXT,1);
  assert.throws(() => replay([row,row]));
});

test('alternate evidence ID requires opt-in, same source URL and hash', () => {
  const other = {...row,linked_evidence_id:'b',linked_url:source, linked_hash:row.artifact_hash};
  const opts = {sameContent:true};
  assert.equal(review(other).reason,'RECHECK_PROOF');
  assert.equal(review(other,opts).binding,'OTHER_ID_SAME_URL_AND_HASH');
  assert.equal(review({...other,linked_url:'other'},opts).reason,'RECHECK_PROOF');
  assert.equal(review({...other,linked_hash:'0'.repeat(64)},opts).reason,'RECHECK_PROOF');
});

test('two cohort deadlines stay separate, embedded video is held', () => {
  const body = row.body.replace(/Closes:[\s\S]*?Continuing Students/,
    'Applications will close at:\n11:59pm 3 Feb 2027 for Commencing Students\n11:59pm 5 Feb 2027 for Continuing Students');
  assert.equal(review({...row,body}).round_header[2].text,'11:59pm 5 Feb 2027 for Continuing Students');
  assert.equal(review({...row,body:body.replace('studying on campus','YouTube')}).reason,'EMBEDDED_MEDIA');
});
