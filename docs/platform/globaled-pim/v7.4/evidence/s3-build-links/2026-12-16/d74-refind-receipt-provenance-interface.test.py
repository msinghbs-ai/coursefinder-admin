"""Source-pinned offline refind receipt trace. No SQL executed, no Pilot edits.

Replays repository text edits (not PostgreSQL or live function readback) to
locate the evidence hash loss at the producing interface. Synthetic contract
cases model the required invariants, not an implementation or admission.
"""
import hashlib
import os
from pathlib import Path
import re
import unittest

HERE=Path(__file__).resolve().parent
ROOT=os.getenv("PILOT_MAIN_ROOT")

def pin(local,file,sha):
    p=Path(ROOT)/"supabase/migrations"/file if ROOT else HERE/"source"/f"refind-{local}.sql"
    b=p.read_bytes()
    assert hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()==sha,p
    return b.decode()

A2=pin("a2","20261214010100_cf247_pra_a2_course_page_refind.sql","fe6929aef67cdc44de63eb79292b63e3d9031512")
GOLD=pin("gold1","20261214100300_cf247_gold1_page_refind_stale_refusals.sql","e50d208839a0c660ae593f9084614ed550bf0a7e")
COPY=pin("copy","20261214110400_cf247_v72close_keep_right_copy.sql","42bb6523b4229fd3fcaf4fb68c72c859935c5084")
CACHE=pin("cache","20261214140200_cf247_s1882_refind_pages_once_per_university.sql","7f8f686d8f2e3a40541ad8fe0aeba6498d30a6c7")
CYCLE=pin("cycle","20261215150000_cf247_s1905_course_page_cycle.sql","84b620b49d7c15d4a6e2be23831108c09db2f022")
TIME=pin("time","20261215180000_cf247_s1908_cycle_repoint_time_share.sql","9a978ebc16b99ba74e54e6eee09270d947b4a8fc")
VALID=pin("validator","20261213092000_cf247_s1635_validator_c62_c63.sql","920844a92b4ff3cba2e84c00ca7dfce3f70d5c6a")
CLASSES=pin("validator-classes","20261213107500_cf247_s1667_validator_v11_receipt_classes.sql","c76026a80b82e6d2dec25c2fa76385d1257f2661")

def replace_one(text,old,new):
    assert text.count(old)==1, ("patch anchor",old[:100],text.count(old))
    return text.replace(old,new,1)

def reconstruct():
    body=A2.split("create or replace function security.course_page_refind_v1(",1)[1].split("end $function$;",1)[0]
    gold=GOLD.split("v_def text := pg_get_functiondef('security.course_page_refind_v1",1)[1]
    old=re.findall(r"\$a\$(.*?)\$a\$",gold.split("v_new text[] := array",1)[0],re.S)
    new=re.findall(r"\$b\$(.*?)\$b\$",gold.split("v_new text[] := array",1)[1].split("$b$];",1)[0]+"$b$",re.S)
    assert len(old)==len(new)==5
    for a,b in zip(old,new): body=replace_one(body,a,b)
    pairs=re.findall(r"\('security\.course_page_refind_v1\(uuid,text,boolean,text\)',\s*\$o\$(.*?)\$o\$,\s*\$n\$(.*?)\$n\$\)",COPY,re.S)
    assert len(pairs)==7
    for a,b in pairs: body=replace_one(body,a,b)
    def marker(name): return re.search(r"\b"+name+r" text := \$s\$(.*?)\$s\$;",CACHE,re.S)[1]
    start,end=marker("v_start"),marker("v_end")
    assert body.count(start)==body.count(end)==1 and body.index(start)<body.index(end)
    body=body[:body.index(start)]+marker("v_new_seg")+body[body.index(end):]
    body=replace_one(body,marker("v_decl_old"),marker("v_decl_new"))
    return body

def receipt(text):
    # Receipt-only segment, not the refusal log or reversal.
    return text.split("insert into pipeline.admin_control_events(area, action, target, detail, actor)",1)[1].split("returning id into v_ev;",1)[0]

