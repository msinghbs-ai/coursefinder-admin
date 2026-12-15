"""Read-only feedback-to-test crosswalk and synthetic presence diagnosis.

Run python3 -I test_register_sprint_map.py from this directory. The five source
CSVs under r5-source must be exact Admin-main artefacts; no external calls.
This is not a lifecycle writer, consumer test, source verification, or verdict
on a previously unobserved platform row. The 98 mapped feedback IDs are the
registration stages in the frozen 632-ID worklist, not the full register.
"""
import csv
import hashlib
import unittest
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
SRC = HERE / "r5-source"
HASHES = {
    "frozen-feedback-routing.csv":"4add5e92cf100bb16ae68eaab23d7f19",
    "feedback37.csv":"f28df70959be03b37b752f6e8a99f4f6",
    "feedback45.csv":"aecf62b90335c7241b7b86a494dd259f",
    "feedback39.csv":"a6ea2939b4f896c5fb90df6b8dececb2",
    "feedback16.csv":"123bace17bd6352d770f58fdd9ca1a5f",
}
def load(name, key="tracking_id"):
    p=SRC/name
    if hashlib.md5(p.read_bytes()).hexdigest()!=HASHES[name]:
        raise ValueError("source digest mismatch: "+name)
    with p.open(newline="") as f:
        rows=list(csv.DictReader(f))
    out={r[key]:r for r in rows}
    if len(rows)!=len(out): raise ValueError("duplicate stable ID: "+name)
    return out

# These are acceptance boundaries and owner routes, not newly assigned claims.
RULES = {
    "NO_SUCH_REGISTRATION": ("T20 exact registration identity; no title-only creation",
        "S2-L1 / Feedback-Closure; reporter if needed",
        "exact registered parent or verified non-registration; no automatic rewrite"),
    "ALL_REGISTERED_DISTINCT": ("T20 distinct current identities; no deduplication",
        "Feedback-Closure / Platform Admin",
        "exact variant/campus/duration or reporter; do not conflate current identities"),
    "ALL_REGISTERED_INDISTINGUISHABLE": ("T20 ambiguous identity; no machine bind",
        "Layer 4 / Platform Admin",
        "both exact candidate codes and identity decision"),
    "ABSENT_ON_REGISTER": ("R6 no successor transfer; unknown-code empty search is separate S1 scope",
        "Feedback-Closure / S1-Build / Layer 4",
        "confirmed SAIBT disposition; no retirement-run or enrichment credit"),
    "REGISTERED_NOT_ON_PORTAL": ("presence-stage negative/healthy sibling controls (local fixture)",
        "S1-Build existing presence export; S2-L1 verifies",
        "exact provider/source/code, current edition and apply receipt, canonical+registration+publication+search+consumer state"),
    "PROVIDER_NOT_FOUND": ("T20 exact provider identity; no automatic provider creation",
        "Feedback-Closure / S2-L1 / reporter",
        "exact provider registration code and country/source; title is insufficient"),
    "MATCH_COMBINED": ("T20 exact combined-degree identity; no successor inference",
        "Feedback-Closure / field owner",
        "confirmed actual combined variant and code"),
    "PROVIDER_LEVEL": ("T20 missing course identity; hold",
        "Platform Admin / Feedback-Closure",
        "provider-level decision; no fabricated course key"),
    "KEYED": ("T20 exact identity positive only; field tests separate",
        "COORD-S1 / respective field owner",
        "actual downstream field proof and consumer retest; identity alone is not closure"),
    "REGISTERED_AUDIENCE_UNKNOWN": ("S2-L1 SCOPE-CORRECTION P1/P2/N1-N5; separate scope approval",
        "COORD-S1 decision hold / S1-Build",
        "current exact registration, source-qualified audience setting, protected false/locks; separate named Rule 0"),
}
def route(r, outcome):
    row=int(r["register_row"])
    if outcome=="RETIRED":
        return ("T02 + R2 named sample; R5 history and R8 demand exclusion remain",
                "Feedback-Closure (disposition recorded); S1-Build / QA",
                "retained immutable history/receipts and R8 post-fix proof; disposition is not a data gain")
    if outcome=="REGISTERED":
        if row in (429,741):
            return ("publication decision; active registration control (outside slot 5)",
                    "COORD-S1 / Platform Admin existing publish route",
                    "authorised publication decision and actual consumer readback; no creation/retirement")
        if row in (795,797,798):
            return ("T20 identity positive; T03 declared audience/official page separate",
                    "COORD-S1 / Acquisition / S2-Link",
                    "stored international offering and applicable field proof; registration alone insufficient")
        return ("T20 identity positive; T03 link or availability separate",
                "COORD-S1 / S2-Link (preserve decision holds)",
                "exact bound official URL and source/field retest")
    return RULES[outcome]

