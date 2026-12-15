"""S3-Build-Links independent revision 4/A4 recheck and receipt-only boundary.

Exact unmodified owner CLI on synthetic rows; actual A1 CSV STRUCTURAL
audit only (no owner production scoring, binding or write). Receipt contract
is a pure reference interface, not Pilot implementation. Static migration
replay uses previously pinned source. No SQL, runtime, network or Pilot edit.
""" 
import csv
import copy
import re
import runpy
from collections import Counter
import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
ADMIN = os.getenv("ADMIN_MAIN_ROOT")
G = "docs/platform/globaled-pim/"
REQ = G + "v7.2/coord-s1/2026-12-15/s2-link/"
PACK = G + "v7.4/evidence/au-dispatch/2026-12-15/"
def pin(name, local, sha):
    data = (Path(ADMIN)/REQ/name if ADMIN else HERE/"source"/local).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()==sha, name
    return data

REBIND = pin("score_rebind.py", "score_rebind-rev4.py",
             "e7a111466aef9738dab25b149659252444f5ba8b")
RECEIPT = pin("score_link_receipts.py", "score_link_receipts-rev2.py",
              "5e5ace04a87351dd02f868f1248161495913cbed")

def write_csv(path, records):
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("w",newline="",encoding="utf-8") as f:
        w=csv.DictWriter(f,fieldnames=sorted(set().union(*(r.keys() for r in records))))
        w.writeheader()
        w.writerows(records)

def execute(src, records):
    with tempfile.TemporaryDirectory() as d:
        root=Path(d)
        write_csv(root/PACK/"S2-synthetic.csv", [
            {"Provider UUID":"P","Link sample":f"https://uni.example.edu.au/course/{i}",
             "Sample link status":"active","Course UUID":f"S{i}"} for i in range(3)])
        write_csv(root/REQ/"S2-LINK-REBIND-REGISTER.csv",[{"course_uuid":"register-only"}])
        for f in ("v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE1-435.csv",
                  "v7.3/evidence/s1build/export-pack-20261215/R5-OBSERVED-435.csv"):
            write_csv(root/G/f,[{"course_uuid":"retired-synthetic"}])
        (root/"owner.py").write_bytes(src)
        write_csv(root/"in.csv",records)
        subprocess.run([sys.executable,"-I","owner.py","in.csv","out.csv"],
                       cwd=root,capture_output=True,text=True,check=True,timeout=15)
        return list(csv.DictReader(io.StringIO((root/"out.csv").read_text())))

U="https://uni.example.edu.au/course/a"
def valid(**kw):
    r=dict(key_id="K",job_id="J",ordinal="4",field="intake",year="2027",
           course_id="C",cricos="SYNTHETIC",provider_id="P",evidence_id="E",
           sha256="a"*64,url=U+"/2027",captured_at="2026-12-14T10:00:00Z",
           n_codes="1",prints_own_cricos="y",page_host="uni.example.edu.au",
           view="international",audience="",active_lock="",current_link_url="",
           current_link_status="",current_link_evidence_id="")
    r.update(kw)
    return r

def results(*records): return [r["result"] for r in execute(REBIND,records)]
def receipt(rid,**kw):
    r=dict(receipt_id=rid,course_id="C",cricos="SYNTHETIC",provider_id="P",
           link_row_id="L",action="refind",ts="2026-12-15T19:17:00Z",
           old_url=U+"/old",new_url=U+"/2027",old_evidence_id="E1",
           new_evidence_id="E2",old_sha256="b"*64,new_sha256="a"*64,job="J",
           actor="synthetic-actor",read_evidence_id="E2",read_sha256="a"*64,
           read_kind="fresh",read_job_id="RJ",job_item_ordinal="6",
           build="synthetic-build",read_started_at="2026-12-15T19:18:00Z",
           read_finished_at="2026-12-15T19:18:01Z",read_field="intake")
    r.update(kw)
    return r

def receipts(*rows):
    return {r["receipt_id"]:r for r in execute(RECEIPT,rows)}

S1=G+"v7.3/evidence/s1build/"
def pin_other(root,path,local,sha):
    data=(Path(root)/path if root else HERE/"source"/local).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()==sha,path
    return data

BOUND=pin_other(ADMIN,S1+"S1BUILD-EXPORT-0700-S2LINK-A1-BOUND.csv",
                "a1-bound-20261216.csv","41ad4123d6d5ec4aba707996e44c77a5bcdb98f8")
COPIES=pin_other(ADMIN,S1+"S1BUILD-EXPORT-0700-S2LINK-A1-COPIES.csv",
                 "a1-copies-20261216.csv","936e202968507c8287478fa5c2b38c65e4740100")