def proposed_pin_gate(candidate, artifact, read):
    """Required invariant only, not deployed code, no DB or write."""
    if any(not isinstance(x,str) or not re.fullmatch("[0-9a-f]{64}",x)
           for x in (candidate.get("sha256"),artifact.get("sha256"),read.get("sha256"))):
        return "HOLD"
    if not candidate.get("id") or not (
        candidate["id"]==artifact.get("id")==read.get("id")
        and candidate["sha256"]==artifact["sha256"]==read["sha256"]
        and read.get("route")=="page_text_v1" and read.get("status")=="ok"
    ): return "HOLD"
    return "PIN_OK_ONLY"

class Trace(unittest.TestCase):
    def test_01_scheduled_caller_preserved_by_time_share(self):
        self.assertIn("security.course_page_refind_v1(c.course_id, v_reason, true, 'course-page-cycle')",CYCLE)
        self.assertIn("'2-59/3 * * * *'",CYCLE)
        self.assertIn("v_cut_repoint",TIME)
        self.assertIn("v_res := security.course_page_refind_v1",TIME)

    def test_02_exact_text_patches_preserve_receipt_hash_omission(self):
        body=reconstruct()
        original=A2.split("create or replace function security.course_page_refind_v1(",1)[1]
        self.assertEqual(receipt(body),receipt(original))
        self.assertIn("'evidence', jsonb_build_object('id', v_best->>'evidence_id', 'url', v_best->>'url', 'captured_at', v_best->>'captured_at')",receipt(body))
        self.assertNotIn("'sha256'",receipt(body))
        self.assertIn("'by', coalesce(p_actor, 'course-page-refind')",receipt(body))
        self.assertIn("'log_id', v_log",receipt(body))

    def test_03_hash_matched_read_drops_hash_before_receipt(self):
        body=reconstruct()
        self.assertIn("x.evidence_sha256 is not distinct from e.content_hash",CACHE)
        self.assertIn("select k.evidence_id, k.url, k.captured_at, k.output, k.codes, k.addr_code, k.named",body)
        self.assertIn("select e.id evidence_id, btrim(e.source_url) url, e.captured_at, r.output",body)
        candidates=body.split("select coalesce(jsonb_agg(jsonb_build_object('url', x.url",1)[1].split("into v_cands",1)[0]
        self.assertIn("'evidence_id', x.evidence_id",candidates)
        self.assertNotIn("sha256",candidates)
        # IS NOT DISTINCT FROM alone also permits null/null: require nonempty
        # exact 64-hex digest for provenance, not merely nullable equality.

    def test_04_validator_checks_cited_hash_not_evidence_id_only(self):
        self.assertIn("when coalesce(e.detail->'evidence'->>'sha256', '') = '' then 'no_sha256_cited'",VALID)
        self.assertIn("when a.content_hash is distinct from e.detail->'evidence'->>'sha256' then 'sha256_differs'",VALID)
        self.assertIn("v_missing := v_missing || 'evidence_sha256'::text",VALID)
        self.assertIn("v_state := 'cannot_validate'; v_reason := 'receipt_incomplete'",VALID)
        self.assertIn("row_retired_later",CLASSES)

    def test_05_required_exact_pin_contract_cases(self):
        good=dict(id="E1",sha256="a"*64)
        read=dict(good,route="page_text_v1",status="ok")
        self.assertEqual(proposed_pin_gate(good,good,read),"PIN_OK_ONLY")
        cases=[(dict(good,sha256=""),good,read),(good,good,dict(read,sha256="")),
               (dict(good,sha256=None),dict(good,sha256=None),dict(read,sha256=None)),
               (good,good,dict(read,sha256="b"*64)),(good,dict(good,id="E2"),read),
               (good,good,dict(read,id="E2")),(good,good,dict(read,route="fields_v1")),
               (good,good,dict(read,status="held"))]
        self.assertEqual([proposed_pin_gate(*c) for c in cases],["HOLD"]*len(cases))

if __name__=="__main__": unittest.main(verbosity=2)
