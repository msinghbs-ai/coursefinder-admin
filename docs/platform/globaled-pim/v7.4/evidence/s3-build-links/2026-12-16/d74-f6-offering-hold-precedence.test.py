"""S3-Build-Links / PC-V74-PARALLEL-01: historical owner handoff precedence.
Offline source and derived CSV replay only, no SQL/network/production/owner edits.
Inputs pinned to Admin 5755105637fa8d5893cc44283d7c04514c96e648 (except prior
register at Admin 3d4e8c88ce0ef0c5d0810ed11b1bdbdc2a662d08), and Pilot
7ea1ef132fb59456d228d785c00e7ba1871fbefa. Map exact paths to local names below.
The model does not execute PostgreSQL nor prove live mapping, eligibility,
actual page contents, campus, receipt, canonical results or any admission.
"""
import collections as co
import csv
import hashlib
import pathlib
import re
import sys
import unittest
from urllib.parse import urlsplit

ROOT = pathlib.Path(sys.argv[1]) if len(sys.argv)>1 else pathlib.Path(__file__).parent/"source"
A="docs/platform/globaled-pim/"
L=A+"v7.2/coord-s1/2026-12-15/s2-link/"
C=A+"v7.2/coord-s1/2026-12-16/coord-exports/"
S=A+"v7.3/evidence/s1build/"
M="supabase/migrations/"
PINS = {
 "f6-129-bodies-current.csv": (S+"S1BUILD-EXPORT-F6-STORED-BODIES-129.csv","fe17062da6a2687bd6d6135665398213603c4b10"),
 "f6-129-classified-current.csv": (A+"v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-F6-129-CLASSIFIED.csv","6149384dbf40ba459605009f4ba8aabdc25e6238"),
 "f6-134-facts-current.csv": (C+"F6-INTAKE-FACTS-134.csv","d21a5913b212158763867f7ed1f5808ed9a74c99"),
 "f6-register-1082.csv": (L+"S2-LINK-REBIND-REGISTER.csv","de22a72c214ea451b54339f57216f0255a863656"),
 "fe6-register.csv": (L+"S2-LINK-REBIND-REGISTER.csv","06df248f184b505f2b0a2c2ceee9f8e6b62d3ccc"),
 "f6-identity-71.csv": (L+"S2-LINK-F6-IDENTITY-CANDIDATES.csv","f64846369900ca260105f138afd870d0f8b4ec17"),
 "f8-calendars-current.csv": (C+"F8-APPROVED-2027-CALENDARS.csv","28df9649578625d03278e3110694a484ade3b3b6"),
 "refind-a2.sql": (M+"20261214010100_cf247_pra_a2_course_page_refind.sql","fe6929aef67cdc44de63eb79292b63e3d9031512"),
 "refind-gold1.sql": (M+"20261214100300_cf247_gold1_page_refind_stale_refusals.sql","e50d208839a0c660ae593f9084614ed550bf0a7e"),
 "refind-copy.sql": (M+"20261214110400_cf247_v72close_keep_right_copy.sql","42bb6523b4229fd3fcaf4fb68c72c859935c5084"),
 "refind-cache.sql": (M+"20261214140200_cf247_s1882_refind_pages_once_per_university.sql","7f8f686d8f2e3a40541ad8fe0aeba6498d30a6c7"),
 "refind-unifinder-writer.sql": (M+"20261215040000_cf247_v72_unifinder_link_writer.sql","6e283ce2fa50d0c28b780f10e163f7b45419bcad"),
}
# S2-Link 12:52 overlay: only exact evidence identities from the owner entry.
SCU = {
 "016182B":("e573a41a-e22b-4c73-8cef-f58b488e20c2","8cb4d7ce-cc98-482d-8835-f92f3e66150c","2206351"),
 "114987D":("022d7dad-adac-4144-bb86-4939dee68834","68acf592-b56c-4c5e-91c5-0245806383d8","2125600"),
 "113010C":("3148b8c9-6845-4151-8b2b-a7e385e9fe0a","9a39e3c7-c5d1-4761-810a-6b4240e284e3","3508100"),
}
HOLDS = {"096697A":("7dd93f02-e72c-4007-a885-63822cf90afc","76772531-3a56-42a1-8768-34115bcc23c6"),
         "096866M":("34a6112f-4f43-4aca-982c-9f9590867644","73a864b1-9184-4c6d-87d6-b4e6ac77a201")}

