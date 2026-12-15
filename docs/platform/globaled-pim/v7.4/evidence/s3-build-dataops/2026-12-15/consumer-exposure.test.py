"""PC-V74-PARALLEL-01 / UniTrace: disposable diagnostic joins, no live calls.
Run with owner-extracts.json (bounded excerpts from pinned owner mailboxes)
and the existing feedback-diagnostic-map.csv (same frozen sprint cohort).
No closure decision; evidence routes only. Synthetic controls do not prove live state.
"""
import csv, json, re, sys, unittest
from pathlib import Path
from collections import Counter
from datetime import datetime

ROOT=Path(__file__).parent
# Recreate inputs offline from the five exact owner files:
# QA-MAIN.md, QA-RECOVERY.md, FEEDBACK.md, S1-BUILD.md, COORD.md.
# Pin main to 125f5eceb82033263819cbcc63d464d80dc2444b;
# QA-RECOVERY to ba8e6a882ba94f18deb8fecf7f7efe10aa2e1a3a (pending #2783).
# Supply the existing feedback-diagnostic-map.csv next to this script.
if '--prepare' in sys.argv:
    d={'main':'125f5eceb82033263819cbcc63d464d80dc2444b'}
    for k,f in [('qa','QA-MAIN.md'),('recovery','QA-RECOVERY.md'),('feedback','FEEDBACK.md'),('s1','S1-BUILD.md'),('coord','COORD.md')]:
        d[k]=(ROOT/f).read_text()
    d['qa']=d['qa'][d['qa'].index('### 3. Feedback sprint — 19 exact MATCH IDs'):d['qa'].index('### 4. T01–T20 current baseline')]
    d['recovery']=d['recovery'][d['recovery'].rindex('### 2. #2759'):]
    d['feedback']=d['feedback'][d['feedback'].rindex('### 23:47 wake'):]
    d['s1']=d['s1'][d['s1'].rindex('## S1-Build → S3-Release-QA, COORD-S1, S2-Build-Reader'):]
    d['coord']=d['coord'][d['coord'].rindex('## 16 Dec 2026 · 00:01 AEDT'):]
    (ROOT/'owner-extracts.json').write_text(json.dumps(d,ensure_ascii=False))
    sys.argv.remove('--prepare')
SRC=json.loads((ROOT/'owner-extracts.json').read_text())
MAP_PATH=ROOT/'feedback-diagnostic-map.csv'
if not MAP_PATH.exists():MAP_PATH=(ROOT/'../../feedback-sprint/feedback-diagnostic-map.csv').resolve()
with MAP_PATH.open() as f:MAP=list(csv.DictReader(f))
MAP_BY_ID={r['tracking_id']:r for r in MAP}
ID=r'FB-[A-Za-z0-9.]+-\d+'
MAIN_RE=re.compile(r'^\| ('+ID+r') / (\d+) \| ([A-Z0-9]+) \| (.*?) \|$',re.M)
REC_RE=re.compile(r'^\| ('+ID+r') \| ([A-Z0-9]+) \| (PASS|FAIL|HOLD) \| (.*?) \| (.*?) \|$',re.M)
CLOS_RE=re.compile(r'^  - ('+ID+r') ([A-Z0-9]+)(?: |$)',re.M)
def map_field(name):
    n=name.lower()
    if 'fee' in n or 'tuition' in n:return 'tuition'
    if 'intake' in n:return 'intakes'
    if 'english' in n:return 'english_requirements'
    if 'academic' in n or 'entry' in n:return 'academic_entry'
    raise ValueError(name)

def extract():
    main={i:(row,code,verdict) for i,row,code,verdict in MAIN_RE.findall(SRC['qa'])}
    recovery={i:(code,verdict,evidence,note) for i,code,verdict,evidence,note in REC_RE.findall(SRC['recovery'])}
    # Limit to the seven-ID signed field trace, not later history or newly mentioned IDs.
    f=SRC['feedback'].split('**Consumer evidence for the 7**')[0]
    closure=dict(CLOS_RE.findall(f))
    assert len(main)==len(recovery)==19 and main.keys()==recovery.keys()
    assert len(closure)==7
    result=[]
    for i,(row,code,note) in main.items():
        rm=MAP_BY_ID[i]
        assert str(rm['register_row'])==row and rm['cricos_code_owner_snapshot']==code
        assert recovery[i][0]==code and (i not in closure or closure[i]==code)
        field=map_field(rm['field'])
        mainpass='Scoped' in note and 'PASS' in note
        recoverypass=recovery[i][1]=='PASS'
        assert (i in closure)==mainpass
        result.append(dict(tracking_id=i,register_row=row,cricos=code,field=field,
            main_scoped_pass=mainpass,pending_recovery_pass=recoverypass,
            website_signed_field_trace='VERIFIED_OWNER_TRACE' if i in closure else 'NOT_ESTABLISHED_IN_THIS_PACKET',
            zoho_per_field='NOT_MEASURED' if i in closure else 'UNKNOWN',
            zoho_actual_http='UNKNOWN',
            disposition=('PAIR_EVIDENCE_OWED' if mainpass else 'DISPUTED_EXTRA_SCOPE' if recoverypass else 'OPEN_NONPASS'),
            source_diagnostic_note=note,evidence_recovery=recovery[i][2],
            closure_credit=0,new_admission_credit=0))
    return result
