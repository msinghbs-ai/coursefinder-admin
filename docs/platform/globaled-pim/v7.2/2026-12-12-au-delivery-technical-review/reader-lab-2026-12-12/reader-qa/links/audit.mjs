// Pure QA. No network or database client. Never emits a mutation.
const normal = s => String(s || '').toLowerCase().replace(/[^a-z0-9]/g, '');
const code = s => String(s || '').trim().toUpperCase();
const codes = arr => [...new Set(arr.map(code))];

function urlIssue(raw, cfg) {
  let u;
  try { u = new URL(raw); } catch { return 'invalid_url'; }
  if (u.protocol !== 'https:' || u.username || u.password || u.port ||
      !cfg.hosts.includes(u.hostname)) return 'outside_provider';
  if (cfg.domestic.test(u.search) || [...u.searchParams].some(([k,v]) =>
       cfg.domestic.test('?' + k + '=' + v))) return 'domestic_view';
  if (!cfg.routes.some(p => p.test(u.pathname))) return 'non_course_path';
  return null;
}

export function audit(pages, catalogue, cfg) {
  const byCode = new Map(), byTitle = new Map(), byUrl = new Map();
  function index(m, k, row) {
    if (!k) return;
    if (!m.has(k)) m.set(k, []);
    m.get(k).push(row);
  }
  for (const c of catalogue) {
    index(byCode,code(c.code),c);
    index(byTitle,normal(c.title),c);
    index(byUrl,c.official,c);
  }
  return pages.map(p => {
    const redirect = !!p.redirect || p.requested !== p.final_url;
    const result = (status, extra = {}) => ({
      status, evidence_id:p.evidence_id, requested:p.requested, final_url:p.final_url,
      via:p.via, redirect, ...extra
    });
    if (p.page_status != null && !/^2\d\d$/.test(String(p.page_status))) return result('http_refusal');
    const urlHold = urlIssue(p.requested,cfg) || urlIssue(p.final_url,cfg);
    if (urlHold) return result(urlHold);
    if (p.source_url !== p.final_url || (p.redirect && p.redirect !== p.final_url))
      return result('source_mismatch');
    if (!p.evidence_id || !/^[0-9a-f]{64}$/i.test(p.content_hash || '') ||
        p.content_hash !== p.page_sha) return result('invalid_hash');
    if (!p.read_sha || p.content_hash !== p.read_sha) return result('no_matching_read');
    if (String(p.truncated) !== 'false') return result('incomplete_read');
    if (!normal(p.title) || cfg.rejectTitle.test(p.title)) return result('invalid_title');
    const labels = codes(p.labels || []);
    const extracted = codes((p.parsed_codes || []).filter(x => (x.kind ?? 'cricos') === 'cricos').map(x=>x.code));
    if (labels.length > 1 || extracted.length > 1) return result('multiple_codes');
    if (!labels.length && !extracted.length) {
      const matches = byTitle.get(normal(p.title)) || [];
      return matches.length === 1 && !matches[0].official
        ? result('title_lead_only',{code:matches[0].code}) : result('no_code');
    }
    const k = labels[0];
    if (!/^[0-9]{6}[A-Z0-9]$/.test(k || '') || extracted[0] !== k)
      return result('check_code_extraction');
    const owners = byCode.get(k) || [];
    const refs = byUrl.get(p.final_url) || [];
    const conflict = refs.filter(c => code(c.code)!==k).map(c=>c.code);
    if (conflict.length) return result('link_collision',{code:k,other:conflict});
    if (!owners.length) return result('outside_cohort',{code:k});
    const c = owners[0];
    const verdict = status => result(status,{code:k,programs:p.programs || []});
    if (owners.length !== 1 || c.owners !== 1 || !c.registered) return verdict('registration_hold');
    if (c.locked !== false || c.pending !== false) return verdict('governance_hold');
    if (redirect) return verdict('redirect_review');
    if (c.official === p.final_url) return verdict('same_link_code');
    if (c.official) return verdict('alternate_url');
    if (normal(c.title) !== normal(p.title)) return verdict('title_review');
    return verdict('candidate_review');
  });
}
