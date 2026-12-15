"""Slot 5 offline archive identity/accepted-version interface proposal.
PC-V74-PARALLEL-01. No Pilot edit, calls, network, SQL or storage access.
Synthetic ZIP contents only. Existing evidence owner must prove current
effective definitions and approve compatible migration/handover before editing.
The manual and AU depth apply workers remain with their owner; this fixture
does not reserve or revise them, change s1960 or authorise any retirement.

Read-only sources at Pilot main 7ea1ef132fb59456d228d785c00e7ba1871fbefa:
scheduled 9b2d8736a504d239853e620e630d1d819d96c540
manual a9c1ddc4e65306a4b0ecbcd7eb2d447a58d9005b
AU depth 3f4c2b65f8fd05b202274a7ff4e6f0ab2d6f61e9
shared register ZIP 3d8708e3b8b1fd6d1d0fe87b9316323be8088dbf
historical baseline 7a11b6c86a84f1e9f98a5614186813a406647749
"""
from dataclasses import dataclass, replace
import hashlib
import io
import json
from pathlib import Path
import re
import unittest
import zipfile

ROOT=Path(__file__).resolve().parent
SRC=ROOT/"snapshot-source"
PINS={
 "scheduled.ts":"3c8dd1b2847952723de32687965ed1b6",
 "manual.ts":"e091e5326be8f78aae514b01e95293f3",
 "au-depth.ts":"e8177b73662e1dc58e604014d7736072",
 "register-zip.ts":"14cdc196230c2d5f2bb3a00d22297a61",
}
ROLES=("institutions","courses","locations","course_locations")
SCHEME="register_bundle_v1"
LEGACY="course_bytes_v1"

def sha(b):return hashlib.sha256(b).hexdigest()
def source(name):
    b=(SRC/name).read_bytes()
    if hashlib.md5(b).hexdigest()!=PINS[name]:raise ValueError("source drift")
    return b.decode()

def names_for_part(name):
    # In production, exact source-configured role resolver/parser owns this.
    # This synthetic fixture maps role names with strict uniqueness.
    n=re.sub(r"[_-]+"," ",name.rsplit("/",1)[-1].lower())
    return {"cricos institutions.csv":"institutions","cricos courses.csv":"courses",
            "cricos locations.csv":"locations","cricos course locations.csv":"course_locations"}.get(n)

@dataclass(frozen=True)
class Manifest:
    source: str
    scheme: str
    digest: str
    course_digest: str
    archive_digest: str
    parts: tuple
    qualified: bool

def inspect(source_id, archive, validated_roles):
    # 'qualified' requires the existing authority, schema, key and count
    # checks per role. This function does not make them true by inspecting bytes.
    try:
        by_role={}
        with zipfile.ZipFile(io.BytesIO(archive)) as z:
            for info in z.infolist():
                role=names_for_part(info.filename)
                if role is None:continue
                if role in by_role:return None
                raw=z.read(info)
                if not raw:return None
                by_role[role]=(len(raw),sha(raw))
        if set(by_role)!=set(ROLES):return None
        parts=tuple((r,*by_role[r]) for r in ROLES)
        payload=json.dumps([SCHEME,parts],separators=(",",":")).encode()
        return Manifest(source_id,SCHEME,sha(payload),by_role["courses"][1],sha(archive),
                        parts,set(validated_roles)==set(ROLES))
    except (zipfile.BadZipFile,RuntimeError,KeyError,ValueError,OSError):
        return None

def classify(accepted, observed, source_id, held=False):
    # Observed vs accepted identities are distinct; the existing accepted
    # source_hash is not repurposed until an owner-approved typed migration.
    if held:return "HOLD_PROTECTED"
    if observed is None or not observed.qualified:return "HOLD_INCOMPLETE"
    if observed.source!=source_id:return "HOLD_SOURCE_MISMATCH"
    if accepted is None or accepted.source!=source_id or not accepted.qualified:
        return "REVIEW_BASELINE_UNKNOWN"
    if accepted.scheme!=observed.scheme:return "REVIEW_DIGEST_SCHEME_MISMATCH"
    if accepted.digest==observed.digest:return "UNCHANGED_CONTENT"
    return "CHANGED_REVIEW_ONLY"

