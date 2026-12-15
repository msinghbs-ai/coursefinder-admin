"""Offline R5 history proof intake proposal for QA, not S2-L1's scorer.

Existing 07:00 owner route only. #2562 reported full applied-scope aggregates
(1,041 courses; 1,220 evidence rows; 3,292 fee rows; 590 intake rows).
S2-L1's priority R5 post-state file covers 435 keys with 427 evidence rows
before/after and no fee/intake/receipt identity data. Counts are valuable but
are not immutable history proof; scope and row ownership must not be swapped.
No export, SQL, raw content, new job or production access. Optional derived
proof shape for data already available through an authorised owner route;
do not request additional data, and leave unavailable proof pending.
"""
import csv
import hashlib
import json
import unittest
from pathlib import Path

SRC = Path(__file__).resolve().parent / "r5-source"
RUN = "93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a"
REQUEST = "l1:decision-e-postcheck"
PRIORITY_HASH = "60324ed63a78f075791ee85a80b60166243bf663f7cb1d619862cf5817d9afbb"
KINDS = {"evidence","fee","intake","receipt"}

def priority_source():
    for name,digest in {
        "expected435.csv":"e01509781cdff5b668c4ac1467453caa",
        "observed435.csv":"140539f3f270913a9f25206c3a7b78d4",
        "manifest.json":"1001a618054b85c0db616e6a614b7da9",
    }.items():
        assert hashlib.md5((SRC/name).read_bytes()).hexdigest() == digest
    with (SRC/"expected435.csv").open(encoding="utf-8-sig",newline="") as f:
        expected = list(csv.DictReader(f))
    with (SRC/"observed435.csv").open(encoding="utf-8-sig",newline="") as f:
        observed = list(csv.DictReader(f))
    manifest = json.loads((SRC/"manifest.json").read_text())
    entry = next(r for r in manifest["requests"] if r["request"] == REQUEST)
    keys = {r["course_uuid"] for r in expected}
    assert len(keys) == len(expected) == len(observed) == entry["count"] == 435
    assert keys == {r["course_uuid"] for r in observed} == set(entry["keys"])
    assert entry["sha256"] == PRIORITY_HASH
    # Exact owner algorithm (compact JSON strings sorted, then compact array).
    packed = sorted(json.dumps([k,entry["field"],entry["year"]],separators=(",",":")) for k in keys)
    digest = hashlib.sha256(json.dumps(packed,separators=(",",":")).encode()).hexdigest()
    assert digest == PRIORITY_HASH
    assert all(r["retirement_run"] == RUN[:8] for r in observed)
    return keys, (sum(int(r["evidence_rows_before"]) for r in observed),
                  sum(int(r["evidence_rows_after"]) for r in observed))

def history_review(expected_keys, proof):
    """Proposed evidence classifier, not acceptance or release decision.

    Each opaque row is (kind, stable_id, owning_course_uuid, payload_digest).
    Digest covers material historical field binding, value/period/source and
    receipt-to-evidence association as applicable; the owner defines a stable
    schema and does not include mutable housekeeping timestamps. No raw values.
    Sections must cover requested keys/kinds explicitly, including known-empty.
    """
    if proof.get("run") != RUN or proof.get("scope") != REQUEST:
        return "PENDING_EXACT_SCOPE"
    if not proof.get("request_digest") or proof["request_digest"] != PRIORITY_HASH:
        return "PENDING_EXACT_SCOPE"
    if set(proof.get("keys", [])) != expected_keys or len(proof.get("keys",[])) != len(expected_keys):
        return "PENDING_EXACT_SCOPE"
    if (not proof.get("before_ref") or not proof.get("after_ref")
            or proof.get("before_independent_of_after") is not True
            or not proof.get("fingerprint_schema")):
        return "PENDING_INDEPENDENT_BASELINE"
    if set(proof.get("kinds",[])) != KINDS:
        return "PENDING_HISTORY_KINDS"
    wanted={(key,kind) for key in expected_keys for kind in KINDS}
    before,after=proof.get("before"),proof.get("after")
    if before is None or after is None:
        return "PENDING_HISTORY_PROOF"
    if {tuple(x) for x in proof.get("before_complete",[])} != wanted or {tuple(x) for x in proof.get("after_complete",[])} != wanted:
        return "PENDING_EXPLICIT_KEY_KIND_COVERAGE"

    def index(rows):
        result={}
        for row in rows:
            if not isinstance(row, (tuple,list)) or len(row)!=4 or any(type(v) is not str for v in row):
                return None
            kind,ident,key,digest=row
            token=(kind,ident)
            if kind not in KINDS or key not in expected_keys or not ident or not digest or token in result:
                return None
            result[token]=(key,digest)
        return result

    b,a=index(before),index(after)
    if b is None or a is None:
        return "INVALID_HISTORY_IDENTITY"
    if set(b)-set(a):
        return "ADVERSE_MISSING_HISTORICAL_ID"
    if any(a[k][0]!=value[0] for k,value in b.items()):
        return "ADVERSE_HISTORICAL_OWNER_CHANGE"
    if any(a[k][1]!=value[1] for k,value in b.items()):
        return "ADVERSE_HISTORICAL_CONTENT_OR_LINEAGE_CHANGE"
    return "ELIGIBLE_FOR_QA_HISTORY_REVIEW"

