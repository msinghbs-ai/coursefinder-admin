"""Registers / PC-V74-FEEDBACK-SPRINT-01: exact-key, scoped presence cross-check.

Offline only. Existing Admin source artefacts are fetched separately at pinned
commits; local filenames below are copies, not new captures or live results.
This fixture does not verify a new/live registration, update a register, score
the existing 172 listing export, or assert publication state/consumer verdicts.
"""
import csv
import hashlib
import json
import unittest
from collections import Counter
from pathlib import Path

SRC=Path(__file__).resolve().parent/"r5-source"
EXPECTED={
    "presence-keys.csv":"a6832e382605b3a6d289eb4629c47110",
    "cohort-1800.csv":"cfd6ab289d8d2b5e36eb7c298aa2e5be",
    "s2-l1-worklist.csv":"6fca79961961c20d6a374d782d54a1c6",
    "manifest.json":"1001a618054b85c0db616e6a614b7da9",
    "expected435.csv":"e01509781cdff5b668c4ac1467453caa",
    "frozen-feedback-routing.csv":"4add5e92cf100bb16ae68eaab23d7f19",
}
KEYS={"103521G","105071A","110650F","110691H"}
ACTIVE="d77b7c7f-30bc-4ff0-a182-3135789c1589"
SUSPENDED="f5eb6e76-2b43-47fa-9dd7-2bc18078ca84"
def load(name):
    path=SRC/name
    if hashlib.md5(path.read_bytes()).hexdigest()!=EXPECTED[name]:
        raise ValueError(f"Source digest mismatch: {name}")
    if path.suffix==".json":
        return json.loads(path.read_text())
    with path.open(newline="",encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))

def listing_digest(keys):
    # Uses existing S2-L1/DataOps request-manifest key contract only; no
    # recreation of listing verdict or claim that consumer response exists.
    entries=sorted(json.dumps([k,"consumer_listing",2027],separators=(",",":")) for k in keys)
    return hashlib.sha256(json.dumps(entries,separators=(",",":")).encode()).hexdigest()

def presence_boundary(*,cohort_member=False,worklist_state=None,cohort_scope_complete=False,
                      current_exact_presence=None, exact_variant_confirmed=False):
    """Pure negative/positive boundary, not live acceptance.
    A historical positive proves existence at that checkpoint only. Absence
    from a selected cohort, even with complete cohort enumeration, does not
    prove provider-wide or current catalogue absence.
    """
    if worklist_state=="suspended":
        return "SUSPENDED_CONTROL_ONLY"
    if current_exact_presence is True:
        return "CURRENT_PRESENCE_ONLY" if exact_variant_confirmed else "VARIANT_BINDING_PENDING"
    if current_exact_presence is False:
        if not exact_variant_confirmed:
            return "VARIANT_BINDING_PENDING"
        return "HISTORICAL_PRESENCE_NOW_ABSENT_REVIEW" if cohort_member else "EXACT_ABSENCE_REVIEW"
    if cohort_member:
        return "HISTORICAL_PRESENCE_CURRENT_PRESENTATION_PENDING"
    return "PRESENCE_UNKNOWN"

def reconcile():
    p=load("presence-keys.csv"); c=load("cohort-1800.csv")
    w=load("s2-l1-worklist.csv"); e=load("expected435.csv")
    m=load("manifest.json"); f=load("frozen-feedback-routing.csv")
    assert len(p)==4 and {x["cricos_code"] for x in p}==KEYS
    assert len(c)==12065 and len({r["course_id"] for r in c})==12065
    assert len(w)==764 and len({r["Course UUID"] for r in w})==764
    assert len(e)==435 and len({r["course_uuid"] for r in e})==435
    assert len(f)==632 and len({r["tracking_id"] for r in f})==632
    byid={r["tracking_id"]:r for r in f}
    listing=next(r for r in m["requests"] if r["request"]=="l1:consumer-listing")
    assert len(listing["keys"])==len(set(listing["keys"]))==listing["count"]==172
    assert listing_digest(listing["keys"])==listing["sha256"]
    scope_keys={r["Course UUID"] for r in w if r["Reason"] in ("Check inactive","Check suspension")}
    assert set(listing["keys"])==scope_keys
    results=[]
    for r in p:
        code=r["cricos_code"]
        ids=r["tracking_ids"].split(";"); rows=r["register_rows"].split(";")
        assert len(ids)==len(rows) and all(byid[i]["register_row"]==row and byid[i]["first_failed_stage"]=="registration" for i,row in zip(ids,rows))
        cohort=[x for x in c if x["course_code"]==code]
        worklist=[x for x in w if x["CRICOS course code"]==code]
        assert len(cohort)<=1 and len(worklist)<=1
        state=worklist[0]["Lifecycle"] if worklist else None
        member=(cohort[0]["course_id"] if cohort else worklist[0]["Course UUID"] if worklist else None)
        results.append(dict(code=code,feedback_ids=ids,uuid=member,
            provider_uuid=(cohort[0]["provider_id"] if cohort else worklist[0]["Provider UUID"] if worklist else None),
            cohort_13dec=bool(cohort),worklist_15dec=bool(worklist),worklist_state=state,
            field_flags=[cohort[0][x] for x in ("has_link","has_fee","has_intake")] if cohort else None,
            expected_listing_member=member in listing["keys"],
            decision_e_member=any(x["cricos"]==code or x["course_uuid"]==member for x in e),
            evidence_boundary=presence_boundary(cohort_member=bool(cohort),worklist_state=state),
            live_publication="UNKNOWN",live_consumer_pair="UNKNOWN",verified_closure=0))
    return results