def exposure():
    s=SRC['s1']
    segment=s.split('**Providers using those 6 patterns,**')[1].split('**So the case')[0]
    rows=[(n,int(t.replace(',',''))) for n,t in re.findall(r'^  \| (.*?) \| ([\d,]+) \|$',segment,re.M)]
    reported=int(re.search(r'\*\*Total\*\* \| \*\*([\d,]+)\*\*',segment)[1].replace(',',''))
    assert sum(v for _,v in rows)==reported
    return {'provider_rows':rows,'reported_active_fee_rows':reported,'distinct_providers':len(rows),
            'positive_providers':sum(v>0 for n,v in rows),
            'replay_changed_rows':None,'actual_wrong_rows':None,'new_field_losses':None}
def check_pair(expected,observations):
    """Proposed diagnostic envelope only; existing signed owner route supplies fields.
    A function/projection result is not an observed consumer response.
    A matched pair is a candidate for the closure owner's assessment, never a closure.
    """
    keyfields=('tracking_id','course_id','field','year','audience','evidence_hash','canonical_revision')
    if any(expected.get(k) is None for k in keyfields):return 'UNKNOWN_KEY'
    if expected.get('canonical_at') is None:return 'UNKNOWN_CLOCK'
    by={}
    for x in observations:
        if x.get('consumer') not in ('website_v3','zoho_v3'):continue
        if any(x.get(k)!=expected[k] for k in keyfields):continue
        if x.get('channel')!='observed_response' or x.get('signed') is not True:continue
        if x.get('observed_at') is None:continue
        try:
            if datetime.fromisoformat(x['observed_at'])<datetime.fromisoformat(expected['canonical_at']):continue
        except (ValueError,TypeError):continue
        if x['consumer'] in by and by[x['consumer']]['normalised_value']!=x['normalised_value']:
            return 'CONFLICTING_OBSERVATIONS'
        by[x['consumer']]=x
    if any(x['normalised_value']!=expected['normalised_value'] for x in by.values()):return 'VALUE_MISMATCH'
    return 'PAIR_CANDIDATE_ONLY' if len(by)==2 else 'PAIR_UNKNOWN'
def replay_outcome(a,b):
    """Classify reader replay only, no admissions or active membership change inferred."""
    keys=('course_id','field','year','audience','evidence_hash','mapping_version','settings_hash')
    if any(a.get(k) is None or a.get(k)!=b.get(k) for k in keys):return 'NONCOMPARABLE'
    if a.get('reader_head') is None or b.get('reader_head') is None:return 'UNKNOWN_BUILD'
    if 'outcome' not in a or 'outcome' not in b:return 'UNKNOWN_RESULT'
    if a['outcome']=='read' and b['outcome']=='held':return 'READ_TO_HELD_NOT_COVERAGE_LOSS'
    if a['outcome']=='held' and b['outcome']=='read':return 'HELD_TO_READ_NOT_ADMISSION'
    if a['outcome']==b['outcome'] and a.get('value')==b.get('value'):return 'UNCHANGED_REPLAY'
    return 'CHANGED_REPLAY_NEEDS_SOURCE_CHECK'