def pin(name):
    raw=(ROOT/name).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==PINS[name][1], name
    return raw.decode("utf-8-sig")

def rows(name):
    import io
    return list(csv.DictReader(io.StringIO(pin(name))))

def key(r): return (r["course_uuid"],r["evidence_id"])
def route(row, register):
    """Reconcile owner routes without treating candidate/heading as proof.
    Join using course UUID, not name/CRICOS alone. Current Link register HOLD
    supersedes stale identity-candidate queue. A different copy is not a release."""
    k=row["course_uuid"]
    if k in register:
        if register[k]["cricos"] != row["cricos"]:
            return "HOLD_KEY_MISMATCH",None
        return "BINDING_FIRST",None
    old=row["s2link_route"].split(":")[0]
    if row["cricos"] in SCU:
        cid,eid,code=SCU[row["cricos"]]
        if key(row)!=(cid,eid):
            return "HOLD_KEY_MISMATCH",None
        return "STEP2_CANDIDATE",code
    if old=="STEP2_CANDIDATE": return old,row["address_token"]
    if old=="STEP3_CANDIDATE": return old,None
    return "HOLD_UNCLASSIFIED",None

def host_owned(url,hosts):
    h=(urlsplit(url).hostname or "").lower().removeprefix("www.")
    return any(h==x or h.endswith("."+x) for x in hosts if x)

def owner_gate(*,scope,identity,retained,locked=False,calendar=False):
    """Deliberately conservative handoff guard, not an engine rewrite.
    Scope is an externally proved exact offering (AU vs overseas), not host,
    path substring, title, page_names_international, or common date alone."""
    if locked: return "HOLD_LOCK"
    if scope != "MATCH": return "HOLD_OFFERING_SCOPE"
    if not retained: return "HOLD_EVIDENCE"
    if not identity: return "HOLD_IDENTITY"
    if not calendar: return "HOLD_CALENDAR"
    return "CONDITIONAL_OWNER_REVIEW_ONLY"

def reconstruct():
    """Replay literal edits to refind body, no execution."""
    body=pin("refind-a2.sql").split("create or replace function security.course_page_refind_v1(",1)[1].split("end $function$;",1)[0]
    g=pin("refind-gold1.sql").split("v_def text := pg_get_functiondef('security.course_page_refind_v1",1)[1]
    old=re.findall(r"\$a\$(.*?)\$a\$",g.split("v_new text[] := array",1)[0],re.S)
    new=re.findall(r"\$b\$(.*?)\$b\$",g.split("v_new text[] := array",1)[1].split("$b$];",1)[0]+"$b$",re.S)
    def one(s,a,b):
        assert s.count(a)==1,a[:100]
        return s.replace(a,b,1)
    assert len(old)==len(new)==5
    for a,b in zip(old,new): body=one(body,a,b)
    pairs=re.findall(r"\('security\.course_page_refind_v1\(uuid,text,boolean,text\)',\s*\$o\$(.*?)\$o\$,\s*\$n\$(.*?)\$n\$\)",pin("refind-copy.sql"),re.S)
    assert len(pairs)==7
    for a,b in pairs: body=one(body,a,b)
    cache=pin("refind-cache.sql")
    def marker(n): return re.search(r"\b"+n+r" text := \$s\$(.*?)\$s\$;",cache,re.S)[1]
    start,end=marker("v_start"),marker("v_end")
    assert body.count(start)==body.count(end)==1 and body.index(start)<body.index(end)
    body=body[:body.index(start)]+marker("v_new_seg")+body[body.index(end):]
    return one(body,marker("v_decl_old"),marker("v_decl_new"))

