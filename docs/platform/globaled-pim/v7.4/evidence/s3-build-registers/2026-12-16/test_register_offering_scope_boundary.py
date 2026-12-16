"""PC-V74-PARALLEL-01: read-only register vs offering/binding boundary.

COORD #3193 F6-INTAKE-FACTS-134.csv blob d21a5913b212158763867f7ed1f5808ed9a74c99.
S2-L1 #3197 merge cb7b21d8977cc8c436efe4dc8a1bbb8d13751b95,
mailbox blob d66fc65aa2479a7e8291b2f80cd78c87b8b39686 (owner's 11:49
register observation, NOT a fresh register read here).
S2-Link #3199 B1 addendum blob 70e83495ae9388481b971e5bfa0717060402c36d.
The two owners' verdicts stand; no duplicate L1/B1/F6 scoring, new request,
live status certification, binding or admission. This is a local proposed
slot-5 read interface/acceptance oracle, not a Pilot implementation.
"""
import csv
import hashlib
import io
import unittest
from dataclasses import dataclass, replace
from pathlib import Path

SRC=Path(__file__).resolve().parent/"r5-source"
MD5={
    "coord-f6-intake-134.csv":"9c3d51f1766d84d5f67d4f19af9c669f",
    "link-b1-addendum-18.csv":"29e8f4ac0310888b782b680f7fe8f445",
    "s2-l1-3197-mailbox.md":"5b947ab7442c471444c7d907e8a92a9b",
    "cohort-1800.csv":"cfd6ab289d8d2b5e36eb7c298aa2e5be",
    "pc-reader-actions-954.csv":"1e3190534de6e7c51a74c578a0e69952",
}
USC="fc64390f-6f1e-4878-9574-4dfd23010443"
ADE="df4449bb-fd8b-49b7-aad2-c12069d60e1b"
CODES={USC:"061061D",ADE:"119560B"}

def pinned(name):
    b=(SRC/name).read_bytes()
    if hashlib.md5(b).hexdigest()!=MD5[name]: raise ValueError("source revision changed")
    return b.decode("utf-8-sig")

def rows(name):
    return list(csv.DictReader(io.StringIO(pinned(name))))

def only_exact(rs,key,ident):
    matches=[r for r in rs if r[key]==ident]
    if len(matches)!=1: raise ValueError("missing/ambiguous exact owner key")
    return matches[0]

def source_cases():
    f6=rows("coord-f6-intake-134.csv")
    b1=rows("link-b1-addendum-18.csv")
    co=rows("cohort-1800.csv")
    act=rows("pc-reader-actions-954.csv")
    report=pinned("s2-l1-3197-mailbox.md").split("## S2-L1 11:48: register check of the two keys",1)[1]
    cases={}
    for uid,code in CODES.items():
        c=only_exact(co,"course_id",uid)
        f=only_exact(f6,"course_uuid",uid)
        b=only_exact(b1,"course_uuid",uid)
        assert c["course_code"]==f["cricos"]==b["cricos"]==code
        line=next(x for x in report.splitlines() if f"**{code}**" in x)
        assert "Lifecycle unchanged (registered)" in line
        assignments={r["field"]:(r["next_chat"],r["first_check"]) for r in act if r["course_uuid"]==uid}
        cases[uid]=(c,f,b,line,assignments)
    return cases

@dataclass(frozen=True)
class RegisterObservation:
    uid: str
    status: str
    observed_ref: str
    qualified: bool

@dataclass(frozen=True)
class OfferingProof:
    uid: str
    evidence_id: str
    field: str
    owner_host_confirmed: bool
    same_course_and_variant: str # yes / no / unknown
    international_view: str # yes / no / unknown
    year: int|None
    precision: str # month-only / date / fee
    protected: bool=False

def project(reg,proof,requested_uid,requested_field):
    """Separate reported registration from a scoped field review.

    Status is an observation, not live currentness unless owner proves that
    separately. Independent qualified evidence is required for offering state.
    Never write lifecycle, flip international flags, rebind, or admit.
    """
    status=reg.status if reg.uid==requested_uid and reg.qualified and reg.observed_ref else "UNKNOWN"
    if status not in {"REGISTERED","INACTIVE","SUSPENDED","RETIRED","UNKNOWN"}: status="UNKNOWN"
    if proof.protected or status in {"INACTIVE","SUSPENDED","RETIRED"}:
        return status,"PROTECTED"
    if status=="UNKNOWN": return status,"REGISTER_OBSERVATION_UNKNOWN"
    if proof.uid!=requested_uid or proof.field!=requested_field or not proof.evidence_id:
        return status,"SCOPED_EVIDENCE_UNKNOWN"
    if proof.same_course_and_variant=="no": return status,"VARIANT_IDENTITY_HOLD"
    if not proof.owner_host_confirmed or proof.same_course_and_variant!="yes":
        return status,"VARIANT_IDENTITY_UNPROVED"
    if proof.international_view!="yes": return status,"AUDIENCE_HOLD"
    if proof.year!=2027: return status,"EDITION_HOLD"
    if requested_field=="intake" and proof.precision=="month-only":
        return status,"MONTH_PRECISION_REVIEW_ONLY" # never derive day
    if requested_field=="intake" and proof.precision!="date":
        return status,"FIELD_PRECISION_UNKNOWN"
    if requested_field=="fee" and proof.precision!="fee":
        return status,"FIELD_PRECISION_UNKNOWN"
    return status,"EXACT_OFFERING_FIELD_REVIEW_ONLY"

