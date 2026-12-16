"""R7 / PC-V74-PARALLEL-01: offline denominator projection contract.

Sources: S2-L1 #3238 retirement join (966cbeccb3c54723253af34f9a3efee6b2e35c25),
#3250 manifest comparison (aa1a700093a2b49296ae4b376848144cbaa7f85b),
#3264 owner mailbox (576ed464f597eaed3ffa21fbf5c28148eb0f8f9d),
COORD current manifest (01ee51e06d5be500bc7ee7dce3eaf1028bc85b8e),
SCOPE-CORRECTION-CASE (93b1b1633c0f5063937f264680292f6fde223e50).
Frozen scope UUIDs only; owner #3264 current match by code, not new per-key
live AER proof. This does not rerun the L1/COORD scorer, decide scope, infer
admissions, change audience, or request another export.
"""
import collections
import csv
import hashlib
import io
import re
import unittest
from pathlib import Path

SRC=Path(__file__).resolve().parent/"r5-source"
PINS={
 "scope-correction-case.md":"fa184ab05840f2b84c48193f8bafc12e",
 "aer53-retirement-join.csv":"5b683b7b1ecfb2af95bb9bc4315e4025",
 "aer53-manifest-reconcile.csv":"1b1c90528259840fdaa00f5d3db6bed2",
 "aer53-current-manifest.csv":"6b9f442e9145acad3339cb55068670a1",
 "s2-l1-3264-mailbox.md":"3822e7f5cded213b8637b9df95e218cb",
 "expected435.csv":"e01509781cdff5b668c4ac1467453caa",
 "s2-l1-worklist.csv":"6fca79961961c20d6a374d782d54a1c6",
 "cohort-1800.csv":"cfd6ab289d8d2b5e36eb7c298aa2e5be",
}
CODES={"121743K","121744J","121752J","121753H","121760J","121723C","121724B","121801E","121802D","121803C"}
CLOSED="063365E"
CONTROL={"121742M","121751K","121754G"}

def read(n):
    b=(SRC/n).read_bytes()
    if hashlib.md5(b).hexdigest()!=PINS[n]: raise ValueError("wrong source revision")
    return b.decode("utf-8-sig")

def rows(n):
    return list(csv.DictReader(io.StringIO(read(n))))

def index(rs,k):
    d={}
    for r in rs:
        if r[k] in d: raise ValueError("duplicate identity")
        d[r[k]]=r
    return d

def check_scope():
    scope=read("scope-correction-case.md")
    report=read("s2-l1-3264-mailbox.md").split("## S2-L1 13:28:",1)[1]
    assert all(code in report for code in CODES|{CLOSED}|CONTROL)
    proposal=dict(re.findall(r"\| (\d{6}[A-Z]) \| `([a-f0-9-]{36})`",scope))
    assert set(proposal)==CODES
    work=index(rows("s2-l1-worklist.csv"),"Course UUID")
    frozen={}
    for r in work.values():
        code=r["CRICOS course code"]
        if code not in CODES|{CLOSED}: continue
        if code in frozen: raise ValueError("duplicate scope code")
        frozen[code]=r
    assert set(frozen)==CODES|{CLOSED}
    for code,r in frozen.items():
        assert r["Lifecycle"]=="active" and r["In coverage"]=="False"
        if code==CLOSED:
            assert r["International"]=="False" and r["Layer 1"]=="International closed"
        else:
            assert r["Course UUID"]==proposal[code]
            assert r["International"]=="" and r["Layer 1"]=="Audience unknown"
    cohort=index(rows("cohort-1800.csv"),"course_id")
    retired=index(rows("expected435.csv"),"course_uuid")
    frozen_ids={r["Course UUID"] for r in frozen.values()}
    assert len(cohort)==12065 and len(retired)==435
    assert not frozen_ids & (set(cohort)|set(retired))
    assert CONTROL <= {r["course_code"] for r in cohort.values()}
    assert not CONTROL & {r["cricos"] for r in retired.values()}
    return frozen

