"""Synthetic negative controls for the existing S2-L1 scorer and R5 history gate.
Run with S2_L1_CHECKER=/path/to/pinned/decision_e_check.py. No live inputs or DB.
Do not substitute this fixture for the S2-L1 owned real scorer.
"""
import csv
import os
import subprocess
import sys
import tempfile
import unittest
from collections import Counter
from pathlib import Path

RUN = "93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a"
KEY_A = "00000000-0000-0000-0000-000000000001"
KEY_B = "00000000-0000-0000-0000-000000000002"

def preflight(expected, observed):
    """Illustrative input-only contract, not a replacement row verdict."""
    target = Counter(expected)
    actual = Counter(r["course_uuid"] for r in observed)
    if any(n != 1 for n in target.values()) or target != actual:
        return "KEYSET_INVALID"
    if any(r.get("retirement_run") != RUN for r in observed):
        return "RUN_UNPROVED"
    return "INPUT_VALID_ONLY"

def retention(before_ids, after_ids):
    """Immutable pre-apply membership, not a count comparison."""
    if before_ids is None or after_ids is None:
        return "PENDING"
    if len(before_ids) != len(set(before_ids)) or len(after_ids) != len(set(after_ids)):
        return "FAIL"
    return "PASS" if set(before_ids) <= set(after_ids) else "FAIL"

def row(key=KEY_A, **kw):
    return dict(course_uuid=key,lifecycle="inactive",cricos_registration="inactive",
                retirement_run=RUN,website_v3="excluded",zoho_v3="excluded",
                search="removed",open_enrichment_items="0",
                evidence_rows_before="1",evidence_rows_after="1") | kw

class ExportBoundary(unittest.TestCase):
    def run_existing(self, observations):
        path = Path(os.environ.get("S2_L1_CHECKER", "r5-source/decision_e_check.py")).resolve()
        self.assertTrue(path.exists(), "Pinned existing scorer required")
        with tempfile.TemporaryDirectory() as t:
            a,b,c = [Path(t)/n for n in ("expected.csv","observed.csv","output.csv")]
            a.write_text("course_uuid\n"+KEY_A+"\n")
            with b.open("w",newline="") as f:
                w=csv.DictWriter(f,fieldnames=list(row())); w.writeheader(); w.writerows(observations)
            return subprocess.run([sys.executable,"-I",str(path),str(a),str(b),str(c)],
                                  capture_output=True,text=True)
    def test_valid_existing_positive(self):
        self.assertEqual(self.run_existing([row()]).returncode,0)
        self.assertEqual(preflight([KEY_A],[row()]),"INPUT_VALID_ONLY")
    def test_conflicting_duplicate_hidden_by_last_row(self):
        # Actual pinned scorer overwrites by UUID; the first listed result disappears.
        observations=[row(website_v3="listed"),row()]
        self.assertEqual(self.run_existing(observations).returncode,0)
        self.assertEqual(preflight([KEY_A],observations),"KEYSET_INVALID")
    def test_duplicate_even_if_identical(self):
        self.assertEqual(preflight([KEY_A],[row(),row()]),"KEYSET_INVALID")
    def test_prefix_wrong_run_passes_original(self):
        observations=[row(retirement_run=RUN[:8]+"-0000-0000-0000-000000000000")]
        self.assertEqual(self.run_existing(observations).returncode,0)
        self.assertEqual(preflight([KEY_A],observations),"RUN_UNPROVED")
    def test_missing_or_extra_key(self):
        for obs in ([row(KEY_B)],[row(),row(KEY_B)],[]):
            self.assertEqual(preflight([KEY_A],obs),"KEYSET_INVALID")
    def test_duplicate_manifest(self):
        self.assertEqual(preflight([KEY_A,KEY_A],[row(),row()]),"KEYSET_INVALID")
    def test_equal_count_but_replaced_history(self):
        self.assertEqual(self.run_existing([row()]).returncode,0)
        self.assertEqual(retention(["prior-evidence"],["replacement-evidence"]),"FAIL")
    def test_retained_and_additional_history(self):
        self.assertEqual(retention(["prior-evidence"],["prior-evidence","new-evidence"]),"PASS")
    def test_zero_counts_unproved_immutable_set(self):
        self.assertEqual(retention(None,[]),"PENDING")
        self.assertEqual(retention([],[]),"PASS")
    def test_duplicate_history_id(self):
        self.assertEqual(retention(["a"],["a","a"]),"FAIL")

if __name__ == "__main__": unittest.main(verbosity=2)
