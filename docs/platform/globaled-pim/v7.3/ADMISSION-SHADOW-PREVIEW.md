# v7.3 admission preview · offline reference

PC-V73-20261214-15 · 14 December 2026 · Development and local tests only. S2-Admission-Shadow owns the isolated preview. S1-Build retains integration and deployment control.

## Start from the missing field

The signed AU 2027 international priority dashboard at 14:48 AEDT had 2,761 courses one field short. Tuition accounts for 1,528, start date 1,228 and link 5. UNSW has 442 one tuition short. Melbourne has 241 one start date short. The UNSW drawer reports 429 stored pages and 400 pages with field results across 667 courses. Do not assume overlap. Course 106115H has 2026 tuition and a 2027 start. Never promote a prior-year proof. The catalogue can call it complete while [the admission predicate](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/789f2949087582688856eac0da08cc0f569f71fe/supabase/migrations/20261216233000_cf247_s1943_engine_admit_what_is_missing.sql) still correctly requires the target year.

1. Use an approved, redacted, course-level gap export as the left side of the comparison. Keep absent evidence visible. Join provider, course, audience, year and field to exact evidence, current rules, locks and existing decisions. Compare with the same frozen selection window. No direct SQL or consumer calls.
2. Build a local-only POST /v7.3/admission/preview adapter or invoke its handler in-process. Accept a fixed snapshot and bounded requests, default deny missing facts, return stable key, fingerprint, reason, next action and original index. Derive checks in trusted code. Never trust flags from an untrusted client. This example models already evaluated facts and grants no authority.
3. Use one deterministic decision per target. Split holds into source, identity, evidence, year, policy and existing value. Only wake unchanged held work on relevant dependency change. For a future integration persist attempt state and versioned receipts with an atomic claim, retry budget, backoff and reconciliation. The example only deduplicates within a request. No persistence or scheduled process here.
4. Compare 1/10/50 across providers and jobs, prior years, ambiguous identities, manual locks, cancellation and repeat requests. Keep AER, scholarships and links on their specialist paths. Never call the reader submission service or the writer. Any real reader or writer integration needs separate authority and a proven exact allow-list. One existing controlled writer only.
5. At 16:00 AEDT compare a missing key through current and preview paths. Separate input shortage from selection failure. A preview candidate is not admission. If no current-year proof is eligible, fix evidence supply first. If an eligible proof repeatedly fails selection, present the minimal replacement for that stage only. If insufficient evidence, report the missing join and keep production untouched.

## Local test evidence

Python 3.12, standard library. Save the code block as preview.py. Run `python3 preview.py --test`. One, ten and fifty synthetic candidates each formed a single preview batch. 101 formed 50/50/1. Twelve gate cases plus duplicate, conflicting and incomplete controls passed. This tests classification, not database throughput. The signed 14:07 intake CSV has trace, queued code, identity and timestamp only. All 4,143 lacked a provider key when supplied alone. It cannot establish eligibility. No live submission or writes.

