"""PC-V74-PARALLEL-01: offline historical cohort identity/assignment revision audit.
No new L1 scorer, owner request, reclassification or current-state verification.
PC #3163 source CSV blob 06db838f94f5fee814a22f388f852b0e67e3cc6f;
#3168 action CSV blob c83a007ed83986a019f45b5227b4e7b46619def8,
merge 4c120bbaa70243ee93beaa0794b307821281c882.
S2-L1 #3171 merge a23ef9ef3c427a1eccae08678f67f61c109b39f0
already decided no overlap with its priority manifests; do not duplicate
the scorer or interpret this as an active/live lifecycle certificate.
This fixture corrects row identity count and verifies revision handover against
the prior local frozen inputs; no raw production content, SQL, capture or write.
"""
import collections
import csv
import hashlib
import json
import unittest
import uuid
from pathlib import Path

SRC=Path(__file__).resolve().parent/"r5-source"
MD5={
 "pc-reader-954.csv":"18f8d79be7356f9748afe575539d9c78",
 "pc-reader-actions-954.csv":"1e3190534de6e7c51a74c578a0e69952",
 "cohort-1800.csv":"cfd6ab289d8d2b5e36eb7c298aa2e5be",
 "s2-l1-worklist.csv":"6fca79961961c20d6a374d782d54a1c6",
 "expected435.csv":"e01509781cdff5b668c4ac1467453caa",
 "manifest.json":"1001a618054b85c0db616e6a614b7da9",
}

def pinned(name):
    b=(SRC/name).read_bytes()
    if hashlib.md5(b).hexdigest()!=MD5[name]:
        raise ValueError("Different frozen source: "+name)
    return b

def rows(name):
    return list(csv.DictReader(pinned(name).decode("utf-8-sig").splitlines()))

def keyed(rs,owner_field):
    d={}
    for r in rs:
        ident=r["course_uuid"];field=r["field"];owner=r[owner_field]
        if str(uuid.UUID(ident))!=ident or field not in {"fee","intake"} or not owner:
            raise ValueError("Incomplete or noncanonical assignment")
        k=ident,field
        if k in d:raise ValueError("duplicate field key")
        d[k]=r
    return d

def handover(old,new):
    before,after=keyed(old,"lead_chat"),keyed(new,"next_chat")
    if before.keys()!=after.keys():
        return "KEY_SET_CHANGED",None
    transitions=collections.Counter((before[k]["lead_chat"],after[k]["next_chat"]) for k in before)
    return "EXACT_PAIR_SET_RETAINED",transitions

def review_scope(pair_keys, known_hold_sets, current_verified_keys=None):
    """Only classify already authenticated current evidence if owner supplies it.
    Historical non-overlap is not proof of current active/international state,
    and no automatic release/dispatch from this function.
    """
    ids={course for course,field in pair_keys}
    overlaps={name:ids & set(keys) for name,keys in known_hold_sets.items()}
    if any(overlaps.values()):return "KNOWN_SCOPE_OVERLAP_OWNER_REVIEW",overlaps
    if current_verified_keys is None or set(current_verified_keys)!=ids:
        return "NO_KNOWN_HISTORICAL_OVERLAP_CURRENT_SCOPE_UNKNOWN",overlaps
    return "ELIGIBLE_FOR_OWNER_REVIEW_ONLY",overlaps

def groups(rs):
    members=collections.defaultdict(set);flags=collections.defaultdict(set)
    for r in rs:
        members[r["copy_group"]].add(r["course_uuid"])
        flags[r["copy_group"]].add(r["multiple_courses_in_group"])
    if any(not group or f!={"yes" if len(members[group])>1 else "no"} for group,f in flags.items()):
        raise ValueError("inconsistent copy-group cardinality")
    return members

class Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.old=rows("pc-reader-954.csv");cls.new=rows("pc-reader-actions-954.csv")
        cls.a=keyed(cls.old,"lead_chat");cls.b=keyed(cls.new,"next_chat")
        cls.ids={k[0] for k in cls.a}
        cls.cohort={r["course_id"]:r for r in rows("cohort-1800.csv")}
        cls.l1={r["Course UUID"] for r in rows("s2-l1-worklist.csv")}
        cls.retired={r["course_uuid"] for r in rows("expected435.csv")}
        cls.manifest={q["request"]:set(q["keys"]) for q in json.loads(pinned("manifest.json"))["requests"]}
    def test_exact_pair_keys_and_690_course_uuids(self):
        self.assertEqual((len(self.old),len(self.new),len(self.a),len(self.b)),(954,)*4)
        self.assertEqual(set(self.a),set(self.b))
        self.assertEqual(len(self.ids),690)
    def test_691_raw_first_tokens_includes_header_not_course_uuid(self):
        raw={line.split(",")[0] for line in pinned("pc-reader-954.csv").decode().splitlines()}
        self.assertEqual((len(raw),raw-self.ids),(691,{"course_uuid"}))
    def test_fields_not_duplicate_assignments(self):
        self.assertEqual(collections.Counter(k[1] for k in self.a),{"fee":457,"intake":497})
        self.assertEqual(collections.Counter(collections.Counter(k[0] for k in self.a).values()),{1:426,2:264})
    def test_690_in_frozen_cohort_43_providers(self):
        self.assertEqual(len(self.cohort),12065)
        self.assertTrue(self.ids<=self.cohort.keys())
        self.assertEqual(len({self.cohort[k]["course_code"] for k in self.ids}),690)
        self.assertEqual(len({self.cohort[k]["provider_id"] for k in self.ids}),43)
    def test_all_flags_historical_field_gap_not_actual_receipts(self):
        self.assertTrue(all(self.cohort[c]["has_"+f]=="0" for c,f in self.a))
    def test_611_priority_manifest_and_764_worklist_non_overlap(self):
        self.assertEqual(len(self.l1),764)
        self.assertEqual(len(self.retired),435)
        self.assertEqual({k:len(v) for k,v in self.manifest.items()},
                         {"l1:restore-edition-status":4,"l1:consumer-listing":172,"l1:decision-e-postcheck":435})
        self.assertEqual(self.retired,self.manifest["l1:decision-e-postcheck"])
        self.assertEqual(len(set().union(*self.manifest.values())),611)
        self.assertFalse(self.ids & self.l1)
        self.assertTrue(all(not self.ids & v for v in self.manifest.values()))
    def test_exact_revision_136_transfers_not_new_pairs(self):
        status,t=handover(self.old,self.new)
        self.assertEqual(status,"EXACT_PAIR_SET_RETAINED")
        self.assertEqual(t,{("S2-Link","S2-Link"):414,("S2-Fee","S2-Fee"):178,
            ("S3-Build-Acquisition","S3-Build-Acquisition"):126,("S2-Calendar","S2-Calendar"):100,
            ("S2-Fee","S1-Build"):95,("S2-Calendar","COORD-S1"):32,("S2-Calendar","S3-Build-Acquisition"):9})
        self.assertEqual(sum(n for (a,b),n in t.items() if a!=b),136)
    def test_revised_owner_and_support_not_parallel_writers(self):
        self.assertEqual(collections.Counter(x["next_chat"] for x in self.new),
          {"S2-Link":414,"S2-Fee":178,"S3-Build-Acquisition":135,"S2-Calendar":100,"S1-Build":95,"COORD-S1":32})
        self.assertEqual(collections.Counter(x["support_chat"] for x in self.old),
          {"S2-Reader":866,"S1-Build":82,"S3-Build-Acquisition":6})
    def test_group_identity_not_course_identity(self):
        g=groups(self.new)
        self.assertEqual(len(g),638)
        self.assertEqual(sum(len(v)>1 for v in g.values()),35)
        self.assertEqual(sum(r["multiple_courses_in_group"]=="yes" for r in self.new),119)
    def test_no_held_overlap_not_actual_active_authority(self):
        self.assertEqual(review_scope(self.a,self.manifest)[0],
                         "NO_KNOWN_HISTORICAL_OVERLAP_CURRENT_SCOPE_UNKNOWN")
    def test_new_hold_on_known_course_requires_owner(self):
        holds={**self.manifest,"later-synthetic-hold":{next(iter(self.ids))}}
        self.assertEqual(review_scope(self.a,holds)[0],"KNOWN_SCOPE_OVERLAP_OWNER_REVIEW")
    def test_partial_verified_set_never_counts_current_scope(self):
        self.assertEqual(review_scope(self.a,self.manifest,set())[0],
                         "NO_KNOWN_HISTORICAL_OVERLAP_CURRENT_SCOPE_UNKNOWN")
    def test_full_fictional_current_scope_review_only(self):
        self.assertEqual(review_scope(self.a,self.manifest,self.ids)[0],"ELIGIBLE_FOR_OWNER_REVIEW_ONLY")
    def test_same_row_count_wrong_key_not_handover(self):
        copy=[dict(x) for x in self.new]
        copy[0]["course_uuid"]="aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa"
        self.assertEqual(handover(self.old,copy)[0],"KEY_SET_CHANGED")
    def test_duplicate_field_rejected(self):
        with self.assertRaises(ValueError):keyed(self.new+[self.new[0]],"next_chat")
    def test_header_never_valid_uuid_row(self):
        with self.assertRaises(ValueError):keyed([{"course_uuid":"course_uuid","field":"fee","next_chat":"S2-Fee"}],"next_chat")
    def test_copy_group_flag_drift_rejected(self):
        copy=[dict(x) for x in self.new]
        copy[0]["multiple_courses_in_group"]="yes" if copy[0]["multiple_courses_in_group"]=="no" else "no"
        with self.assertRaises(ValueError):groups(copy)

if __name__=="__main__":unittest.main(verbosity=2)
