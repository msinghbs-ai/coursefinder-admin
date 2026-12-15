"""Independent revision-3 replay requested by PC #2994 and S2-Link #3008.

Both exact owner scripts execute unchanged in an isolated temporary directory
with synthetic CSVs. Counterexample assertions describe observed scorer
output, not acceptance, production incidence, or authority for a write.
No SQL, network, Pilot mutation, exporter or competing scorer.
"""
import csv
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

REBIND = pin("score_rebind.py", "score_rebind-rev3.py",
             "8d7a9c826f321e0c716c083d54f70513cc65b88e")
RECEIPT = pin("score_link_receipts.py", "score_link_receipts-rev3.py",
              "42171cf391c98ba0ed027fe49630bff071f42998")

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
           read_kind="fresh",read_job_id="RJ",read_item_ordinal="6",
           reader_build="synthetic-build")
    r.update(kw)
    return r

def receipts(*rows):
    return {r["receipt_id"]:r for r in execute(RECEIPT,rows)}

class Recheck(unittest.TestCase):
    def test_01_prior_2975_identity_and_evidence_controls_now_reject(self):
        base=valid()
        cases=[valid(prints_own_cricos="n"),valid(prints_own_cricos=""),valid(n_codes="2"),
               valid(evidence_id="",sha256=""),valid(sha256="not-a-hash"),
               valid(captured_at=""),valid(captured_at="2025-12-31T23:59:59Z"),
               valid(url="https://unrelated.example.net/course/a/2027"),
               valid(page_host="unrelated.example.net"),valid(url=U+"/2028"),
               valid(view="domestic"),valid(url="https://uni.example.edu.au/subject/a"),
               valid(provider_id="unknown-provider"),valid(active_lock="YES")]
        self.assertEqual(results(base,*cases),["PASS_PROPOSED"]+["FAIL"]*len(cases))

    def test_02_all_five_pc_2994_residuals_now_fail_or_hold(self):
        self.assertEqual(results(valid(view="",audience=""),
            valid(url=U+"?audience=domestic",view=""),
            valid(captured_at="2026-02-30"),valid(url=U+"/2027?year=2026"),
            valid(page_host="")),["HOLD","FAIL","FAIL","FAIL","FAIL"])

    def test_03_normalised_lock_and_queue_identity_controls(self):
        a,b,c=execute(REBIND,[valid(active_lock="n",key_id="KA",job_id="JA",ordinal="2"),
                              valid(active_lock="false",key_id="KB",job_id="JB",ordinal="3"),
                              valid(active_lock="?")])
        self.assertEqual([a["result"],b["result"],c["result"]],["PASS_PROPOSED","PASS_PROPOSED","HOLD"])
        self.assertEqual([(r["key_id"],r["job_id"],r["ordinal"],r["field"],r["year"]) for r in [a,b]],
                         [("KA","JA","2","intake","2027"),("KB","JB","3","intake","2027")])

    def test_04_active_same_literal_routes_but_equivalent_or_other_active_does_not(self):
        self.assertEqual(results(
            valid(current_link_status="active",current_link_url=U+"/2027/"),
            valid(current_link_status="active",current_link_url=U+"/2027#section"),
            valid(current_link_status="active",current_link_url=U+"/other"),
            valid(current_link_status="active",current_link_url=""),
            valid(current_link_status="unknown",current_link_url=U+"/2027")),
            ["LINK_STATE"]+["PASS_PROPOSED"]*4)
        # Different active link can be legitimate for register rebind, but
        # W155 must distinguish first binding from revision and unknown state.

    def test_05_domestic_variants_and_conflicting_audience_accepted(self):
        records=[valid(view="dom",audience="international"),
                 valid(view="international",audience="local"),
                 valid(url=U+"?student-type=domestic"),
                 valid(url=U+"?student2=domestic"),
                 valid(url=U+"?audience=%64omestic")]
        self.assertEqual(results(*records),["PASS_PROPOSED"]*5)
        self.assertEqual(results(valid(url=U+"/domestic"),
                                 valid(url=U+"?audience=local")),["FAIL","FAIL"])

    def test_06_year_token_range_and_escaped_year_residuals(self):
        self.assertEqual(results(*[valid(url=U+f"/{year}") for year in (2009,2040,2099)],
                                  valid(url=U+"?year=%32%30%32%36")),["PASS_PROPOSED"]*4)
        self.assertEqual(results(valid(url=U+"/2027?edition=2026")),["FAIL"])

    def test_07_actual_date_versus_end_of_year_and_key_pin_boundary(self):
        a,b,c=execute(REBIND,[valid(captured_at="2026-12-31T00:00:00Z"),
                              valid(captured_at="2026-12-14not-a-time"),
                              valid(key_id="",job_id="",ordinal="",field="",year="")])
        self.assertEqual([x["result"] for x in (a,b,c)],["PASS_PROPOSED"]*3)
        self.assertNotIn("provider_id",c)
        # 2026-12-31 is future as of this run; if annual window intentional,
        # source export still must establish actual time and exact W155 pins.

    def test_08_x1_without_international_evidence_holds(self):
        p={k:valid()[k] for k in ("evidence_id","sha256","url","captured_at","n_codes","page_host")}
        row=dict(course_id="synthetic-AUT-like",cricos="SYNTHETIC",provider_id="P",
                 pages_json=json.dumps([p]),active_lock="")
        self.assertEqual(results(row),["HOLD"])
        p["audience"]="international"
        row["pages_json"]=json.dumps([p])
        self.assertEqual(results(row),["PASS_PROPOSED"])
        # Synthetic X1 shape only; actual AUT exact A2 key guard still held.

    def test_09_a4_direct_url_controls_and_residuals(self):
        got=receipts(receipt("normal"),receipt("old",new_url=U+"/2027?year=2026"),
                     receipt("domestic",new_url=U+"?audience=local"),
                     receipt("dashed",new_url=U+"?student-type=domestic"),
                     receipt("future",new_url=U+"/2040"),
                     receipt("escaped",new_url=U+"?year=%32%30%32%36"))
        self.assertEqual(got["normal"]["url_verdict"],"SHAPE_OK")
        self.assertIn("FAIL_EDITION_2026",got["old"]["url_verdict"])
        self.assertIn("FAIL_DOMESTIC_VIEW",got["domestic"]["url_verdict"])
        self.assertEqual([got[k]["url_verdict"] for k in ("dashed","future","escaped")],["SHAPE_OK"]*3)

    def test_10_a4_no_lineage_still_fresh_and_output_drops_source_pins(self):
        got=receipts(receipt("control"),receipt("missing-new",new_sha256=""),
                     receipt("missing-read",read_sha256=""),receipt("missing-both",new_sha256="",read_sha256=""),
                     receipt("wrong-hash",read_sha256="c"*64),receipt("blank-kind",read_kind=""),
                     receipt("unknown-kind",read_kind="unknown"),receipt("missing-caller",job="",actor=""),
                     receipt("none",read_kind="none"),receipt("stale",read_evidence_id="E1"))
        suspect=("control","missing-new","missing-read","missing-both","wrong-hash","blank-kind","unknown-kind","missing-caller")
        self.assertEqual([got[k]["read_state"] for k in suspect],["FRESH"]*8)
        self.assertEqual([got[k]["read_state"] for k in ("none","stale")],["NO_READ","STALE"])
        self.assertTrue({"link_row_id","action","actor","new_sha256","read_sha256","read_evidence_id",
                         "read_kind","read_job_id","read_item_ordinal","reader_build"}.isdisjoint(got["control"]))
        # Missing hash/caller evidence needs separate mandatory upstream hold,
        # not raw FRESH. These synthetic rows aren't the ten actual receipts.

    def test_11_a4_same_id_changed_hash_and_cross_link_repeat(self):
        got=receipts(receipt("hash",course_id="HASH",old_url=U+"/2027",old_evidence_id="E2"),
            receipt("a1",ts="2026-12-15T19:17:01Z",link_row_id="L1",new_url=U+"/a",new_evidence_id="A"),
            receipt("b2",ts="2026-12-15T19:17:02Z",link_row_id="L2",new_url=U+"/b",new_evidence_id="B"),
            receipt("a3",ts="2026-12-15T19:17:03Z",link_row_id="L3",new_url=U+"/a",new_evidence_id="A"),
            receipt("retired",course_id="retired-synthetic"))
        self.assertEqual(got["hash"]["change_kind"],"SAME")
        self.assertEqual(got["a3"]["revision_repeat"],"yes")
        self.assertEqual(got["retired"]["register_effect"],"RETIRED_NO_ACTION")
        # Course-level recurrence is not row-level replay; retired must stay
        # excluded even when historical read_state is FRESH.

if __name__=="__main__":
    unittest.main(verbosity=2)