```python
"""StudySearch v7.3 offline reference. Python 3.10+. No network, secrets, jobs or data writes.
Run python3 preview.py --test or pipe one JSON array to python3 preview.py.
A decision is a recommendation, never admission authority.
"""
from collections import Counter, defaultdict, deque
from datetime import date
import json, sys, hashlib

def decide(r):
    if type(r) is not dict or not all(type(r.get(k)) is str and r[k].strip()
                                      for k in ('provider','course','field')):
        return 'INCOMPLETE_KEY'
    if r.get('target') != 2027 or r.get('audience') != 'international' or r.get('country') != 'AU':
        return 'OUT_OF_SCOPE'
    if r['field'] not in ('fees', 'intakes'):
        return 'SEPARATE_ROUTE'
    if r.get('missing') is False:
        return 'ALREADY_FILLED'
    if r.get('missing') is not True:
        return 'VERIFY_GAP'
    if r.get('locked') is not False or r.get('permitted') is not True:
        return 'HOLD_OR_UNKNOWN_PERMISSION'
    if r.get('bound') is not True or r.get('resolved') != r['course'] or r.get('unique') is not True:
        return 'VERIFY_BINDING'
    if not all(type(r.get(k)) is str and r[k].strip() for k in ('evidence_hash','rules_hash','reader_build')):
        return 'NEED_EVIDENCE'
    if r.get('proof_year') != r['target']:
        return 'NEED_TARGET_YEAR'
    if any(r.get(k) is not True for k in ('qualified','quote_verified','international_verified')):
        return 'REVIEW_PROOF'
    if r['field']=='fees':
        if (type(r.get('amount_cents')) is not int or r['amount_cents']<=0
            or r.get('currency')!='AUD' or not r.get('basis')):
            return 'CHECK_TUITION'
    else:
        try:
            d=date.fromisoformat(r.get('start',''))
        except (TypeError,ValueError):
            return 'NEED_EXACT_DATE'
        if d.year!=r['target'] or r.get('date_verified') is not True:
            return 'NEED_EXACT_DATE'
    return 'PREVIEW_ONLY'

def preview(rows):
    if not isinstance(rows,list) or len(rows)>50000:
        raise ValueError('Expected a list of up to 50000 gap records')
    out=[]; groups=defaultdict(list); queues=defaultdict(deque)
    for i,r in enumerate(rows):
        state=decide(r)
        item={'index':i,'reason':state}
        out.append(item)
        if state=='INCOMPLETE_KEY': continue
        key=[r.get(k) for k in ('country','provider','course','field','target','audience')]
        item['key']=key
        if state=='OUT_OF_SCOPE': continue
        digest=hashlib.sha256(json.dumps(r,sort_keys=True,separators=(',',':'),allow_nan=False).encode()).hexdigest()
        item['fingerprint']=digest
        groups[tuple(key)].append(item)
    for key,items in groups.items():
        if len({x['fingerprint'] for x in items})>1:
            for item in items: item['reason']='RECONCILE_CONFLICT'
            continue
        for item in items[1:]: item['reason']='DUPLICATE'
        if items[0]['reason']=='PREVIEW_ONLY': queues[key[1]].append(items[0]['index'])
    order=[]
    while queues:
        for provider in sorted(queues):
            order.append(queues[provider].popleft())
            if not queues[provider]: del queues[provider]
    return dict(rows=out,counts=dict(Counter(x['reason'] for x in out)),
                batches=[order[i:i+50] for i in range(0,len(order),50)],writes=0)

def tests():
    fee=dict(country='AU',provider='P',course='C',field='fees',target=2027,
        audience='international',missing=True,locked=False,permitted=True,bound=True,
        resolved='C',unique=True,evidence_hash='fixture',rules_hash='test',reader_build='local',
        proof_year=2027,qualified=True,quote_verified=True,international_verified=True,
        currency='AUD',basis='annual',amount_cents=1230000)
    for n in (1,10,50,101):
        rows=[dict(fee,course=str(i),resolved=str(i),provider=str(i%3)) for i in range(n)]
        a=preview(rows); assert a==preview(rows) and a['writes']==0
        assert sorted(sum(a['batches'],[]))==list(range(n))
        assert max(map(len,a['batches']))<=50
        print(n,'synthetic tuition rows, batch sizes',list(map(len,a['batches'])))
    for change,expected in [({'proof_year':2026},'NEED_TARGET_YEAR'),({'resolved':'Z'},'VERIFY_BINDING'),
            ({'unique':False},'VERIFY_BINDING'),({'locked':True},'HOLD_OR_UNKNOWN_PERMISSION'),
            ({'permitted':None},'HOLD_OR_UNKNOWN_PERMISSION'),({'missing':False},'ALREADY_FILLED'),
            ({'evidence_hash':None},'NEED_EVIDENCE'),({'currency':'USD'},'CHECK_TUITION'),
            ({'international_verified':False},'REVIEW_PROOF'),({'field':'aer'},'SEPARATE_ROUTE'),
            ({'field':'intakes','start':'2027-03'},'NEED_EXACT_DATE'),
            ({'field':'intakes','start':'2027-03-02','date_verified':True},'PREVIEW_ONLY')]:
        assert decide({**fee,**change})==expected
    assert preview([fee,fee])['batches']==[[0]]
    assert not preview([fee,dict(fee,locked=True)])['batches']
    assert not preview([{},None])['batches']
    print('12 gate cases and duplicate, conflict and incomplete-key controls passed')
if __name__=='__main__':
    if sys.argv[1:]==['--test']: tests()
    else: print(json.dumps(preview(json.load(sys.stdin)),allow_nan=False))
```
