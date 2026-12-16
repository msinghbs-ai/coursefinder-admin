"""PC-V74-PARALLEL-01: Independent response to S2-Link #3136 revision 3.
Exact owner staged JSON, source migration text, historical Calendar worklist.
No owner scoring, live inspection, SQL, dry run, runtime write or Pilot edit.
The selector models only retained, same-best-proof candidates and explicit
assumptions. It is not an executable implementation or production verdict.
"""
import csv
import hashlib
import io
import json
import os
from pathlib import Path
import re
import unittest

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
    return b.decode("utf-8-sig")

PREF=json.loads(pin(ADMIN,S+"melbourne-course-page-preference-staged.json",
    "owner-melbourne-preference-rev3.json","78848f5d0f0c61747cd310c0208c7f4b9a88a5e8"))
OWNER_TEST=pin(ADMIN,S+"test_melbourne_preference.py",
    "owner-melbourne-test-rev3.py","8904a1d2563ae01267f49547af1ff8e3bc2b6e56")
CAL=list(csv.DictReader(io.StringIO(pin(ADMIN,G+"v7.4/evidence/au-dispatch/2026-12-15/S2-Calendar.csv",
    "calendar-20261215.csv","1af2750b316323a487794a89e603de529fd7f293"))))
A1=list(csv.DictReader(io.StringIO(pin(ADMIN,A+"S1BUILD-EXPORT-0700-S2LINK-A1-COPIES.csv",
    "a1-copies-20261216.csv","936e202968507c8287478fa5c2b38c65e4740100"))))
F=pin(PILOT,M+"20261214010100_cf247_pra_a2_course_page_refind.sql","refind-a2.sql","fe6929aef67cdc44de63eb79292b63e3d9031512")
GOLD=pin(PILOT,M+"20261214100300_cf247_gold1_page_refind_stale_refusals.sql","refind-gold1.sql","e50d208839a0c660ae593f9084614ed550bf0a7e")
COPY=pin(PILOT,M+"20261214110400_cf247_v72close_keep_right_copy.sql","refind-copy.sql","42bb6523b4229fd3fcaf4fb68c72c859935c5084")
CACHE=pin(PILOT,M+"20261214140200_cf247_s1882_refind_pages_once_per_university.sql","refind-cache.sql","7f8f686d8f2e3a40541ad8fe0aeba6498d30a6c7")
SAME=pin(PILOT,M+"20261214090100_cf247_reader_fix_course_data_address.sql","d74-same-course-page-v2.sql","f3d4c18c991b9a2544223b08af5a73f4eda6e026")
WRITER=pin(PILOT,M+"20261215040000_cf247_v72_unifinder_link_writer.sql","refind-unifinder-writer.sql","6e283ce2fa50d0c28b780f10e163f7b45419bcad")
PAT=PREF["value"][0]
DECL="residency=international"
ROOT="https://study.unimelb.edu.au/find/courses/graduate/master-of-clinical-research/"
OLD="https://handbook.unimelb.edu.au/2026/courses/n01aa"
def one(text,old,new):
    assert text.count(old)==1,old[:100]
    return text.replace(old,new,1)

def reconstruct():
    """Exact replay of source literal edit points, not a live function body."""
    body=F.split("create or replace function security.course_page_refind_v1(",1)[1].split("end $function$;",1)[0]
    g=GOLD.split("v_def text := pg_get_functiondef('security.course_page_refind_v1",1)[1]
    old=re.findall(r"\$a\$(.*?)\$a\$",g.split("v_new text[] := array",1)[0],re.S)
    new=re.findall(r"\$b\$(.*?)\$b\$",g.split("v_new text[] := array",1)[1].split("$b$];",1)[0]+"$b$",re.S)
    assert len(old)==len(new)==5
    for a,b in zip(old,new): body=one(body,a,b)
    pairs=re.findall(r"\('security\.course_page_refind_v1\(uuid,text,boolean,text\)',\s*\$o\$(.*?)\$o\$,\s*\$n\$(.*?)\$n\$\)",COPY,re.S)
    assert len(pairs)==7
    for a,b in pairs: body=one(body,a,b)
    def marker(n): return re.search(r"\b"+n+r" text := \$s\$(.*?)\$s\$;",CACHE,re.S)[1]
    start,end=marker("v_start"),marker("v_end")
    assert body.count(start)==body.count(end)==1 and body.index(start)<body.index(end)
    body=body[:body.index(start)]+marker("v_new_seg")+body[body.index(end):]
    return one(body,marker("v_decl_old"),marker("v_decl_new"))
BODY=reconstruct()

def split_sql(url):
    # Ordinary query branch of current source, on canonical examples only.
    parts=url.split("#",1)[0].split("?")
    path=re.sub(r"^https?://(www\.)?","https://",parts[0].lower()).rstrip("/")
    pairs=[x.lower() for x in parts[1].split("&") if x] if len(parts)>1 else []
    return path,pairs