def plan_receipt(queued, captured, planned_course_hash, planned_zip_hash,
                 source_id, archive_evidence_id, run_id, held=False):
    # Proposed handover for an existing authorised owner path only.
    if held:return "HOLD_PROTECTED"
    if (queued is None or captured is None or not queued.qualified or not captured.qualified
            or queued.source!=source_id or captured.source!=source_id):
        return "HOLD_SCOPE_OR_COMPLETENESS"
    if queued.scheme!=SCHEME or captured.scheme!=SCHEME:
        return "HOLD_DIGEST_SCHEME"
    if not run_id or not archive_evidence_id or not planned_zip_hash or not planned_course_hash:
        return "HOLD_UNPINNED_PLAN"
    if (captured.course_digest!=planned_course_hash or captured.archive_digest!=planned_zip_hash
            or captured.digest!=queued.digest):
        return "HOLD_REVALIDATE_CHANGED_SNAPSHOT"
    # No authority to load, modify lifecycle, approve a plan or advance accepted.
    return "ELIGIBLE_FOR_OWNER_REVIEW_ONLY"

PARTS={
 "CRICOS Institutions.csv":b"Provider,Name\nP1,Synthetic provider\n",
 "CRICOS Courses.csv":b"Course,Title\nC1,Synthetic course\n",
 "CRICOS Locations.csv":b"Provider,Location\nP1,Campus A\n",
 "CRICOS Course Locations.csv":b"Course,Location\nC1,Campus A\n",
}
def pack(parts=PARTS, reverse=False, compress=False):
    b=io.BytesIO()
    with zipfile.ZipFile(b,"w",compression=zipfile.ZIP_DEFLATED if compress else zipfile.ZIP_STORED) as z:
        for name,raw in (list(parts.items())[::-1] if reverse else parts.items()):z.writestr(name,raw)
    return b.getvalue()

def make(parts=PARTS,**kw):return inspect("source-a",pack(parts,**kw),ROLES)
def changed(part,data):
    p=dict(PARTS);p[part]=data;return make(p)

class Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.s={k:source(k) for k in PINS}
        cls.a=make()
    def test_real_scheduled_course_only_gate(self):
        s=self.s["scheduled.ts"]
        self.assertIn('course=archiveCourse(unzipSync(bytes))',s)
        self.assertIn('hash=await sha(course.bytes)',s)
        self.assertIn('Boolean(beforeAccepted&&result.source_hash&&beforeAccepted!==result.source_hash)',s)
    def test_real_manual_shortcut_and_queue_stamp(self):
        s=self.s["manual.ts"]
        self.assertIn('hash=await sha(course.bytes)',s)
        self.assertIn('q.source_hash===q.previous_accepted_hash',s)
        self.assertIn('course_hash:pb.courseHash||null',s)
        self.assertIn('p_source_hash:q.source_hash',s)
    def test_real_planner_all_parts_and_plan_pins(self):
        s=self.s["au-depth.ts"]
        for t in ('institutions:archiveEntry','courses:archiveEntry','locations:archiveEntry',
                  'courseLocations:archiveEntry','inst.get(get("CRICOS Provider Code"))',
                  '...(cl.get(cc)||[]).sort()','p_zip_evidence_id:zipEvidence.id',
                  'p_course_hash:courseHash','slice.zip_hash&&await sha(zipBytes)!==slice.zip_hash',
                  'slice?.course_hash&&slice.course_hash!==courseHash'):
            self.assertIn(t,s)
    def test_shared_replay_uses_all_roles(self):
        s=self.s["register-zip.ts"]
        for t in ('parts.institutions.bytes','parts.locations.bytes','parts.courseLocations.bytes','parts.courses.bytes'):
            self.assertIn(t,s)
    def test_baseline_plan_slice_already_returns_distinct_hashes(self):
        p=ROOT/"baseline.sql"
        b=p.read_bytes()
        self.assertEqual(hashlib.md5(b).hexdigest(),"40cf02f4e8f5a6c2cb53bf351c55eccc")
        s=b.decode()
        self.assertIn("'zip_hash', z.content_hash",s)
        self.assertIn("'course_hash', p.course_hash",s)
        self.assertIn("previous_accepted_hash=coalesce(p_source_hash,previous_accepted_hash)",s)
    def test_institution_only_change_legacy_misses(self):
        b=changed("CRICOS Institutions.csv",b"Provider,Name\nP1,New Name\n")
        self.assertEqual(self.a.course_digest,b.course_digest)
        self.assertEqual(classify(self.a,b,"source-a"),"CHANGED_REVIEW_ONLY")
    def test_location_only_change_legacy_misses(self):
        b=changed("CRICOS Locations.csv",b"Provider,Location\nP1,Campus B\n")
        self.assertEqual(self.a.course_digest,b.course_digest)
        self.assertNotEqual(self.a.digest,b.digest)
    def test_course_location_only_change_legacy_misses(self):
        b=changed("CRICOS Course Locations.csv",b"Course,Location\nC1,Campus B\n")
        self.assertEqual(self.a.course_digest,b.course_digest)
        self.assertNotEqual(self.a.digest,b.digest)
    def test_course_change_detected_by_both(self):
        b=changed("CRICOS Courses.csv",b"Course,Title\nC1,New title\n")
        self.assertNotEqual(self.a.course_digest,b.course_digest)
        self.assertNotEqual(self.a.digest,b.digest)
    def test_zip_metadata_or_member_order_not_content_change(self):
        b=make(reverse=True,compress=True)
        self.assertEqual(self.a.digest,b.digest)
        self.assertNotEqual(self.a.archive_digest,b.archive_digest)
        self.assertEqual(classify(self.a,b,"source-a"),"UNCHANGED_CONTENT")
    def test_missing_member_even_metadata_claims_present(self):
        p=dict(PARTS);del p["CRICOS Locations.csv"]
        self.assertEqual(classify(self.a,make(p),"source-a"),"HOLD_INCOMPLETE")
    def test_duplicate_role_ambiguous(self):
        p=dict(PARTS);p["nested/CRICOS Locations.csv"]=b"other"
        self.assertIsNone(make(p))
    def test_empty_member_is_not_complete(self):
        p=dict(PARTS);p["CRICOS Course Locations.csv"]=b""
        self.assertIsNone(make(p))
    def test_corrupt_zip_is_pending(self):
        self.assertIsNone(inspect("source-a",b"not a ZIP",ROLES))
    def test_bytes_do_not_prove_schema_or_count(self):
        b=inspect("source-a",pack(),ROLES[:-1])
        self.assertEqual(classify(self.a,b,"source-a"),"HOLD_INCOMPLETE")
    def test_no_accepted_not_unchanged(self):
        self.assertEqual(classify(None,self.a,"source-a"),"REVIEW_BASELINE_UNKNOWN")
    def test_legacy_digest_not_comparable(self):
        old=replace(self.a,scheme=LEGACY,digest=self.a.course_digest)
        self.assertEqual(classify(old,self.a,"source-a"),"REVIEW_DIGEST_SCHEME_MISMATCH")
    def test_source_mismatch(self):
        self.assertEqual(classify(self.a,replace(self.a,source="other"),"source-a"),"HOLD_SOURCE_MISMATCH")
    def test_held_not_proposal(self):
        self.assertEqual(classify(self.a,self.a,"source-a",held=True),"HOLD_PROTECTED")
    def test_valid_pinned_plan_is_review_only(self):
        self.assertEqual(plan_receipt(self.a,self.a,self.a.course_digest,self.a.archive_digest,
                         "source-a","evidence-a","run-a"),"ELIGIBLE_FOR_OWNER_REVIEW_ONLY")
    def test_validation_A_planner_B_quarantined_despite_same_courses(self):
        b=changed("CRICOS Locations.csv",b"Locations changed")
        self.assertEqual(self.a.course_digest,b.course_digest)
        self.assertEqual(plan_receipt(self.a,b,b.course_digest,b.archive_digest,
                         "source-a","evidence-b","run-a"),"HOLD_REVALIDATE_CHANGED_SNAPSHOT")
    def test_actual_archive_mismatch_or_missing_pin(self):
        for h,expected in (("wrong","HOLD_REVALIDATE_CHANGED_SNAPSHOT"),(None,"HOLD_UNPINNED_PLAN")):
            self.assertEqual(plan_receipt(self.a,self.a,self.a.course_digest,h,
                         "source-a","evidence-a","run-a"),expected)
    def test_no_evidence_or_run_not_plan(self):
        self.assertEqual(plan_receipt(self.a,self.a,self.a.course_digest,self.a.archive_digest,
                         "source-a",None,"run-a"),"HOLD_UNPINNED_PLAN")
    def test_repacked_qualified_archive_owns_its_own_exact_pin(self):
        b=make(reverse=True,compress=True)
        self.assertEqual(plan_receipt(self.a,b,b.course_digest,b.archive_digest,
                         "source-a","evidence-b","run-a"),"ELIGIBLE_FOR_OWNER_REVIEW_ONLY")
    def test_same_content_wrong_course_pin_held(self):
        self.assertEqual(plan_receipt(self.a,self.a,"wrong",self.a.archive_digest,
                         "source-a","evidence-a","run-a"),"HOLD_REVALIDATE_CHANGED_SNAPSHOT")
    def test_held_plan_never_released_by_digest(self):
        self.assertEqual(plan_receipt(self.a,self.a,self.a.course_digest,self.a.archive_digest,
                         "source-a","evidence-a","run-a",held=True),"HOLD_PROTECTED")

if __name__=="__main__":unittest.main(verbosity=2)
