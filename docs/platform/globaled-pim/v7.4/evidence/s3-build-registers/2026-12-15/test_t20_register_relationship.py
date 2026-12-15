"""Disposable T20 relationship oracle; not a Pilot implementation, DB or runtime test."""
from dataclasses import dataclass, replace
import unittest

@dataclass(frozen=True)
class Side:
    owner: str
    country: str
    kind: str
    scheme: str
    source: str
    key: str
    active: bool = True
    current: bool = True
    entity_id: str = "synthetic-course-uuid"

@dataclass(frozen=True)
class Relation:
    provider_scheme: str
    provider_source: str
    course_scheme: str
    course_source: str
    course_kind: str
    country: str
    digest: str
    active: bool = True
    verified: bool = True

def legacy_e2_identity(p, c, canonical_code, active_scheme=True):
    """Only the E2 identity subclause, not the whole dormant legacy enqueue."""
    return (p.owner == c.owner and p.country == c.country and c.kind == "registration"
        and p.scheme == c.scheme and p.source == c.source and c.key == canonical_code
        and p.active and p.current and c.active and c.current and active_scheme)

def proposed_read_contract(provider_rows, course_rows, relations, active_digest,
                           owner, country, exact_course_id, held=False, retired=False):
    # Exact UUID association is provided by the canonical read, never inferred from code.
    if held or retired: return "PROTECTED"
    if not active_digest or not exact_course_id: return "IDENTITY_UNKNOWN"
    matches = set()
    for r in relations:
        if not (r.active and r.verified and r.country == country and r.digest == active_digest):
            continue
        for p in provider_rows:
            for c in course_rows:
                if not (p.owner == c.owner == owner and p.country == c.country == country
                    and p.kind == "registration" and c.kind == r.course_kind and c.entity_id == exact_course_id
                    and p.scheme == r.provider_scheme and p.source == r.provider_source
                    and c.scheme == r.course_scheme and c.source == r.course_source
                    and p.active and p.current and c.active and c.current and p.key and c.key):
                    continue
                matches.add((p, c, r))
    return "ELIGIBLE_IDENTITY_ONLY" if len(matches) == 1 else (
        "IDENTITY_AMBIGUOUS" if matches else "IDENTITY_UNKNOWN")

class T20(unittest.TestCase):
    def setUp(self):
        # Names and keys synthetic; represent the same- and split-authority shapes.
        self.p = Side("p1","X1","registration","provider-scheme","ps","P")
        self.c = Side("p1","X1","identifier","course-scheme","cs","C")
        self.r = Relation("provider-scheme","ps","course-scheme","cs","identifier","X1","digest-a")
    def evaluate(self, p=None, c=None, r=None, digest="digest-a", **kw):
        return proposed_read_contract([self.p] if p is None else p,[self.c] if c is None else c,
            [self.r] if r is None else r,digest,"p1","X1","synthetic-course-uuid",**kw)
    def test_same_authority_legacy_positive(self):
        c=replace(self.c,kind="registration",scheme=self.p.scheme,source=self.p.source)
        self.assertTrue(legacy_e2_identity(self.p,c,"C"))
    def test_split_authority_not_legacy(self):
        self.assertFalse(legacy_e2_identity(self.p,replace(self.c,kind="registration"),"C"))
    def test_local_identifier_not_registration(self):
        c=replace(self.c,scheme=self.p.scheme,source=self.p.source)
        self.assertFalse(legacy_e2_identity(self.p,c,"C"))
    def test_configured_split_identity(self):
        self.assertEqual(self.evaluate(),"ELIGIBLE_IDENTITY_ONLY")
    def test_absent_relation(self):
        self.assertEqual(self.evaluate(r=[]),"IDENTITY_UNKNOWN")
    def test_planned_relation(self):
        self.assertEqual(self.evaluate(r=[replace(self.r,active=False)]),"IDENTITY_UNKNOWN")
    def test_unverified_pair(self):
        self.assertEqual(self.evaluate(r=[replace(self.r,verified=False)]),"IDENTITY_UNKNOWN")
    def test_equal_printed_code_is_not_identity(self):
        self.assertEqual(self.evaluate(c=[replace(self.c,owner="p2",key=self.c.key)]),"IDENTITY_UNKNOWN")
    def test_wrong_course_uuid(self):
        self.assertEqual(self.evaluate(c=[replace(self.c,entity_id="sibling-course-uuid")]),"IDENTITY_UNKNOWN")
    def test_wrong_country(self):
        self.assertEqual(self.evaluate(c=[replace(self.c,country="X2")]),"IDENTITY_UNKNOWN")
    def test_wrong_kind(self):
        self.assertEqual(self.evaluate(c=[replace(self.c,kind="registration")]),"IDENTITY_UNKNOWN")
    def test_wrong_source(self):
        self.assertEqual(self.evaluate(c=[replace(self.c,source="unverified")]),"IDENTITY_UNKNOWN")
    def test_retired_and_held(self):
        for kw in ({"retired":True},{"held":True}):
            self.assertEqual(self.evaluate(**kw),"PROTECTED")
    def test_inactive_side(self):
        self.assertEqual(self.evaluate(p=[replace(self.p,current=False)]),"IDENTITY_UNKNOWN")
    def test_valid_sibling(self):
        self.assertEqual(self.evaluate(c=[replace(self.c,owner="p2"),self.c]),"ELIGIBLE_IDENTITY_ONLY")
    def test_exact_duplicate_replay(self):
        self.assertEqual(self.evaluate(c=[self.c,self.c]),"ELIGIBLE_IDENTITY_ONLY")
    def test_distinct_ambiguous_identity(self):
        self.assertEqual(self.evaluate(c=[self.c,replace(self.c,key="different")]),"IDENTITY_AMBIGUOUS")
    def test_digest_rollback(self):
        b=replace(self.r,digest="digest-b",verified=False)
        self.assertEqual(self.evaluate(r=[self.r,b],digest="digest-b"),"IDENTITY_UNKNOWN")
        self.assertEqual(self.evaluate(r=[self.r,b],digest="digest-a"),"ELIGIBLE_IDENTITY_ONLY")
    def test_no_digest(self):
        self.assertEqual(self.evaluate(digest=None),"IDENTITY_UNKNOWN")

if __name__ == "__main__": unittest.main(verbosity=2)