def build():
    f=load("frozen-feedback-routing.csv"); a=load("feedback37.csv")
    b=load("feedback45.csv"); c=load("feedback39.csv")
    d=load("feedback16.csv","feedback_id")
    reg={k for k,r in f.items() if r["first_failed_stage"]=="registration"}
    ret={k for k,r in f.items() if r["first_failed_stage"]=="registration (retired)"}
    assert len(f)==632 and len(reg)==82 and len(ret)==16
    assert not set(a)&set(b) and set(a)|set(b)==reg and set(c)<=reg and set(d)==ret
    # Stable ID AND frozen row must match; newer owner observations supersede
    # only triage in the crosswalk, never actual register status.
    for source in (a,b,c,d):
        assert all(f[k]["register_row"]==r["register_row"] for k,r in source.items())
    out=[]
    for k in sorted(reg|ret,key=lambda k:int(f[k]["register_row"])):
        r=f[k]
        if k in ret:
            s=d[k]; name="FEEDBACK-16-RETIREMENT-RECONCILIATION.csv"; outcome="RETIRED"
            key=s["cricos"]; owner_status="owner recorded retired, not applicable (22:31); no gain"
        else:
            s, name = ((c[k],"FEEDBACK-39-KEYS-TITLES-REGISTER-CHECK.csv") if k in c else
                       (b[k],"FEEDBACK-45-DUPLICATE-AND-NO-MATCH.csv") if k in b else
                       (a[k],"FEEDBACK-37-REGISTRATION-OUTCOMES.csv"))
            outcome=s["s2l1_outcome"]; key=s.get("supplied_key") or s.get("candidate_codes") or s.get("cricos_code") or r["cricos_code"]
            owner_status="latest disposition not independently read; frozen status only"
        test, owner, needed=route(r,outcome)
        out.append({"tracking_id":k,"register_row":r["register_row"],"frozen_status":r["status"],
                    "frozen_owner":r["route_to"],"owner_source":name,"owner_outcome":outcome,
                    "key_or_candidates_as_supplied":key,"slot5_or_boundary_test":test,
                    "existing_dependency_owner":owner,"acceptance_evidence_needed":needed,
                    "disposition_limit":owner_status,"new_verified_closure":"0"})
    return out

def presence_stage(*, identity, edition, apply_receipt, canonical, registration,
                   lifecycle, publication, search, consumer, protected=False):
    """Synthetic readback classifier, no action. None=not observed, not false."""
    if protected: return "PROTECTED_HOLD"
    if identity is not True: return "IDENTITY_UNKNOWN"
    if edition is not True: return "SOURCE_EDITION_UNKNOWN"
    if canonical is None or registration is None: return "PRESENCE_UNKNOWN"
    if canonical is False:
        if registration is True: return "INCONSISTENT_PRESENCE_REVIEW"
        return "APPLY_RECEIPT_UNKNOWN" if apply_receipt is not True else "CREATION_GAP_CANDIDATE"
    if registration is False: return "REGISTRATION_ASSOCIATION_REVIEW"
    if lifecycle is None: return "LIFECYCLE_UNKNOWN"
    if lifecycle!="active": return "LIFECYCLE_HOLD"
    if publication is None: return "PUBLICATION_UNKNOWN"
    if publication!="published": return "PUBLICATION_DECISION"
    if search is None: return "SEARCH_UNKNOWN"
    if search is False: return "SEARCH_PROJECTION_REVIEW"
    if consumer is None: return "CONSUMER_UNKNOWN"
    return "PRESENCE_CONTROL_ONLY" if consumer is True else "CONSUMER_REVIEW"

