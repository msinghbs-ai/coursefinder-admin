"""Offline evidence intake proposal for Decision E / T02 after slot 1.

S2-L1 owns the regression verdict: Admin #2890, merged
425e77b7105d6619f93e4788f02a75290f1c0b3f. This is not a replacement
checker or runtime probe. #2892 S1-Build reports the released container;
#2895 COORD confirms slot 1 live. No production access, no new job.
R5 immutable history, R8 capture/link selection and clearance stay separate.
"""
import csv
import hashlib
import unittest
from datetime import datetime
from pathlib import Path

RUN = "93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a"
BUILD = "8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec"
MIGRATION = "20261217170300"
RETIRED = ("085208C", "0f38a693-02ea-4f7d-8c7f-52f829924565")
ACTIVE = ("029254F", "96b8d49b-ad5e-4b78-aabc-804636e5eb1a")
# The owner requests ALL inactive courses, not only 435 priority IDs;
# snapshot zero open items and 26 re-prepared keys do not answer it.
COUNT_SCOPE = "all courses lifecycle_status not active"
COUNT_METRIC = "new admit_ready_items created since engine deployment"
SRC = Path(__file__).resolve().parent / "r5-source"

def pinned_rows(name, digest):
    p = SRC / name
    if hashlib.md5(p.read_bytes()).hexdigest() != digest:
        raise ValueError("unexpected input revision: " + name)
    with p.open(newline="", encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))

def check_identity():
    exp = pinned_rows("expected435.csv", "e01509781cdff5b668c4ac1467453caa")
    cohort = pinned_rows("cohort-1800.csv", "cfd6ab289d8d2b5e36eb7c298aa2e5be")
    retired = {(r["cricos"], r["course_uuid"]) for r in exp}
    historical = {(r["course_code"], r["course_id"]) for r in cohort}
    assert len(exp) == len(retired) == 435
    assert len(cohort) == len(historical) == 12065
    assert RETIRED in retired and RETIRED in historical
    assert ACTIVE in historical and ACTIVE not in retired
    # Not in the 435 is not independent proof of current active status.
    return True

def stamp(v):
    try:
        d = datetime.fromisoformat(v)
        return d if d.utcoffset() is not None else None
    except (TypeError, ValueError):
        return None

def review(report):
    """Return evidence-intake classification, never a release decision.

    Evidence refs, times and outcomes must be supplied by the already
    authorised owner/QA through the existing derived-export route.
    A report may explicitly say unknown; no new sample job is implied.
    """
    if (report.get("run") != RUN or report.get("pilot_build") != BUILD
            or report.get("migration") != MIGRATION
            or not report.get("engine_deploy_ref")):
        return "PENDING_DEPLOYMENT_ATTRIBUTION"
    effective = stamp(report.get("engine_effective_at"))
    c = report.get("count", {})
    start, end = stamp(c.get("from")), stamp(c.get("through"))
    if (not effective or start != effective or not end or end <= effective
            or c.get("scope") != COUNT_SCOPE or c.get("metric") != COUNT_METRIC
            or not c.get("ref")):
        return "PENDING_EXACT_COUNT_WINDOW"
    n = c.get("value")
    if type(n) is not int or n < 0:
        return "PENDING_COUNT"
    if n > 0:
        return "ADVERSE_NEW_INACTIVE_DEMAND_OWNER_REVIEW"
    tick = report.get("first_tick", {})
    t = stamp(tick.get("at"))
    if (not t or not effective < t <= end or not tick.get("ref")
            or not tick.get("id") or tick.get("is_first_after_deploy") is not True
            or tick.get("build") != BUILD):
        return "PENDING_ACTUAL_FIRST_TICK"
    for label, (code, uid), expected_state in (
            ("retired", RETIRED, "inactive"), ("active", ACTIVE, "active")):
        s = tick.get(label, {})
        if (s.get("code") != code or s.get("uuid") != uid
                or s.get("lifecycle_at_tick") != expected_state or not s.get("ref")):
            return "PENDING_EXACT_SAMPLE"
    retired, active = tick["retired"], tick["active"]
    if retired.get("outcome") in (None, "", "UNKNOWN", "NO_ELIGIBLE_ITEM"):
        return "PENDING_RETIRED_OUTCOME"
    if retired.get("outcome") != "COURSE_INACTIVE":
        return "ADVERSE_RETIRED_OUTCOME_OWNER_REVIEW"
    if active.get("outcome") == "COURSE_INACTIVE":
        return "ADVERSE_ACTIVE_CONTROL_OWNER_REVIEW"
    if active.get("normal_processing_confirmed") is not True or active.get("outcome") in (None, "", "UNKNOWN", "NO_ELIGIBLE_ITEM"):
        return "PENDING_ACTIVE_CONTROL"
    return "ELIGIBLE_FOR_S2_L1_REGRESSION_REVIEW"