class TestOfferingHold(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw=rows("f6-129-bodies-current.csv")
        cls.classes=rows("f6-129-classified-current.csv")
        cls.facts=rows("f6-134-facts-current.csv")
        cls.cands=rows("f6-identity-71.csv")
        cls.old={r["course_uuid"]:r for r in rows("fe6-register.csv")}
        cls.current={r["course_uuid"]:r for r in rows("f6-register-1082.csv")}
        cls.f8=rows("f8-calendars-current.csv")
        cls.body=reconstruct()

    def test_01_all_exact_blob_pins(self):
        for name in PINS: pin(name)

    def test_02_historical_population_exact_join(self):
        self.assertEqual((len(self.raw),len({r["evidence_id"] for r in self.raw})),(131,129))
        self.assertEqual(len(self.classes),131)
        self.assertEqual(len(self.facts),134)
        self.assertEqual(len(self.cands),71)
        self.assertEqual(len({key(r) for r in self.cands}),71)
        selected={key(r) for r in self.classes if r["identity_gate"].startswith("IDENTITY_FIRST")}
        self.assertEqual({key(r) for r in self.cands},selected)
        self.assertTrue(selected <= {key(r) for r in self.raw})
        self.assertTrue(selected <= {key(r) for r in self.facts})

    def test_03_register_delta_exact_supersession(self):
        self.assertEqual((len(self.old),len(self.current)),(1080,1082))
        self.assertEqual(set(self.current)-set(self.old),{v[0] for v in HOLDS.values()})
        self.assertEqual(self.old,{k:self.current[k] for k in self.old})
        for k,(cid,eid) in HOLDS.items():
            r=self.current[cid]
            self.assertEqual((r["cricos"],r["class_"],r["proposed_binding"],r["verified_gain"]),(k,"VARIANT_PAGE","","0"))
            c=next(x for x in self.cands if key(x)==(cid,eid))
            self.assertTrue(c["s2link_route"].startswith("STEP3_CANDIDATE"))
            self.assertEqual(route(c,self.current),("BINDING_FIRST",None))

    def test_04_exact_reconciled_queue_not_new_export(self):
        original=co.Counter(r["s2link_route"].split(" ")[0].split(":")[0] for r in self.cands)
        self.assertEqual(original,{"BINDING_FIRST":11,"STEP2_CANDIDATE":13,"STEP3_CANDIDATE":47})
        final=co.Counter(route(r,self.current)[0] for r in self.cands)
        self.assertEqual(final,{"BINDING_FIRST":13,"STEP2_CANDIDATE":16,"STEP3_CANDIDATE":42})
        still_identity=[r for r in self.cands if route(r,self.current)[0].startswith("STEP")]
        self.assertEqual(len(still_identity),58)
        self.assertEqual(sum(r["in_s2reader_i26"]=="yes" for r in still_identity),15)
        extend=[r for r in still_identity if not r["in_s2reader_i26"]]
        self.assertEqual(len(extend),43)
        self.assertEqual(co.Counter(route(r,self.current)[0] for r in extend),{"STEP2_CANDIDATE":9,"STEP3_CANDIDATE":34})
        for k,(cid,eid,code) in SCU.items():
            r=next(r for r in self.cands if key(r)==(cid,eid))
            self.assertTrue(r["bound_link"].rstrip("/").endswith("-"+code))
            self.assertEqual(route(r,self.current),("STEP2_CANDIDATE",code))
            self.assertEqual(route(dict(r,evidence_id="wrong"),self.current),("HOLD_KEY_MISMATCH",None))
        # Another evidence ID for held course does not clear the hold.
        for k,(cid,eid) in HOLDS.items():
            r=next(r for r in self.cands if key(r)==(cid,eid))
            self.assertEqual(route(dict(r,evidence_id="new-unproved"),self.current),("BINDING_FIRST",None))

    def test_05_exact_two_f6_receipts_own_host_not_offering(self):
        actual=[]
        for k,(cid,eid) in HOLDS.items():
            r=next(x for x in self.raw if key(x)==(cid,eid))
            c=next(x for x in self.classes if key(x)==(cid,eid))
            self.assertEqual(r["stored_source_url"],self.current[cid]["current_link"])
            self.assertTrue(host_owned(r["stored_source_url"],("monash.edu",)))
            self.assertTrue(urlsplit(r["stored_source_url"]).path.startswith("/indonesia/"))
            self.assertEqual((r["text_status"],r["cricos_on_document"],r["page_names_international"]),("READ","no","yes"))
            self.assertEqual(len(r["content_sha256_12"]),12)
            self.assertEqual(c["f6_class"],"DATED_2027_START_CANDIDATE")
            self.assertIn("11 January 2027",c["evidence_lines"])
            self.assertIn("bad63b363b1a [commencement]",r["intake_lines"])
            self.assertIn("11e71a329cac [orientation]",r["intake_lines"])
            actual.append(r)
        self.assertEqual(len({r["evidence_id"] for r in actual}),2)
        self.assertEqual(len({r["content_sha256_12"] for r in actual}),2)
        self.assertEqual({r["captured"] for r in actual},{"2026-11-03","2026-10-04"})
        self.assertFalse({"sha256","reader_job_id","reader_ordinal","page_title","heading","offering_country"} & set(actual[0]))

    def test_06_rule_b_independent_hold(self):
        f8=[r for r in self.f8 if r["provider"]=="Monash"]
        self.assertEqual(len(f8),2)
        self.assertEqual({r["date"] for r in f8},{"2027-03-01","2027-07-26"})
        self.assertEqual({r["proposal_id"] for r in f8},{"ad9a7a0e-72bc-43e4-b41d-63beaa0eca0c"})
        self.assertIn("HOLD",f8[0]["rule_b_reading_for_candidates"])
        self.assertEqual(owner_gate(scope="MISMATCH",identity=True,retained=True,calendar=True),"HOLD_OFFERING_SCOPE")
        self.assertEqual(owner_gate(scope="MATCH",identity=True,retained=True,calendar=False),"HOLD_CALENDAR")

    def test_07_writer_page_refusal_and_refind_different_fences(self):
        writer=pin("refind-unifinder-writer.sql")
        h=writer.split("CREATE OR REPLACE FUNCTION security.d74_link_page_refusal_v1",1)[1].split("$function$;",1)[0]
        for anchor in ("v_host = h or v_host like '%.' || h","p_rules->'domestic'","p_rules->'refuse'","LINK_SEARCH_PAGE","LINK_NOT_PAGE_OF_RECORD"):
            self.assertIn(anchor,h)
        self.assertIn("security.d74_link_page_refusal_v1(p_provider",writer.split("reasons as (",1)[1])
        for anchor in ("v_dom := security.reader_rule_v1(v_pid, 'all', 'domestic_view_patterns', null)",
                       "v_refused := array(select r.url from pipeline.page_rejections",
                       "union select b.url from pipeline.course_page_blocks", "k.raw_url <> all (v_refused)",
                       "security.course_page_link_matches_store_v1(v_pid, p_course)", "if v_proven and v_pref is null then",
                       "if v_keys = 1 then v_best := v_top -> 0;"):
            self.assertIn(anchor,self.body)
        self.assertNotIn("d74_link_page_refusal_v1",self.body)
        self.assertNotIn("link_refuse_url_patterns",self.body)
        self.assertNotIn("offering_country",self.body)
        # A previously proved binding may stand even when no candidate
        # remains; this does not independently certify its offering.
        self.assertIn("return case when v_proven then jsonb_build_object('course_id', p_course, 'outcome', 'already_proven'",self.body)
        self.assertIn("else jsonb_build_object('course_id', p_course, 'outcome', 'no_proven_page'",self.body)
        self.assertIn("coalesce(g.identity_basis, '') = 'manual'",self.body)
        # Same-provider host alone is a host fence, not AU offering evidence.
        self.assertTrue(host_owned("https://www.monash.edu/indonesia/example",("monash.edu",)))
        self.assertFalse(host_owned("https://monash.edu.example/indonesia/example",("monash.edu",)))
        # Generic hypothetical configured path refusal for writer, not a live
        # Monash mapping or change: refind requires its own exclusion proof.
        toy="https://uni.example/overseas/course"
        self.assertTrue(re.search(r"^https://uni[.]example/overseas/",toy,re.I))
        self.assertTrue(host_owned(toy,("uni.example",)))

    def test_08_scope_does_not_follow_title_code_or_date(self):
        for scope in ("MISMATCH","UNKNOWN","CONFLICT"):
            self.assertEqual(owner_gate(scope=scope,identity=True,retained=True,calendar=True),"HOLD_OFFERING_SCOPE")
        self.assertEqual(owner_gate(scope="MATCH",identity=False,retained=True,calendar=True),"HOLD_IDENTITY")
        self.assertEqual(owner_gate(scope="MATCH",identity=True,retained=False,calendar=True),"HOLD_EVIDENCE")
        self.assertEqual(owner_gate(scope="MATCH",identity=True,retained=True,calendar=True,locked=True),"HOLD_LOCK")
        self.assertEqual(owner_gate(scope="MATCH",identity=True,retained=True,calendar=True),"CONDITIONAL_OWNER_REVIEW_ONLY")

if __name__=="__main__":
    unittest.main(argv=[sys.argv[0]],verbosity=2)
