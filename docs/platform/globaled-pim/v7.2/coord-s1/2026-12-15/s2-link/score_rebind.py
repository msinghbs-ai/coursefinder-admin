"""S2-Link rebind/link scorer. Scores stored-copy facts (derived facts only, no page text) against GOLD2 and the S2-Link rules.
A PASS is a *proposed* binding only: it still needs a live route, a D74 proof where the route requires one, a named operator,
and a fresh fields read on the bound evidence.
Usage (repo root):
  python3 -I score_rebind.py <export.csv> <out.csv>
Accepted export shapes:
  (a) S2L-X1 shape: course_id, cricos, provider_id, pages_json (list of {evidence_id, sha256, url, captured_at, n_codes, page_host}),
      active_lock. Every page in pages_json is listed BECAUSE its CRICOS index lists the course's code, so own-code = yes.
  (b) flat shape: course_id, cricos, provider_id, evidence_id, sha256, url, captured_at, n_codes, page_host
      [, prints_own_cricos][, view][, audience][, active_lock][, key_id][, job_id][, ordinal][, field][, year]
      [, current_link_url][, current_link_status][, current_link_evidence_id]
      In the flat shape prints_own_cricos must be an explicit yes: blank or anything else never passes.
Revision 4 (16 Dec 07:2x, after S3-Build-Links #3019): URLs are percent-decoded before every check; any 20xx token other than 2027
  fails; any query key (letters, digits, dash, dot) with a domestic value fails; a domestic view OR audience fails even if the other
  says international; a non-international, non-domestic value beside an international one is HOLD_AUDIENCE_CONFLICT; capture time must
  be a well-formed ISO date/time no later than today; a W155 row with some but not all of key_id/job_id/ordinal/field/year holds;
  current link: unknown status or active-without-URL holds; same page after normalising host, trailing slash and fragment is
  LINK_STATE; same path with a different query holds; a different active page is PASS_PROPOSED with reason REBIND_OF_ACTIVE_LINK,
  and a course with no current link is FIRST_BINDING. provider_id is carried to the output.
Revision 3 (16 Dec 06:5x, after Programme Control #2994): a blank view and audience is HOLD_AUDIENCE_UNPROVEN, never a pass;
  any query value dom/domestic/local (any key) or a /domestic path is domestic; the capture date must be a real calendar date
  between 2026-01-01 and 2026-12-31; EVERY 20xx year token anywhere in the URL (path or query) must be 2027; a blank page_host fails.
Revision 2 (16 Dec 06:2x, after S3-Build-Links #2975 counterexamples). A PASS now also needs:
  explicit own-code yes; exactly one code printed; an evidence id; a 64-hex sha256; a capture date on or after 2026-01-01;
  the URL host AND the supplied page_host both on the provider's own domain; no edition year other than 2027 in the URL;
  no domestic view or audience; lock values parsed (blank/n/no/false/0 = none; y/yes/true/1/locked or free text = lock;
  anything unreadable = HOLD).
  A flat row whose course already has an ACTIVE link to the same URL is LINK_STATE (not a new binding): it goes to S3-Build-Links.
  Key identity (key_id, job_id, ordinal, field, year) and link status are carried to the output row unchanged.
Provider own domains are derived from the 15 Dec planning pack (most common registrable domain of each provider's own links)."""
import csv, json, re, sys, collections, glob, datetime
from urllib.parse import unquote, urlsplit
PACK = 'docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/'
def regdom(h):
    h = (h or '').lower().split(':')[0]
    p = h.split('.')
    return '.'.join(p[-3:]) if h.endswith('.au') else '.'.join(p[-2:])
def host(u): return regdom(re.sub(r'^https?://', '', u or '').split('/')[0])
own = collections.defaultdict(collections.Counter)
for f in glob.glob(PACK + 'S2-*.csv'):
    for r in csv.DictReader(open(f, encoding='utf-8-sig')):
        for k in ('Link sample', 'Fee source URL', 'Intake source URL'):
            if r.get(k): own[r['Provider UUID']][host(r[k])] += 1