def same_page(link,source):
    if link==source: return True
    p,q=split_sql(link); s,r=split_sql(source)
    return p==s and sorted(q)==sorted(x for x in r if x!=DECL)
def by_page(candidates):
    # Source ranks/recency supplied as assumptions. Scope canonical root,
    # one exact query pair; no model of global course_link_norm_v1.
    out={}
    for c in sorted(candidates,key=lambda c:(c["rank"],-c["time"])):
        p,q=split_sql(c["url"])
        key=(p,tuple(x for x in q if x!=DECL))
        out.setdefault(key,c)
    return list(out.values())

def route(candidates,*,proven,old_url=OLD,current_link=OLD,bound=True):
    """Bounded selection model, excludes domestic/identity/manual/lock/etc
    prior branches. Real v_proven requires current coverage + link/store
    match, not merely the CRICOS or a current link URL in an export."""
    if not candidates:
        return "already_proven" if proven else "no_proven_page",None
    top=by_page(candidates); best=None; preferred=False
    if len(top)==1: best=top[0]
    elif len(top)>1:
        hits=[c for c in top if re.search(PAT,c["url"])]
        if len(hits)==1: best=hits[0]; preferred=True
    if proven and not preferred: return "already_proven",None
    if best and bound and same_page(old_url,best["url"]) and same_page(current_link,best["url"]):
        return "current_page_proven",best
    if best is None: return "ambiguous",None
    return "would_rebind",best
def cand(url,t=1,rank=0): return dict(url=url,time=t,rank=rank)
def chosen_source(r): return r["Fee source URL"] or r["Intake source URL"]
def rows_melb(): return [r for r in CAL if r["University"]=="The University of Melbourne (UniMelb)"]
def exact_source_rows(): return [r for r in rows_melb() if re.search(PAT,chosen_source(r))]

