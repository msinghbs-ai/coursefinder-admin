"""S3-Build-Links / W155: source-pinned *counterexamples*, not scorer approval.

Execute S2-Link's unchanged exact current score_rebind.py in a disposable
directory with a synthetic planning pack and synthetic W155 export. The
reported PASS_PROPOSED values are observations of the real scorer, not
production results. No remote calls, SQL, new exporter, binding or Pilot edit.
The owner retains scoring and the 154+1 live key list has not arrived.
"""
import csv
import hashlib
import io
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from collections import Counter

HERE = Path(__file__).resolve().parent
ADMIN = os.getenv("ADMIN_MAIN_ROOT")
OLDER = os.getenv("ADMIN_PREVIOUS_ROOT")
REQ = "docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/"
PACK = "docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15"

def pinned(root, file, local, sha):
    b = (Path(root) / file if root else HERE / "source" / local).read_bytes()
    assert hashlib.sha1(b"blob " + str(len(b)).encode() + b"\0" + b).hexdigest() == sha, file
    return b

SCORER = pinned(ADMIN, REQ + "score_rebind.py", "score_rebind.py",
                "d157a107e24e79f5d7f994ad5baa8097e56df182")
PREVIOUS = pinned(OLDER, REQ + "S2-LINK-EXPORT-REQUEST-KEYS-0700.csv", "link-0700-keys-1069.csv",
                  "3e8ce6e90bc43d1821d2e570b71247c8a98470dd")
CURRENT = pinned(ADMIN, REQ + "S2-LINK-EXPORT-REQUEST-KEYS-0700.csv", "link-0700-keys-1092.csv",
                 "5ce42d3b57a720fd93179b67a8bd092e90a4cca5")
REGISTER = pinned(ADMIN, REQ + "S2-LINK-REBIND-REGISTER.csv", "link-rebind-register-1062.csv",
                  "e8a5c388ff7b6195fbd0837e50645585021fe290")
CENSUS = pinned(ADMIN, REQ + "S2-LINK-SHARED-LINK-CENSUS.csv", "link-shared-census.csv",
                "d2a12a617d3598d71edce89adda6bfa06091cb28")
RETIRED = pinned(ADMIN, "docs/platform/globaled-pim/v7.4/evidence/s2-l1/2026-12-15/RETIRED-IN-S2-LINK-REBIND-85.csv",
                 "retired-in-rebind-85.csv", "142f0d1cb9f0f481129f88604dbf3db25f8c2990")

def rows(data):
    return list(csv.DictReader(io.StringIO(data.decode("utf-8-sig"), newline="")))

def write_csv(path, records):
    cols = sorted(set().union(*(r.keys() for r in records)))
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        w.writerows(records)

def valid(**kw):
    row = dict(key_id="synthetic-key", job_id="synthetic-job", ordinal="4",
               course_id="synthetic-course", cricos="SYNTHETIC", provider_id="synthetic-provider",
               evidence_id="synthetic-evidence", sha256="a"*64,
               url="https://uni.example.edu.au/course/a/2027",
               captured_at="2026-12-14T10:00:00Z", n_codes="1", prints_own_cricos="y",
               page_host="uni.example.edu.au", view="international", active_lock="",
               current_link_url="", current_link_status="", current_link_evidence_id="")
    row.update(kw)
    return row

def exact_owner(records):
    with tempfile.TemporaryDirectory() as d:
        root = Path(d)
        pack = root / PACK
        pack.mkdir(parents=True)
        write_csv(pack / "S2-synthetic.csv", [{"Provider UUID":"synthetic-provider",
                  "Link sample":"https://uni.example.edu.au/course/a"}])
        (root / "score_rebind.py").write_bytes(SCORER)
        write_csv(root / "rows.csv", records)
        cp = subprocess.run([sys.executable, "-I", "score_rebind.py", "rows.csv", "out.csv"],
                            cwd=root, capture_output=True, text=True, check=True, timeout=15)
        return rows((root / "out.csv").read_bytes())

def results(records):
    return [r["result"] for r in exact_owner(records)]