OWN = {p: c.most_common(1)[0][0] for p, c in own.items()}
NOT_COURSE = re.compile(r'/subject/|/units?/|/news/|how-to-apply|course-fees|/fees|tuition-fee|articulation|future-students|pathway-to-university', re.I)
DOMESTIC = re.compile(r'[?&][a-z0-9_.\-]*=(?:dom|domestic|local|aus|australian)(?:[&#;]|$)|/domestic(?:[/?#]|$)', re.I)
YEAR = re.compile(r'(?<![0-9])(20[0-9][0-9])(?![0-9])')
INTL = {'international', 'intl', 'int', 'overseas'}
DOMV = {'domestic', 'dom', 'local', 'aus', 'australian'}
TODAY = min(datetime.date.today(), datetime.date(2026, 12, 31))
TS = re.compile(r'^\d{4}-\d{2}-\d{2}(?:[T ]\d{2}:\d{2}(?::\d{2}(?:\.\d{1,6})?)?(?:Z|[+-]\d{2}(?::?\d{2})?)?)?$')
PINS = ('key_id', 'job_id', 'ordinal', 'field', 'year')
LINK_STATUSES = {'', 'active', 'inactive', 'none', 'retired', 'withdrawn'}
def decoded(u):
    prev = None
    while prev != u: prev, u = u, unquote(u)
    return u
def norm(u):
    p = urlsplit(decoded(u or '').strip())
    return (p.netloc.lower().removeprefix('www.'), p.path.rstrip('/'), p.query)
HEX64 = re.compile(r'^[0-9a-f]{64}$')
NO_LOCK = {'', 'n', 'no', 'false', '0', 'none', 'null'}
YES = {'y', 'yes', 'true', '1'}

def lock_state(v):
    v = (v or '').strip().lower()
    if v in NO_LOCK: return 'none'
    if v in YES or v.startswith('lock') or re.search(r'[a-z]{3,}', v): return 'lock'
    return 'unknown'

