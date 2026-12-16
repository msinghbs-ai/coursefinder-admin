"""PC-V74-PARALLEL-01 S3-Build-Links -- offline evidence/interface only.
Run with python3 -I d74-fe6-link-identity-fallback-boundary.test.py [source_dir].
No network, SQL, database, writes, configuration or Pilot test registration.
Inputs: Admin 3d4e8c88ce0ef0c5d0810ed11b1bdbdc2a662d08:
  docs/platform/globaled-pim/v7.3/evidence/s1build/S1BUILD-EXPORT-FE6-E3-AMOUNT-LINES.csv -> fe6.csv
  docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-FE6-IDENTITY-27.csv -> fe6-owner27.csv
  same directory S2-LINK-B1-ADDENDUM-COORD3193.csv -> fe6-b1-addendum.csv
  same directory S2-LINK-REBIND-REGISTER.csv -> fe6-register.csv
  (Use the paths linked by S2-Link's 11:52 entry on pinned main.)
Pilot 7ea1ef132fb59456d228d785c00e7ba1871fbefa:
  20261215040000_cf247_v72_unifinder_link_writer.sql -> refind-unifinder-writer.sql
  20261214090100_cf247_reader_fix_course_data_address.sql -> d74-same-course-page-v2.sql
Synthetic predicates model only the cited interface branches, not execution or
full PostgreSQL parity; no actual mapping or course identifiers are available.
"""
import collections
import csv
import hashlib
import pathlib
import sys
import unittest
from urllib.parse import urlsplit

ROOT = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path(__file__).parent / "source"
PINS = {
    "fe6.csv": "ac2a9fb8917730736022bda3ee5035cc81e7a938",
    "fe6-owner27.csv": "18015936683f4eea151cc18614ea38aa54e07889",
    "fe6-b1-addendum.csv": "70e83495ae9388481b971e5bfa0717060402c36d",
    "fe6-register.csv": "06df248f184b505f2b0a2c2ceee9f8e6b62d3ccc",
    "refind-unifinder-writer.sql": "6e283ce2fa50d0c28b780f10e163f7b45419bcad",
    "d74-same-course-page-v2.sql": "f3d4c18c991b9a2544223b08af5a73f4eda6e026",
}
def rows(name):
    with (ROOT / name).open(newline="", encoding="utf-8") as file:
        return list(csv.DictReader(file))

def norm(value):
    return "".join(c for c in value.lower() if c.isalnum())

def same_ordinary_page(link, source, declared_query=()):
    # Narrow ordinary path/query branch only. Not data_path, redirects,
    # ignored handbook year segments, live mapping or audience proof.
    def parts(url, is_source):
        u = urlsplit(url)
        host = (u.hostname or "").removeprefix("www.").lower()
        queries = sorted(q.lower() for q in u.query.split("&") if q and
                         (not is_source or q.lower() not in declared_query))
        return host, u.path.lower().rstrip("/"), queries
    return link == source or parts(link, False) == parts(source, True)

def identity(course, title, printed_codes=(), owners=None, course_codes=(),
             adapter_owners=(), headings=(), bases=(), kind="read_page"):
    """Conditional GOLD2 branch; adapter_owners represents exact configured
    path-regex + provider identifier result (not a guessed code from URL)."""
    owners = {} if owners is None else owners
    if any(code in owners and owners[code] != course for code in printed_codes):
        return "IDENTITY_UNPROVED"
    if set(printed_codes) & set(course_codes) and "cricos_code" in bases:
        return "cricos_code"
    if tuple(adapter_owners) == (course,) and "adapter_code" in bases:
        return "adapter_code"
    t = norm(title)
    if len(t) >= 8 and list(headings).count(t) > 0 and "exact_title" in bases:
        # Caller supplies title registry uniqueness below as separate gate.
        return "exact_title"
    if kind == "no_link" and len(t) >= 12 and any(t in h and h != t for h in headings):
        return "partial_title"
    return "IDENTITY_UNPROVED"

def candidate(*, unique_title=True, retained_hash=True, readable=True,
              own_host=True, course_page=True, audience=True, edition=True,
              locked=False, retired=False, already_filled=False, kind="read_page",
              **proof):
    """Conservative boundary; returns an interface result, NEVER a write.
    Audience/edition are handoff guards, not claims every one maps 1:1 to
    a single source SQL reason. A false title-uniqueness check disables title
    fallback, not an independently proved code."""
    if not retained_hash or not readable:
        return "HOLD_EVIDENCE"
    if not own_host or not course_page or not audience or not edition:
        return "HOLD_PAGE"
    if not unique_title:
        proof["headings"] = ()
    basis = identity(kind=kind, **proof)
    if basis == "IDENTITY_UNPROVED":
        return basis
    if locked or retired:
        return "HOLD_LOCK_OR_RETIREMENT"
    if basis == "partial_title":
        return "LAYER4_PARTIAL_TITLE"
    if already_filled:
        return "FIELD_ALREADY_FILLED"
    return "CONDITIONAL_IDENTITY_ONLY:" + basis

