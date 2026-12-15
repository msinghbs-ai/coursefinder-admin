"""PC-V74-PARALLEL-01: 058839G active-link/evidence edition fault.
Source literals and offline reference models only; never execute migrations,
change Pilot, or infer a historical writer from a current export.
Run with PILOT_MAIN_ROOT and ADMIN_MAIN_ROOT pointing to pinned checkouts,
or use the locally cached source names below.
"""
import csv
import hashlib
import io
import os
from pathlib import Path
import re
import unittest
from urllib.parse import urlsplit, parse_qsl

HERE = Path(__file__).resolve().parent
PILOT = os.getenv("PILOT_MAIN_ROOT")
ADMIN = os.getenv("ADMIN_MAIN_ROOT")
M = "supabase/migrations/"
A = "docs/platform/globaled-pim/v7.3/evidence/s1build/"

def pin(root, path, local, sha):
    b = (Path(root)/path if root else HERE/"source"/local).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest() == sha
    return b.decode()

W = pin(PILOT, M+"20261215040000_cf247_v72_unifinder_link_writer.sql",
        "refind-unifinder-writer.sql", "6e283ce2fa50d0c28b780f10e163f7b45419bcad")
G = pin(PILOT, M+"20261214100300_cf247_gold1_page_refind_stale_refusals.sql",
        "refind-gold1.sql", "e50d208839a0c660ae593f9084614ed550bf0a7e")
C = pin(PILOT, M+"20261214110400_cf247_v72close_keep_right_copy.sql",
        "refind-copy.sql", "42bb6523b4229fd3fcaf4fb68c72c859935c5084")
S = pin(PILOT, M+"20261214090100_cf247_reader_fix_course_data_address.sql",
        "d74-same-course-page-v2.sql", "f3d4c18c991b9a2544223b08af5a73f4eda6e026")
B = list(csv.DictReader(io.StringIO(pin(ADMIN,A+"S1BUILD-EXPORT-0700-S2LINK-A1-BOUND.csv",
        "a1-bound-20261216.csv","41ad4123d6d5ec4aba707996e44c77a5bcdb98f8"))))
E = list(csv.DictReader(io.StringIO(pin(ADMIN,A+"S1BUILD-EXPORT-0700-S2LINK-A1-COPIES.csv",
        "a1-copies-20261216.csv","936e202968507c8287478fa5c2b38c65e4740100"))))
L = next(x for x in B if x["cricos"]=="058839G")
OLD = next(x for x in E if x["cricos"]=="058839G")

def editions(url):
    return tuple(int(x) for x in urlsplit(url).path.split("/") if re.fullmatch(r"(?:19|20)\d{2}",x))
def old_year(url, year=2027):
    return any(y < year for y in editions(url))

# Existing writer's narrow E5 selection model from work_all. It is not the
# full proof, and route/read status for the observed A1 copy was not exported.
def selected_for_e5(*, bound_read_ok, bound_storage=True):
    return not (bound_read_ok and bound_storage)

def page_path(url, ignore_terminal_year=False):
    p=urlsplit(url)
    path=p.path.lower().rstrip("/")
    if ignore_terminal_year: path=re.sub(r"/20[0-9]{2}$","",path)
    return (p.hostname.removeprefix("www."),path)

def compatibility(link, copy, *, ignore_terminal_year=False, declared_query=None):
    # only ordinary URL branch of same-page v2, not mapping data_path.
    l,c=urlsplit(link),urlsplit(copy)
    q1=sorted(parse_qsl(l.query))
    q2=sorted(k for k in parse_qsl(c.query) if k != declared_query)
    return page_path(link,ignore_terminal_year)==page_path(copy,ignore_terminal_year) and q1==q2

def held_reason(link, copy, *, view_required=None, served=None):
    """Prospective diagnostic contract, not authority to repair. Bytes and
    page identity are separate; requiring a declared query does not imply
    it proves a rendered audience for every provider."""
    if (link["course_id"],link["provider_id"],link["evidence_id"],link["sha256"]) != (
        copy["course_id"],copy["provider_id"],copy["evidence_id"],copy["sha256"]):
        return "HOLD_EXACT_PIN"
    if not re.fullmatch(r"[0-9a-f]{64}",copy["sha256"]): return "HOLD_EXACT_PIN"
    if editions(link["url"]) != editions(copy["url"]) or old_year(copy["url"]):
        return "HOLD_EDITION"
    if view_required and view_required not in parse_qsl(urlsplit(copy["url"]).query):
        return "HOLD_DECLARED_VARIANT"
    if view_required and served is not True: return "HOLD_SERVED_VIEW"
    if not compatibility(link["url"],copy["url"],declared_query=view_required):
        return "HOLD_PAGE_IDENTITY"
    return "PIN_AND_ADDRESS_ONLY" # no proof of course content or admission

