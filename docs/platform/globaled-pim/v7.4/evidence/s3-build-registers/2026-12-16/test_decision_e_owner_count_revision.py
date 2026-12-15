"""Addendum to the immutable #2904 offline intake, not a second owner scorer.

S2-L1's #2915, merged 1b0b6e7a9e779eef5399b0e679393c7e4e00be3c,
expressly specifies READY/ADMITTED only since 02:34 AEDT and makes the
per-key tick optional when zero. The previous proposal required an all-new
item count and tick; those two requirements must not block the owner's review.
No live query, write, job or source retrieval. Synthetic counts are examples.
"""
import unittest
from test_decision_e_postdeploy_contract import BUILD, MIGRATION, RUN, stamp

START = stamp("2026-12-16T02:34:00+11:00")
SCOPE = "all courses lifecycle_status not active"
METRIC = "READY or ADMITTED items created since 02:34"
STATES = frozenset(("READY", "ADMITTED"))

def evidence_intake(report):
    """Return proposal review eligibility only; S2-L1 decides Decision E.

    The owner-specified minute boundary intentionally precedes the exact merge
    time. Do not substitute a container-effective-only window. Aggregate hold,
    net READY movement and unchanged total ADMITTED are context, not the count.
    """
    if (report.get("run") != RUN or report.get("pilot_build") != BUILD
            or report.get("migration") != MIGRATION or not report.get("source_ref")):
        return "PENDING_OWNER_ATTRIBUTION"
    c = report.get("derived_count", {})
    start, through = stamp(c.get("from")), stamp(c.get("through"))
    if (start != START or not through or through <= START
            or c.get("scope") != SCOPE or c.get("metric") != METRIC
            or not c.get("ref")):
        return "PENDING_EXACT_OWNER_COUNT"
    states = c.get("states", [])
    if (not isinstance(states, (list, tuple)) or len(states) != 2
            or any(type(v) is not str for v in states)
            or frozenset(states) != STATES):
        return "PENDING_EXACT_OWNER_COUNT"
    count = c.get("value")
    if type(count) is not int or count < 0:
        return "PENDING_EXACT_OWNER_COUNT"
    if count:
        return "ADVERSE_READY_ADMITTED_COUNT_OWNER_REVIEW"
    # The tick is not mandatory; if reliable contrary facts already exist,
    # preserve the contradiction for the owner instead of hiding it.
    if report.get("contrary_exact_tick_evidence_ref"):
        return "ZERO_COUNT_WITH_CONTRARY_EVIDENCE_OWNER_REVIEW"
    return "ZERO_COUNT_ELIGIBLE_FOR_S2_L1_REVIEW"

def observed_owner_only():
    # Actual aggregates quoted by S2-L1 #2915, not independent live readings.
    return {"run":RUN, "pilot_build":BUILD, "migration":MIGRATION,
            "source_ref":"Admin #2915 (S2-L1 reading S1 telemetry)",
            "observed":{"COURSE_INACTIVE_intakes_before":0,
                        "COURSE_INACTIVE_intakes_after":50,
                        "ADMITTED_intakes_before":427,
                        "ADMITTED_intakes_after":427,
                        "READY_growth":24,"READY_growth_owner":"Curtin"}}

def synthetic():
    # No actual count received. Fictional source and coverage window.
    r = observed_owner_only()
    r["source_ref"] = "synthetic owner-derived receipt"
    r["derived_count"] = {"from":"2026-12-16T02:34:00+11:00",
                          "through":"2026-12-16T04:10:00+11:00",
                          "scope":SCOPE,"metric":METRIC,
                          "states":["READY","ADMITTED"],"value":0,
                          "ref":"synthetic count receipt"}
    return r

class Tests(unittest.TestCase):
    def test_actual_50_holds_not_a_zero_count(self):
        self.assertEqual(evidence_intake(observed_owner_only()),"PENDING_EXACT_OWNER_COUNT")
    def test_zero_without_tick_now_eligible(self):
        self.assertEqual(evidence_intake(synthetic()),"ZERO_COUNT_ELIGIBLE_FOR_S2_L1_REVIEW")
    def test_held_count_50_does_not_fail_correct_zero(self):
        r=synthetic(); self.assertEqual(r["observed"]["COURSE_INACTIVE_intakes_after"],50)
        self.assertEqual(evidence_intake(r),"ZERO_COUNT_ELIGIBLE_FOR_S2_L1_REVIEW")
    def test_positive_count_adverse(self):
        r=synthetic(); r["derived_count"]["value"]=1
        self.assertEqual(evidence_intake(r),"ADVERSE_READY_ADMITTED_COUNT_OWNER_REVIEW")
    def test_unknown_count_not_zero(self):
        r=synthetic(); r["derived_count"]["value"]=None
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_boolean_not_number(self):
        r=synthetic(); r["derived_count"]["value"]=False
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_count_scope_not_435_only(self):
        r=synthetic(); r["derived_count"]["scope"]="priority 435"
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_old_all_created_count_not_equivalent(self):
        r=synthetic(); r["derived_count"]["metric"]="all new items created"
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_held_included_is_wrong_state_scope(self):
        r=synthetic(); r["derived_count"]["states"].append("HELD")
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_ready_only_not_complete(self):
        r=synthetic(); r["derived_count"]["states"]=["READY"]
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_malformed_states_fail_closed(self):
        r=synthetic(); r["derived_count"]["states"]=["READY",{}]
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_duplicate_states_not_complete(self):
        r=synthetic(); r["derived_count"]["states"]=["READY","READY"]
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_container_start_not_owner_minute(self):
        r=synthetic(); r["derived_count"]["from"]="2026-12-16T02:54:16+11:00"
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_utc_same_owner_minute(self):
        r=synthetic(); r["derived_count"]["from"]="2026-12-15T15:34:00+00:00"
        self.assertEqual(evidence_intake(r),"ZERO_COUNT_ELIGIBLE_FOR_S2_L1_REVIEW")
    def test_aggregate_ready_net_growth_not_direct_creation_count(self):
        r=synthetic(); r["derived_count"]["metric"]="net READY growth"
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_optional_tick_contradiction_kept_for_owner(self):
        r=synthetic(); r["contrary_exact_tick_evidence_ref"]="synthetic adverse exact tick"
        self.assertEqual(evidence_intake(r),"ZERO_COUNT_WITH_CONTRARY_EVIDENCE_OWNER_REVIEW")
    def test_missing_receipt_not_pass(self):
        r=synthetic(); r["derived_count"].pop("ref")
        self.assertEqual(evidence_intake(r),"PENDING_EXACT_OWNER_COUNT")
    def test_old_build_not_attributed(self):
        r=synthetic(); r["pilot_build"]="old"
        self.assertEqual(evidence_intake(r),"PENDING_OWNER_ATTRIBUTION")

if __name__ == "__main__":
    unittest.main(verbosity=2)
