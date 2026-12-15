"""Offline reconciliation for PC-V74-FEEDBACK-SPRINT-01 item d, row 652.

Source registration findings are S2-L1's 01:09 mailbox, not a live CRICOS query
by Registers. Historical cohort flags are not proof of current price/currency,
publication or availability. The feedback ID is never split or closed here.
"""
import csv
import hashlib
import unittest
from pathlib import Path
from collections import Counter

HERE=Path(__file__).resolve().parent
SRC=HERE/"r5-source"
DIGEST={
    "feedback-distinct-unresolved.csv":"e1f1852625e521ee85b4fa41b5fd177a",
    "cohort-1800.csv":"cfd6ab289d8d2b5e36eb7c298aa2e5be",
    "s2-l1-worklist.csv":"6fca79961961c20d6a374d782d54a1c6",
    "expected435.csv":"e01509781cdff5b668c4ac1467453caa",
    "frozen-feedback-routing.csv":"4add5e92cf100bb16ae68eaab23d7f19",
    "REGISTER-SPRINT-TEST-MAP.csv":"33016d408012c48dcbc1b57dcec545ea",
}
PARENT="FB-11D.C10-01"
GENERIC={"006654B","075103F"}
# S2-L1 01:09 owner findings (scope from Feedback-Closure 23:35 derived note).
ACTUARIAL={"089805E"}
ACCOUNTING={"080606G":52,"092763F":104}
REQUESTED={"Actuarial Science","Accounting","Research"}
LA_TROBE={"FB-10C.C15-03","FB-10C.C15-04"}

def read(name):
    p=(HERE if name=="REGISTER-SPRINT-TEST-MAP.csv" else SRC)/name
    if hashlib.md5(p.read_bytes()).hexdigest()!=DIGEST[name]:
        raise ValueError("source digest differs: "+name)
    with p.open(newline="",encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))

def reconcile():
    route=read("frozen-feedback-routing.csv")
    unresolved=read("feedback-distinct-unresolved.csv")
    mapped=read("REGISTER-SPRINT-TEST-MAP.csv")
    cohort=read("cohort-1800.csv")
    worklist=read("s2-l1-worklist.csv")
    retirement=read("expected435.csv")
    assert len(route)==len({r["tracking_id"] for r in route})==632
    assert len(unresolved)==len({r["tracking_id"] for r in unresolved})==18
    assert len(mapped)==len({r["tracking_id"] for r in mapped})==98
    assert len(cohort)==len({r["course_id"] for r in cohort})==12065
    assert len(worklist)==len({r["Course UUID"] for r in worklist})==764
    assert len(retirement)==len({r["course_uuid"] for r in retirement})==435
    ids={r["tracking_id"]:r for r in unresolved}
    old={r["tracking_id"]:r for r in mapped if r["owner_outcome"]=="ALL_REGISTERED_DISTINCT"}
    frozen={r["tracking_id"]:r for r in route}
    assert set(ids)==set(old)
    assert all(ids[k]["register_row"]==old[k]["register_row"]==frozen[k]["register_row"] for k in ids)
    v=ids[PARENT]
    assert v["register_row"]=="652" and set(v["candidate_codes"].split())==GENERIC
    assert set(frozen[PARENT]["cricos_code"].split(" / "))==GENERIC
    assert v["status"]=="UNRESOLVED (scope differs)"
    assert LA_TROBE<=set(ids) and all(ids[k]["candidate_codes"].split()==["019986G","119012H"] for k in LA_TROBE)
    relevant=GENERIC|ACTUARIAL|set(ACCOUNTING)
    match={k:[r for r in cohort if r["course_code"]==k] for k in relevant}
    assert all(len(a)==1 for a in match.values())
    assert len({v[0]["course_id"] for v in match.values()})==5
    assert len({v[0]["provider_id"] for v in match.values()})==1
    assert not relevant&{r["CRICOS course code"] for r in worklist}
    assert not relevant&{r["cricos"] for r in retirement}
    assert not {v[0]["course_id"] for v in match.values()}&{r["course_uuid"] for r in retirement}
    # Two ID variant clarifications are now recorded; the other 16 remain
    # unresolved, including the composite scope (not counted as resolved).
    remainder=set(ids)-LA_TROBE-{PARENT}
    assert len(remainder)==15
    return {k:v[0] for k,v in match.items()},remainder

def identity_route(specialisation,duration=None,reported_code=None):
    """Review classification only. No fuzzy parent substitution."""
    if reported_code in GENERIC:
        return "REVIEW_SCOPE_CONFLICT"
    if specialisation=="Actuarial Science":
        if reported_code is not None and reported_code not in ACTUARIAL:
            return "REVIEW_SCOPE_CONFLICT"
        if duration is not None and duration!=78:
            return "REVIEW_SCOPE_CONFLICT"
        return "EXACT_IDENTITY_PROPOSAL"
    if specialisation=="Accounting":
        candidates={c for c,w in ACCOUNTING.items() if duration is None or duration==w}
        if reported_code is not None:
            candidates &= {reported_code}
        if len(candidates)==1:
            return "EXACT_IDENTITY_PROPOSAL"
        return "VARIANT_REQUIRED" if candidates else "REVIEW_SCOPE_CONFLICT"
    if specialisation=="Research":
        # Owner found no exact title among the 13 registrations searched.
        # Never treat this as proof of absence from all catalogues or a licence
        # to create a course; disposition remains register owner's decision.
        return "OWNER_NO_EXACT_TITLE_REVIEW"
    return "SCOPE_UNKNOWN"

