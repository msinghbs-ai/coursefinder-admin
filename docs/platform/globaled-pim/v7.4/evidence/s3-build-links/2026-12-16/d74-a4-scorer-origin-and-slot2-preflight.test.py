"""Offline, source-pinned interface regression probes.

No new scorer or exporter: execute only the owner's exact receipt main()
AST, with URL classification stubbed out, on synthetic local CSVs.
No SQL execution, Pilot mutation, network, capture or production data.
Observed counterexamples are expected results, NOT acceptance PASSes.
"""
import ast
import collections
import csv
import hashlib
import io
import os
import pathlib
import re
import tempfile
import unittest
from contextlib import redirect_stdout

HERE = pathlib.Path(__file__).resolve().parent
ADMIN = os.getenv("ADMIN_MAIN_ROOT")
PILOT = os.getenv("PILOT_MAIN_ROOT")
SLOT2 = os.getenv("PILOT_SLOT2_ROOT")
OLD_ADMIN = os.getenv("ADMIN_PREVIOUS_ROOT")
REQ = "docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/"
MIG = "supabase/migrations/"

def pinned(root, file, fallback, sha):
    data = (pathlib.Path(root) / file if root else HERE / fallback).read_bytes()
    actual = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    if actual != sha:
        raise AssertionError(f"source drift {file}: {actual} != {sha}")
    return data.decode("utf-8")

SCORER = pinned(ADMIN, REQ + "score_link_receipts.py", "source/score_link_receipts-current.py",
                "f335c9955ff539ba49c63280f622bd09072d4834")
KEYS = pinned(ADMIN, REQ + "S2-LINK-EXPORT-REQUEST-KEYS-0700.csv", "source/link-0700-keys-1069.csv",
              "3e8ce6e90bc43d1821d2e570b71247c8a98470dd")
REQUEST = pinned(ADMIN, REQ + "S2-LINK-EXPORT-REQUESTS-FOR-0700.md", "source/link-0700-request-1069.md",
                 "fea6adf8295d8ee25257f3ebb7c32c1e4b95b2cc")
OLD_KEYS = pinned(OLD_ADMIN, REQ + "S2-LINK-EXPORT-REQUEST-KEYS-0700.csv", "source/link-0700-keys-corrected.csv",
                  "98536da814d0f1ccf0c38bdf181ebce9432544ac")
RETIRED = pinned(ADMIN, "docs/platform/globaled-pim/v7.4/evidence/s2-l1/2026-12-15/RETIRED-IN-S2-LINK-REBIND-85.csv",
                 "source/retired-in-rebind-85.csv", "142f0d1cb9f0f481129f88604dbf3db25f8c2990")
S1959 = pinned(PILOT, MIG + "20261217170300_cf247_s1959_v74_reader_admission_alignment.sql",
               "source/s1959-slot1-fd9b3cc94.sql", "82ccd60a072dae96900bf24e49771305a79d3164")
S1961 = pinned(PILOT, MIG + "20261217170200_cf247_s1961_search_refresh_sync_trigger.sql",
               "source/s1961-search-refresh.sql", "7597d93013b554d91dd335b4d28f49033318deaa")
SLOT = pinned(SLOT2, MIG + "20261217170400_cf247_v74_link_state_reconciliation.sql",
              "review/supabase/migrations/20261217170400_cf247_v74_link_state_reconciliation.sql",
              "16e3c573acba311d0eb7e28a9b7bc64c55f6b307")
BASELINE = pinned(PILOT, "supabase/live-capture/baseline/schema.sql",
                  "review/supabase/live-capture/baseline/schema.sql", "7a11b6c86a84f1e9f98a5614186813a406647749")

def exact_main(rows, retired=()):
    # Only main() is used. Import-time owner domain/shape loading is not
    # executed; stub URL result so the provenance branch is isolated.
    tree = ast.parse(SCORER)
    defs = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == "main"]
    assert len(defs) == 1
    namespace = {"csv": csv, "collections": collections,
                 "url_verdict": lambda *_: "SHAPE_OK", "regc": set(), "RETIRED": set(retired)}
    exec(compile(ast.Module(body=defs, type_ignores=[]), "pinned-owner-main", "exec"), namespace)
    with tempfile.TemporaryDirectory() as d:
        src, dst = pathlib.Path(d) / "in.csv", pathlib.Path(d) / "out.csv"
        columns = sorted(set().union(*(r.keys() for r in rows)))
        with src.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=columns)
            w.writeheader()
            w.writerows(rows)
        with redirect_stdout(io.StringIO()):
            result = namespace["main"](src, dst)
        with dst.open(newline="") as f:
            assert len(list(csv.DictReader(f))) == len(result)
        return {r["receipt_id"]: r for r in result}

def row(receipt_id, **kw):
    result = dict(receipt_id=receipt_id, course_id="C", cricos="SYNTHETIC", provider_id="P",
                  ts="2026-12-16T00:00:00Z", link_row_id="L1", job="LWRITE",
                  old_url="https://example.invalid/old", new_url="https://example.invalid/new",
                  old_evidence_id="E1", new_evidence_id="E2", old_sha256="H1", new_sha256="H2",
                  read_evidence_id="E2", read_sha256="H2", read_kind="fresh")
    result.update(kw)
    return result

def by_key(text):
    rows = list(csv.DictReader(io.StringIO(text)))
    out = {r["course_uuid"]: r for r in rows}
    assert len(rows) == len(out)
    return out

