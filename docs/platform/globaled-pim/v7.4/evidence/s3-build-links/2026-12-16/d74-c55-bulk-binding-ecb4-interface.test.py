"""PC-V74-PARALLEL-01 / LINKS-1408-C55-BINDING-ECB4.
Offline source/CSV evidence + synthetic counterexamples only. No DB/SQL
execution, runtime access, capture, calls, mutations, or owner scoring.
Run: python d74-c55-bulk-binding-ecb4-interface.test.py [source directory]
"""
import collections
import csv
import hashlib
import pathlib
import re
import sys
import unittest
from dataclasses import dataclass, replace
from urllib.parse import urlsplit

ROOT = pathlib.Path(sys.argv.pop(1)) if len(sys.argv) > 1 and not sys.argv[1].startswith("-") else pathlib.Path(__file__).parent / "source"
PINS = {
    "bulk-s1906-current.sql": "f2e8a02ae551ceb6519aaa3b8af3721beb466a92",
    "d82-active-routes.csv": "3c2d8dfb71049791deb5cc32ffdb3029285fff70",
    "refind-a2.sql": "fe6929aef67cdc44de63eb79292b63e3d9031512",
    "v72-link-writer.sql": "6e283ce2fa50d0c28b780f10e163f7b45419bcad",
    "refind-cycle.sql": "84b620b49d7c15d4a6e2be23831108c09db2f022",
    "refind-time.sql": "9a978ebc16b99ba74e54e6eee09270d947b4a8fc",
    "d74-same-course-page-v2.sql": "f3d4c18c991b9a2544223b08af5a73f4eda6e026",
    "f6-identity-71.csv": "f64846369900ca260105f138afd870d0f8b4ec17",
    "f6-identity-71-rev2.csv": "95d3a083359d1e472692cc9c48a3ddbb194d8cfc",
}
def text(name):
    return (ROOT / name).read_text(encoding="utf-8")
def rows(name):
    with (ROOT / name).open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))
def git_blob(data):
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()

A = "https://example.invalid/course/a"
B = "https://example.invalid/course/b"
H = "a" * 64
KEY = "synthetic-course-1"

@dataclass(frozen=True)
class Binding:
    course: str = KEY
    url: str = A
    status: str = "bound"
    read_status: str = "read"
    evidence: str = "copy-1"

@dataclass(frozen=True)
class Decision:
    course: str = KEY
    source_url: str = A
    candidate_hash: str = H
    instant: int = 20
    reasons: tuple = ("BULK_NOT_BOUND_OFFICIAL_PAGE", "BULK_PROOF_BASIS_PROVED")

@dataclass(frozen=True)
class Event:
    """Synthetic joined coverage history, not inferred from link after.url.
    'complete' asserts verified history through candidate decision, including
    absence of intervening changes; caller must obtain that proof from owner."""
    receipt_id: str = "r1"
    coverage_event_receipt_id: str = "r1"
    actor: str = "course-page-cycle"
    instant: int = 10
    before: Binding = Binding()
    after: Binding = Binding(url=B)
    decision_state: Binding = Binding(url=B)
    complete: bool = True

def bulk_binding_passes(d, binding):
    # Only this single conjunct of s1906; not admission or hydration.
    return bool(binding and d.source_url and binding.course == d.course and
                binding.status == "bound" and binding.read_status == "read" and
                binding.url == d.source_url)

def shape_only_same_page(a, b):
    # Synthetic trailing-slash example only; not the production comparator,
    # not a substitute for declared provider mapping or identity proof.
    x,y = urlsplit(a),urlsplit(b)
    return (x.scheme,x.netloc,x.path.rstrip("/"),x.query)==(y.scheme,y.netloc,y.path.rstrip("/"),y.query)

def correlate(d, e):
    if not (d.source_url and re.fullmatch(r"[0-9a-f]{64}",d.candidate_hash or "") and
            "BULK_NOT_BOUND_OFFICIAL_PAGE" in d.reasons and e.complete and e.actor and
            e.receipt_id and e.receipt_id == e.coverage_event_receipt_id and e.instant < d.instant and
            all(x and x.course == d.course for x in (e.before,e.after,e.decision_state)) and
            e.after == e.decision_state):
        return "UNKNOWN"
    if bulk_binding_passes(d,e.decision_state):
        return "INCONSISTENT_HOLD"
    if e.after.status != "bound":
        return "UNBOUND_HOLD"
    if e.after.read_status != "read":
        return "READ_STATUS_HOLD"
    if not bulk_binding_passes(d,e.before):
        return "PRE_EXISTING_MISMATCH"
    if e.before.url == e.after.url:
        return "NO_URL_TRANSITION"
    if shape_only_same_page(d.source_url,e.after.url):
        return "STRICT_SHAPE_MISMATCH"
    return "SUPPORTED_URL_TRANSITION_CONTRIBUTION"  # other reasons remain held