class Tests(unittest.TestCase):
    def setUp(self):
        self.rows=extract()
        self.e={'tracking_id':'fixture','course_id':'uuid-1','field':'tuition','year':2027,
                'audience':'international','evidence_hash':'hash1','canonical_revision':'r1',
                'canonical_at':'2026-12-15T12:00:00+00:00','normalised_value':['AUD',100,'annual']}
        self.w=dict(self.e,consumer='website_v3',channel='observed_response',signed=True,observed_at='2026-12-15T12:01:00+00:00')
        self.z=dict(self.w,consumer='zoho_v3')
        self.r=dict(course_id='uuid-1',field='tuition',year=2027,audience='international',evidence_hash='H',mapping_version=1,settings_hash='S',reader_head='head1',outcome='read',value=100)
    def test_actual_19(self):self.assertEqual(len(self.rows),19)
    def test_actual_seven(self):
        self.assertEqual(Counter(x['field'] for x in self.rows if x['main_scoped_pass']),{'tuition':5,'intakes':1,'english_requirements':1})
        self.assertEqual(len({x['cricos'] for x in self.rows if x['main_scoped_pass']}),6)
    def test_actual_two_disputed(self):
        self.assertEqual({x['tracking_id'] for x in self.rows if x['disposition']=='DISPUTED_EXTRA_SCOPE'},{'FB-9.C20-01','FB-7.C01-02'})
    def test_actual_no_credit(self):self.assertTrue(all(x['closure_credit']==x['new_admission_credit']==0 for x in self.rows))
    def test_actual_distinct_key(self):
        self.assertEqual({x['field'] for x in self.rows if x['cricos']=='077470M'},{'tuition','intakes'})
        self.assertEqual({x['field'] for x in self.rows if x['cricos']=='117352D'},{'english_requirements','academic_entry'})
    def test_actual_exposure(self):
        x=exposure();self.assertEqual((x['reported_active_fee_rows'],x['distinct_providers'],x['positive_providers']),(1077,7,6))
        self.assertIsNone(x['new_field_losses'])
    def test_actual_open_register(self):self.assertIn('827 = 195 verified + 16 retired + 35 held + 581 open',SRC['feedback'])
    def test_actual_zoho_unmeasured(self):self.assertIn('Zoho per field: not measured',SRC['feedback'])
    def test_pair_positive(self):self.assertEqual(check_pair(self.e,[self.w,self.z]),'PAIR_CANDIDATE_ONLY')
    def test_website_only(self):self.assertEqual(check_pair(self.e,[self.w]),'PAIR_UNKNOWN')
    def test_function_is_not_observed(self):self.assertEqual(check_pair(self.e,[self.w,dict(self.z,channel='function_projection')]),'PAIR_UNKNOWN')
    def test_wrong_field(self):self.assertEqual(check_pair(self.e,[self.w,dict(self.z,field='intakes')]),'PAIR_UNKNOWN')
    def test_wrong_id(self):self.assertEqual(check_pair(self.e,[self.w,dict(self.z,tracking_id='sibling')]),'PAIR_UNKNOWN')
    def test_stale_revision(self):self.assertEqual(check_pair(self.e,[self.w,dict(self.z,canonical_revision='r0')]),'PAIR_UNKNOWN')
    def test_stale_clock(self):self.assertEqual(check_pair(self.e,[self.w,dict(self.z,observed_at='2026-12-15T11:59:00+00:00')]),'PAIR_UNKNOWN')
    def test_mismatch(self):self.assertEqual(check_pair(self.e,[self.w,dict(self.z,normalised_value=['AUD',100,'total'])]),'VALUE_MISMATCH')
    def test_repeat_not_second_consumer(self):self.assertEqual(check_pair(self.e,[self.w,self.w]),'PAIR_UNKNOWN')
    def test_conflicting_repeat(self):self.assertEqual(check_pair(self.e,[self.w,dict(self.w,normalised_value=9),self.z]),'CONFLICTING_OBSERVATIONS')
    def test_replay_hold_no_loss(self):self.assertEqual(replay_outcome(self.r,dict(self.r,reader_head='head2',outcome='held')),'READ_TO_HELD_NOT_COVERAGE_LOSS')
    def test_replay_read_no_gain(self):self.assertEqual(replay_outcome(dict(self.r,outcome='held'),dict(self.r,reader_head='head2')),'HELD_TO_READ_NOT_ADMISSION')
    def test_replay_different_evidence(self):self.assertEqual(replay_outcome(self.r,dict(self.r,evidence_hash='new')),'NONCOMPARABLE')
    def test_replay_different_mapping(self):self.assertEqual(replay_outcome(self.r,dict(self.r,mapping_version=2)),'NONCOMPARABLE')
    def test_replay_unknown(self):self.assertEqual(replay_outcome(self.r,{k:v for k,v in self.r.items() if k!='outcome'}),'UNKNOWN_RESULT')
    def test_replay_same(self):self.assertEqual(replay_outcome(self.r,dict(self.r,reader_head='head2')),'UNCHANGED_REPLAY')
if __name__=='__main__':
    rows=extract()
    with (ROOT/'consumer-pair-diagnostic-map.csv').open('w',newline='') as f:
        out=csv.DictWriter(f,fieldnames=list(rows[0]));out.writeheader();out.writerows(rows)
    print(json.dumps(exposure(),ensure_ascii=False))
    unittest.main(verbosity=2)