PILOT=os.getenv("PILOT_MAIN_ROOT")
DOWNSTREAM=pin_other(PILOT,"supabase/migrations/20261213147500_cf247_s1737_d74_downstream_requests.sql",
                     "refind-downstream.sql","e9481bcb17da0254dadf5b18f60d53d2bdd1ee50").decode()
ADMIT=pin_other(PILOT,"supabase/migrations/20261213291500_cf247_s1831_official_link_admit.sql",
                "refind-official-admit.sql","11a16a9b98669ebc6559ed5c675e05aa48bb3166").decode()
PREV=HERE/"d74-refind-receipt-provenance-interface.test.py"
assert hashlib.md5(PREV.read_bytes()).hexdigest()=="675f6c86c60b652d5c0cfefb45bfca4e"
PREV_NS=runpy.run_path(str(PREV))
def parse(blob): return list(csv.DictReader(io.StringIO(blob.decode())))

def append_citation(event, selected, artifact):
    """Synthetic proposed *receipt-only* contract, not executable Pilot logic.
    Retain the outcome even when a citation cannot be supported; validator
    holds the receipt. Never rebind, re-read, derive a hash, or change action.
    The selected proof SHA must be independently established at selection;
    newly reading a different/latest artifact by URL is not that proof.
    """
    out=copy.deepcopy(event)
    ev=out["detail"]["evidence"]
    h=selected.get("sha256")
    if (event["action"]=="course_page_refind"
        and selected.get("id") and ev["id"]==selected["id"]==artifact.get("id")
        and isinstance(h,str) and re.fullmatch("[0-9a-f]{64}",h)
        and h==artifact.get("sha256") and artifact.get("stored") is True):
        ev["sha256"]=h
    return out