def owner_aggregates(frozen):
    join=index(rows("aer53-retirement-join.csv"),"provider_id")
    recon=index(rows("aer53-manifest-reconcile.csv"),"provider_id")
    manifest=index(rows("aer53-current-manifest.csv"),"provider_id")
    assert set(join)==set(recon)==set(manifest) and len(join)==53
    counts=collections.Counter(r["Provider UUID"] for r in frozen.values())
    for uid,r in recon.items():
        j,m=join[uid],manifest[uid]
        assert int(j["active_after_retirement"])==int(r["active_after_retirement"])
        assert int(m["active_courses"])==int(r["coord_active_courses"])
        assert int(m["with_course_aer"])==int(r["coord_with_course_aer"])
        assert int(m["active_courses"])==int(m["with_course_aer"])+int(m["missing_course_aer"])
        assert int(r["active_added"])==int(r["coord_active_courses"])-int(r["active_after_retirement"])==counts[uid]
    return join,recon,manifest

def bounds(total,present,excluded_ids,known=None):
    """All-active aggregate to fixed international scope; absent exact field
    membership is a range, never a zero or a per-key missing/filled assertion.
    known: exact owner-certified presence boolean per excluded UUID, optional.
    """
    if type(total) is not int or type(present) is not int or total<0 or not 0<=present<=total:
        raise ValueError("bad aggregate")
    if len(excluded_ids)!=len(set(excluded_ids)) or len(excluded_ids)>total:
        raise ValueError("bad excluded membership")
    known={} if known is None else known
    ids=set(excluded_ids)
    if not set(known)<=ids or any(type(v) is not bool for v in known.values()):
        raise ValueError("invalid or foreign field proof")
    n=len(ids); known_present=sum(known.values())
    unknown=n-len(known)
    # Both all-active present and missing capacities constrain excluded state.
    removed_low=max(known_present,n-(total-present))
    removed_high=min(known_present+unknown,present)
    if removed_low>removed_high: raise ValueError("inconsistent field proof")
    eligible=total-n
    pp=(present-removed_high,present-removed_low)
    mm=(eligible-pp[1],eligible-pp[0])
    return {"denominator":eligible,"with_field":pp,"missing":mm,
            "exact_field_membership":len(known)==n}

def audience_disposition(registration_current,lifecycle,audience,exact_provider_proof=False,locked=False):
    """Read/review outcome only. Proposed source rule not approved; no write."""
    if not registration_current or lifecycle!="active" or locked: return "PROTECTED"
    if audience is False: return "INTERNATIONAL_CLOSED"
    if audience is None: return "OWNER_AUDIENCE_REVIEW" if exact_provider_proof else "INTERNATIONAL_UNKNOWN"
    if audience is True: return "EXISTING_SCOPE_ONLY"
    return "INTERNATIONAL_UNKNOWN"

class Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.frozen=check_scope(); cls.join,cls.recon,cls.manifest=owner_aggregates(cls.frozen)
        cls.ids=tuple(x["Course UUID"] for x in cls.frozen.values())
    def test_eight_exact_pins(self):
        for n in PINS: self.assertTrue(read(n))
    def test_ten_unknown_and_one_explicit_closed(self):
        self.assertEqual(len(self.frozen),11)
        self.assertEqual(sum(x["International"]=="" for x in self.frozen.values()),10)
        self.assertEqual(self.frozen[CLOSED]["International"],"False")
    def test_provider_counts(self):
        self.assertEqual(collections.Counter(x["Provider code"] for x in self.frozen.values()),
            {"02664K":2,"00114A":2,"00117J":1,"00008C":2,"00098G":3,"00111D":1})
    def test_53_provider_denominator_6_diff_47_equal_counts_only(self):
        self.assertEqual(sum(int(x["active_added"])!=0 for x in self.recon.values()),6)
        self.assertEqual(sum(int(x["active_added"])==0 for x in self.recon.values()),47)
        self.assertEqual(sum(int(x["active_after_retirement"]) for x in self.recon.values()),11630)
        self.assertEqual(sum(int(x["coord_active_courses"]) for x in self.recon.values()),11641)
    def test_owner_join_historical_only_aer_809_to_807(self):
        self.assertEqual(sum(int(x["aer_baseline_only_AER_missing_1214"]) for x in self.join.values()),809)
        self.assertEqual(sum(int(x["only_AER_missing_after"]) for x in self.join.values()),807)
        griff=next(x for x in self.join.values() if x["provider_code"]=="00233E")
        self.assertEqual(int(griff["retired_only_AER_missing"]),2)
        self.assertIn("090617K",griff["retired_only_AER_keys"])
        self.assertIn("097291D",griff["retired_only_AER_keys"])
    def test_manifest_aggregate_not_per_course_flags(self):
        self.assertEqual(sum(int(x["with_course_aer"]) for x in self.manifest.values()),5530)
        self.assertEqual(sum(int(x["missing_course_aer"]) for x in self.manifest.values()),6111)
        for x in self.manifest.values():
            self.assertNotIn("course_uuid",x)
            self.assertNotIn("course_id",x)
    def test_historical_expected_after_retirement(self):
        self.assertEqual(sum(int(x["expected_aer_after_retirement"]) for x in self.recon.values()),5516)
        self.assertEqual(sum(int(x["missing_course_AER_after"]) for x in self.join.values()),6114)
    def test_bounds_without_exact_per_key_membership(self):
        self.assertEqual(bounds(11641,5530,self.ids),
         {"denominator":11630,"with_field":(5519,5530),"missing":(6100,6111),"exact_field_membership":False})
    def test_all_missing_synthetic(self):
        x=bounds(11641,5530,self.ids,{k:False for k in self.ids})
        self.assertEqual(x["missing"],(6100,6100)); self.assertTrue(x["exact_field_membership"])
    def test_all_present_synthetic(self):
        x=bounds(11641,5530,self.ids,{k:True for k in self.ids})
        self.assertEqual(x["missing"],(6111,6111)); self.assertTrue(x["exact_field_membership"])
    def test_partial_proof_narrows_not_exact(self):
        x=bounds(11641,5530,self.ids,{self.ids[0]:True,self.ids[1]:False})
        self.assertEqual(x["missing"],(6101,6110)); self.assertFalse(x["exact_field_membership"])
    def test_equal_count_wrong_key_rejected(self):
        with self.assertRaises(ValueError): bounds(11641,5530,self.ids,{**{k:True for k in self.ids[:-1]},"wrong-key":False})
    def test_unknown_not_zero(self):
        with self.assertRaises(ValueError): bounds(11641,5530,self.ids,{self.ids[0]:None})
    def test_duplicate_excluded_membership_rejected(self):
        with self.assertRaises(ValueError): bounds(11641,5530,self.ids+(self.ids[0],))
    def test_impossible_flag_rejected(self):
        with self.assertRaises(ValueError): bounds(5,0,("a",),{"a":True})
    def test_capacity_constrained_bounds(self):
        self.assertEqual(bounds(3,1,("a","b"))["with_field"],(0,1))
    def test_new_unknown_registration_not_automatic_scope(self):
        self.assertEqual(audience_disposition(True,"active",None),"INTERNATIONAL_UNKNOWN")
    def test_own_provider_proof_routes_review_not_write(self):
        self.assertEqual(audience_disposition(True,"active",None,True),"OWNER_AUDIENCE_REVIEW")
    def test_closed_never_flipped_by_register(self):
        self.assertEqual(audience_disposition(True,"active",False,True),"INTERNATIONAL_CLOSED")
    def test_existing_scope_protection_lock_and_retired(self):
        self.assertEqual(audience_disposition(True,"active",True),"EXISTING_SCOPE_ONLY")
        self.assertEqual(audience_disposition(True,"active",True,locked=True),"PROTECTED")
        self.assertEqual(audience_disposition(True,"retired",True),"PROTECTED")

if __name__=="__main__": unittest.main(verbosity=2)