def synthetic():
    # Fictional times/receipts; NOT the actual release or an observed tick.
    return {
        "run": RUN, "pilot_build": BUILD, "migration": MIGRATION,
        "engine_deploy_ref": "synthetic deployment receipt",
        "engine_effective_at": "2026-12-16T02:37:00+11:00",
        "count": {"from":"2026-12-16T02:37:00+11:00",
                  "through":"2026-12-16T03:10:00+11:00",
                  "scope":COUNT_SCOPE, "metric":COUNT_METRIC,
                  "ref":"synthetic count receipt", "value":0},
        "first_tick": {"at":"2026-12-16T02:45:00+11:00", "id":"synthetic-tick",
                       "is_first_after_deploy":True, "build":BUILD,
                       "ref":"synthetic tick receipt",
                       "retired":{"code":RETIRED[0], "uuid":RETIRED[1],
                                  "lifecycle_at_tick":"inactive",
                                  "outcome":"COURSE_INACTIVE","ref":"synthetic retired"},
                       "active":{"code":ACTIVE[0], "uuid":ACTIVE[1],
                                 "lifecycle_at_tick":"active","outcome":"NORMAL_PROCESSING",
                                 "normal_processing_confirmed":True,"ref":"synthetic active"}}
    }

class Tests(unittest.TestCase):
    def test_pinned_owner_sample_ids(self):
        self.assertTrue(check_identity())
    def test_actual_owner_status_code_and_snapshot_not_runtime(self):
        self.assertEqual(review({"run":RUN,"pilot_build":BUILD,"migration":MIGRATION,
                                 "engine_deploy_ref":"S1 #2892, owner read-back",
                                 "post_state_open":0, "reprepared":26}),
                         "PENDING_EXACT_COUNT_WINDOW")
    def test_synthetic_full_evidence_only_review(self):
        self.assertEqual(review(synthetic()), "ELIGIBLE_FOR_S2_L1_REGRESSION_REVIEW")
    def test_wrong_build(self):
        r=synthetic(); r["pilot_build"]="old"
        self.assertEqual(review(r),"PENDING_DEPLOYMENT_ATTRIBUTION")
    def test_old_count_not_postdeploy(self):
        r=synthetic(); r["count"]["from"]="2026-12-15T22:13:00+11:00"
        self.assertEqual(review(r),"PENDING_EXACT_COUNT_WINDOW")
    def test_count_from_container_deploy_only_gaps_engine(self):
        r=synthetic(); r["count"]["from"]="2026-12-16T02:54:16+11:00"
        self.assertEqual(review(r),"PENDING_EXACT_COUNT_WINDOW")
    def test_435_only_not_all_inactive(self):
        r=synthetic(); r["count"]["scope"]="priority 435"
        self.assertEqual(review(r),"PENDING_EXACT_COUNT_WINDOW")
    def test_open_snapshot_is_not_creation_count(self):
        r=synthetic(); r["count"]["metric"]="currently open"
        self.assertEqual(review(r),"PENDING_EXACT_COUNT_WINDOW")
    def test_unknown_not_zero(self):
        r=synthetic(); r["count"]["value"]=None
        self.assertEqual(review(r),"PENDING_COUNT")
    def test_new_demand_even_if_later_closed(self):
        r=synthetic(); r["count"]["value"]=1; r.pop("first_tick")
        self.assertEqual(review(r),"ADVERSE_NEW_INACTIVE_DEMAND_OWNER_REVIEW")
    def test_booking_is_not_tick(self):
        r=synthetic(); r["first_tick"].pop("ref")
        self.assertEqual(review(r),"PENDING_ACTUAL_FIRST_TICK")
    def test_later_tick_not_first(self):
        r=synthetic(); r["first_tick"]["is_first_after_deploy"]=False
        self.assertEqual(review(r),"PENDING_ACTUAL_FIRST_TICK")
    def test_old_tick_build(self):
        r=synthetic(); r["first_tick"]["build"]="old"
        self.assertEqual(review(r),"PENDING_ACTUAL_FIRST_TICK")
    def test_wrong_retired_uuid(self):
        r=synthetic(); r["first_tick"]["retired"]["uuid"]=ACTIVE[1]
        self.assertEqual(review(r),"PENDING_EXACT_SAMPLE")
    def test_no_eligible_retired_item_is_not_inactive_reason(self):
        r=synthetic(); r["first_tick"]["retired"]["outcome"]="NO_ELIGIBLE_ITEM"
        self.assertEqual(review(r),"PENDING_RETIRED_OUTCOME")
    def test_retired_normal_selection_adverse(self):
        r=synthetic(); r["first_tick"]["retired"]["outcome"]="NORMAL_PROCESSING"
        self.assertEqual(review(r),"ADVERSE_RETIRED_OUTCOME_OWNER_REVIEW")
    def test_active_inactive_guard_false_positive(self):
        r=synthetic(); r["first_tick"]["active"]["outcome"]="COURSE_INACTIVE"
        self.assertEqual(review(r),"ADVERSE_ACTIVE_CONTROL_OWNER_REVIEW")
    def test_unknown_active_outcome_not_normal(self):
        r=synthetic(); r["first_tick"]["active"]["outcome"]="UNKNOWN"
        self.assertEqual(review(r),"PENDING_ACTIVE_CONTROL")
    def test_active_not_in_retired_set_does_not_prove_normal(self):
        r=synthetic(); r["first_tick"]["active"]["normal_processing_confirmed"]=False
        self.assertEqual(review(r),"PENDING_ACTIVE_CONTROL")

if __name__ == "__main__":
    unittest.main(verbosity=2)