class Interface(unittest.TestCase):
    def test_01_manifest_delta_integrity(self):
        old, new, retired = map(by_key, (OLD_KEYS, KEYS, RETIRED))
        self.assertEqual((len(old), len(new), len(retired)), (870, 1069, 85))
        self.assertEqual(len(old.keys()-new.keys()), 0)
        add = new.keys()-old.keys()
        self.assertEqual(len(add), 199)
        self.assertTrue(all(new[k]["items"] == "B1" for k in add))
        self.assertFalse(new.keys() & retired.keys())
        self.assertTrue(all(old[k]["items"] == new[k]["items"] for k in old))
        self.assertEqual(collections.Counter(t for r in new.values() for t in r["items"].split()),
                         {"A1":20,"A2":1,"A3":5,"B1":1010,"C1":38,"D1":5})
        self.assertIn("1,312", REQUEST)

    def test_02_exact_owner_read_state_defaults_to_fresh_without_explicit_kind(self):
        # Actual owner code: all these are FRESH when evidence id matches,
        # even missing/unknown read_kind or disagreement on hash.
        got = exact_main([row("explicit"), row("blank", read_kind=""),
                          row("unknown", read_kind="unknown"),
                          row("hash-conflict", read_sha256="OTHER"),
                          row("missing-hash", read_sha256="")])
        self.assertEqual({k:r["read_state"] for k,r in got.items()},
                         {k:"FRESH" for k in got})
        # Only a raw source-verified explicit fresh label may be eligible;
        # even the 'explicit' case above lacks proof of origin/time/module.

    def test_03_actual_controls_and_reuse_scope(self):
        got = exact_main([row("none", read_kind="none"), row("missing", read_evidence_id=""),
                          row("reuse", read_kind="reuse"), row("reuse_old", read_kind="reuse", read_evidence_id="E1", read_sha256="H1"),
                          row("stale", read_evidence_id="E1"), row("other", read_evidence_id="OTHER")])
        self.assertEqual({k:r["read_state"] for k,r in got.items()},
                         {"none":"NO_READ","missing":"NO_READ","reuse":"REUSE","reuse_old":"REUSE",
                          "stale":"STALE","other":"OTHER_EVIDENCE"})
        # REUSE does not establish current-link evidence; retain separate exact
        # evidence status underneath the reuse label.

    def test_04_actual_link_revision_repeat_can_mix_link_rows(self):
        got = exact_main([
            row("a1", ts="2026-12-16T00:00:01Z", link_row_id="L1",
                new_url="https://example.invalid/a", new_evidence_id="A"),
            row("b2", ts="2026-12-16T00:00:02Z", link_row_id="L2",
                new_url="https://example.invalid/b", new_evidence_id="B"),
            row("a3", ts="2026-12-16T00:00:03Z", link_row_id="L3",
                new_url="https://example.invalid/a", new_evidence_id="A")])
        self.assertEqual(got["a3"]["revision_repeat"], "yes")
        self.assertEqual(got["a1"]["revision_repeat"], "no")
        # Course-level pattern only: each is a different official-link row.
        # No single-row A->B->A generation or replay is proved.

    def test_05_same_id_different_hash_detected_only_as_same_by_owner_code(self):
        got = exact_main([row("hash-change", old_url="https://example.invalid/new",
                              old_evidence_id="E2", old_sha256="H1")])
        self.assertEqual(got["hash-change"]["change_kind"], "SAME")
        # Contradictory identity/hash input: hold for source-owner verification,
        # not proof an immutable artifact was really mutated or new.

    def test_06_retired_register_effect_separate_from_read_counter(self):
        got = exact_main([row("r", course_id="RETIRED")], retired={"RETIRED"})
        self.assertEqual(got["r"]["register_effect"], "RETIRED_NO_ACTION")
        self.assertEqual(got["r"]["read_state"], "FRESH")
        # Historical receipt inspection remains permissible offline; not an
        # eligible new read, correction or gain in live denominator.

    def test_07_released_A3_coverage_is_not_link_revision_or_admission(self):
        cover = S1959.split("create or replace function security.admit_reprepare_covered_v1(",1)[1].split("$function$;",1)[0]
        self.assertIn("m.items @> jsonb_build_array", cover)
        self.assertIn("e.content_hash", cover)
        self.assertIn("j.state in ('open', 'running')", cover)
        self.assertIn("r.job_id = m.job_id and r.evidence_id = p_evidence and r.status = 'ok'", cover)
        self.assertIn("j.reader_build is not distinct from", cover)
        self.assertNotIn("catalogue.course_links", cover)
        self.assertNotIn("reused_from_job", cover)
        self.assertNotIn("receipt_id", cover)
        # Current active mapping of a given stored page/field is coverage,
        # not proof the page matches the current link revision or a fresh read.

    def test_08_slot2_guarded_bodies_source_preflight_after_two_main_migrations(self):
        for name, expected in (
            ("no_page_propose_v1","585181fd3656bdf5f66eb205ae9db364"),
            ("no_page_reopen_match_trg_v1","c95103b1bfe966b30e54ef00f09854e4"),
            ("course_link_search_enqueue_v1","04a613d3446a9cd6db0849db2c8e1ecb")):
            start = BASELINE.index('CREATE OR REPLACE FUNCTION "security"."' + name + '"(')
            match = re.search(r'\bAS (\$[A-Za-z_]*\$)([\s\S]*?)\1;', BASELINE[start:])
            self.assertIsNotNone(match)
            self.assertEqual(hashlib.md5(match[2].encode()).hexdigest(), expected)
            self.assertIn(expected, SLOT)
            self.assertNotIn(name, S1959)
            self.assertNotIn(name, S1961)
        # Repo bodies and literal references only, not live prosrc MD5 or
        # dynamic/indirect dependency acceptance; no branch rebase rehearsed.

if __name__ == "__main__":
    unittest.main(verbosity=2)
