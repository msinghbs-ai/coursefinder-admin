"""PC-V74-PARALLEL-01, source-pinned link selection interface.
Investigate consumption of the staged page-of-record rule, distinct from
S2-Link owner scoring and Reader/Acquisition module or capture work.
Static source + pure bounded models; no SQL, network, execution of Pilot,
configuration changes, real rebind dry run, admission or historical causality.
"""
import ast
import collections
import csv
import hashlib
import io
import json
import os
from pathlib import Path
import re
import unittest
from urllib.parse import urlsplit

HERE=Path(__file__).resolve().parent
PILOT=os.getenv("PILOT_MAIN_ROOT")
ADMIN=os.getenv("ADMIN_MAIN_ROOT")
M="supabase/migrations/"
G="docs/platform/globaled-pim/"
S=G+"v7.2/coord-s1/2026-12-15/s2-link/"
A=G+"v7.3/evidence/s1build/"

def pin(root,path,local,sha):
    b=(Path(root)/path if root else HERE/"source"/local).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()==sha,path
    return b.decode()

C=pin(PILOT,M+"20261214110400_cf247_v72close_keep_right_copy.sql",
      "refind-copy.sql","42bb6523b4229fd3fcaf4fb68c72c859935c5084")
R=pin(PILOT,M+"20261214110500_cf247_v72close_declared_view_recapture.sql",
      "refind-declared-view-recapture.sql","8a016da6aec9dcf1e64dcb18b80efa55d9b2e710")
W=pin(PILOT,M+"20261215040000_cf247_v72_unifinder_link_writer.sql",
      "refind-unifinder-writer.sql","6e283ce2fa50d0c28b780f10e163f7b45419bcad")
F=pin(PILOT,M+"20261214010100_cf247_pra_a2_course_page_refind.sql",
      "refind-a2.sql","fe6929aef67cdc44de63eb79292b63e3d9031512")
K=pin(PILOT,M+"20261214140200_cf247_s1882_refind_pages_once_per_university.sql",
      "refind-cache.sql","7f8f686d8f2e3a40541ad8fe0aeba6498d30a6c7")
O=pin(ADMIN,S+"score_a1.py","owner-a1-scorer-0952.py","4450f24892b344676abdcf5525a3d29f4cb191f5")
PREF=json.loads(pin(ADMIN,S+"melbourne-course-page-preference-staged.json",
                    "owner-melbourne-preference-rev2.json","33596c1e55912570fc2df2e643dadcd86cd26330"))
SCORED=list(csv.DictReader(io.StringIO(pin(ADMIN,S+"S2-LINK-A1-SCORED.csv",
                    "owner-a1-scored-0952.csv","d9479842a2a00439a5334c94c6910d992ac93bae"))))
BOUND=list(csv.DictReader(io.StringIO(pin(ADMIN,A+"S1BUILD-EXPORT-0700-S2LINK-A1-BOUND.csv",
        "a1-bound-20261216.csv","41ad4123d6d5ec4aba707996e44c77a5bcdb98f8"))))
COPIES=list(csv.DictReader(io.StringIO(pin(ADMIN,A+"S1BUILD-EXPORT-0700-S2LINK-A1-COPIES.csv",
        "a1-copies-20261216.csv","936e202968507c8287478fa5c2b38c65e4740100"))))

# Execute ONLY one isolated pure function from the pinned owner source, not
# owner CLI, read/score transformation, whole repository, or new owner scoring.
tree=ast.parse(O)
node=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=="query_view_proved")
ns={}
exec(compile(ast.Module(body=[node],type_ignores=[]),"owner_pure_query.py","exec"),ns)
owner_query=ns["query_view_proved"]
DECL="residency=international"
ROOT="https://study.unimelb.edu.au/find/courses/graduate/master-of-clinical-research/"
PATTERN=PREF["value"][0]
def pairs(url):
    # SQL splits raw query before fragment; deliberately not URL decoding.
    return [p.strip().lower() for p in url.split("#",1)[0].partition("?")[2].split("&") if p.strip()]
def declared_literal(url,decl=DECL):
    # Ordinary query branch for a single exact pair; not the data_path
    # matcher or all active/qualified/module-active mapping versions.
    return all(d in pairs(url) or (d.endswith("=") and any(p.startswith(d) for p in pairs(url)))
               for d in decl.lower().split("&") if d)
def rank_literal(url,*,read_true=False,read_hash_matches=False,readable=True,decl=DECL):
    return (0 if readable else 2)+(0 if (read_true and read_hash_matches) or declared_literal(url,decl) else 1)
def page_key_model(url,decl=DECL):
    # Key comparison on already canonical root URLs only; no model of
    # unrelated normalisation in course_link_norm_v1.
    path=url.split("#",1)[0].split("?",1)[0]
    remaining=[p for p in pairs(url) if p!=decl and not (decl.endswith("=") and p.startswith(decl))]
    return path+("?"+"&".join(remaining) if remaining else "")
