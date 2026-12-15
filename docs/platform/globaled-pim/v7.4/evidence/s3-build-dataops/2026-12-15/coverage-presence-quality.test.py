#!/usr/bin/env python3
"""Source-bound disposable checks; no SQL, network or Pilot edits.
Run: python3 -I coverage-presence-quality.test.py
Beside the exact pinned s1946.sql, dashboard.jsx, panels.jsx,
JCU-2027-FEE-ROWS-70.csv, BATCH2-FEES-11.csv and pinned owner mailboxes
BUILD-VALIDATE.md, COORD-S1.md, S1-BUILD.md artifacts.
Checks model predicates only; not an actual database, browser or consumer run.
"""
from collections import Counter
from csv import DictReader
from pathlib import Path
from datetime import datetime
from zoneinfo import ZoneInfo
import hashlib
import re
import unittest

HERE = Path(__file__).resolve().parent
PINS = {
    "s1946.sql":"ecccb87ab14ba27357ad863e01b5ae5c",
    "dashboard.jsx":"fa498a5e964cc38c6f4e99479da99591",
    "panels.jsx":"461f427906bf74a258e4721e63012c2d",
    "JCU-2027-FEE-ROWS-70.csv":"dd98fb972d84226ec3e6f7bf864b6ad8",
    "BATCH2-FEES-11.csv":"a8a3d7a8013d089da48b6e846bf8ac21",
    "BUILD-VALIDATE.md":"f904fe022ae570090d4bd2a0847d3eaf",
    "COORD-S1.md":"f1875bc48ee2779901eb31d82cac558a",
    "S1-BUILD.md":"2b41ede66884108ed035ecd9438f5660",
}
def pinned(name):
    data=(HERE/name).read_bytes()
    if hashlib.md5(data).hexdigest()!=PINS[name]:
        raise ValueError(f"Changed input: {name}")
    return data.decode("utf-8")
def rows(name):
    return list(DictReader(pinned(name).splitlines()))
def index(items,key):
    ret={r[key]:r for r in items}
    if len(ret)!=len(items): raise ValueError(f"Duplicate {key}")
    return ret
sql=re.sub(r"\s+"," ",pinned("s1946.sql"))
# Disposable mirror of the two EXISTS predicates and seven-field/priority folds.
def fee(status="active", fee_year=2027, audience="international", amount=31600,
        fee_type="provider_current_tuition", currency_code="AUD", basis="annual",
        evidence_id="e1", *, quality="bundled"):
    return dict(status=status,fee_year=fee_year,audience=audience,amount=amount,
        fee_type=fee_type,currency_code=currency_code,basis=basis,
        evidence_id=evidence_id,quality=quality)
def intake(start=None, evidence_id="e1", status="active", intake_year=2027):
    return dict(start_date=start,evidence_id=evidence_id,status=status,intake_year=intake_year)
def folds(fees, intakes, *, other=True, year=2027, currency="AUD"):
    # Synthetic one course in the active cohort. All other five general fields
    # and link are assumed true in this comparison; no actual membership claim.
    fp=any(x["status"]=="active" and x["fee_year"]==year for x in fees)
    ip=any(x["status"]=="active" and x["intake_year"]==year and
        x["start_date"] is not None for x in intakes)
    tf=any(x["status"]=="active" and x["fee_type"]=="provider_current_tuition" and
        x["audience"]=="international" and x["fee_year"]==year and
        x["amount"] is not None and x["amount"]>0 and x["currency_code"]==currency and
        x["basis"] is not None and x["evidence_id"] is not None for x in fees)
    ti=any(x["status"]=="active" and x["intake_year"]==year and
        x["start_date"] is not None and f"{year}-01-01"<=x["start_date"]<f"{year+1}-01-01"
        and x["evidence_id"] is not None for x in intakes)
    return dict(fee_present=fp,intake_present=ip,priority_fee=tf,priority_intake=ti,
        all_seven=other and fp and ip,priority_three=other and tf and ti)
def quality_overlay(*, target_key, evidence_key, target_revision, evidence_revision,
        canonical_quality, projected_quality, actual_http_website=None,
        actual_http_zoho=None, next_cycle=None, before_present=None):
    # Review-only proposed display semantics, not a writer or acceptance route.
    # A key is [provider, course, field, year, audience] and revision is a
    # comparable snapshot/scope identity pinned by the evidence owner.
    if (not target_key or target_key!=evidence_key or not target_revision or
            target_revision!=evidence_revision):
        return ("not_comparable","unknown")
    if canonical_quality=="fail":
        return ("quality_hold","unknown")
    if projected_quality=="fail":
        return ("projection_hold","unknown")
    if canonical_quality!="pass" or projected_quality!="pass":
        return ("quality_unproved","unknown")
    if actual_http_website=="fail" or actual_http_zoho=="fail" or next_cycle=="fail":
        return ("delivery_hold","unknown")
    if (actual_http_website,actual_http_zoho,next_cycle)!=("pass","pass","pass"):
        return ("delivery_unproved","unknown")
    return ("proof_packet_complete",
        "retained_existing" if before_present is True else
        "new_presence_candidate" if before_present is False else "unknown")

