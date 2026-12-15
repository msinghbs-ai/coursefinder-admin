"""Offline L1-d graduate-outcome route preflight, PC-V74-PARALLEL-01.

S2-L1 #2724, merged 493c1f99a1b3dc5ae9b90fece749533df62a3b3d,
GRADUATE-OUTCOMES-VU-13.csv blob be3bdb2e90cf206d74e811761dcbb22369a487b7.
Existing L1-d (#2996; #3057 position 7) only. The data owner needs
current provider-outcome counts by survey/year/cohort, QILT mapping and
117293K course detail count. No live read, capture, mapping replay, UI edit,
provider write, new request, inferred storage or feedback closure.
"""
import csv
import hashlib
import unittest
from collections import Counter
from pathlib import Path
SRC=Path(__file__).resolve().parent/"r5-source"
MD5={"graduate-outcomes-vu-13.csv":"11669e6fe3cf884b52f5afbdf779e8df",
     "cohort-1800.csv":"cfd6ab289d8d2b5e36eb7c298aa2e5be",
     "s2-l1-worklist.csv":"6fca79961961c20d6a374d782d54a1c6",
     "expected435.csv":"e01509781cdff5b668c4ac1467453caa",
     "frozen-feedback-routing.csv":"4add5e92cf100bb16ae68eaab23d7f19"}
PRIMARY="bac82321-ded7-4e10-a71d-b18f3ae4d1c7"
SECONDARY="0f5373c8-d724-4303-9267-739530a5ce53"
CONTROL=("117293K","4e251295-3345-4698-b78c-c207c2e06506")

def rows(name):
    p=SRC/name
    if hashlib.md5(p.read_bytes()).hexdigest()!=MD5[name]:
        raise ValueError("different frozen source: "+name)
    with p.open(newline="",encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))

def crosswalk():
    v=rows("graduate-outcomes-vu-13.csv")
    c={r["course_id"]:r for r in rows("cohort-1800.csv")}
    w={r["Course UUID"] for r in rows("s2-l1-worklist.csv")}
    e={r["course_uuid"] for r in rows("expected435.csv")}
    f={r["tracking_id"]:r for r in rows("frozen-feedback-routing.csv")}
    assert len(v)==len({r["tracking_id"] for r in v})==13
    assert {r["provider_uuid"] for r in v}=={PRIMARY}
    assert {r["provider_code"] for r in v}=={"00124K"}
    assert all(f[r["tracking_id"]]["register_row"]==r["register_row"] and
               f[r["tracking_id"]]["first_failed_stage"]=="acquisition" for r in v)
    mapped={r["course_uuid"]:r for r in v if r["course_uuid"]}
    assert len(mapped)==7 and len(v)-len(mapped)==6
    assert not set(mapped)&(w|e)
    for uid,r in mapped.items():
        assert c[uid]["course_code"]==r["cricos_code"] and c[uid]["provider_id"]==PRIMARY
    assert mapped[CONTROL[1]]["cricos_code"]==CONTROL[0]
    return v,mapped

def route_review(report):
    """Classify existing derived evidence, not a mapping/action decision.

    Exact provider totals must be current and have the owner-stated
    survey/year/cohort breakdown (zero can be a complete explicit empty).
    Count values can only describe storage/presentation, not actual accuracy
    or course-level outcomes. The report shape is illustrative, no new export.
    """
    if report.get("accepted_edition")!="GOS 2025" or not report.get("owner_ref"):
        return {"overall":"PENDING_EXISTING_OWNER_RETURN"}
    m=report.get("qilt_mapping",{})
    if (not m.get("ref") or not m.get("method") or
            m.get("match_count")!=2):
        return {"overall":"PENDING_MAPPING_SCOPE_OR_METHOD"}
    # A two-match count by itself cannot distinguish the wrong pair.
    # Where the owner already records exact pair identity, preserve it;
    # an absent pair remains unknown, not cause to expand the export.
    if set(m.get("provider_uuids",[]))!={PRIMARY,SECONDARY} or len(m.get("provider_uuids",[]))!=2:
        return {"overall":"PENDING_EXACT_MAPPING_PAIR"}
    counts=report.get("provider_counts",{})
    if set(counts)!={PRIMARY,SECONDARY}:
        return {"overall":"PENDING_SEPARATE_PROVIDER_COUNTS"}
    routes={}
    for key,c in counts.items():
        n=c.get("count")
        if (type(n) is not int or n<0 or not c.get("ref") or
                c.get("current_only") is not True or c.get("breakdown_complete") is not True):
            routes[key]="PENDING_CURRENT_STORAGE_SCOPE"
            continue
        groups=c.get("groups",[])
        if any(type(g.get("count")) is not int or g["count"]<0 or not g.get("survey") or
               not g.get("year") or not g.get("cohort") for g in groups):
            routes[key]="PENDING_CURRENT_STORAGE_SCOPE"
            continue
        if (len(groups)!=len({(g["survey"],g["year"],g["cohort"]) for g in groups})
                or sum(g["count"] for g in groups)!=n):
            routes[key]="PENDING_CURRENT_STORAGE_SCOPE"
            continue
        if n==0:
            routes[key]="ABSENT_CURRENT_ROWS_ETL_OWNER_REVIEW_NO_REPLAY"
        elif key==SECONDARY:
            routes[key]="STORED_SIBLING_ROWS_NOT_PRIMARY_PRESENTATION_PROOF"
        else:
            detail=report.get("detail",{})
            if (detail.get("code"),detail.get("uuid"))!=CONTROL or detail.get("provider_uuid")!=PRIMARY or not detail.get("ref"):
                routes[key]="STORED_PRIMARY_DETAIL_PENDING"
            elif type(detail.get("figure_count")) is not int or detail["figure_count"]<0:
                routes[key]="STORED_PRIMARY_DETAIL_PENDING"
            elif detail["figure_count"]==0:
                routes[key]="STORED_PRIMARY_PRESENTATION_OWNER_REVIEW"
            else:
                routes[key]="DETAIL_FIGURES_PRESENT_ONLY_ACCURACY_AND_LABEL_PENDING"
    return routes

