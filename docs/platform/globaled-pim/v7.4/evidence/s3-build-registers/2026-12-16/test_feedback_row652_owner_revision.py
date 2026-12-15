"""Offline addendum to test_feedback_distinct_scope.py (immutable #2839).

Owner facts: S1-Feedback-Closure Admin #2846, merged
0f19f2babc7552b8ffe0f62d10474f7f4192b58d; S2-L1 Admin #2852,
merged 59a9b5bb0702559f1ac0968a76a43b65039ab040.
Supersedes only the earlier provisional row-652 identity classification.
No live reads, writer, status change, new tracking IDs or acceptance claim.
"""
import unittest
from test_feedback_distinct_scope import reconcile, PARENT, REQUESTED

# Owner register facts (course level, duration, register tuition, NOT annual fee).
ROWS = {
    "006654B": ("Masters Degree (Research)", 104, 76789),
    "075103F": ("Masters Degree (Coursework)", 78, 64562),
    "089805E": ("Masters Degree (Coursework)", 78, 100192),
    "092763F": ("Masters Degree (Coursework)", 104, 135744),
    "080606G": ("Masters Degree (Coursework)", 52, 0),
}
BOUND = {
    "Actuarial Science": "089805E",
    "Accounting": "092763F",
    "Research": "006654B",
}
EXCLUDED = {"075103F", "080606G"}
# Existing owner selection is scoped to this row, not a global rule.
def review_target(component, cricos):
    if component not in BOUND or BOUND[component] != cricos:
        return "HOLD_SCOPE"
    return "REGISTER_IDENTITY_CONFIRMED__RENDERED_RETEST_OWED"

def owner_retest_review(evidence, owner_disposition=False):
    """Synthetic proposed interface, exact component and historical UUID join.
    Verification eligibility only, never transition the feedback register.
    refs refer to independently governed evidence, not status from this model.
    """
    cohort, _ = reconcile()
    if set(evidence) != set(BOUND):
        return "OPEN_COMPONENTS_PENDING"
    for component, code in BOUND.items():
        row = evidence[component]
        if (row.get("code") != code or
                row.get("course_uuid") != cohort[code]["course_id"] or
                row.get("qa_verdict") != "PASS" or
                not row.get("qa_ref") or not row.get("portal_ref") or
                not row.get("paired_consumer_ref")):
            return "OPEN_EXACT_RETEST_PENDING"
    return "ELIGIBLE_FOR_REGISTER_OWNER_REVIEW" if owner_disposition else "OPEN_OWNER_DISPOSITION_PENDING"

class Tests(unittest.TestCase):
    def complete(self):
        cohort, _ = reconcile()
        return {k:{"code":v,"course_uuid":cohort[v]["course_id"],
                   "qa_verdict":"PASS","qa_ref":"synthetic-qa-"+v,
                   "portal_ref":"synthetic-portal-"+v,
                   "paired_consumer_ref":"synthetic-consumer-"+v}
                for k,v in BOUND.items()}
    def test_single_parent_unchanged(self):
        self.assertEqual(PARENT,"FB-11D.C10-01")
        self.assertEqual(set(BOUND),REQUESTED)
        self.assertEqual(len(set(BOUND.values())),3)
    def test_only_research_level_exact_key(self):
        self.assertEqual({k for k,v in ROWS.items() if v[0]=="Masters Degree (Research)"},{"006654B"})
        self.assertEqual(review_target("Research","006654B"),"REGISTER_IDENTITY_CONFIRMED__RENDERED_RETEST_OWED")
        self.assertEqual(review_target("Research","075103F"),"HOLD_SCOPE")
    def test_accounting_variant_owner_exclusion(self):
        self.assertEqual(ROWS["080606G"][1:],(52,0))
        self.assertEqual(ROWS["092763F"][1:],(104,135744))
        self.assertEqual(review_target("Accounting","080606G"),"HOLD_SCOPE")
    def test_no_generic_pair_substitution(self):
        for component in BOUND:
            for code in EXCLUDED:
                self.assertEqual(review_target(component,code),"HOLD_SCOPE")
    def test_exact_uuid_history(self):
        c,r=reconcile()
        self.assertEqual(len(r),15)
        self.assertEqual(c["006654B"]["course_id"],"3e927c65-3b4e-49de-ba1b-5101bcada5dc")
        self.assertEqual({k:tuple(c[v][x] for x in ("has_link","has_fee","has_intake")) for k,v in BOUND.items()},
                         {"Actuarial Science":("1","1","1"),"Accounting":("1","1","0"),"Research":("1","0","0")})
    def test_identity_is_not_retest(self):
        self.assertEqual(owner_retest_review({}),"OPEN_COMPONENTS_PENDING")
    def test_wrong_variant_rejected(self):
        e=self.complete(); e["Accounting"]["code"]="080606G"
        self.assertEqual(owner_retest_review(e,True),"OPEN_EXACT_RETEST_PENDING")
    def test_wrong_uuid_rejected(self):
        e=self.complete(); e["Research"]["course_uuid"]=e["Accounting"]["course_uuid"]
        self.assertEqual(owner_retest_review(e,True),"OPEN_EXACT_RETEST_PENDING")
    def test_missing_paired_consumer_rejected(self):
        e=self.complete(); del e["Research"]["paired_consumer_ref"]
        self.assertEqual(owner_retest_review(e,True),"OPEN_EXACT_RETEST_PENDING")
    def test_qa_hold_rejected(self):
        e=self.complete(); e["Actuarial Science"]["qa_verdict"]="HOLD"
        self.assertEqual(owner_retest_review(e,True),"OPEN_EXACT_RETEST_PENDING")
    def test_all_exact_evidence_still_owner_decision(self):
        e=self.complete()
        self.assertEqual(owner_retest_review(e),"OPEN_OWNER_DISPOSITION_PENDING")
        self.assertEqual(owner_retest_review(e,True),"ELIGIBLE_FOR_REGISTER_OWNER_REVIEW")
    def test_extra_component_never_splits_parent(self):
        e=self.complete(); e["Others"]=e["Research"]
        self.assertEqual(owner_retest_review(e,True),"OPEN_COMPONENTS_PENDING")

if __name__=="__main__":
    unittest.main(verbosity=2)