def rank_and_preference(candidates):
    # Conditional refind segment: all input candidates already proved same
    # identity, all readable, same best proof, no domestic/refusal/lock gates.
    # Real live candidates and successful hash-matched page_text are unknown.
    grouped={}
    for c in sorted(candidates,key=lambda c:(rank_literal(c["url"],read_true=c["view"]=="true",read_hash_matches=True),
                                            -int(re.sub(r"[^0-9]","",c["captured_at"])),c["evidence_id"])):
        grouped.setdefault(page_key_model(c["url"]),c)
    pages=list(grouped.values())
    preferred=[c for c in pages if re.search(PATTERN,c["url"])]
    return pages, preferred[0] if len(pages)>1 and len(preferred)==1 else None
def scoped_gate(c,*,identity_proved=True,edition_ok=True,served=None):
    # Reference diagnostic boundary only: no change to actual link state.
    if not identity_proved or not edition_ok: return "HOLD_IDENTITY_EDITION"
    if not owner_query(c["url"],DECL): return "HOLD_DECLARED_QUERY"
    if served is not True: return "HOLD_SERVED_VIEW"
    if not re.search(PATTERN,c["url"]): return "HOLD_PAGE_OF_RECORD"
    return "ELIGIBLE_LINK_EVIDENCE_ONLY"