class Revision3(unittest.TestCase):
    def test_01_pattern_exact_root_positive_and_refusals(self):
        self.assertIn("STAGED, NOT SAVED",PREF["status"])
        self.assertIn("revision 3",OWNER_TEST)
        self.assertTrue(re.search(PAT,ROOT+"?"+DECL))
        self.assertTrue(re.search(PAT,"https://study.unimelb.edu.au/find/courses/honours/course-a?"+DECL))
        for bad in [ROOT,ROOT+"?residency=",ROOT+"?residency=domestic",ROOT+"?"+DECL+"&residency=domestic",
                    ROOT+"?"+DECL+"&residency=",ROOT+"?"+DECL+"&extra=1",ROOT+"?Residency=INTERNATIONAL",ROOT+"structure/?"+DECL]:
            self.assertFalse(re.search(PAT,bad),bad)
    def test_02_actual_a1_no_match_not_actual_already_proven(self):
        a=[r for r in A1 if r["cricos"]=="055848G"]
        self.assertEqual(len(a),4)
        self.assertEqual(len({r["url"] for r in a}),3)
        self.assertFalse(any(re.search(PAT,r["url"]) for r in a))
        case=[cand(OLD),cand(ROOT),cand(ROOT+"structure/")]
        self.assertEqual(route(case,proven=True)[0],"already_proven")
        self.assertEqual(route(case,proven=False)[0],"ambiguous")
    def test_03_source_proven_requires_current_state(self):
        self.assertIn("v_proven := coalesce(g.status = 'bound'",BODY)
        self.assertIn("security.course_page_link_matches_store_v1(v_pid, p_course)",BODY)
        self.assertIn("if v_proven and v_pref is null then",BODY)
        self.assertIn("return jsonb_build_object('course_id', p_course, 'outcome', 'already_proven'",BODY)
    def test_04_singleton_bypass_preference_when_unproven(self):
        self.assertIn("if v_keys = 1 then v_best := v_top -> 0;",BODY)
        self.assertIn("elsif v_keys > 1 then",BODY)
        self.assertIn("if v_n = 1 then v_best := v_pick; v_pref := v_pat; exit;",BODY)
        self.assertEqual(route([cand(ROOT)],proven=False)[0],"would_rebind")
        self.assertEqual(route([cand(ROOT)],proven=True)[0],"already_proven")
        # Even an exact declared singleton never sets v_pref; current
        # proven binding alone causes early return.
        self.assertEqual(route([cand(ROOT+"?"+DECL)],proven=True)[0],"already_proven")
    def test_05_dedup_before_preference_leaves_liveness_hold(self):
        self.assertIn("distinct on (c->>'page_key')",BODY)
        self.assertIn("order by c->>'page_key', (c->>'copy_rank')::int, c->>'captured_at' desc",BODY)
        clean=cand(ROOT+"?"+DECL,1,0); bare=cand(ROOT,2,0)
        self.assertEqual(route([cand(OLD),clean,bare],proven=True)[0],"already_proven")
        self.assertEqual(route([cand(OLD),clean,cand(ROOT,2,1)],proven=True)[0],"would_rebind")
        self.assertEqual(route([cand(OLD),clean],proven=True)[1]["url"],clean["url"])
    def test_06_actual_ten_address_match_not_positive_rebind(self):
        melb=rows_melb(); rows=exact_source_rows()
        self.assertEqual(len(melb),240)
        self.assertEqual(sum(bool(chosen_source(r)) for r in melb),238)
        self.assertEqual(len(rows),10)
        self.assertEqual(len({r["Course UUID"] for r in rows}),10)
        self.assertTrue(all(r["Sample link status"]=="active" for r in rows))
        self.assertTrue(all(r["Sample audience"]=="international" for r in rows))
        self.assertEqual(sum(chosen_source(r)==r["Link sample"] for r in rows),9)
        self.assertEqual([r["CRICOS course code"] for r in rows if chosen_source(r)!=r["Link sample"]],["055550D"])
        # Same evidence IDs in the historical fee/intake columns does not
        # prove a current retained page_text read, code or served audience.
        self.assertTrue(all(r["Fee evidence ID"]==r["Intake evidence ID"] and r["Fee evidence ID"] for r in rows))
        self.assertTrue(all(r["Fee international view"]==r["Intake international view"]=="false" for r in rows))
    def test_07_055550d_same_page_stamp_not_link_rebind(self):
        r=next(r for r in exact_source_rows() if r["CRICOS course code"]=="055550D")
        self.assertIn("0d6e77cb-e49c-4efc-a18a-f54479fb3d41",r["Fee evidence ID"])
        self.assertNotEqual(r["Link sample"],chosen_source(r))
        self.assertTrue(same_page(r["Link sample"],chosen_source(r)))
        self.assertIn("x.which = 'link' or lower(q) <> all",SAME)
        self.assertIn("'/+$', '') p)",SAME)
        self.assertIn("security.d74_same_course_page_v1(v_pid, g.url, v_best->>'url')",BODY)
        self.assertIn("security.d74_same_course_page_v1(v_pid, l.url, v_best->>'url')",BODY)
        branch=BODY.split("-- gold1-fix item 6: the proof is stamped",1)[1].split("end if;",2)[0]
        self.assertIn("update pipeline.coverage_course_pages",branch)
        self.assertNotIn("update catalogue.course_links",branch)
        self.assertEqual(route([cand(chosen_source(r)),cand(OLD)],proven=True,old_url=r["Link sample"],current_link=r["Link sample"])[0],"current_page_proven")
    def test_08_nine_same_addresses_no_expected_new_link(self):
        for r in exact_source_rows():
            if chosen_source(r)==r["Link sample"]:
                self.assertEqual(route([cand(chosen_source(r)),cand(OLD)],proven=True,old_url=r["Link sample"],current_link=r["Link sample"])[0],"current_page_proven")
    def test_09_writer_preference_case_insensitive_and_fragmentless(self):
        h=WRITER.split("CREATE OR REPLACE FUNCTION security.d74_link_page_refusal_v1",1)[1].split("$function$;",1)[0]
        self.assertIn("v_url text := split_part(coalesce(p_url, ''), '#', 1)",h)
        self.assertIn("where v_url ~* d",h)
        self.assertIn("if v_query is not null and not v_pref_hit",h)
        self.assertIn("if jsonb_array_length(coalesce(p_rules->'pref', '[]'::jsonb)) > 0 and not v_pref_hit",h)
        # Case-sensitive refind regex vs writer ~*; case variation alone
        # is not an audience conflict; no queryless preference bypass.
        uppercase=ROOT+"?Residency=INTERNATIONAL"
        self.assertFalse(re.search(PAT,uppercase))
        self.assertTrue(re.search(PAT,uppercase,re.I))
        self.assertFalse(re.search(PAT,ROOT+"?"+DECL+"#detail"))
        self.assertTrue(re.search(PAT,(ROOT+"?"+DECL+"#detail").split("#")[0],re.I))
        self.assertFalse(re.search(PAT,ROOT,re.I))
    def test_10_unique_good_different_page_is_conditional_positive(self):
        self.assertEqual(route([cand(ROOT+"?"+DECL),cand(OLD)],proven=True)[0],"would_rebind")
        # Still no receipt, code, actual view or live proof; expected
        # route differs if the observed binding/current link is same page.
        self.assertEqual(route([cand(ROOT+"?"+DECL),cand(OLD)],proven=True,old_url=ROOT,current_link=ROOT)[0],"current_page_proven")
        self.assertEqual(route([cand(ROOT+"?"+DECL),cand("https://study.unimelb.edu.au/find/courses/graduate/another-course/?"+DECL),cand(OLD)],proven=True)[0],"already_proven")

if __name__=="__main__":
    unittest.main(verbosity=2)
