// Offline review only. Uses a trusted local profile, no user-supplied expressions.
export function review(row, profiles, asOf) {
  const result = { scholarship_id: row.scholarship_id, review_only: true, admissible: false };
  const stop = reason => ({ ...result, reason });
  const cfg = profiles.find(x => x.id === row.scholarship_id);
  if (!cfg) return stop('OUTSIDE_PROFILE');
  if (row.provider_id !== cfg.provider_id || row.source_url !== cfg.url ||
      row.name !== cfg.name || row.title !== cfg.title || row.read_status !== cfg.read_status)
    return stop('IDENTITY_DRIFT');
  if (row.publication_status !== 'published' || row.mappings !== 0 || row.round_state !== 'no_dates')
    return stop('STATUS_DRIFT');
  if (!row.evidence_id || row.evidence_id !== row.linked_evidence_id ||
      !/^[a-f0-9]{64}$/.test(row.artifact_hash) || row.artifact_hash !== row.result_hash ||
      row.artifact_hash !== cfg.sha256 || row.truncated !== false || !row.body?.trim() || !row.reader_build)
    return stop('EVIDENCE_DRIFT');

  const proof = {}, facts = {};
  const lines = row.body.split(/\r?\n/);
  for (const [field, pattern] of Object.entries(cfg.fields)) {
    const re = new RegExp(pattern, 'u');
    const hits = lines.map((line, index) => ({ match: line.trim().match(re), index }))
      .filter(x => x.match);
    if (hits.length !== 1) return stop('RECHECK_' + field);
    const { match, index } = hits[0];
    proof[field] = { line: index + 1, text: lines[index].trim() };
    const labels = cfg.labels[field] ?? [];
    if (match.length !== labels.length + 1) return stop('BAD_PROFILE');
    labels.forEach((key, i) => { facts[key] = match[i + 1]; });
  }
  let reason = cfg.gate;
  if (facts.close_date) {
    const close = Date.parse(facts.close_date + ' UTC');
    const day = Date.parse(asOf + 'T00:00:00Z');
    if (!Number.isFinite(close) || !Number.isFinite(day)) return stop('DATE_UNPROVED');
    if (close < day) reason = 'PAST_STATED_DEADLINE_CHECK_NEW_ROUND';
  }
  return { ...result, reason, name: row.name, source_url: row.source_url,
    read_status: row.read_status, evidence_id: row.evidence_id, sha256: row.artifact_hash,
    reader_build: row.reader_build, captured_at: row.captured_at, facts, proof };
}