@dataclass(frozen=True)
class Prepared:
    course: str = KEY
    source: str = A
    evidence_hash: str = H
    job: str = "existing-job"
    ordinal: int = 1
    build: str = "reader-build"
    rules_digest: str = "rules-digest"
    binding: Binding = Binding()

def compare_for_existing_writer(prepared,current,locked=False,retired=False,receipt_seen=False):
    """Interface proposal; never opens a writer. Stale prep cannot grant
    authority, bypass validator or create a second writer."""
    if locked or retired:
        return "HOLD"
    if not all((prepared.course,prepared.source,prepared.job,prepared.ordinal,
                prepared.build,prepared.rules_digest)) or not re.fullmatch(r"[0-9a-f]{64}",prepared.evidence_hash):
        return "HOLD"
    if prepared != current or prepared.binding.course != prepared.course:
        return "STALE"
    if receipt_seen:
        return "ALREADY_RECEIPTED"
    return "EXISTING_ATOMIC_WRITER_RECHECK_REQUIRED"

class OfflineTests(unittest.TestCase):
    def test_01_pinned_inputs(self):
        for file,sha in PINS.items():
            self.assertEqual(git_blob((ROOT/file).read_bytes()),sha,file)

    def test_02_bulk_is_strict_coverage_gate_not_link_comparator(self):
        s=text("bulk-s1906-current.sql")
        gate=s[s.index("case when not exists (select 1 from pipeline.coverage_course_pages b"):].split(" end,",1)[0]
        for x in ("b.course_id = m.course_id","b.status = 'bound'","b.read_status = 'read'",
                  "b.url = m.source_url","BULK_NOT_BOUND_OFFICIAL_PAGE"):
            self.assertIn(x,gate)
        self.assertNotIn("course_links",gate)
        self.assertNotIn("d74_same_course_page",gate)
        self.assertIn("e.content_hash, e.source_url",s)
        self.assertIn("'BULK_PROOF_' || upper(pr.check_key)",s)
        self.assertIn("d74_same_course_page_v2(p_provider, p_link, p_source)",text("d74-same-course-page-v2.sql"))
        d=Decision()
        self.assertTrue(bulk_binding_passes(d,Binding(evidence="different-copy")))
        self.assertFalse(bulk_binding_passes(d,Binding(status="pending")))
        self.assertFalse(bulk_binding_passes(d,Binding(read_status="pending")))
        self.assertFalse(bulk_binding_passes(d,Binding(course="other-course")))
        self.assertTrue(shape_only_same_page(A,A+"/"))
        self.assertFalse(bulk_binding_passes(d,Binding(url=A+"/")))

    def test_03_writer_receipt_is_not_coverage_transition(self):
        s=text("v72-link-writer.sql")
        e5=s[s.index("if item.kind = 'rebind' then"):s.index("if item.kind in ('read_page', 'no_link') then")]
        self.assertIn("l.url = item.url",e5)
        self.assertIn("set evidence_id = item.evidence_id",e5)
        self.assertIn("'before', jsonb_build_object('evidence_id'",e5)
        self.assertIn("'sha256', item.sha256",e5)
        self.assertIn("'field', 'official_course_url'",e5)
        self.assertIn("'field', 'course_url'",s)
        self.assertIn("update pipeline.coverage_course_pages g set evidence_id = item.evidence_id",s)
        self.assertIn("coalesce(nullif(g.candidates->>'final_url', ''), g.url) = item.url",s)
        self.assertIn("'link_receipt', v_receipt",s)
        self.assertIn("BOUND_COPY_NOT_MOVED",s)
        a=text("refind-a2.sql")
        self.assertIn("v_rebind := security.course_page_rebind_v1",a)
        self.assertIn("read_status = 'read'",a)
        self.assertIn("v_state.url is distinct from v_best->>'url'",a)
        receipt=a[a.index("values ('course_links', 'course_page_refind'"):a.index("returning id into v_ev;")]
        self.assertIn("'by', coalesce(p_actor",receipt)
        self.assertNotIn("'sha256'",receipt)
        self.assertIn("true, 'course-page-cycle'",text("refind-cycle.sql"))

    def test_04_link_count_cannot_determine_actual_rewrites(self):
        # Two possible populations with identical counts; not C55 data.
        same=[(i,A,A) for i in range(35)]+[(i,A,A) for i in range(20)]
        changed=[(i,A,A) for i in range(35)]+[(i,A,B) for i in range(20)]
        for pop in (same,changed):
            self.assertEqual((len(pop),len({x[0] for x in pop})),(55,35))
        self.assertEqual(sum(a!=b for _,a,b in same),0)
        self.assertEqual(sum(a!=b for _,a,b in changed),20)

    def test_05_causal_join_requires_complete_keyed_and_ordered_history(self):
        d,e=Decision(),Event()
        self.assertEqual(correlate(d,e),"SUPPORTED_URL_TRANSITION_CONTRIBUTION")
        self.assertIn("BULK_PROOF_BASIS_PROVED",d.reasons) # still a separate refusal
        for x in (replace(e,complete=False),replace(e,actor=""),replace(e,instant=20),
                  replace(e,coverage_event_receipt_id="different"),replace(e,decision_state=Binding(url=A)),
                  replace(e,before=Binding(course="other")),replace(e,after=Binding(course="other"))):
            self.assertEqual(correlate(d,x),"UNKNOWN")
        self.assertEqual(correlate(replace(d,candidate_hash=H[:12]),e),"UNKNOWN")
        self.assertEqual(correlate(replace(d,course="other"),e),"UNKNOWN")

    def test_06_refusal_modes_not_rewrite(self):
        d=Decision()
        def event(before,after):
            return Event(before=before,after=after,decision_state=after)
        self.assertEqual(correlate(d,event(Binding(url=B),Binding(url=B,evidence="new"))),"PRE_EXISTING_MISMATCH")
        self.assertEqual(correlate(d,event(Binding(),Binding(read_status="pending"))),"READ_STATUS_HOLD")
        self.assertEqual(correlate(d,event(Binding(),Binding(status="pending"))),"UNBOUND_HOLD")
        self.assertEqual(correlate(d,event(Binding(),Binding(url=A+"/"))),"STRICT_SHAPE_MISMATCH")
        self.assertEqual(correlate(d,event(Binding(),Binding(evidence="new"))),"INCONSISTENT_HOLD")

    def test_07_d82_inventory_nonadditive_and_conditional(self):
        r={x["name"]:x for x in rows("d82-active-routes.csv")}
        def pair(keys):
            return tuple(sum(int(r[k][f]) for k in keys) for f in ("runs_24h","total_s_24h"))
        self.assertEqual(pair(("course-page-cycle","d74-official-links")),(745,11882))
        self.assertEqual(pair(("page-moved-daily","page-cricos-index","link-refresh-daily","brain-page-moved")),(988,33))
        self.assertEqual(r["course-page-cycle"]["via"],"dispatcher-B")
        self.assertEqual(r["d74-official-links"]["via"],"dispatcher-A")
        for k in ("course-page-cycle","d74-official-links"):
            self.assertEqual(r[k]["slice"],"ECB-4")
            self.assertEqual(r[k]["d82_class"],"MOVE-TO-CONTAINER")
            self.assertIn("S1-Build",r[k]["owner"])
            self.assertIn("S3-Build-Links",r[k]["owner"])

    def test_08_rechecked_prep_is_not_a_write_permit(self):
        p=Prepared()
        self.assertEqual(compare_for_existing_writer(p,p),"EXISTING_ATOMIC_WRITER_RECHECK_REQUIRED")
        for x in (replace(p,job="late"),replace(p,ordinal=2),replace(p,evidence_hash="b"*64),
                  replace(p,build="changed"),replace(p,rules_digest="changed"),replace(p,binding=Binding(url=B))):
            self.assertEqual(compare_for_existing_writer(p,x),"STALE")
        self.assertEqual(compare_for_existing_writer(p,p,locked=True),"HOLD")
        self.assertEqual(compare_for_existing_writer(p,p,retired=True),"HOLD")
        self.assertEqual(compare_for_existing_writer(p,p,receipt_seen=True),"ALREADY_RECEIPTED")

    def test_09_f6_owner_rev2_exact_recount(self):
        a={r["course_uuid"]:r for r in rows("f6-identity-71.csv")}
        b={r["course_uuid"]:r for r in rows("f6-identity-71-rev2.csv")}
        self.assertEqual(set(a),set(b)); self.assertEqual(len(b),71)
        self.assertEqual({b[k]["cricos"] for k in b if a[k]!=b[k]},
                         {"096697A","096866M","0101136","016182B","113010C","114987D"})
        def grouping(r): return r["s2link_route"].split()[0].rstrip(":")
        c=collections.Counter(grouping(r) for r in b.values())
        self.assertEqual(c,{"BINDING_FIRST":13,"STEP2_CANDIDATE":17,"STEP3_CANDIDATE":41})
        extra=collections.Counter(grouping(r) for r in b.values()
                                  if grouping(r)!="BINDING_FIRST" and not r["in_s2reader_i26"])
        self.assertEqual(extra,{"STEP2_CANDIDATE":10,"STEP3_CANDIDATE":33})
        self.assertEqual(sum(r["verified_gain"]!="0" for r in b.values()),0)
        r=next(r for r in b.values() if r["cricos"]=="0101136")
        self.assertEqual((r["address_token"],r["course_uuid"],r["evidence_id"]),
            ("2125150","9b37a3e9-e00d-4101-a6d8-f4ee1b36c83a","d000f263-490f-4d88-8fec-bc99def00c32"))

if __name__=="__main__":
    unittest.main(verbosity=2)
