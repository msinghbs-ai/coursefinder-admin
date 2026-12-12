import { readFileSync } from 'node:fs';
import { audit } from './audit.mjs';
import profile from './unsw-profile.mjs';
const {pages,catalogue} = JSON.parse(readFileSync(0,'utf8').replace(/^\uFEFF/,''));
const rows = audit(pages,catalogue,profile);
const counts = {};
for (const x of rows) counts[x.status]=(counts[x.status]||0)+1;
const gaps = new Set(catalogue.filter(c=>!c.official).map(c=>c.code));
const labelled = pages.filter(p=>p.labels?.length);
const coverage = {
  firecrawl:pages.filter(p=>p.via?.startsWith('firecrawl_')).length,
  lackingRead:pages.filter(p=>!p.read_sha || p.read_sha!==p.content_hash).length,
  truncated:pages.filter(p=>String(p.truncated)==='true').length,
  labelled:labelled.length,
  withProgram:labelled.filter(p=>p.programs?.length).length,
  missingCodesFound:[...new Set(labelled.flatMap(p=>p.labels).filter(k=>gaps.has(k)))].sort(),
  collisionUrls:new Set(rows.filter(r=>r.status==='link_collision').map(r=>r.final_url)).size
};
const unique = status => new Set(rows.filter(r => r.status===status).map(r=>r.code)).size;
console.log(JSON.stringify({pages:pages.length, courses:catalogue.length,
  missing:catalogue.filter(c=>!c.official).length, coverage, counts,
  matchedCourses:unique('same_link_code'), candidateCourses:unique('candidate_review'),
  titleLeads:unique('title_lead_only'), redirects:rows.filter(r=>r.redirect).length,
  collisions:[...new Set(rows.flatMap(r=>r.other||[]))].sort(),
  ...(process.argv.includes('--detail') ? {rows} : {})},null,2));