class Cases(unittest.TestCase):
    @classmethod
    def setUpClass(cls): cls.data=source_cases()
    def setUp(self):
        self.r=RegisterObservation("synthetic-course","REGISTERED","synthetic:qualified",True)
        self.p=OfferingProof("synthetic-course","synthetic:evidence","intake",True,"yes","yes",2027,"date")
    def check(self,r=None,p=None,field="intake"):
        return project(self.r if r is None else r,self.p if p is None else p,self.r.uid,field)
    def test_exact_register_course_key_crosswalk(self):
        for uid,(c,f,b,line,_) in self.data.items():
            self.assertEqual(c["course_code"],CODES[uid])
            self.assertEqual(f["course_uuid"],b["course_uuid"])
            self.assertIn("Registered:",line)
            self.assertEqual(c["has_link"],"1")
    def test_usc_n_a_variant_owner_evidence(self):
        _,f,b,line,a=self.data[USC]
        self.assertEqual(b["class_"],"VARIANT_PAGE")
        self.assertIn('CRICOS code N/A',f["derived_facts"])
        self.assertIn("SC713",f["derived_facts"])
        self.assertIn("No intake write",line)
        self.assertEqual(f["evidence_id"],"c24ccb34-44af-4c96-b88a-9e35deee01eb")
        self.assertEqual(a,{"intake":("S2-Calendar","check_offered_period")})
    def test_adelaide_own_host_not_audience(self):
        _,f,b,line,a=self.data[ADE]
        self.assertEqual(b["class_"],"CONFIRMED_OWN_HOST")
        self.assertIn("100% online",f["derived_facts"])
        self.assertIn("no year",f["derived_facts"])
        self.assertIn("January; April; June; September",f["derived_facts"])
        self.assertIn("does not prove",line)
        self.assertEqual(f["evidence_id"],"f9c5bf74-1a58-4fe6-8c97-27d3b686b61b")
        self.assertEqual(a,{"fee":("S1-Build","FE6_stored_amount"),"intake":("COORD-S1","F6_page")})
    def test_owner_report_registered_and_variant_holds_are_orthogonal(self):
        for uid,identity in [(USC,"no"),(ADE,"unknown")]:
            _,f,b,_,_=self.data[uid]
            reg=RegisterObservation(uid,"REGISTERED","Admin #3197 11:49 owner observation",True)
            proof=OfferingProof(uid,f["evidence_id"],"intake",b["class_"]=="CONFIRMED_OWN_HOST",identity,"unknown",None,"month-only")
            self.assertEqual(project(reg,proof,uid,"intake"),("REGISTERED", "VARIANT_IDENTITY_HOLD" if uid==USC else "VARIANT_IDENTITY_UNPROVED"))
    def test_duplicate_exact_key_rejected(self):
        with self.assertRaises(ValueError): only_exact([{"k":"a"},{"k":"a"}],"k","a")
    def test_wrong_observation_key(self):
        self.assertEqual(self.check(r=replace(self.r,uid="other")),("UNKNOWN","REGISTER_OBSERVATION_UNKNOWN"))
    def test_missing_register_ref_not_current(self):
        self.assertEqual(self.check(r=replace(self.r,observed_ref="")),("UNKNOWN","REGISTER_OBSERVATION_UNKNOWN"))
    def test_unqualified_register_ref(self):
        self.assertEqual(self.check(r=replace(self.r,qualified=False)),("UNKNOWN","REGISTER_OBSERVATION_UNKNOWN"))
    def test_retirement_hold_dominates_positive_offering(self):
        for s in ["INACTIVE","SUSPENDED","RETIRED"]:
            self.assertEqual(self.check(r=replace(self.r,status=s)),(s,"PROTECTED"))
    def test_manual_protection_preserved(self):
        self.assertEqual(self.check(p=replace(self.p,protected=True)),("REGISTERED","PROTECTED"))
    def test_wrong_offer_uuid(self):
        self.assertEqual(self.check(p=replace(self.p,uid="sibling")),("REGISTERED","SCOPED_EVIDENCE_UNKNOWN"))
    def test_empty_evidence_not_eligible(self):
        self.assertEqual(self.check(p=replace(self.p,evidence_id="")),("REGISTERED","SCOPED_EVIDENCE_UNKNOWN"))
    def test_intake_does_not_prove_fee(self):
        self.assertEqual(self.check(field="fee"),("REGISTERED","SCOPED_EVIDENCE_UNKNOWN"))
    def test_own_host_alone_not_variant(self):
        self.assertEqual(self.check(p=replace(self.p,same_course_and_variant="unknown")),("REGISTERED","VARIANT_IDENTITY_UNPROVED"))
    def test_other_variant_dominates_year(self):
        self.assertEqual(self.check(p=replace(self.p,same_course_and_variant="no")),("REGISTERED","VARIANT_IDENTITY_HOLD"))
    def test_exact_variant_still_needs_audience(self):
        for v in ["unknown","no"]:
            self.assertEqual(self.check(p=replace(self.p,international_view=v)),("REGISTERED","AUDIENCE_HOLD"))
    def test_unknown_or_old_year_never_2027(self):
        for y in [None,2026]:
            self.assertEqual(self.check(p=replace(self.p,year=y)),("REGISTERED","EDITION_HOLD"))
    def test_month_only_not_dated(self):
        self.assertEqual(self.check(p=replace(self.p,precision="month-only")),("REGISTERED","MONTH_PRECISION_REVIEW_ONLY"))
    def test_exact_fictional_control_review_not_write(self):
        self.assertEqual(self.check(),("REGISTERED","EXACT_OFFERING_FIELD_REVIEW_ONLY"))
    def test_fee_precision_not_inherited(self):
        self.assertEqual(self.check(p=replace(self.p,field="fee"),field="fee"),("REGISTERED","FIELD_PRECISION_UNKNOWN"))

if __name__=="__main__": unittest.main(verbosity=2)