def good():
    return dict(identity=True,edition=True,apply_receipt=True,canonical=True,
                registration=True,lifecycle="active",publication="published",search=True,consumer=True)
class Checks(unittest.TestCase):
    def test_join_exact(self):
        rs=build(); self.assertEqual(len(rs),98); self.assertEqual(len({r["tracking_id"] for r in rs}),98)
    def test_partition(self):
        self.assertEqual(Counter(r["owner_outcome"] for r in build()),{
            "RETIRED":16,"NO_SUCH_REGISTRATION":21,"ALL_REGISTERED_DISTINCT":18,
            "REGISTERED":14,"ALL_REGISTERED_INDISTINGUISHABLE":7,"KEYED":5,
            "ABSENT_ON_REGISTER":4,"REGISTERED_NOT_ON_PORTAL":4,"PROVIDER_NOT_FOUND":4,
            "MATCH_COMBINED":3,"PROVIDER_LEVEL":1,"REGISTERED_AUDIENCE_UNKNOWN":1})
    def test_no_closure_credit(self):
        self.assertTrue(all(r["new_verified_closure"]=="0" for r in build()))
        self.assertEqual({int(r["register_row"]) for r in build() if r["owner_outcome"]=="RETIRED"},
                         {802,*range(807,818),*range(822,826)})
    def test_presence_candidates(self):
        self.assertEqual({int(r["register_row"]) for r in build() if r["owner_outcome"]=="REGISTERED_NOT_ON_PORTAL"},{199,200,201,434})
    def test_scope_hold(self):
        self.assertEqual([r["register_row"] for r in build() if r["owner_outcome"]=="REGISTERED_AUDIENCE_UNKNOWN"],["715"])
    def test_replay_byte_stability(self):
        self.assertEqual(build(),build())
    def test_valid_sibling(self):
        self.assertEqual(presence_stage(**good()),"PRESENCE_CONTROL_ONLY")
    def test_empty_title_result_not_exact_identity(self):
        self.assertEqual(presence_stage(**(good()|dict(identity=False,canonical=False,registration=False))),"IDENTITY_UNKNOWN")
    def test_unknown_not_missing(self):
        self.assertEqual(presence_stage(**(good()|dict(canonical=None))),"PRESENCE_UNKNOWN")
    def test_missing_receipt(self):
        self.assertEqual(presence_stage(**(good()|dict(canonical=False,registration=False,apply_receipt=None))),"APPLY_RECEIPT_UNKNOWN")
    def test_creation_gap_only_after_exact_absence(self):
        self.assertEqual(presence_stage(**(good()|dict(canonical=False,registration=False))),"CREATION_GAP_CANDIDATE")
    def test_registered_but_canonical_missing(self):
        self.assertEqual(presence_stage(**(good()|dict(canonical=False))),"INCONSISTENT_PRESENCE_REVIEW")
    def test_held_and_retired(self):
        self.assertEqual(presence_stage(**(good()|dict(lifecycle="inactive"))),"LIFECYCLE_HOLD")
        self.assertEqual(presence_stage(**(good()|dict(protected=True))),"PROTECTED_HOLD")
    def test_unpublished_not_creation(self):
        self.assertEqual(presence_stage(**(good()|dict(publication="unpublished",search=False))),"PUBLICATION_DECISION")
    def test_projection_not_creation(self):
        self.assertEqual(presence_stage(**(good()|dict(search=False))),"SEARCH_PROJECTION_REVIEW")
    def test_consumer_not_creation(self):
        self.assertEqual(presence_stage(**(good()|dict(consumer=False))),"CONSUMER_REVIEW")
    def test_incomplete_or_wrong_source(self):
        self.assertEqual(presence_stage(**(good()|dict(edition=False))),"SOURCE_EDITION_UNKNOWN")
    def test_missing_registration_association(self):
        self.assertEqual(presence_stage(**(good()|dict(registration=False))),"REGISTRATION_ASSOCIATION_REVIEW")

if __name__=="__main__":
    rs=build()
    with (HERE/"REGISTER-SPRINT-TEST-MAP.csv").open("w",newline="") as f:
        w=csv.DictWriter(f,fieldnames=list(rs[0])); w.writeheader(); w.writerows(rs)
    unittest.main(verbosity=2)