class Boundary(unittest.TestCase):
    def test_01_owner_actual_result_and_pins(self):
        self.assertEqual(collections.Counter(r["result"] for r in SCORED),
                         {"HOLD":1,"LINK_STATE":3,"FAIL":4,"NO_STORED_COPY":12})
        a=[x for x in COPIES if x["cricos"]=="055848G"]
        self.assertEqual(len(a),4)
        self.assertEqual(len({x["url"] for x in a}),3)
        b=next(r for r in BOUND if r["cricos"]=="055848G")
        self.assertIn("/2026/",b["url"])
        self.assertTrue(all(not owner_query(x["url"],DECL) for x in a))
        self.assertEqual(len([x for x in SCORED if x["cricos"]=="055848G" and "HOLD_AUDIENCE_UNPROVEN" in x["reasons"]]),1)
    def test_02_source_declared_predicate_existential_not_conflict_aware(self):
        h=C.split("create or replace function security.page_view_declared_v1",1)[1].split("$function$;",1)[0]
        self.assertIn("not exists (select 1 from unnest(string_to_array",h)
        self.assertIn("where p = btrim(d) or (btrim(d) ~ '=$' and p like btrim(d) || '%')",h)
        for suffix in ["?residency=international&residency=domestic","?residency=domestic&residency=international",
                       "?residency=international&residency=","?residency=&residency=international"]:
            self.assertTrue(declared_literal(ROOT+suffix))
            self.assertFalse(owner_query(ROOT+suffix,DECL))
        for suffix in ["?residency=international","?residency=international&RESIDENCY=INTERNATIONAL",
                       "?RESIDENCY=INTERNATIONAL&other=1"]:
            self.assertTrue(declared_literal(ROOT+suffix))
            self.assertTrue(owner_query(ROOT+suffix,DECL))
        for suffix in ["","?residency=domestic","#?residency=international"]:
            self.assertFalse(declared_literal(ROOT+suffix))
            self.assertFalse(owner_query(ROOT+suffix,DECL))
    def test_03_rank_or_allows_queryless_true_and_conflict_false(self):
        h=C.split("create or replace function security.page_copy_rank_v1",1)[1].split("$function$;",1)[0]
        self.assertIn("r.evidence_sha256 is not distinct from e.content_hash",h)
        self.assertIn("r.output->'international_view' = 'true'::jsonb",h)
        self.assertIn("or security.page_view_declared_v1(p_provider, e.source_url)",h)
        self.assertEqual(rank_literal(ROOT,read_true=True,read_hash_matches=True),0)
        self.assertEqual(rank_literal(ROOT,read_true=True,read_hash_matches=False),1)
        self.assertEqual(rank_literal(ROOT+"?residency=international&residency=domestic"),0)
        self.assertEqual(rank_literal(ROOT),1)
        self.assertFalse(owner_query(ROOT,DECL))
    def test_04_actual_preference_is_not_international_fence(self):
        self.assertIn("STAGED, NOT SAVED",PREF["status"])
        a=[x for x in COPIES if x["cricos"]=="055848G"]
        root=next(x for x in a if x["url"]==ROOT)
        self.assertEqual(root["evidence_id"],"122f2157-7bb2-43ed-b4ce-ecc0e981fa5e")
        self.assertEqual(root["view"],"true")
        pages,pick=rank_and_preference(a)
        self.assertEqual(len(pages),3)
        self.assertEqual(pick["evidence_id"],root["evidence_id"])
        self.assertEqual(scoped_gate(pick,served=True),"HOLD_DECLARED_QUERY")
        self.assertTrue(re.search(PATTERN,ROOT+"?residency=international&residency=domestic"))
        # The actual A1 output is not a page_text candidate export; selection
        # above is a conditional thought experiment, NOT actual would_rebind.
    def test_05_rank_dedup_can_hide_older_good_declared_variant(self):
        self.assertIn("where q <> '' and not exists (select 1 from dq",C)
        self.assertIn("order by c->>'page_key', (c->>'copy_rank')::int, c->>'captured_at' desc",C)
        self.assertIn("if v_n = 1 then v_best := v_pick; v_pref := v_pat; exit",F)
        good=dict(url=ROOT+"?residency=international",view="true",captured_at="2026-12-15 10:00",evidence_id="good")
        newer=dict(url=ROOT,view="true",captured_at="2026-12-16 10:00",evidence_id="newer")
        old=dict(url="https://handbook.unimelb.edu.au/2026/courses/n01aa",view="false",captured_at="2026-12-15 11:00",evidence_id="old")
        self.assertEqual(page_key_model(good["url"]),page_key_model(newer["url"]))
        self.assertEqual(rank_and_preference([good,newer,old])[1]["evidence_id"],"newer")
        self.assertEqual(rank_and_preference([good,dict(newer,view="false"),old])[1]["evidence_id"],"good")
        # The exact conflicting pair is retained in the group key, not
        # collapsed with a clean exact view pair. Do not overstate dedup.
        self.assertNotEqual(page_key_model(ROOT+"?residency=international&residency=domestic"),page_key_model(ROOT))
    def test_06_source_candidate_identity_not_strict_view_filter(self):
        block=K.split("create or replace function security.course_page_refind_pages_v1",1)[1].split("end $function$;",1)[0]
        self.assertIn("x.route = 'page_text_v1' and x.status = 'ok'",block)
        self.assertIn("p_dom",block)
        self.assertNotIn("security.page_view_declared_v1",block)
        self.assertIn("then 'cricos_code'",F)
        self.assertIn("if v_keys = 1 then v_best := v_top -> 0",F)
        self.assertIn("if v_proven and v_pref is null then",C)
        self.assertIn("security.course_page_rebind_v1(p_course, v_best->>'url'",F)
        # Unknown domestic-pattern/config and rebind downstream guards
        # may hold; this trace is not a production bypass demonstration.
    def test_07_link_writer_preference_bypasses_query_refusal(self):
        h=W.split("CREATE OR REPLACE FUNCTION security.d74_link_page_refusal_v1",1)[1].split("$function$;",1)[0]
        self.assertIn("'all', 'course_page_preference'",W)
        self.assertIn("if v_query is not null and not v_pref_hit",h)
        self.assertIn("return 'LINK_QUERY_PAGE'",h)
        self.assertIn("if jsonb_array_length(coalesce(p_rules->'pref', '[]'::jsonb)) > 0 and not v_pref_hit",h)
        self.assertIn("DOMESTIC_VIEW_SELECTED",h)
        self.assertTrue(re.search(PATTERN,ROOT+"?residency=international&residency="))
        self.assertTrue(re.search(PATTERN,ROOT))
        # This is the query-check branch only, not a ROW_VERIFIED claim.
    def test_08_shared_rank_consumer_is_not_owned_by_links(self):
        self.assertIn("order by security.page_copy_rank_v1(v_provider, e.id), e.captured_at desc nulls last, e.id limit 1",R)
        self.assertIn("security.declared_view_capture_due_v1",R)
        self.assertIn("security.course_page_link_matches_store_v1",C)
    def test_09_gate_controls_preserve_independent_decisions(self):
        good={"url":ROOT+"?residency=international"}
        self.assertEqual(scoped_gate(good,served=True),"ELIGIBLE_LINK_EVIDENCE_ONLY")
        self.assertEqual(scoped_gate(good,served=False),"HOLD_SERVED_VIEW")
        self.assertEqual(scoped_gate(good,served=True,identity_proved=False),"HOLD_IDENTITY_EDITION")
        self.assertEqual(scoped_gate(good,served=True,edition_ok=False),"HOLD_IDENTITY_EDITION")
        self.assertEqual(scoped_gate({"url":ROOT+"?residency=international&residency="},served=True),"HOLD_DECLARED_QUERY")
        self.assertEqual(scoped_gate({"url":ROOT+"structure/?residency=international"},served=True),"HOLD_PAGE_OF_RECORD")

if __name__=="__main__":
    unittest.main(verbosity=2)
