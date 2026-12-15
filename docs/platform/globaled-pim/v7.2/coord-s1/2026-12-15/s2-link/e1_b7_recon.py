"""S2-Link E1/B7 reconciliation (Programme Control #3021 item 2): the 484 automatic no-page states that conflict with the link
search (E1) and the 835 queued link searches (B7), one row per course UUID.
Usage (repo root):
  python3 -I e1_b7_recon.py <out.csv> [<state_export.csv>]
Without a state export, each course gets the facts already on main: its first failed transition (B3 partition), and, for the
courses in the S2L-X1 export, whether any stored page prints its CRICOS. Every other course is UNRESOLVED_NEEDS_STATE_EXPORT.
With a state export (flat shape, one row per stored copy printing the code, columns as score_rebind.py plus
link_search, no_page_status, no_page_kind, no_page_at, search_outcome, search_evidence_id), each course is classified as one of:
  INTERNATIONAL_PROOF   a stored own-host current copy prints exactly this CRICOS with an international view (score_rebind PASS)
  DOMESTIC_VIEW         the only qualifying copies are domestic views
  UNKNOWN_AUDIENCE      a qualifying copy exists but its audience is not proven
  WRONG_IDENTITY        copies exist but print another or several codes, sit off the own host, are not course pages,
                        or carry another edition
  MISSING_STORED_COPY   no stored copy prints the code and there is no evidenced absence
  ABSENT_PAGE           the search outcome records the page as absent on the university's own site, with its evidence ID
Classification never writes, never resolves the E1 state itself (that is Engine-V74-LinkStateReconciliation), and never counts a gain."""
import csv, sys, json, collections
G = 'docs/platform/globaled-pim/'
D = G + 'v7.2/coord-s1/2026-12-15/s2-link/'
sys.dont_write_bytecode = True
ns = {'__name__': 'score_rebind_lib'}
exec(compile(open(D + 'score_rebind.py').read(), 'score_rebind.py', 'exec'), ns)

def owner(cls):
    return {'INTERNATIONAL_PROOF': 'S2-Link (prepared binding; governed link route and named operator)',
            'DOMESTIC_VIEW': 'S2-Calendar (international view) then S2-Link',
            'UNKNOWN_AUDIENCE': 'S2-Link with S2-Calendar (audience proof)',
            'WRONG_IDENTITY': 'S2-Link (hold; GOLD2, no borrowed page)',
            'MISSING_STORED_COPY': 'S3-Build-Acquisition (stored copy; capture held while the Firecrawl reserve is reached)',
            'ABSENT_PAGE': 'S2-Link (confirmed no-page record) with S2-L1 if the course is not offered',
            'UNRESOLVED_NEEDS_STATE_EXPORT': 'S1-Build (per-key state export) then S2-Link'}[cls]

def classify(rows):
    """rows: flat-shape copies for one course from the state export. Returns (class, reasons, best_row)."""
    srch = [r for r in rows if (r.get('search_outcome') or '').strip().lower() == 'absent' and (r.get('search_evidence_id') or '').strip()]
    copies = [r for r in rows if (r.get('evidence_id') or '').strip()]
    if not copies:
        return ('ABSENT_PAGE', 'search_outcome absent', srch[0]) if srch else ('MISSING_STORED_COPY', 'no stored copy prints the code', rows[0] if rows else {})
    rank = {'INTERNATIONAL_PROOF': 5, 'UNKNOWN_AUDIENCE': 4, 'DOMESTIC_VIEW': 3, 'WRONG_IDENTITY': 1}
    best = None
    for r in copies:
        res, why = ns['score'](r['course_id'], r['cricos'], r['provider_id'], r, r.get('active_lock', ''))
        w = set(why.split(';'))
        if res in ('PASS_PROPOSED', 'LINK_STATE'): c = 'INTERNATIONAL_PROOF'
        elif w <= {'HOLD_AUDIENCE_UNPROVEN', 'HOLD_AUDIENCE_CONFLICT'}: c = 'UNKNOWN_AUDIENCE'
        elif w == {'FAIL_DOMESTIC_VIEW'}: c = 'DOMESTIC_VIEW'
        else: c = 'WRONG_IDENTITY'
        if best is None or rank[c] > rank[best[0]]: best = (c, why, r)
    return best

def main(out, export=None):
    P = [r for r in csv.DictReader(open(D + 'S2-LINK-B3-WORKLIST-PARTITION.csv')) if r['action_class'] == 'STATE_CONFLICT_AUTO_NOPAGE']
    B7 = list(csv.DictReader(open(D + 'S2-LINK-B7-QUEUED.csv')))
    base = [dict(set='E1', course_uuid=r['course_uuid'], cricos=r['cricos'], university=r['university'], provider_uuid=r['provider_uuid'],
                 first_failed_transition=r['first_failed_transition']) for r in P]
    base += [dict(set='B7', course_uuid=r['course_uuid'], cricos=r['cricos'], university=r['university'], provider_uuid=r['provider_uuid'],
                  first_failed_transition=r['first_failed_transition']) for r in B7]
    x1 = {r['course_id']: r for r in csv.DictReader(open(G + 'v7.3/evidence/s1build/s2l-x1/S2L-X1-EXPORT.csv'))}
    exp = collections.defaultdict(list)
    if export:
        for r in csv.DictReader(open(export, encoding='utf-8-sig')): exp[r['course_id']].append(r)
    out_rows = []
    for b in sorted(base, key=lambda x: (x['set'], x['university'], x['cricos'])):
        u = b['course_uuid']
        if u in exp:
            cls, why, r = classify(exp[u]); ev = r.get('evidence_id') or r.get('search_evidence_id') or ''
            src = 'state export'
        elif u in x1 and json.loads(x1[u]['pages_json']) == []:
            cls, why, ev, src = 'MISSING_STORED_COPY', 'S2L-X1: no stored page in the CRICOS index lists the code', '', 'S2L-X1 (15 Dec)'
        else:
            cls, why, ev, src = 'UNRESOLVED_NEEDS_STATE_EXPORT', 'no per-key state or stored-copy facts on main', '', ''
        out_rows.append(dict(b, state_class=cls, reasons=why, evidence_ref=ev, fact_source=src, owner=owner(cls),
                             result='HOLD' if cls != 'INTERNATIONAL_PROOF' else 'PREPARED_BINDING_PROPOSED', verified_gain=0))
    w = csv.DictWriter(open(out, 'w', newline=''), fieldnames=list(out_rows[0])); w.writeheader(); w.writerows(out_rows)
    print(collections.Counter((o['set'], o['state_class']) for o in out_rows).most_common())
    return out_rows

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else None)