class Recheck(unittest.TestCase):
    def test_01_previous_identity_and_five_pc_controls(self):
        good=valid()
        cases=[valid(prints_own_cricos="n"),valid(prints_own_cricos=""),valid(n_codes="2"),
               valid(evidence_id="",sha256=""),valid(sha256="not-a-hash"),
               valid(captured_at=""),valid(captured_at="2025-12-31T23:59:59Z"),
               valid(url="https://unrelated.example.net/course/a/2027"),
               valid(page_host="unrelated.example.net"),valid(url=U+"/2028"),
               valid(view="domestic"),valid(url="https://uni.example.edu.au/subject/a"),
               valid(provider_id="unknown-provider"),valid(active_lock="YES")]
        self.assertEqual(results(good,*cases),["PASS_PROPOSED"]+["FAIL"]*len(cases))
        self.assertEqual(results(valid(view="",audience=""),
            valid(url=U+"?audience=domestic",view=""),valid(captured_at="2026-02-30"),
            valid(url=U+"/2027?year=2026"),valid(page_host="")),
            ["HOLD","FAIL","FAIL","FAIL","FAIL"])

    def test_02_v4_active_link_variants_distinguish_rebind(self):
        got=execute(REBIND,[valid(current_link_status="active",current_link_url=U+"/2027/"),
            valid(current_link_status="active",current_link_url=U+"/2027#section"),
            valid(current_link_status="active",current_link_url=U+"/2027?view=int"),
            valid(current_link_status="active",current_link_url=U+"/other"),
            valid(current_link_status="active",current_link_url=""),
            valid(current_link_status="unknown",current_link_url=U+"/2027"),valid()])
        self.assertEqual([x["result"] for x in got],["LINK_STATE","LINK_STATE","HOLD","PASS_PROPOSED","HOLD","HOLD","PASS_PROPOSED"])
        self.assertIn("REBIND_OF_ACTIVE_LINK",got[3]["reasons"])
        self.assertEqual(got[6]["reasons"],"FIRST_BINDING")

    def test_03_v4_domestic_year_date_partial_pin_fixes(self):
        cases=[valid(view="dom",audience="international"),valid(view="international",audience="local"),
               valid(url=U+"?student-type=domestic"),valid(url=U+"?student2=domestic"),
               valid(url=U+"?audience=%64omestic"),valid(url=U+"/domestic"),valid(url=U+"?audience=local"),
               *[valid(url=U+f"/{y}") for y in (2009,2040,2099)],valid(url=U+"?year=%32%30%32%36"),
               valid(captured_at="2026-12-31T00:00:00Z"),valid(captured_at="2026-12-14not-a-time")]
        self.assertEqual(results(*cases),["FAIL"]*len(cases))
        self.assertEqual(results(valid(view="international",audience="unknown"),valid(job_id="")),
                         ["HOLD","HOLD"])
        a,b=execute(REBIND,[valid(active_lock="n",key_id="KA"),valid(active_lock="?")])
        self.assertEqual([a["result"],b["result"]],["PASS_PROPOSED","HOLD"])
        self.assertEqual((a["key_id"],a["provider_id"]),("KA","P"))

    def test_04_v4_remaining_time_and_missing_status_boundary(self):
        # Date is parsed, numeric clock and offset components are not.
        got=execute(REBIND,[valid(captured_at="2026-12-14T99:99:99+99:99"),
             valid(current_link_status="",current_link_url=U+"/2027"),
             valid(current_link_status="none",current_link_url=U+"/2027"),
             valid(key_id="",job_id="",ordinal="",field="",year="")])
        self.assertEqual([x["result"] for x in got],["PASS_PROPOSED"]*4)
        self.assertEqual([got[i]["reasons"] for i in (1,2)],["FIRST_BINDING"]*2)
        # All-blank pins are normal on non-W155 rows; require W155 export
        # cohort tagging and mandatory complete identity *outside* this code.

    def test_05_a1_actual_structural_join_not_scoring(self):
        b,c=map(parse,(BOUND,COPIES))
        self.assertEqual((len(b),len(c),len({x["course_id"] for x in b}),
                          len({x["course_id"] for x in c})),(20,35,20,8))
        idx={(x["course_id"],x["cricos"],x["provider_id"]):x for x in b}
        self.assertEqual(len(idx),20)
        def key(x): return (x["course_id"],x["cricos"],x["provider_id"])
        self.assertTrue(all(key(x) in idx for x in c))
        self.assertEqual(len({(key(x),x["evidence_id"]) for x in c}),35)
        self.assertEqual(sum(bool(x["link_id"]) for x in b),10)
        self.assertEqual(sum(bool(x["evidence_id"]) for x in b),8)
        self.assertEqual(sum(bool(idx[key(x)]["link_id"]) for x in c),30)
        self.assertEqual(len({key(x) for x in c if idx[key(x)]["link_id"]}),7)
        self.assertEqual(Counter(x["view"] for x in c),{"true":23,"false":12})
        self.assertEqual(Counter(x["n_codes"] for x in c),{"1":30,"2":5})
        self.assertTrue(all(re.fullmatch("[0-9a-f]{64}",x["sha256"]) for x in c))
        self.assertTrue({"prints_own_cricos","audience","current_link_status","current_link_url",
                         "current_link_evidence_id"}.isdisjoint(c[0]))
        simultaneous=[(x,idx[key(x)]) for x in c if x["evidence_id"]==idx[key(x)]["evidence_id"]]
        self.assertEqual({x["cricos"] for x,y in simultaneous},{"058839G","084256C"})
        self.assertTrue(all(x["sha256"]==y["sha256"] for x,y in simultaneous))
        self.assertEqual({x["cricos"]:x["url"]==y["url"] for x,y in simultaneous},
                         {"058839G":False,"084256C":True})
        self.assertEqual(Counter(x["view"] for x in c if x["cricos"]=="084256C"),{"true":5,"false":5})

    def test_06_a1_shape_controls_without_actual_scores(self):
        # A1 selection #3052 names the own-CRICOS filter and reader boolean.
        # It is an export contract, not row-level explicit yes or served heading.
        raw=valid(view="true",prints_own_cricos="")
        self.assertEqual(results(raw,valid(view="true"),valid(view="false"),
           valid(view="international",current_link_status="active",current_link_url=U+"/2027")),
           ["FAIL","HOLD","HOLD","LINK_STATE"])
        self.assertIn("FAIL_OWN_CODE_NOT_PROVEN",execute(REBIND,[raw])[0]["reasons"])
        self.assertIn("HOLD_AUDIENCE_UNPROVEN",execute(REBIND,[valid(view="true")])[0]["reasons"])

    def test_07_receipt_r2_url_controls_and_lineage_same_evidence(self):
        got=receipts(receipt("normal"),receipt("old",new_url=U+"/2027?year=2026"),
          receipt("dashed",new_url=U+"?student-type=domestic"),receipt("future",new_url=U+"/2040"),
          receipt("escaped",new_url=U+"?year=%32%30%32%36"),
          receipt("missing-new",new_sha256=""),receipt("missing-read",read_sha256=""),
          receipt("missing-both",new_sha256="",read_sha256=""),receipt("wrong-hash",read_sha256="c"*64),
          receipt("blank-kind",read_kind=""),receipt("unknown-kind",read_kind="unknown"),
          receipt("missing-caller",job="",actor=""))
        self.assertEqual(got["normal"]["url_verdict"],"SHAPE_OK")
        self.assertIn("FAIL_EDITION_2026",got["old"]["url_verdict"])
        self.assertIn("FAIL_DOMESTIC_VIEW",got["dashed"]["url_verdict"])
        self.assertIn("FAIL_EDITION_2040",got["future"]["url_verdict"])
        self.assertIn("FAIL_EDITION_2026",got["escaped"]["url_verdict"])
        self.assertEqual(got["normal"]["read_state"],"FRESH")
        for k in ("missing-new","missing-read","missing-both","wrong-hash","blank-kind","unknown-kind","missing-caller"):
            self.assertTrue(got[k]["read_state"].startswith("LINEAGE_HOLD:"),k)
        fields={"link_row_id","action","actor","new_sha256","read_sha256","read_evidence_id",
                "read_kind","job_item_ordinal","build"}
        self.assertFalse(fields-set(got["normal"]))

    def test_08_a4_receipt_integrity_is_separate_from_read_state(self):
        got=receipts(receipt("none",new_sha256="",read_kind="none",read_evidence_id=""),
          receipt("reuse",new_sha256="",read_kind="reuse"),receipt("stale",new_sha256="",read_evidence_id="E1"),
          receipt("writer-job-only",read_job_id="",job_item_ordinal="",build="",read_started_at="",read_finished_at="",read_field=""),
          receipt("read-before-receipt",read_started_at="2026-12-15T19:00:00Z",read_finished_at="2026-12-15T19:00:01Z"))
        self.assertEqual([got[k]["read_state"] for k in ("none","reuse","stale","writer-job-only","read-before-receipt")],
                         ["NO_READ","REUSE","STALE","FRESH","FRESH"])
        self.assertTrue({"read_job_id","read_started_at","read_finished_at","read_field"}.isdisjoint(got["read-before-receipt"]))
        # No-read/reuse/stale classifications are not validation of a link
        # receipt. FRESH is ID+digest+label+writer job, not later per-item proof.

    def test_09_a4_repeat_is_course_not_link_row(self):
        got=receipts(receipt("hash",course_id="HASH",old_url=U+"/2027",old_evidence_id="E2"),
            receipt("a1",ts="2026-12-15T19:17:01Z",link_row_id="L1",new_url=U+"/a",new_evidence_id="A"),
            receipt("b2",ts="2026-12-15T19:17:02Z",link_row_id="L2",new_url=U+"/b",new_evidence_id="B"),
            receipt("a3",ts="2026-12-15T19:17:03Z",link_row_id="L3",new_url=U+"/a",new_evidence_id="A"))
        self.assertEqual(got["hash"]["change_kind"],"SAME_ID_HASH_CHANGED")
        self.assertEqual(got["a3"]["revision_repeat"],"yes")

    def test_10_refind_receipt_only_scope_preserves_action_and_validation_boundary(self):
        body=PREV_NS["reconstruct"]()
        original=PREV_NS["receipt"](body)
        self.assertIn("values ('course_links', 'course_page_refind'",original)
        self.assertIn("'contract', 'pilot_write_v1'",original)
        self.assertNotIn("'sha256'",original)
        self.assertIn("for each row when (new.action='pilot_write_v1' and new.detail->>'contract'='pilot_write_v1'",DOWNSTREAM)
        self.assertIn("e.content_hash=new.detail#>>'{evidence,sha256}'",DOWNSTREAM)
        self.assertIn("'evidence', jsonb_build_object('id', c.evidence_id, 'url', c.source_url, 'sha256', c.content_hash",ADMIT)
        # Changing event action to pilot_write_v1 would change trigger
        # eligibility. No action/contract/by/log_id/reversal changes allowed.

    def test_11_receipt_only_citation_does_not_change_rebinding_outcome(self):
        event={"action":"course_page_refind","detail":{"contract":"pilot_write_v1","by":"course-page-cycle",
             "row_id":"LINK","course_id":"C","before":{"url":U+"/old"},
             "after":{"url":U,"status":"active"},"evidence":{"id":"E","url":U,"captured_at":"2026-12-14"},
             "reverse":{"log_id":"R"}}}
        selected={"id":"E","sha256":"a"*64}
        artifact={**selected,"stored":True}
        accepted=append_citation(event,selected,artifact)
        self.assertEqual(accepted["detail"]["evidence"].pop("sha256"),"a"*64)
        self.assertEqual(accepted,event)
        for sel,art in [(dict(selected,sha256=""),artifact),(dict(selected,sha256=None),dict(artifact,sha256=None)),
                        (selected,dict(artifact,sha256="b"*64)), (selected,dict(artifact,id="OTHER")),
                        (dict(selected,id="OTHER"),artifact),(selected,dict(artifact,stored=False)),
                        (dict(selected,sha256="not-a-hash"),artifact)]:
            self.assertEqual(append_citation(event,sel,art),event)
        # With no exact selected digest, retain original receipt and
        # validator HOLD; do not claim a hash by URL or latest capture.
        # This does not amend rebinding policy or authorize a correction of
        # the ten historical receipts.

if __name__=="__main__": unittest.main(verbosity=2)