def synthetic():
    return {"accepted_edition":"GOS 2025","owner_ref":"fictional L1-d return",
            "qilt_mapping":{"ref":"fictional mapping","method":"exact publisher label",
                            "match_count":2,"provider_uuids":[PRIMARY,SECONDARY]},
            "provider_counts":{k:{"count":1,"current_only":True,"breakdown_complete":True,
                                "groups":[{"survey":"GOS","year":2025,"cohort":"UG","count":1}],
                                "ref":"fictional provider count"} for k in (PRIMARY,SECONDARY)},
            "detail":{"code":CONTROL[0],"uuid":CONTROL[1],"provider_uuid":PRIMARY,
                      "figure_count":0,"ref":"fictional exact detail"}}

class Tests(unittest.TestCase):
    def test_frozen_13_ids_7_exact_6_unknown(self):
        v,mapped=crosswalk()
        self.assertEqual((len(v),len(mapped),sum(not r["course_uuid"] for r in v)),(13,7,6))
    def test_all_ids_primary_only(self):
        v,_=crosswalk()
        self.assertEqual(Counter(r["provider_uuid"] for r in v),{PRIMARY:13})
    def test_code_predicts_not_observed_storage(self):
        self.assertEqual(route_review({}),{"overall":"PENDING_EXISTING_OWNER_RETURN"})
    def test_two_matches_wrong_provider_pair(self):
        d=synthetic();d["qilt_mapping"]["provider_uuids"]=[PRIMARY,"different"]
        self.assertEqual(route_review(d),{"overall":"PENDING_EXACT_MAPPING_PAIR"})
    def test_missing_second_provider_not_assumed_zero(self):
        d=synthetic();del d["provider_counts"][SECONDARY]
        self.assertEqual(route_review(d),{"overall":"PENDING_SEPARATE_PROVIDER_COUNTS"})
    def test_stored_primary_no_detail_route_ui_owner_only(self):
        self.assertEqual(route_review(synthetic())[PRIMARY],"STORED_PRIMARY_PRESENTATION_OWNER_REVIEW")
    def test_primary_absent_secondary_present_is_not_blanket_replay(self):
        d=synthetic();d["provider_counts"][PRIMARY].update(count=0,groups=[])
        r=route_review(d)
        self.assertEqual(r[PRIMARY],"ABSENT_CURRENT_ROWS_ETL_OWNER_REVIEW_NO_REPLAY")
        self.assertEqual(r[SECONDARY],"STORED_SIBLING_ROWS_NOT_PRIMARY_PRESENTATION_PROOF")
    def test_unknown_zero_scope_not_absence(self):
        d=synthetic();d["provider_counts"][PRIMARY].update(count=0,groups=[],breakdown_complete=False)
        self.assertEqual(route_review(d)[PRIMARY],"PENDING_CURRENT_STORAGE_SCOPE")
    def test_stale_or_wrong_edition_not_current(self):
        d=synthetic();d["accepted_edition"]="GOS 2024"
        self.assertEqual(route_review(d),{"overall":"PENDING_EXISTING_OWNER_RETURN"})
    def test_group_sum_mismatch(self):
        d=synthetic();d["provider_counts"][PRIMARY]["count"]=2
        self.assertEqual(route_review(d)[PRIMARY],"PENDING_CURRENT_STORAGE_SCOPE")
    def test_wrong_detail_course_not_generalised(self):
        d=synthetic();d["detail"]["uuid"]="another"
        self.assertEqual(route_review(d)[PRIMARY],"STORED_PRIMARY_DETAIL_PENDING")
    def test_sibling_detail_cannot_replace_primary(self):
        d=synthetic();d["detail"]["provider_uuid"]=SECONDARY
        self.assertEqual(route_review(d)[PRIMARY],"STORED_PRIMARY_DETAIL_PENDING")
    def test_figures_not_course_level_accuracy_or_closure(self):
        d=synthetic();d["detail"]["figure_count"]=3
        self.assertEqual(route_review(d)[PRIMARY],"DETAIL_FIGURES_PRESENT_ONLY_ACCURACY_AND_LABEL_PENDING")
    def test_explicit_zero_both_owner_review_only(self):
        d=synthetic()
        for c in d["provider_counts"].values(): c.update(count=0,groups=[])
        self.assertEqual(set(route_review(d).values()),{"ABSENT_CURRENT_ROWS_ETL_OWNER_REVIEW_NO_REPLAY"})

if __name__=="__main__":
    unittest.main(verbosity=2)
