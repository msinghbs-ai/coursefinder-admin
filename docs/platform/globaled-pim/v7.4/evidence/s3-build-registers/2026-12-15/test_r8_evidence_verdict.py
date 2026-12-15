"""Disposable R8 evidence classification, not a picker, release or production test.

Owner report anchor: Admin main 51128041e569904e23e38f7897aa9909efa85d58,
S1-BUILD-TO-COORD-S1.md, 15 Dec 2026 21:52:31 AEDT.
All per-request cases below are fictional; the owner summary test uses the
reported aggregate only. No network, DB or operation is invoked.
"""
import unittest

APPLIED_RUN = "93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a"
APPROVED_COUNT = 1041
APPROVED_MD5 = "5c38b798eea9ba5872beed672842a3bc"

def classify_request(binding_states, selected_state):
    """URL membership != selected course. Require course-key attribution."""
    if selected_state == "inactive":
        return "FAIL_RETIRED_SELECTION"
    if selected_state == "active" and "active" in binding_states:
        return "ACTIVE_CONTROL"
    if binding_states == {"inactive"}:
        return "FAIL_RETIRED_ONLY_URL"
    return "UNKNOWN_SELECTION"

def summary_verdict(report):
    """Evaluate evidence completeness; positive observed failure dominates gaps.

    This adapter only classifies the owner evidence. A fresh, exact revision
    and two qualified cycles still require the existing release gate and COORD.
    """
    if not report.get("source_ref") or report.get("attributed_to_run") != APPLIED_RUN[:8]:
        return "PENDING"
    counts = [report.get(k) for k in ("retired_only_urls", "shared_urls", "requests", "reader_items", "new_evidence")]
    if any(v is not None and (type(v) is not int or v < 0) for v in counts):
        return "INVALID"
    only, shared, total, readers, evidence = counts
    if only is not None and shared is not None and total is not None and only + shared != total:
        return "INVALID"
    # Even if exact cohort and window are incomplete, these are adverse facts
    # about the reported retired-key scope, not a PASS or a missing-only result.
    if any(v is not None and v > 0 for v in (only, readers, evidence)):
        return "FAIL_REPORTED_RETIRED_SELECTION_OR_ACTIVITY"
    if total is not None and total > 0:
        return "PENDING_SELECTED_KEY_ATTRIBUTION"
    if None in counts:
        return "PENDING"
    if report.get("cohort_count") != APPROVED_COUNT or report.get("cohort_md5") != APPROVED_MD5:
        return "PENDING_EXACT_COHORT"
    return "REVIEW_QUALIFIED_CYCLES" # not a release verdict

def owner_summary():
    return dict(source_ref="Admin #2696 / S1-Build 21:52:31",
                attributed_to_run="93dd62bd", cohort_count=1042,
                requests=42, shared_urls=3, retired_only_urls=39,
                reader_items=0, new_evidence=0, refused=42, spend=0)

def clean_synthetic():
    return dict(source_ref="synthetic", attributed_to_run=APPLIED_RUN[:8],
                cohort_count=APPROVED_COUNT, cohort_md5=APPROVED_MD5,
                requests=0, shared_urls=0, retired_only_urls=0,
                reader_items=0, new_evidence=0)

class TestR8Evidence(unittest.TestCase):
    def test_owner_result_adverse_even_at_zero_spend(self):
        self.assertEqual(summary_verdict(owner_summary()),
                         "FAIL_REPORTED_RETIRED_SELECTION_OR_ACTIVITY")
    def test_ambiguous_shared_url_not_active_control(self):
        self.assertEqual(classify_request({"inactive","active"},None),"UNKNOWN_SELECTION")
    def test_shared_url_retired_course_selected_fails(self):
        self.assertEqual(classify_request({"inactive","active"},"inactive"),"FAIL_RETIRED_SELECTION")
    def test_shared_url_active_course_selected_valid_control(self):
        self.assertEqual(classify_request({"inactive","active"},"active"),"ACTIVE_CONTROL")
    def test_retired_only_url_adverse_despite_missing_selected_key(self):
        self.assertEqual(classify_request({"inactive"},None),"FAIL_RETIRED_ONLY_URL")
    def test_active_only_url_unattributed_not_control(self):
        self.assertEqual(classify_request({"active"},None),"UNKNOWN_SELECTION")
    def test_all_shared_requires_selected_key_attribution(self):
        f=clean_synthetic()|dict(requests=3,shared_urls=3)
        self.assertEqual(summary_verdict(f),"PENDING_SELECTED_KEY_ATTRIBUTION")
    def test_zero_report_wrong_count_not_pass(self):
        self.assertEqual(summary_verdict(clean_synthetic()|dict(cohort_count=1042)),"PENDING_EXACT_COHORT")
    def test_zero_report_wrong_hash_not_pass(self):
        self.assertEqual(summary_verdict(clean_synthetic()|dict(cohort_md5="wrong")),"PENDING_EXACT_COHORT")
    def test_missing_reader_count_not_zero(self):
        self.assertEqual(summary_verdict(clean_synthetic()|dict(reader_items=None)),"PENDING")
    def test_inconsistent_request_partition_invalid(self):
        self.assertEqual(summary_verdict(owner_summary()|dict(shared_urls=4)),"INVALID")
    def test_wrong_run_not_attributed(self):
        self.assertEqual(summary_verdict(owner_summary()|dict(attributed_to_run="other")),"PENDING")
    def test_clean_report_requires_qualified_cycle_review(self):
        self.assertEqual(summary_verdict(clean_synthetic()),"REVIEW_QUALIFIED_CYCLES")
    def test_reader_activity_dominates_incomplete_window(self):
        self.assertEqual(summary_verdict(clean_synthetic()|dict(reader_items=1,cohort_md5=None)),
                         "FAIL_REPORTED_RETIRED_SELECTION_OR_ACTIVITY")
    def test_new_evidence_activity_dominates_zero_capture(self):
        self.assertEqual(summary_verdict(clean_synthetic()|dict(new_evidence=1)),
                         "FAIL_REPORTED_RETIRED_SELECTION_OR_ACTIVITY")

if __name__ == "__main__":
    unittest.main(verbosity=2)