A="synthetic-course-a"
B="synthetic-course-b"
def synthetic():
    rows=[("evidence","e1",A,"hash-e1"),("fee","f1",A,"hash-f1"),
          ("intake","i1",B,"hash-i1"),("receipt","r1",B,"hash-r1")]
    coverage=[(key,kind) for key in (A,B) for kind in sorted(KINDS)]
    return {"run":RUN,"scope":REQUEST,"request_digest":PRIORITY_HASH,
            "keys":[A,B],"before_ref":"synthetic pre-apply archive",
            "after_ref":"synthetic current snapshot","before_independent_of_after":True,
            "fingerprint_schema":"synthetic derived identity and immutable payload v1",
            "kinds":list(KINDS),"before_complete":coverage[:],"after_complete":coverage[:],
            "before":rows[:],"after":rows[:]}

class Tests(unittest.TestCase):
    def test_exact_priority_manifest_not_full_applied_scope(self):
        keys,counts=priority_source()
        self.assertEqual(len(keys),435)
        self.assertEqual(counts,(427,427))
        self.assertNotEqual(counts,(1220,1220))
    def test_actual_count_only_not_history_proof(self):
        keys,_=priority_source()
        self.assertEqual(history_review(keys,{"run":RUN,"scope":REQUEST,
                         "request_digest":PRIORITY_HASH,"keys":list(keys),
                         "evidence_counts":(427,427)}),"PENDING_INDEPENDENT_BASELINE")
    def test_full_scope_aggregate_not_priority_scope(self):
        p=synthetic();p["scope"]="full 1041 retirement scope"
        self.assertEqual(history_review({A,B},p),"PENDING_EXACT_SCOPE")
    def test_same_cardinality_wrong_member(self):
        p=synthetic();p["keys"]=[A,"other"]
        self.assertEqual(history_review({A,B},p),"PENDING_EXACT_SCOPE")
    def test_reconstructed_now_not_independent_preapply(self):
        p=synthetic();p["before_independent_of_after"]=False
        self.assertEqual(history_review({A,B},p),"PENDING_INDEPENDENT_BASELINE")
    def test_missing_receipt_kind(self):
        p=synthetic();p["kinds"].remove("receipt")
        self.assertEqual(history_review({A,B},p),"PENDING_HISTORY_KINDS")
    def test_absence_not_proven_empty_key_kind(self):
        p=synthetic();p["before_complete"].remove((A,"intake"))
        self.assertEqual(history_review({A,B},p),"PENDING_EXPLICIT_KEY_KIND_COVERAGE")
    def test_all_opaque_rows_retained_review_only(self):
        self.assertEqual(history_review({A,B},synthetic()),"ELIGIBLE_FOR_QA_HISTORY_REVIEW")
    def test_added_history_not_loss(self):
        p=synthetic();p["after"].append(("fee","f2",B,"new-hash"))
        self.assertEqual(history_review({A,B},p),"ELIGIBLE_FOR_QA_HISTORY_REVIEW")
    def test_same_row_count_replaced_fee_id(self):
        p=synthetic();p["after"][1]=("fee","f2",A,"hash-f1")
        self.assertEqual(history_review({A,B},p),"ADVERSE_MISSING_HISTORICAL_ID")
    def test_same_ids_fee_moved_course(self):
        p=synthetic();p["after"][1]=("fee","f1",B,"hash-f1")
        self.assertEqual(history_review({A,B},p),"ADVERSE_HISTORICAL_OWNER_CHANGE")
    def test_same_id_changed_fee_content(self):
        p=synthetic();p["after"][1]=("fee","f1",A,"changed-basis")
        self.assertEqual(history_review({A,B},p),"ADVERSE_HISTORICAL_CONTENT_OR_LINEAGE_CHANGE")
    def test_same_id_changed_intake_period(self):
        p=synthetic();p["after"][2]=("intake","i1",B,"changed-period")
        self.assertEqual(history_review({A,B},p),"ADVERSE_HISTORICAL_CONTENT_OR_LINEAGE_CHANGE")
    def test_same_id_changed_receipt_link(self):
        p=synthetic();p["after"][3]=("receipt","r1",B,"changed-evidence")
        self.assertEqual(history_review({A,B},p),"ADVERSE_HISTORICAL_CONTENT_OR_LINEAGE_CHANGE")
    def test_malformed_row_fails(self):
        p=synthetic();p["after"].append(("receipt",{},"bad","bad"))
        self.assertEqual(history_review({A,B},p),"INVALID_HISTORY_IDENTITY")
    def test_duplicate_identity_fails(self):
        p=synthetic();p["after"].append(p["after"][0])
        self.assertEqual(history_review({A,B},p),"INVALID_HISTORY_IDENTITY")
    def test_wrong_run_fails(self):
        p=synthetic();p["run"]="other"
        self.assertEqual(history_review({A,B},p),"PENDING_EXACT_SCOPE")
    def test_explicit_all_empty_both_snapshots(self):
        p=synthetic();p["before"]=[];p["after"]=[]
        self.assertEqual(history_review({A,B},p),"ELIGIBLE_FOR_QA_HISTORY_REVIEW")

if __name__=="__main__":
    unittest.main(verbosity=2)