K=("provider-synthetic","course-synthetic","fee",2027,"international")
BASE=dict(target_key=K,evidence_key=K,target_revision="r1",evidence_revision="r1",
    canonical_quality="pass",projected_quality="pass",actual_http_website="pass",
    actual_http_zoho="pass",next_cycle="pass",before_present=False)
def qual(**kw): return quality_overlay(**(BASE|kw))
D=[intake("2027-03-01")]

class CoveragePresenceQuality(unittest.TestCase):
    def test_01_exact_migration_predicates_and_display(self):
        for fragment in [
            "x.status='active' and x.fee_year=q.yr) as fee",
            "x.status='active' and x.intake_year=q.yr and x.start_date is not null) as intake",
            "x.fee_type='provider_current_tuition' and x.audience='international' and x.fee_year=q.yr and x.amount>0 and x.currency_code=co.default_currency_code and x.basis is not null and x.evidence_id is not null) as priority_fee",
            "x.start_date>=make_date(q.yr,1,1) and x.start_date<make_date(q.yr+1,1,1) and x.evidence_id is not null) as priority_intake",
            "count(*) filter(where s.present=7) complete",
            "count(*) filter(where s.priority=3) as priority_complete",
            "c.lifecycle_status='active' and p.lifecycle_status='active'"]:
            self.assertIn(fragment,sql)
        self.assertIn("Net count change since the previous refresh; not a retained admission count",pinned("dashboard.jsx"))
        self.assertIn("All 7</b> and <b>All 3</b> count complete courses.",pinned("panels.jsx"))
    def test_02_jcu_exact_rows_unique_codes_and_states(self):
        x=index(rows("JCU-2027-FEE-ROWS-70.csv"),"cricos_code")
        self.assertEqual(len(x),70)
        self.assertEqual(Counter(r["stored_quote_state"] for r in x.values()),{
            "names_student_services_and_amenities_fee":66,"no_stored_quote":4})
        self.assertTrue(all(r["fee_year"]=="2027" and r["audience"]=="international" for r in x.values()))
        self.assertEqual({k for k,v in x.items() if v["stored_quote_state"]=="no_stored_quote"},
            {"074894M","076291M","081132F","085458G"})
    def test_03_exact_overlap_and_no_http_observation(self):
        j=index(rows("JCU-2027-FEE-ROWS-70.csv"),"cricos_code")
        f=index(rows("BATCH2-FEES-11.csv"),"cricos_code")
        self.assertEqual(len(index(list(f.values()),"tracking_id")),11)
        self.assertEqual(j.keys() & f.keys(),{"084823K","010438J"})
        self.assertTrue(all(j[c]["stored_quote_state"]=="names_student_services_and_amenities_fee"
            and f[c]["outcome"]=="INCORRECT CANONICAL VALUE (bundled charge)" for c in j.keys()&f.keys()))
        self.assertEqual(Counter(r["outcome"] for r in f.values()),{
            "VERIFIED RETAINED (existing value)":8,"INCORRECT CANONICAL VALUE (bundled charge)":2,
            "RETAINED; SOURCE LINE NOT STORED":1})
        self.assertTrue(all(r["website_v3_function"]==r["zoho_v3_function"]=="match"
            and r["http_response"]=="not observed" for r in f.values()))
    def test_04_priority_presence_does_not_prove_tuition_only(self):
        self.assertEqual(folds([fee(quality="bundled")],D),folds([fee(quality="tuition_only")],D))
        self.assertTrue(folds([fee(quality="bundled")],D)["priority_three"])
        self.assertEqual(qual(canonical_quality="fail"),("quality_hold","unknown"))
    def test_05_active_domestic_fee_counts_general_only(self):
        f=folds([fee(audience="domestic")],D)
        self.assertTrue(f["all_seven"])
        self.assertFalse(f["priority_three"])
    def test_06_basis_and_evidence_null_fence_priority_not_general(self):
        for kw in (dict(basis=None),dict(evidence_id=None),dict(currency_code="USD"),dict(amount=0)):
            f=folds([fee(**kw)],D)
            self.assertTrue(f["fee_present"])
            self.assertFalse(f["priority_fee"])
    def test_07_wrong_year_or_inactive_cannot_count(self):
        for kw in (dict(fee_year=2026),dict(status="withdrawn")):
            self.assertFalse(folds([fee(**kw)],D)["fee_present"])
    def test_08_synthetic_retained_undated_to_dated_changes_presence(self):
        # Mirrors owner's 098496E pattern: two undated rows then two new dates.
        old=[intake(),intake()]
        current=old+[intake("2027-03-01"),intake("2027-08-02")]
        self.assertFalse(folds([fee()],old)["all_seven"])
        self.assertTrue(folds([fee()],current)["all_seven"])
        self.assertEqual(folds([fee()],current),folds([fee()],current[2:]))
        # Four projected lines vs two dates is separately a delivery/quality hold.
        self.assertEqual(qual(projected_quality="fail"),("projection_hold","unknown"))
    def test_09_second_date_is_not_first_field_if_prior_dated_exists(self):
        self.assertEqual(folds([fee()],D),folds([fee()],D+[intake("2027-08-02")]))
        self.assertEqual(qual(before_present=True),("proof_packet_complete","retained_existing"))
    def test_10_function_match_not_http_or_retention(self):
        for kw in (dict(actual_http_website=None,actual_http_zoho=None),
                   dict(actual_http_zoho=None),dict(next_cycle=None)):
            self.assertEqual(qual(**kw),("delivery_unproved","unknown"))
    def test_11_failed_consumer_kept_separate_from_missing(self):
        self.assertEqual(qual(actual_http_zoho="fail"),("delivery_hold","unknown"))
    def test_12_stale_and_scope_mismatch_not_comparable(self):
        for key in (None,("provider-synthetic","course-other","fee",2027,"international"),
                ("provider-synthetic","course-synthetic","fee",2026,"international"),
                ("provider-synthetic","course-synthetic","fee",2027,"domestic")):
            self.assertEqual(qual(evidence_key=key),("not_comparable","unknown"))
        self.assertEqual(qual(evidence_revision="older"),("not_comparable","unknown"))
    def test_13_readiness_without_proof_unknown(self):
        self.assertEqual(qual(canonical_quality=None),("quality_unproved","unknown"))
        self.assertEqual(qual(before_present=None),("proof_packet_complete","unknown"))
    def test_14_matching_healthy_sibling_distinct_from_admission(self):
        self.assertEqual(qual(),("proof_packet_complete","new_presence_candidate"))
        self.assertEqual(qual(before_present=True),("proof_packet_complete","retained_existing"))
        self.assertEqual(qual(),qual()) # replay has no additive counter or mutation
    def test_15_no_inferred_quality_complete_from_jcu_artifact(self):
        # Export lacks identifiers and predicate columns, so it cannot be joined
        # to the current active coverage membership nor subtract from All 3/7.
        f=rows("JCU-2027-FEE-ROWS-70.csv")[0]
        for absent in ["course_uuid","provider_id","coverage_revision","fee_type","amount",
                       "currency_code","basis","evidence_id","lifecycle_status","open_to_international"]:
            self.assertNotIn(absent,f)
        self.assertEqual(qual(evidence_revision=None),("not_comparable","unknown"))

    def test_16_owner_hour_and_source_conflict_exact(self):
        s, c, b = map(pinned, ("S1-BUILD.md","COORD-S1.md","BUILD-VALIDATE.md"))
        self.assertIn("At 22:14 a Swinburne course (098496E) received its two 2027 start dates",s)
        self.assertIn("The closed hour 21:00 to 22:00 gave 1 admission from 370 checks and no net gain.",s)
        self.assertIn("| Official link | 357 | 2 | 1 | 0 |",s)
        self.assertIn("| Intakes | 3 | 0 | 0 | 0 |",s)
        self.assertIn("| Receipt | **280167** | **280168** |",s)
        self.assertIn('the live website and Zoho calls are "not checked"',s)
        self.assertIn("**Data, 21:00–22:00:** 1 admission. Swinburne 098496E became complete",c)
        self.assertIn("**Closed hour 22:00–23:00:** Swinburne 098496E became complete",c)
        self.assertIn("**Both receipts verified** (280167, 280168)",b)
        self.assertIn("**v3 serves 4 lines, not 2.**",b)
        self.assertIn('**Not verified anywhere yet:** a real Website or Zoho HTTP response.',b)
    def test_17_two_receipts_one_field_one_display_hour_not_two(self):
        # S1's screen minute, NOT assumed commit clock; no exact commit time recorded.
        zone=ZoneInfo("Australia/Melbourne")
        moment=datetime(2026,12,15,22,14,tzinfo=zone)
        start=datetime(2026,12,15,21,0,tzinfo=zone)
        end=datetime(2026,12,15,22,0,tzinfo=zone)
        end2=datetime(2026,12,15,23,0,tzinfo=zone)
        self.assertFalse(start<=moment<end)
        self.assertTrue(end<=moment<end2)
        receipts={("098496E","intakes",2027,"280167"),
                  ("098496E","intakes",2027,"280168")}
        self.assertEqual(len(receipts),2)
        self.assertEqual(len({r[:3] for r in receipts}),1)
        # Repeating a scorecard reference is the same observed course-field.
        self.assertEqual(len({r[:3] for r in receipts|receipts}),1)

if __name__=="__main__": unittest.main(verbosity=2)
