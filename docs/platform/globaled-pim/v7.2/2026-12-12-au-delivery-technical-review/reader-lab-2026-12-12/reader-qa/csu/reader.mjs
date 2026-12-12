// Offline QA for CSU Foundation Trust pages. Never proposes course IDs.
const provider = 'f34fae5e-b5b9-4c82-a6ca-44bf0803020e';
const prefix = 'https://www.csu.edu.au/scholarships/scholarships-grants/find-scholarship/foundation/';
const endMarker = 'Guidelines for Charles Sturt University Foundation Trust';
const start = ['Eligibility','Things you need to know','Guidelines','FAQ','How to Apply',
  'Who can apply','To be eligible you must be:'];

export function review(row, { sameContent = false } = {}) {
  const result = { id: row.scholarship_id, name: row.name, review_only: true,
    admissible: false, linked_evidence_id: row.linked_evidence_id };
  const stop = reason => ({...result, reason});
  if (row.provider_id !== provider || row.round_state !== 'open' || row.publication_status !== 'published')
    return stop('RECHECK_RECORD');
  if (!row.body) return stop('NEED_LINKED_TEXT');
  const direct = row.linked_evidence_id === row.evidence_id;
  const same = sameContent && row.linked_hash === row.artifact_hash && row.linked_url === row.source_url;
  if (!row.evidence_id || !row.linked_evidence_id || (!direct && !same) || row.truncated !== false ||
      !row.reader_build || !/^[0-9a-f]{64}$/.test(row.artifact_hash) ||
      row.artifact_hash !== row.result_hash || row.read_status !== 'read')
    return stop('RECHECK_PROOF');
  if (!row.source_url?.startsWith(prefix) || row.source_url !== row.artifact_url ||
      !row.name || row.title !== row.name + ' - Scholarships')
    return stop('RECHECK_IDENTITY');

  result.text_evidence_id = row.evidence_id;
  result.binding = direct ? 'LINKED' : 'OTHER_ID_SAME_URL_AND_HASH';
  const lines = row.body.split(/\r?\n/).map(s => s.trim());
  const count = s => lines.filter(x => x === s).length;
  const head = lines.indexOf(row.name);
  const split = lines[head+2] === 'Applications will close at:' &&
    /^\d+:\d+(?:am|pm) \d+ [A-Z][a-z]{2} \d{4} for Commencing Students$/.test(lines[head+3]) &&
    /^\d+:\d+(?:am|pm) \d+ [A-Z][a-z]{2} \d{4} for Continuing Students$/.test(lines[head+4]);
  const single = /^Closes: \d+:\d+(?:am|pm) \d+ [A-Z][a-z]{2} \d{4}$/.test(lines[head+2]) &&
    lines[head+3] === 'Available to :' &&
    /^(?:Continuing Students|Commencing Students(?:; Continuing Students)?)(?: only)?$/.test(lines[head+4]);
  if (lines[0] !== row.title || count(row.name) !== 1 || head < 1 ||
      lines[head + 1] !== 'Applications open' || !(split || single) ||
      !/^Value: \$[\d,]+$/.test(lines[head+5]) || !/^Duration: .+/.test(lines[head+6]) ||
      lines[head+7] !== 'Foundation Scholarship') return stop('RECHECK_HEADER');

  const pos = lines.indexOf('Eligibility');
  const end = lines.indexOf(endMarker);
  if (count(endMarker) !== 1 || pos <= head + 7 || end <= pos ||
      lines[end + 2] !== 'Who can apply') return stop('RECHECK_BOUNDARY');
  if (count('Eligibility') === 2 && count('Who can apply') === 1 &&
      lines.slice(pos,end).includes('CONDITIONS:')) return stop('ALTERNATE_CONDITIONS_TEMPLATE');
  if (count('Eligibility') !== 1 || count('Who can apply') !== 2 ||
      count(start.at(-1)) !== 1 || !start.every((s,i) => lines[pos+i] === s))
    return stop('RECHECK_TEMPLATE');
  const first = pos + start.length;
  const block = lines.slice(first,end);
  if (block.some(x => /YouTube|Tap to unmute|^Watch on$/i.test(x))) return stop('EMBEDDED_MEDIA');
  if (block.length < 2 || block.length > 40 ||
      block.some(x => !x || /^(?:Guidelines|Who can|Any Australian\/New Zealand|Any international students|The Charles Sturt University Foundation Trust)/i.test(x)))
    return stop('RECHECK_BLOCK');
  const quote = (text, index) => ({line:index+1, text});
  return {...result, reason:'REVIEW_CONDITIONS', source_url:row.source_url,
    sha256:row.artifact_hash, reader_build:row.reader_build, captured_at:row.captured_at,
    round_header:[2,3,4].map(i => quote(lines[head+i],head+i)),
    displayed_value:quote(lines[head+5],head+5), duration:quote(lines[head+6],head+6),
    conditions:block.map((text,i) => quote(text,first+i))};
}

export function replay(input, options) {
  if (!Array.isArray(input) || input.some(x => !x.scholarship_id) ||
      new Set(input.map(x => x.scholarship_id)).size !== input.length)
    throw new Error('Expected one row per award');
  const results = input.map(row => review(row,options));
  const counts = {};
  for (const x of results) counts[x.reason] = (counts[x.reason] || 0) + 1;
  return {scanned:input.length, counts, results};
}
