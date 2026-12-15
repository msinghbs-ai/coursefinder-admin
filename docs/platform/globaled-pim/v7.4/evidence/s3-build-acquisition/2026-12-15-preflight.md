# PC-V74-PARALLEL-01 — Engine-V74-DeclaredViewAcquisition offline preflight
15 Dec 2026 · S3-Build-Acquisition · preparation only; no Pilot edits, SQL, production or network acquisition.

## Proven inputs
- Pilot main [9d7b9903](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d).
- Admin snapshot [45fc727a](https://github.com/msinghbs-ai/coursefinder-admin/commit/45fc727a6e1c351e6a4e0e269cdc4b9d8087825d), existing S2-Calendar and S2-Reader CSVs (blob 1af2750b316323a487794a89e603de529fd7f293 and 777b28efbf4c01563d4ac9dfa737b34a6bde4553), shared declared-view-check.py (blob 0c2699e6cf1074abb8ed0df62740051dc65e10b8, md5 6afc9427ecf19596890e8fbec95f941b), and S1-Build export part 1. The provider module versions reported are Griffith fees/intakes 15; Wollongong fees 26/intakes 27; La Trobe fees 16/intakes 19. State labels alone are not active module pointers.
- First failure: declared_view_url_v1 returns null for data_path containing {any}, while page_view_buildable_v1 accepts that template. Existing page_view_data_path_rx_v1 can match the actual stored path without guessing the unknown segment. Security.page_copy_rank_v1 can rank view-shaped addresses but presence alone does not prove the correct module, year, course, audience or content hash.

## Bounded export analysis
All rows for each of these three providers from two non-overlapping export CSVs, not current live cohort or verified new admissions.

| Provider | Distinct courses | Distinct sampled link URLs | Distinct observed source URLs (after known link-fault exclusions) | Distinct hypothetically prepared query targets | Observed declared URL with evidence ID | Exact URL reuse candidate | Declared URL with recorded international=true |
|---|---:|---:|---:|---:|---:|---:|---:|
| La Trobe | 123 | 117 | 128 | 0 | 17 | 17 (matching stored 2027 data-path candidate) | 16 |
| Griffith | 54 | 53 | 58 | 52 | 4 | 2 | 2 |
| Wollongong | 57 | 30 | 30 | 29 | 11 | 0 | 2 |

The query-target model normalises query order/encoding and fills the year in the fixture only. It may undercount actual equivalent stored URLs because exact-string comparison is conservative. URLs with wrong year, duplicate contradictory parameters, unproven audience or identity are not safe cache hits. The source exports don't supply all pins or hashes. Actual cache hits: **unknown**; observed candidate count is not actual reuse or an admission. Do not interpret gaps between row counts as missing captures. Live estimate is unknown given effective read-order, provider cap, dedup, cache/identity and budget reserve. Offline actual cost 0 Firecrawl credits / US$0; future stored-only reuse also requires no capture credits; no future paid call is approved. The 81 hypothetical query targets are not a recapture shortlist. First later decision should be no more than one independently verified stored candidate per provider, read only under separately governed authorisation; any capture remains held. No global switch.

## Shared regression results
- Wollongong, on S2-Reader CSV excluding legacy binding 094206G: 37/37 query links pass, 31/31 known negative copies rejected.
- Griffith, on S2-Calendar CSV: initial 0/1 query links (049312B domestic); all 50/50 negative copies rejected. Exclude the confirmed binding defect only, rerun with synthetic bare and domestic URLs: 52/52 negatives, no bound positive query link in this snapshot; positive synthetic assertion passes. Four distinct declared evidence URLs across both fields/exports, not four qualified courses.
- Contract model (below): 18/18, including ambiguity, wrong host/slug/year, missing hash, wrong audience, no proof, lock and pause. Two intentional observations show legacy query fixture accepts any year for year= and accepts contradictory duplicate values; require explicit edition and conflict rejection separately. This is an offline model, not Pilot CI or SQL execution.

## Interface proposal for S1-Build and S2-Build-Reader
Propose a private generic read-only preparation result for pinned provider/course, requested module, reporting edition, effective mapping version/digest and normalised official link: state (reuse_stored / prepared_address / held with reason), exact source URL, evidence ID/hash if present, capture variant/actions fingerprint, audience and edition proof, ambiguity reason. Reuse existing page_view_data_path_rx_v1, course identity and source host guards; never substitute {any} from guesses. Search only the course-bound, own-host existing evidence set with exact template, actual year, slug and proven identity and marker, prefer a compatible verified stored copy. Reject conflicting query values, mismatched edition/hash and ambiguous wildcard paths. Existing capture and reader routes remain separate; no new public consumer contract or caller under this review. S1 retains svc_ondemand_submit_v1/default mapping and SQL module pointer/digest, S2-Build-Reader retains container callback/normalisation. No duplicated field extraction. No new settings, queue, cron, provider-specific code, or live policy changes. Hand the reader pinned evidence/mapping inputs using its existing manifest; get S2 confirmation before adjusting a shared contract.

## Reproducible offline fixture
The two scripts below were executed locally outside both repository clones. They are a proposed contract, not an engine implementation. Synthetic paths are not production URLs. Work with the existing fixture at the pinned Admin snapshot; do not fork the shared query predicate.

```python
"""Offline contract proposal, synthetic only; not Pilot or production code."""
import ast
from pathlib import Path
from urllib.parse import urlsplit, parse_qsl
import re
source=Path('admin-readonly/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-reader/declared-view-check.py')
tree=ast.parse(source.read_text())
exec(compile(ast.Module(body=[node for node in tree.body if isinstance(node,ast.FunctionDef) and node.name=='declared'],type_ignores=[]),str(source),'exec'))
base='https://uni.example.invalid/courses/example'
def qualified_path(url, link=base, year=2027):
    s,l=urlsplit(url),urlsplit(link)
    slug=l.path.rstrip('/').rsplit('/',1)[-1]
    return s.scheme=='https' and s.hostname==l.hostname and s.username is None and s.password is None and bool(re.fullmatch(fr'/courses/data/{year}/international/[^/]+/{re.escape(slug)}',s.path))
def plan(copies, locked=False, paused=False):
    if locked or paused:return 'protected'
    proven={c['url'] for c in copies if qualified_path(c['url']) and all(c[k] for k in ('scope','hash','audience','edition','identity'))}
    if len(proven)==1:return 'reuse_stored'
    if len(proven)>1:return 'ambiguous'
    return 'no_stored_proof'
def copy(url,**over):
    return dict(url=url,scope=True,hash=True,audience=True,edition=True,identity=True)|over
good='https://uni.example.invalid/courses/data/2027/international/actual/example'
tests=[
 ('Griffith correct query',declared(base+'?location=intl','location=intl'),True),
 ('Griffith domestic query',declared(base+'?location=dom','location=intl'),False),
 ('Wollongong declared query',declared(base+'?students=international&year=2027','students=international&year='),True),
 ('Wollongong wrong audience',declared(base+'?students=domestic&year=2027','students=international&year='),False),
 ('Year wildcard alone is not edition proof',declared(base+'?students=international&year=2026','students=international&year='),True),
 ('Duplicate conflict passes legacy predicate: requires guard',declared(base+'?location=dom&location=intl','location=intl'),True),
 ('LTU exact stored wildcard path',plan([copy(good)]),'reuse_stored'),
 ('LTU duplicate same URL',plan([copy(good),copy(good)]),'reuse_stored'),
 ('LTU ambiguity held',plan([copy(good),copy(good.replace('/actual/','/other/'))]),'ambiguous'),
 ('LTU wrong year',plan([copy(good.replace('/2027/','/2026/'))]),'no_stored_proof'),
 ('LTU sibling slug',plan([copy(good.replace('/example','/other'))]),'no_stored_proof'),
 ('LTU wrong host',plan([copy(good.replace('uni.example.invalid','other.example.invalid'))]),'no_stored_proof'),
 ('LTU wrong audience',plan([copy(good,audience=False)]),'no_stored_proof'),
 ('LTU wrong identity',plan([copy(good,identity=False)]),'no_stored_proof'),
 ('LTU missing hash',plan([copy(good,hash=False)]),'no_stored_proof'),
 ('LTU no stored proof',plan([]),'no_stored_proof'),
 ('LTU lock respected',plan([copy(good)],locked=True),'protected'),
 ('LTU pause respected',plan([copy(good)],paused=True),'protected')]
for name,actual,expected in tests:
 assert actual==expected,(name,actual,expected)
 print('PASS',name)
print(f'{len(tests)}/{len(tests)} pass (contract model only)')
```

Export counting script (scope is the full provider subset; no live access).
```python
import ast, csv, re, collections
from pathlib import Path
from urllib.parse import urlsplit, urlunsplit, parse_qsl, urlencode
root=Path('admin-readonly/docs/platform/globaled-pim')
shared=root/'v7.2/coord-s1/2026-12-15/s2-reader/declared-view-check.py'
tree=ast.parse(shared.read_text())
exec(compile(ast.Module(body=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='declared'],type_ignores=[]),str(shared),'exec'))
work=root/'v7.4/evidence/au-dispatch/2026-12-15'
rows=[r for name in ('S2-Calendar.csv','S2-Reader.csv') for r in csv.DictReader((work/name).open(encoding='utf-8-sig'))]
cases={'La Trobe University':None,'Griffith University':'location=intl','University of Wollongong':'students=international&year='}
for uni,q in cases.items():
 rr=[r for r in rows if r['University']==uni]
 print('\n',uni, 'rows',len(rr),'distinct courses',len({r['Course UUID'] for r in rr}))
 print('reasons:',dict(collections.Counter(r['Reason'] for r in rr)))
 eligible=rr # full exported provider subset; not a live acquisition cohort
 print('view-state rows (not additive):',sum('VIEW' in r['Reason'] or 'CAPTURE_' in r['Reason'] for r in rr),'cycle no_buildable_view:',sum(r['Cycle capture']=='no_buildable_view' for r in rr))
 all_sources=set(); named=set(); known=set(); confirmed=set(); urls=set(); targets=set(); missing=[]; cache_candidates=set()
 for r in eligible:
  u=r['Link sample']
  if u: urls.add(u)
  if not u or r['CRICOS course code'] in {'049312B','094206G'}: continue
  if q:
   s=urlsplit(u); pairs=parse_qsl(s.query,keep_blank_values=True)
   # Use declared view pairs to construct target; if wildcard edition missing use reporting year for the fixture only.
   for k,v in parse_qsl(q,keep_blank_values=True):
    existing=[p for p in pairs if p[0]==k]
    if v=='' and len(existing)==1 and existing[0][1]=='2027':continue
    pairs=[p for p in pairs if p[0]!=k]+[(k,v or '2027')]
   target=urlunsplit(('https',s.netloc.lower(),s.path,urlencode(pairs),''))
   targets.add(target)
  for f in ('Fee','Intake'):
   x=r[f+' source URL']; eid=r[f+' evidence ID']
   if x:all_sources.add(x)
   if not x or not eid: continue
   if q and declared(x,q):
    named.add(x)
    if x==target:cache_candidates.add(target)
    if r[f+' international view'].lower()=='true':confirmed.add(x)
   if not q:
    s=urlsplit(x); slug=urlsplit(u).path.rstrip('/').split('/')[-1]
    if s.hostname==urlsplit(u).hostname and re.fullmatch(r'/courses/data/2027/international/[^/]+/'+re.escape(slug),s.path):
     named.add(x);known.add(x)
     if r[f+' international view'].lower()=='true':confirmed.add(x)
 print('distinct link URLs',len(urls),'distinct source URLs',len(all_sources),'synthetic canonical targets',len(targets),'observed declared source URLs with IDs',len(named),'exact URL candidate reuse',len(cache_candidates) if q else len(known),'observed reader international true on view',len(confirmed))
 print('excluded link faults',[(r['CRICOS course code'],r['Link sample']) for r in eligible if r['CRICOS course code'] in {'049312B','094206G'}])
```