class Tests(unittest.TestCase):
    def setUp(self):
        self.r={x["code"]:x for x in reconcile()}
    def test_exact_feedback_and_variant_multiplicity(self):
        counts=Counter(i for r in self.r.values() for i in r["feedback_ids"])
        self.assertEqual(dict(counts),{"FB-10D.C11-02":2,"FB-9.C03-01":2,"FB-9.C03-02":2,"FB-9.C03-03":2})
    def test_active_historical_exact_key(self):
        r=self.r["103521G"]
        self.assertEqual((r["uuid"],r["provider_uuid"],r["field_flags"]),
                         (ACTIVE,"bac82321-ded7-4e10-a71d-b18f3ae4d1c7",["1","1","1"]))
        self.assertFalse(r["expected_listing_member"])
        self.assertEqual(r["evidence_boundary"],"HISTORICAL_PRESENCE_CURRENT_PRESENTATION_PENDING")
    def test_suspended_variant_not_active_sibling(self):
        r=self.r["105071A"]
        self.assertEqual((r["uuid"],r["provider_uuid"],r["worklist_state"]),
                         (SUSPENDED,"0f5373c8-d724-4303-9267-739530a5ce53","suspended"))
        self.assertNotEqual(r["provider_uuid"],self.r["103521G"]["provider_uuid"])
        self.assertTrue(r["expected_listing_member"])
        self.assertFalse(r["cohort_13dec"])
        self.assertEqual(r["evidence_boundary"],"SUSPENDED_CONTROL_ONLY")
    def test_mit_outside_selected_cohort_not_absence(self):
        for key in ("110650F","110691H"):
            self.assertIsNone(self.r[key]["uuid"])
            self.assertFalse(self.r[key]["cohort_13dec"])
            self.assertFalse(self.r[key]["worklist_15dec"])
            self.assertEqual(self.r[key]["evidence_boundary"],"PRESENCE_UNKNOWN")
    def test_not_decision_e_retirement(self):
        self.assertTrue(all(not r["decision_e_member"] for r in self.r.values()))
    def test_listing_request_is_not_observation(self):
        self.assertTrue(all(r["live_consumer_pair"]=="UNKNOWN" for r in self.r.values()))
    def test_historical_presence_is_not_publication(self):
        self.assertTrue(all(r["live_publication"]=="UNKNOWN" for r in self.r.values()))
    def test_never_credit_closure(self):
        self.assertEqual(sum(r["verified_closure"] for r in self.r.values()),0)
    def test_complete_selected_cohort_not_catalogue(self):
        self.assertEqual(presence_boundary(cohort_scope_complete=True),"PRESENCE_UNKNOWN")
    def test_current_exact_presence_without_variant(self):
        self.assertEqual(presence_boundary(current_exact_presence=True),"VARIANT_BINDING_PENDING")
    def test_current_exact_absence_without_variant(self):
        self.assertEqual(presence_boundary(current_exact_presence=False),"VARIANT_BINDING_PENDING")
    def test_current_exact_presence_control(self):
        self.assertEqual(presence_boundary(current_exact_presence=True,exact_variant_confirmed=True),"CURRENT_PRESENCE_ONLY")
    def test_exact_absence_is_review_only(self):
        self.assertEqual(presence_boundary(current_exact_presence=False,exact_variant_confirmed=True),"EXACT_ABSENCE_REVIEW")
    def test_historical_positive_does_not_hide_current_proven_absence(self):
        self.assertEqual(presence_boundary(cohort_member=True,current_exact_presence=False,exact_variant_confirmed=True),
                         "HISTORICAL_PRESENCE_NOW_ABSENT_REVIEW")
    def test_current_observation_supersedes_older_presence(self):
        self.assertEqual(presence_boundary(cohort_member=True,current_exact_presence=True,exact_variant_confirmed=True),"CURRENT_PRESENCE_ONLY")
    def test_suspended_overrides_historical_positive(self):
        self.assertEqual(presence_boundary(cohort_member=True,worklist_state="suspended"),"SUSPENDED_CONTROL_ONLY")
    def test_repeat_unchanged(self):
        self.assertEqual(reconcile(),reconcile())

if __name__=="__main__":
    print(json.dumps(reconcile(),indent=2))
    unittest.main(verbosity=2)