def parent_review(outcomes, owner_split_or_disposition_confirmed=False):
    """Synthetic guard on unique parent ID; no status write.
    Even if a split is approved, any new tracking IDs must come from the
    register owner and be reconciled separately, not generated by this model.
    """
    if set(outcomes)!=REQUESTED:
        return "PARENT_OPEN_INCOMPLETE"
    if not all(v=="VERIFIED_OR_AUTHORISED_DISPOSITION" for v in outcomes.values()):
        return "PARENT_OPEN_INCOMPLETE"
    return "PARENT_ELIGIBLE_FOR_OWNER_REVIEW" if owner_split_or_disposition_confirmed else "PARENT_OPEN_OWNER_DECISION"

class Tests(unittest.TestCase):
    def test_exact_18_and_remaining_15_plus_composite(self):
        _,r=reconcile()
        self.assertEqual(len(r),15)
        self.assertNotIn(PARENT,r)
        self.assertFalse(r&LA_TROBE)
    def test_exact_five_distinct_cohort_members(self):
        m,_=reconcile()
        self.assertEqual(set(m),GENERIC|ACTUARIAL|set(ACCOUNTING))
        self.assertEqual({r["provider_id"] for r in m.values()},{"de6d32b0-f91b-4dd0-a3da-a542f1aba5f2"})
    def test_exact_named_flags(self):
        m,_=reconcile()
        f=lambda k: tuple(m[k][x] for x in ("has_link","has_fee","has_intake"))
        self.assertEqual(f("089805E"),("1","1","1"))
        self.assertEqual(f("080606G"),("1","0","0"))
        self.assertEqual(f("092763F"),("1","1","0"))
    def test_generic_is_not_named_scope(self):
        for code in GENERIC:
            self.assertEqual(identity_route("Actuarial Science",reported_code=code),"REVIEW_SCOPE_CONFLICT")
            self.assertEqual(identity_route("Accounting",reported_code=code),"REVIEW_SCOPE_CONFLICT")
    def test_unique_named_specialisation(self):
        self.assertEqual(identity_route("Actuarial Science"),"EXACT_IDENTITY_PROPOSAL")
    def test_accounting_requires_duration_or_code(self):
        self.assertEqual(identity_route("Accounting"),"VARIANT_REQUIRED")
        self.assertEqual(identity_route("Accounting",duration=52),"EXACT_IDENTITY_PROPOSAL")
        self.assertEqual(identity_route("Accounting",reported_code="092763F"),"EXACT_IDENTITY_PROPOSAL")
    def test_duration_and_code_conflict(self):
        self.assertEqual(identity_route("Accounting",duration=52,reported_code="092763F"),"REVIEW_SCOPE_CONFLICT")
    def test_sibling_specialisation_code_conflict(self):
        self.assertEqual(identity_route("Actuarial Science",reported_code="080606G"),"REVIEW_SCOPE_CONFLICT")
    def test_research_is_review_not_creation(self):
        self.assertEqual(identity_route("Research"),"OWNER_NO_EXACT_TITLE_REVIEW")
        self.assertEqual(identity_route("Research",reported_code="075103F"),"REVIEW_SCOPE_CONFLICT")
    def test_missing_specialisation_never_parent_substitution(self):
        self.assertEqual(identity_route(""),"SCOPE_UNKNOWN")
    def test_single_valid_component_not_parent_closure(self):
        self.assertEqual(parent_review({"Actuarial Science":"VERIFIED_OR_AUTHORISED_DISPOSITION"}),"PARENT_OPEN_INCOMPLETE")
    def test_all_identity_proposals_not_acceptance(self):
        self.assertEqual(parent_review({"Actuarial Science":"EXACT_IDENTITY_PROPOSAL","Accounting":"VARIANT_REQUIRED","Research":"OWNER_NO_EXACT_TITLE_REVIEW"}),"PARENT_OPEN_INCOMPLETE")
    def test_no_owner_split_or_disposition(self):
        o={k:"VERIFIED_OR_AUTHORISED_DISPOSITION" for k in REQUESTED}
        self.assertEqual(parent_review(o),"PARENT_OPEN_OWNER_DECISION")
        self.assertEqual(parent_review(o,True),"PARENT_ELIGIBLE_FOR_OWNER_REVIEW")
    def test_extra_component_does_not_create_tracking_id(self):
        o={k:"VERIFIED_OR_AUTHORISED_DISPOSITION" for k in REQUESTED|{"Generic"}}
        self.assertEqual(parent_review(o,True),"PARENT_OPEN_INCOMPLETE")
    def test_repeat_stable_no_new_ids(self):
        self.assertEqual(reconcile(),reconcile())

if __name__=="__main__":
    unittest.main(verbosity=2)