class TestFE6Boundary(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.fe6 = rows("fe6.csv")
        cls.owner = {r["cricos"]: r for r in rows("fe6-owner27.csv")}
        cls.reg = {r["cricos"]: r for r in rows("fe6-register.csv")}
        cls.add = {r["cricos"]: r for r in rows("fe6-b1-addendum.csv")}
        cls.by = collections.defaultdict(list)
        for r in cls.fe6:
            if r["cricos"] in cls.owner:
                cls.by[r["cricos"]].append(r)

    def test_01_exact_source_pins(self):
        for name, expected in PINS.items():
            data = (ROOT / name).read_bytes()
            self.assertEqual(hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest(), expected, name)

    def test_02_original_fe6_and_owner_population(self):
        self.assertEqual((len(self.fe6),len({r["cricos"] for r in self.fe6})), (482,150))
        self.assertEqual((len(self.owner), len(self.by)), (27,27))
        self.assertEqual(sum(map(len,self.by.values())),86)
        self.assertEqual(len({r["evidence_id"] for rs in self.by.values() for r in rs}),27)
        self.assertTrue(all(r["row_kind"] == "AMOUNT_LINE" and r["page_text_read"] == "true"
                            for rs in self.by.values() for r in rs))
        self.assertEqual(collections.Counter(r["fe6_verdict"] for r in self.owner.values()),
                         {"NO_CRICOS":26,"NOT_OWN_HOST":1})

    def test_03_owner_boundary_and_exact_count_correction(self):
        held = {"000725G":"OTHER_PROVIDER_PAGE", "108700H":"NON_COURSE_PAGE"}
        self.assertEqual(set(self.owner) & set(self.reg), set(held))
        self.assertEqual(set(self.owner) & set(self.add), set(held))
        self.assertEqual({k:self.reg[k]["class_"] for k in held}, held)
        self.assertEqual((len(self.add),len(self.reg)),(18,1080))
        self.assertEqual(self.add["061061D"]["class_"],"VARIANT_PAGE")
        routed = set(self.owner)-set(held)
        counts=collections.Counter(self.owner[k]["provider"] for k in routed)
        self.assertEqual(len(routed),25)
        self.assertEqual(counts["Southern Cross University"],4) # prose says five
        self.assertEqual(sum(counts.values()),25)
        self.assertTrue(all(r["cricos_on_document"]=="false" and r["own_host"]=="true"
                            for k in routed for r in self.by[k]))

    def test_04_exact_bound_vs_evidence_url(self):
        slash={"016182B","105816J","110811E","113010C","114987D","117743M","120940B"}
        year={"039906C","083379M","107954E"}
        mismatch=set()
        for k, row in self.owner.items():
            sources={r["source_url"] for r in self.by[k]}
            self.assertEqual(len(sources),1)
            source=next(iter(sources))
            link=row["bound_link"]
            if link!=source: mismatch.add(k)
            if k in slash:
                self.assertEqual(link.rstrip("/"),source)
                self.assertTrue(same_ordinary_page(link,source))
            if k in year:
                self.assertEqual(source,link+"?year=2027")
                self.assertFalse(same_ordinary_page(link,source))
                self.assertTrue(same_ordinary_page(link,source,("year=2027",)))
                self.assertFalse(same_ordinary_page(link,source,("year=2026",)))
        self.assertEqual(mismatch,slash|year|{"000725G"})
        self.assertFalse(same_ordinary_page(self.owner["000725G"]["bound_link"],self.by["000725G"][0]["source_url"]))
        self.assertEqual({r["own_host"] for r in self.by["000725G"]},{"true"}) # stale export flag; COORD exclusion governs
        self.assertEqual({r["own_host"] for r in self.by["108700H"]},{"false"})
        self.assertEqual({r["cricos_on_document"] for r in self.by["108700H"]},{"true"}) # cannot overcome wrong page

    def test_05_missing_proof_schema_and_audience(self):
        keys=set(self.fe6[0])
        absent={"reader_job_id","reader_ordinal","provider_course_code","page_title","headings",
                "active_course_id","active_identifier_owners","active_title_owners",
                "official_link_id","active_link_evidence_id","mapping_version","printed_codes"}
        self.assertFalse(keys & absent)
        positive=[(r["cricos"],r["printed_year"]) for rs in self.by.values() for r in rs if r["audience"]=="international"]
        self.assertEqual(positive,[("075122C","")])
        self.assertIn("study-abroad",self.owner["016887B"]["bound_link"])
        self.assertIn("swinburne-online",self.owner["098545A"]["bound_link"])
        # No basis can be demonstrated with the provided schema for ANY routed key.

    def test_06_actual_source_anchors_and_work_scope(self):
        s=(ROOT/"refind-unifinder-writer.sql").read_text()
        for anchor in ("count(distinct x.id) = 1","count(*) = 1","security.official_link_bases_v1(p_provider)",
          "security.mapping_course_code_pattern_v1(p_provider)","ci.scheme = 'provider_course_code'",
          "= array[a.course_id]","length(co.t) >= 8","co.t = any (a.ptitles)",
          "o.course_id is distinct from a.course_id","a.kind = 'no_link'","LAYER4_PARTIAL_TITLE",
          "OFFICIAL_COURSE_BINDING_MISSING","where not co.has_link","r.evidence_sha256 is not distinct from e0.content_hash",
          "FIELD_ALREADY_FILLED","MANUAL_LOCK","LINK_HELD","PAGE_REJECTED","LAYER4_PENDING"):
            self.assertIn(anchor,s)
        self.assertIn("coalesce((x->>'level')::int, 1) = 1",s)
        p=(ROOT/"d74-same-course-page-v2.sql").read_text()
        self.assertIn("lower(q) <> all",p)
        self.assertIn("v.state in ('active', 'qualified')",p)
        self.assertIn("s.active_version = v.version",p)

    def test_07_adapter_exact_owner_and_conflicting_cricos(self):
        base=dict(course="A",title="Master of Teaching",bases=("adapter_code",))
        self.assertEqual(candidate(**base,adapter_owners=("A",)),"CONDITIONAL_IDENTITY_ONLY:adapter_code")
        for owners in [(),("B",),("A","B"),("A","A")]:
            self.assertEqual(candidate(**base,adapter_owners=owners),"IDENTITY_UNPROVED")
        for owner in ("B",None):
            self.assertEqual(candidate(**base,adapter_owners=("A",),printed_codes=("X",),owners={"X":owner}),"IDENTITY_UNPROVED")
        self.assertEqual(candidate(course="A",title="Master of Teaching",adapter_owners=("A",),bases=()),"IDENTITY_UNPROVED")

    def test_08_exact_title_only_unique_and_partial_l4(self):
        base=dict(course="A",title="Master of Teaching",bases=("exact_title",))
        self.assertEqual(candidate(**base,headings=("masterofteaching",)),"CONDITIONAL_IDENTITY_ONLY:exact_title")
        self.assertEqual(candidate(**base,headings=("masterofteaching",),unique_title=False),"IDENTITY_UNPROVED")
        self.assertEqual(candidate(**base,headings=("masterofteachingsecondary",)),"IDENTITY_UNPROVED")
        self.assertEqual(candidate(**base,headings=("masterofteachingsecondary",),kind="no_link"),"LAYER4_PARTIAL_TITLE")
        self.assertEqual(candidate(**base,headings=("masterofteaching",),printed_codes=("X",),owners={"X":"B"}),"IDENTITY_UNPROVED")
        self.assertEqual(candidate(course="A",title="MBA",bases=("exact_title",),headings=("mba",)),"IDENTITY_UNPROVED")

    def test_09_non_identity_guards_and_already_bound(self):
        base=dict(course="A",title="Master of Teaching",adapter_owners=("A",),bases=("adapter_code",))
        for k in ("own_host","course_page","audience","edition"):
            self.assertEqual(candidate(**base,**{k:False}),"HOLD_PAGE")
        for k in ("retained_hash","readable"):
            self.assertEqual(candidate(**base,**{k:False}),"HOLD_EVIDENCE")
        for k in ("locked","retired"):
            self.assertEqual(candidate(**base,**{k:True}),"HOLD_LOCK_OR_RETIREMENT")
        self.assertEqual(candidate(**base,already_filled=True),"FIELD_ALREADY_FILLED")
        # Distinct official-link and fee/intake admission contracts: none of
        # these conditional results is ROW_VERIFIED, ADMITTED or a new link.

if __name__ == "__main__":
    unittest.main(argv=[sys.argv[0]],verbosity=2)
