"""Offline dependency crosswalk for existing S2-L1 #3005 and #2996.

Owner 53-provider status source:
Admin #3005 merged 5886eb9256b91e7c630ff9f0eda0be1994d7eb74,
S2-L1-PROVIDER-MODULE-STATUS-53.csv blob
1a2451d4e7593be76f3a08c30d58b83821004095.
No new query, owner scorer, status write, closure or provider-wide acceptance.
Only exact existing 07:00 listing/restore return and separate scope holds.
"""
import csv
import hashlib
import json
import unittest
from collections import Counter, defaultdict
from pathlib import Path

SRC=Path(__file__).resolve().parent/"r5-source"
DIGESTS={"provider-module-status-53.csv":"b812a273d9a9efd2c96a67624faeb0a6",
         "s2-l1-worklist.csv":"6fca79961961c20d6a374d782d54a1c6",
         "manifest.json":"1001a618054b85c0db616e6a614b7da9"}
LIST="l1:consumer-listing"
RESTORE="l1:restore-edition-status"
R5="l1:decision-e-postcheck"

def pinned(name):
    p=SRC/name
    if hashlib.md5(p.read_bytes()).hexdigest()!=DIGESTS[name]:
        raise ValueError("unexpected source revision: "+name)
    return p

def rows(name):
    with pinned(name).open(encoding="utf-8-sig",newline="") as f:
        return list(csv.DictReader(f))

def crosswalk():
    w=rows("s2-l1-worklist.csv")
    p=rows("provider-module-status-53.csv")
    m=json.loads(pinned("manifest.json").read_text())
    sets={}
    for r in m["requests"]:
        ids=set(r["keys"])
        payload=sorted(json.dumps([k,r["field"],r["year"]],separators=(",",":")) for k in ids)
        h=hashlib.sha256(json.dumps(payload,separators=(",",":")).encode()).hexdigest()
        assert len(ids)==len(r["keys"])==r["count"] and h==r["sha256"]
        sets[r["request"]]=ids
    assert len(w)==len({r["Course UUID"] for r in w})==764
    assert len(p)==len({r["provider_code"] for r in p})==53
    assert set(r["Provider code"] for r in w)<={r["provider_code"] for r in p}
    assert not sets[LIST]&sets[RESTORE] and not (sets[LIST]|sets[RESTORE])&sets[R5]
    assert len(sets[LIST])==172 and len(sets[RESTORE])==4 and len(sets[R5])==435
    by_provider=defaultdict(list)
    for r in w: by_provider[r["Provider code"]].append(r)
    result={}
    for r in p:
        provider=r["provider_code"]
        ww=by_provider[provider]
        ids={x["Course UUID"] for x in ww}
        d={"listing":ids&sets[LIST],"restore":ids&sets[RESTORE],
           "retired":ids&sets[R5],"control":{x["Course UUID"] for x in ww if x["Reason"]=="Retired control"},
           "audience":{x["Course UUID"] for x in ww if x["Reason"]=="Check audience"},
           "scope":{x["Course UUID"] for x in ww if x["Reason"]=="Check scope"},
           "status":r["status"].split(":")[0]}
        assert d["restore"]<=d["control"]
        counts=[len(ww),len(d["retired"]),len(d["listing"]),len(d["control"]),len(d["restore"]),len(d["audience"])]
        assert counts==[int(r[k]) for k in ("affected_keys","retired_435","inactive_or_suspended","controls","restore_checks","audience_unknown")]
        result[provider]=d
    return result

def next_review(provider, accepted_export_keys):
    """Existing owner's accepted keys, not raw results or synthetic status writes.
    'Eligible' means owner may review its lifecycle worklist row only; global
    gates, other modules and feedback/coverage remain separate.
    """
    d=crosswalk()[provider]
    if d["status"]!="PARTIAL":
        return "NO_PARTIAL_REVIEW"
    owed=d["listing"]|d["restore"]
    if not owed<=set(accepted_export_keys):
        return "AWAIT_OWNER_EXPORT_VERDICTS"
    if d["audience"] or d["scope"]:
        return "SEPARATE_SCOPE_OR_AUDIENCE_HOLD"
    return "ELIGIBLE_FOR_L1_PROVIDER_OWNER_REVIEW"

class Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data=crosswalk()
        cls.accepted=set().union(*(d["listing"]|d["restore"] for d in cls.data.values()))
    def test_exact_53_owner_partition(self):
        self.assertEqual(Counter(d["status"] for d in self.data.values()),
                         {"VERIFIED (lifecycle)":12,"PARTIAL":13,"NO L1 ITEMS":28})
    def test_764_unique_nested_restore_not_added_twice(self):
        self.assertEqual(sum(len(d["retired"]|d["listing"]|d["control"]|d["audience"]|d["scope"]) for d in self.data.values()),764)
        self.assertEqual(sum(len(d["control"]) for d in self.data.values()),146)
        self.assertEqual(sum(len(d["restore"]) for d in self.data.values()),4)
    def test_176_distinct_export_keys(self):
        self.assertEqual(len(self.accepted),176)
    def test_due_partial_providers(self):
        self.assertEqual({k for k,v in self.data.items() if v["listing"] or v["restore"]},
                         {"00120C","00122A","00111D","00025B","00026A","00102E","00124K","02475D"})
    def test_no_export_remains_pending(self):
        self.assertEqual(next_review("00120C",set()),"AWAIT_OWNER_EXPORT_VERDICTS")
    def test_exact_partial_listing_missing_one_does_not_review(self):
        a=self.accepted-{next(iter(self.data["00102E"]["listing"]))}
        self.assertEqual(next_review("00102E",a),"AWAIT_OWNER_EXPORT_VERDICTS")
    def test_listing_only_not_restore(self):
        a=set().union(*(d["listing"] for d in self.data.values()))
        self.assertEqual(next_review("00122A",a),"AWAIT_OWNER_EXPORT_VERDICTS")
    def test_swinburne_scope_independent(self):
        self.assertEqual(self.data["00111D"]["scope"],{"422b13f5-a2b7-4d95-83fc-8ea88896d49e"})
        self.assertEqual(next_review("00111D",self.accepted),"SEPARATE_SCOPE_OR_AUDIENCE_HOLD")
    def test_five_audience_providers_independent_of_export(self):
        self.assertEqual({k for k,v in self.data.items() if v["audience"]},
                         {"02664K","00114A","00117J","00008C","00098G"})
        self.assertEqual(sum(len(v["audience"]) for v in self.data.values()),10)
        self.assertEqual(next_review("00098G",self.accepted),"SEPARATE_SCOPE_OR_AUDIENCE_HOLD")
    def test_seven_only_potential_after_all_accepted(self):
        eligible={k for k in self.data if next_review(k,self.accepted)=="ELIGIBLE_FOR_L1_PROVIDER_OWNER_REVIEW"}
        self.assertEqual(eligible,{"00120C","00122A","00025B","00026A","00102E","00124K","02475D"})
    def test_no_l1_items_not_automatically_verified(self):
        for k,d in self.data.items():
            if d["status"]=="NO L1 ITEMS":
                self.assertEqual(next_review(k,self.accepted),"NO_PARTIAL_REVIEW")

if __name__=="__main__":
    unittest.main(verbosity=2)