def score(course, cricos, prov, page, lock, shape='flat'):
    u = decoded(page.get('url', '')); reasons = []
    if shape == 'flat' and any((page.get(k) or '').strip() for k in PINS) and not all((page.get(k) or '').strip() for k in PINS):
        reasons.append('HOLD_KEY_PIN_INCOMPLETE')
    ls = lock_state(lock)
    if ls == 'lock': reasons.append('FAIL_LOCK')
    elif ls == 'unknown': reasons.append('HOLD_LOCK_UNKNOWN')
    own_code = 'y' if shape == 'x1' else (page.get('prints_own_cricos') or '').strip().lower()
    if own_code not in YES: reasons.append('FAIL_OWN_CODE_NOT_PROVEN')
    dom = OWN.get(prov)
    if not dom: reasons.append('UNKNOWN_OWN_DOMAIN')
    else:
        if host(u) != dom: reasons.append('FAIL_NOT_OWN_HOST')
        if page.get('page_host') and regdom(page['page_host']) != dom: reasons.append('FAIL_PAGE_HOST_NOT_OWN')
    if str(page.get('n_codes')) != '1': reasons.append('FAIL_CODES_PRINTED_%s' % page.get('n_codes'))
    if shape == 'flat' and not (page.get('page_host') or '').strip(): reasons.append('FAIL_PAGE_HOST_MISSING')
    if not (page.get('evidence_id') or '').strip(): reasons.append('FAIL_NO_EVIDENCE_ID')
    if not HEX64.match((page.get('sha256') or '').strip().lower()): reasons.append('FAIL_SHA256_INVALID')
    try:
        raw = (page.get('captured_at') or '').strip()
        if not TS.match(raw): raise ValueError
        cap = datetime.date.fromisoformat(raw[:10])
        if not (datetime.date(2026, 1, 1) <= cap <= TODAY): raise ValueError
    except ValueError:
        reasons.append('FAIL_CAPTURE_DATE')
    for y in sorted(set(YEAR.findall(u))):
        if y != '2027': reasons.append('FAIL_EDITION_%s' % y)
    if DOMESTIC.search(u) or (page.get('view') or '').strip().lower() == 'domestic' or (page.get('audience') or '').strip().lower() == 'domestic':
        reasons.append('FAIL_DOMESTIC_VIEW')
    if NOT_COURSE.search(u): reasons.append('FAIL_NOT_COURSE_PAGE')
    v, a = (page.get('view') or '').strip().lower(), (page.get('audience') or '').strip().lower()
    if 'FAIL_DOMESTIC_VIEW' not in reasons:
        if v in DOMV or a in DOMV: reasons.append('FAIL_DOMESTIC_VIEW')
        elif not (v in INTL or a in INTL): reasons.append('HOLD_AUDIENCE_UNPROVEN')
        elif (v and v not in INTL) or (a and a not in INTL): reasons.append('HOLD_AUDIENCE_CONFLICT')
    cs = (page.get('current_link_status') or '').strip().lower(); cl = (page.get('current_link_url') or '').strip()
    if cs not in LINK_STATUSES: reasons.append('HOLD_CURRENT_LINK_STATUS_UNKNOWN')
    elif cs == 'active' and not cl: reasons.append('HOLD_CURRENT_LINK_URL_MISSING')
    if reasons:
        return ('HOLD' if all(x.startswith('HOLD') for x in reasons) else 'FAIL'), ';'.join(reasons)
    if cl and cs == 'active':
        cn, un = norm(cl), norm(u)
        if cn == un:
            return 'LINK_STATE', 'ACTIVE_LINK_SAME_PAGE (route: S3-Build-Links)'
        if cn[:2] == un[:2]:
            return 'HOLD', 'HOLD_ACTIVE_LINK_SAME_PATH_DIFFERENT_QUERY'
        return 'PASS_PROPOSED', 'REBIND_OF_ACTIVE_LINK (not a first binding)'
    return 'PASS_PROPOSED', 'FIRST_BINDING'

KEEP = ('key_id', 'job_id', 'ordinal', 'field', 'year', 'provider_id', 'current_link_url', 'current_link_status', 'current_link_evidence_id')

def main(src, dst):
    out = []
    for r in csv.DictReader(open(src, encoding='utf-8-sig')):
        shape = 'x1' if 'pages_json' in r else 'flat'
        pages = json.loads(r['pages_json']) if shape == 'x1' else [r]
        lock = (r.get('active_lock') or '').strip()
        keep = {k: r.get(k, '') for k in KEEP}
        if not pages:
            out.append(dict(course_id=r['course_id'], cricos=r['cricos'], result='NO_STORED_PAGE', reasons='', url='', evidence_id='', sha256='', captured_at='', **keep)); continue
        best = None
        for g in pages:
            res, why = score(r['course_id'], r['cricos'], r['provider_id'], g, lock, shape)
            row = dict(course_id=r['course_id'], cricos=r['cricos'], result=res, reasons=why, url=g.get('url', ''),
                       evidence_id=g.get('evidence_id', ''), sha256=g.get('sha256', ''), captured_at=g.get('captured_at', ''), **keep)
            rank = {'PASS_PROPOSED': 3, 'LINK_STATE': 2, 'HOLD': 1, 'FAIL': 0}
            if best is None or rank[res] > rank[best['result']]: best = row
        out.append(best)
    w = csv.DictWriter(open(dst, 'w', newline=''), fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
    c = collections.Counter(o['result'] for o in out); print(c)
    print(collections.Counter(x for o in out for x in o['reasons'].split(';') if x).most_common(10))
    for o in out:
        if o['result'] == 'PASS_PROPOSED': print('PASS', o['cricos'], o['course_id'], o['url'], o['evidence_id'][:8])
    return out

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