class W155(unittest.TestCase):
    def test_actual_owner_positive_and_existing_negatives(self):
        cases = [valid(), valid(n_codes="2"), valid(active_lock="YES"),
                 valid(url="https://uni.example.edu.au/course/a/2026"),
                 valid(view="domestic"), valid(url="https://uni.example.edu.au/subject/a"),
                 valid(provider_id="unknown-provider")]
        self.assertEqual(results(cases), ["PASS_PROPOSED"] + ["FAIL"]*6)

    def test_actual_flat_shape_ignores_explicit_own_code_negative_or_missing(self):
        # W155 is a list of unjudged stored copies, not guaranteed positive
        # identity. One code can be the only code belonging to a sibling.
        missing = valid()
        missing.pop("prints_own_cricos")
        self.assertEqual(results([valid(prints_own_cricos="n"), missing]),
                         ["PASS_PROPOSED", "PASS_PROPOSED"])

    def test_actual_export_can_pass_missing_or_invalid_evidence_pins(self):
        cases = [valid(evidence_id="", sha256=""), valid(sha256="not-a-hash"),
                 valid(captured_at=""), valid(captured_at="2025-12-31T23:59:59Z")]
        self.assertEqual(results(cases), ["PASS_PROPOSED"]*4)

    def test_actual_scorer_trusts_supplied_page_host_not_source_address(self):
        self.assertEqual(results([
            valid(url="https://unrelated.example.net/course/a/2027"),
            valid(url="https://unrelated.example.net/course/a/2027",page_host="unrelated.example.net"),
        ]), ["PASS_PROPOSED", "FAIL"])

    def test_actual_future_edition_and_unknown_view_do_not_establish_current_identity(self):
        cases = [valid(url="https://uni.example.edu.au/course/a/2028"),
                 valid(url="https://uni.example.edu.au/course/a",view=""),
                 valid(url="https://uni.example.edu.au/course/a?audience=domestic",view="")]
        self.assertEqual(results(cases), ["PASS_PROPOSED"]*3)

    def test_actual_nonempty_lock_strings_are_all_treated_as_locked(self):
        # Owner must establish encoding (blank means no lock in current scorer).
        self.assertEqual(results([valid(active_lock="n"), valid(active_lock="false"),
                                  valid(active_lock="")]), ["FAIL","FAIL","PASS_PROPOSED"])

    def test_actual_current_link_status_not_used_and_queue_key_lost(self):
        a = valid(key_id="key-A",job_id="job-A",ordinal="1",
                  current_link_status="active",
                  current_link_url="https://uni.example.edu.au/course/a",
                  current_link_evidence_id="old-copy")
        b = valid(key_id="key-B",job_id="job-B",ordinal="2")
        out = exact_owner([a,b])
        self.assertEqual([r["result"] for r in out], ["PASS_PROPOSED"]*2)
        self.assertEqual(out[0],out[1])
        self.assertTrue({"key_id","job_id","ordinal","current_link_status"}.isdisjoint(out[0]))
        # Distinct queue keys may share a course and evidence. No inferred W155
        # per-key routing/closure from these identical output records.

    def test_current_manifest_exact_delta_retained_old_rows_no_retired_keys(self):
        old, new, reg, cens, retired = map(rows, [PREVIOUS,CURRENT,REGISTER,CENSUS,RETIRED])
        key = lambda es: {e["course_uuid"]:e for e in es}
        a,b,g = key(old), key(new), key(reg)
        self.assertEqual((len(old),len(new),len(b),len(reg),len(g)),(1069,1092,1092,1062,1062))
        self.assertEqual({k:b[k] for k in a},a)
        delta = set(b)-set(a)
        self.assertEqual(len(delta),23)
        self.assertEqual({b[k]["items"] for k in delta},{"B1"})
        self.assertEqual({g[k]["class_"] for k in delta},{"VARIANT_PAGE"})
        nonowners={r["course_uuid"] for r in cens if r["reading"]=="NON_OWNER_ON_OTHER_PAGE"}
        self.assertEqual(len(nonowners),24)
        self.assertEqual(delta,nonowners-set(a))
        self.assertTrue(nonowners<=set(b)&set(g))
        retired_ids=set(key(retired))
        self.assertFalse(set(b)&retired_ids)
        self.assertFalse(set(g)&retired_ids)
        self.assertEqual((len(cens),len({r["url"] for r in cens})),(590,208))
        self.assertEqual(Counter(r["reading"] for r in cens),
             {"SHARED_EXACT_TITLE":382,"MIXED_NO_SLUG_OWNER":117,"OWNER":67,"NON_OWNER_ON_OTHER_PAGE":24})
        self.assertEqual(sum("B1" in r["items"].split() for r in new),1033)
        # Census is a historical link classification, not a proof of common
        # row ownership, active lifecycle now, or 356/154+1 intersection.

if __name__ == "__main__":
    unittest.main(verbosity=2)