class EditionBoundary(unittest.TestCase):
    def test_actual_exact_join_is_not_address_identity(self):
        self.assertEqual(len([x for x in E if x["cricos"]=="058839G"]),1)
        self.assertEqual(L["evidence_id"],OLD["evidence_id"])
        self.assertEqual(L["sha256"],OLD["sha256"])
        self.assertEqual(L["course_id"],OLD["course_id"])
        self.assertEqual(L["provider_id"],OLD["provider_id"])
        self.assertEqual(editions(L["url"]),(2027,))
        self.assertEqual(editions(OLD["url"]),(2018,))
        self.assertEqual(OLD["view"],"false")
        self.assertEqual(held_reason(L,OLD),"HOLD_EDITION")
    def test_e5_selector_does_not_inspect_bound_address(self):
        block=W.split("select 'rebind', co.id",1)[1].split("work_res as materialized",1)[0]
        self.assertIn("where e0.id = l.evidence_id and e0.storage_path is not null",block)
        self.assertIn("r.evidence_sha256 is not distinct from e0.content_hash",block)
        self.assertNotIn("e0.source_url",block)
        self.assertFalse(selected_for_e5(bound_read_ok=True))
        self.assertTrue(selected_for_e5(bound_read_ok=False))
    def test_e5_work_resolution_follows_evidence_url_not_link_url(self):
        block=W.split("work_res as materialized",1)[1].split("work as (",1)[0]
        self.assertIn("e2.source_url = e.source_url",block)
        self.assertNotIn("e2.source_url = w.lurl",block)
        # If selected with no read, an exact 2018 copy is sought, not the 2027 link.
        self.assertNotEqual(OLD["url"],L["url"])
    def test_writer_old_year_check_uses_selected_link_address(self):
        self.assertIn("when p.kind = 'rebind' then p.lurl",W)
        self.assertIn("j.link_url, coalesce(j.title",W)
        self.assertIn("regexp_matches(v_path, '(?:^|/)((?:19|20)[0-9]{2})(?=/|$)'",W)
        self.assertIn("if y::integer < p_year then return 'LINK_OLD_YEAR'",W)
        self.assertFalse(old_year(L["url"]))
        self.assertTrue(old_year(OLD["url"]))
        # Same evidence -> FIELD_ALREADY_FILLED, differing digest/ID at same
        # old evidence URL could reach ROW_VERIFIED subject to all other gates.
        self.assertIn("l.url = j.link_url and l.evidence_id = j.evidence_id",W)
        self.assertIn("where e.id = item.evidence_id and e.content_hash = item.sha256",W)
        self.assertIn("and l.status = 'active' and l.url = item.url",W)
    def test_refind_ordinary_equivalence_does_not_strip_middle_year(self):
        self.assertIn("regexp_replace(b.p, '/20[0-9]{2}$', '')",S)
        for ignore in (False,True):
            self.assertFalse(compatibility(L["url"],OLD["url"],ignore_terminal_year=ignore))
        # A separate declared data_path template can affect equivalence;
        # actual mapping and template are not present in the A1 export.
        self.assertIn("views.t = 'data_path'",S)
        self.assertIn("security.page_view_data_path_rx_v1(views.tpl, slug.s)",S)
    def test_refind_helper_is_not_exact_bound_evidence_attestation(self):
        body=G.split("create or replace function security.course_page_link_matches_store_v1",1)[1].split("$fn$;",1)[0]
        self.assertIn("select e.source_url from pipeline.evidence_artifacts e",body)
        self.assertIn("not exists (select 1 from newest)",body)
        self.assertNotIn("l.evidence_id",body)
        self.assertIn("l.url, n.source_url",body)
        self.assertIn("order by security.page_copy_rank_v1(p_provider, e.id), e.captured_at desc nulls last, e.id limit 1",C)
    def test_positive_negative_diagnostic_contract(self):
        clean=dict(OLD,url=L["url"])
        self.assertEqual(held_reason(L,clean),"PIN_AND_ADDRESS_ONLY")
        for fld in ("course_id","provider_id","evidence_id","sha256"):
            self.assertEqual(held_reason(L,dict(clean,**{fld:"wrong"})),"HOLD_EXACT_PIN")
        self.assertEqual(held_reason(L,dict(clean,url=L["url"]+"/other")),"HOLD_PAGE_IDENTITY")
        self.assertEqual(held_reason(L,dict(clean,url=OLD["url"])),"HOLD_EDITION")
    def test_query_is_required_but_not_sole_served_proof(self):
        l=dict(L,url="https://example.edu.au/course/a")
        e=dict(OLD,url=l["url"])
        req=("residency","international")
        self.assertEqual(held_reason(l,e,view_required=req,served=True),"HOLD_DECLARED_VARIANT")
        q=dict(e,url=e["url"]+"?residency=international")
        self.assertEqual(held_reason(l,q,view_required=req,served=False),"HOLD_SERVED_VIEW")
        self.assertEqual(held_reason(l,q,view_required=req,served=True),"PIN_AND_ADDRESS_ONLY")

if __name__=="__main__":
    unittest.main(verbosity=2)
