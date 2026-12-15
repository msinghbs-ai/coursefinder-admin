"""R5 immutable retention: source-bound identity adapter proposal, no DB or SQL execution.

PC-V74-PARALLEL-01. Complements the earlier opaque history fixture, not a
second owner scorer or a new export requirement. Exact source files pulled
read-only at Pilot main 7ea1ef132fb59456d228d785c00e7ba1871fbefa.
Baseline is historical, not a certificate of all effective columns.
The owner may supply equivalent derived fingerprints if already available.
Missing history is pending, not zero. No raw production values are included.

Pinned source blobs:
baseline 7a11b6c86a84f1e9f98a5614186813a406647749
s1620 c1533497cff2b39ec26228e9e4a691e34064b90e
s1631 0f413387618fee258e5d428659c3f9f49cc10c5e
s1661 a6431618665600166fda926e1c03368b7a29c709
s1906 f2e8a02ae551ceb6519aaa3b8af3721beb466a92
PR-A A8 814687f6fa724b93edac567a59f44c74ac23f2c9
"""
import copy
import hashlib
import json
import re
import unittest
from pathlib import Path

ROOT=Path(__file__).resolve().parent
BASE=ROOT/"baseline.sql"
SRC=ROOT/"r5-source"
PINS={
    BASE:"40cf02f4e8f5a6c2cb53bf351c55eccc",
    SRC/"r5-validator-source.sql":"58ed024e5f550c299888bca36bc78e6d",
    SRC/"r5-correction-source.sql":"d357566b598372e5f0c96bcf1645b874",
    SRC/"r5-followup-source.sql":"9af4d54b6001f5e12509b3e75b1895b8",
    SRC/"r5-bulk-source.sql":"e777ffa0025621fc2d80d152df2c6010",
    SRC/"r5-c23-source.sql":"3efdfa872672a9e6a918f0a79a52c6ba",
}
# Existing material fields only; owner agrees normalization for decimals/dates/
# nullable columns, and adds applicable evolved fields in the effective schema.
# Include status: retirement excludes by course lifecycle, not by rewriting the
# fee/intake history. A separately authorised change requires attribution.
FIELDS={
 "catalogue.course_fees":("id","course_id","fee_year","audience","fee_type","amount",
   "currency_code","basis","load_basis","campus_id","status","valid_from","valid_to",
   "source_id","evidence_id","source_fee_key","source_snapshot_at"),
 "catalogue.course_intakes":("id","course_id","intake_year","intake_label",
   "start_date","application_deadline","campus_id","status","source_id","evidence_id",
   "source_intake_key"),
 "pipeline.evidence_artifacts":("id","entity_id","source_id","job_id","evidence_type",
   "content_hash","captured_at","valid_from","valid_to","supersedes_evidence_id",
   "source_profile_version_id","capture_version","evidence_group_key"),
 "pipeline.admin_control_events":("id","area","action","target","detail","actor","created_at"),
 "pipeline.bulk_admission_receipts":("id","received_at","batch_key","by","candidate_id",
   "provider_id","course_id","field","reporting_year","evidence_id","outcome","reasons",
   "value","detail"),
}
def source_text(path):
    raw=path.read_bytes()
    if hashlib.md5(raw).hexdigest()!=PINS[path]:
        raise ValueError("source changed: "+path.name)
    return raw.decode()

def wire(table,row):
    """Local candidate fingerprint only, no raw values exported.
    A normalized source row must explicitly include nullable fields.
    Do not include current consumer view, latest validator state, or timestamps
    such as course/fee updated_at used only for mutable housekeeping.
    """
    if table not in FIELDS or any(k not in row for k in FIELDS[table]):
        return None
    if row["id"] is None or isinstance(row["id"],bool):
        return None
    p={k:row[k] for k in FIELDS[table]}
    packed=json.dumps(p,sort_keys=True,separators=(",",":"),allow_nan=False)
    return table,str(row["id"]),hashlib.sha256(packed.encode()).hexdigest()

def review(before,after,independent_baseline=False,scope_confirmed=False):
    # Adapter is an optional preflight for existing owner proof. True scope
    # means prior fixture exact 435 keys and explicit before/after per-key-kind
    # coverage are proven, not a cardinality alone.
    if not scope_confirmed or not independent_baseline or before is None or after is None:
        return "PENDING_OWNER_SCOPE_OR_BASELINE"
    def ix(rows):
        d={}
        for t,r in rows:
            w=wire(t,r)
            if w is None or w[:2] in d: return None
            d[w[:2]]=w[2]
        return d
    b,a=ix(before),ix(after)
    if b is None or a is None: return "PENDING_INCOMPLETE_OR_DUPLICATE_IDENTITY"
    if set(b)-set(a): return "ADVERSE_MISSING_HISTORICAL_ID"
    if any(a[k]!=v for k,v in b.items()): return "ADVERSE_CHANGED_HISTORICAL_PAYLOAD"
    return "ELIGIBLE_FOR_QA_HISTORY_REVIEW"

def row(table,ident,**kwargs):
    d=dict.fromkeys(FIELDS[table]);d.update(id=ident,**kwargs);return d

F="catalogue.course_fees";I="catalogue.course_intakes"
E="pipeline.evidence_artifacts";W="pipeline.admin_control_events"
B="pipeline.bulk_admission_receipts"

def synthetic():
    # Shared evidence may legitimately support two courses; preserve each row's
    # exact historical binding. Do not assert that its entity_id is every course.
    return [(F,row(F,"fee1",course_id="a",fee_year=2027,amount="100.00",
                    currency_code="AUD",basis="annual",status="active",evidence_id="e")),
            (I,row(I,"intake1",course_id="b",intake_year=2027,intake_label="July",
                    status="active",evidence_id="e")),
            (E,row(E,"e",entity_id="a",content_hash="synthetic-sha",source_id="src")),
            (W,row(W,1,area="fees",action="pilot_write_v1",detail={
                "contract":"pilot_write_v1","course_id":"a","row_id":"fee1",
                "evidence":{"id":"e","sha256":"synthetic-sha"}})),
            (B,row(B,1,course_id="b",field="intakes",evidence_id="e",outcome="admitted"))]

class Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sources={p.name:source_text(p) for p in PINS}
    def test_baseline_map_contains_each_field(self):
        for t in (F,I,E,W):
            schema,table=t.split(".")
            body=self.sources["baseline.sql"].split(
                f'CREATE TABLE IF NOT EXISTS "{schema}"."{table}" (',1)[1].split("\n);",1)[0]
            cols=set(re.findall(r'^    "([^"]+)" ',body,re.M))
            self.assertTrue(set(FIELDS[t])<=cols,(t,set(FIELDS[t])-cols))
    def test_bulk_own_namespace_and_fields(self):
        text=self.sources["r5-bulk-source.sql"]
        body=text.split("create table if not exists pipeline.bulk_admission_receipts (",1)[1].split("\n);",1)[0]
        cols=set(re.findall(r'^  (\w+) ',body,re.M))
        self.assertTrue(set(FIELDS[B])<=cols)
        self.assertIn("one receipt per row",text)
    def test_validator_records_not_consumer_acceptance_history(self):
        t=self.sources["r5-validator-source.sql"]
        self.assertIn("pipeline.admin_control_events",t)
        self.assertIn("append-only history",t)
        self.assertIn("a.content_hash is distinct from e.detail->'evidence'->>'sha256'",t)
        self.assertIn("superseded_by_newer_valid",t)
    def test_c23_material_is_mutable_batch_summary_not_original_receipt(self):
        t=self.sources["r5-c23-source.sql"]
        self.assertIn("batch_id uuid primary key",t)
        self.assertIn("on conflict (batch_id) do update",t)
        self.assertIn("join pipeline.admin_control_events e on e.id = d3.receipt_id",t)
        self.assertNotIn("pipeline.d74_c23_receipts",FIELDS)
    def test_corrections_append_not_rewrite(self):
        self.assertIn("Receipts are append-only",self.sources["r5-correction-source.sql"])
        t=self.sources["r5-followup-source.sql"]
        self.assertIn("Receipts are append-only",t)
        for token in ("corrects_event","follow_up_of","original_write_event"):self.assertIn(token,t)
    def test_scope_not_proven_empty_is_pending(self):
        self.assertEqual(review([],[],True,False),"PENDING_OWNER_SCOPE_OR_BASELINE")
    def test_no_actual_owner_history_not_pass(self):
        self.assertEqual(review(None,None),"PENDING_OWNER_SCOPE_OR_BASELINE")
    def test_current_state_only_not_independent(self):
        self.assertEqual(review(synthetic(),synthetic(),False,True),"PENDING_OWNER_SCOPE_OR_BASELINE")
    def test_same_full_namespace_ids_legal_shared_evidence(self):
        self.assertEqual(review(synthetic(),synthetic(),True,True),"ELIGIBLE_FOR_QA_HISTORY_REVIEW")
    def test_missing_nullable_field_not_explicit_null(self):
        a=synthetic();del a[1][1]["start_date"]
        self.assertEqual(review(synthetic(),a,True,True),"PENDING_INCOMPLETE_OR_DUPLICATE_IDENTITY")
    def test_unrelated_poststate_projection_and_housekeeping(self):
        a=synthetic();a[0][1].update(updated_at="now",website="NOT_FOUND")
        self.assertEqual(review(synthetic(),a,True,True),"ELIGIBLE_FOR_QA_HISTORY_REVIEW")
    def test_preserved_id_changed_fee_basis(self):
        a=synthetic();a[0][1]["basis"]="total"
        self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_CHANGED_HISTORICAL_PAYLOAD")
    def test_preserved_id_changed_intake_period_or_status(self):
        for change in ({"start_date":"2027-01-21"},{"status":"withdrawn"}):
            a=synthetic();a[1][1].update(change)
            self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_CHANGED_HISTORICAL_PAYLOAD")
    def test_same_count_replaced_evidence(self):
        a=synthetic();a[2][1]["id"]="replacement"
        self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_MISSING_HISTORICAL_ID")
    def test_same_evidence_id_changed_content(self):
        a=synthetic();a[2][1]["content_hash"]="changed"
        self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_CHANGED_HISTORICAL_PAYLOAD")
    def test_same_fee_id_wrong_course_or_binding(self):
        for change in ({"course_id":"b"},{"evidence_id":"other"}):
            a=synthetic();a[0][1].update(change)
            self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_CHANGED_HISTORICAL_PAYLOAD")
    def test_latest_validator_pass_cannot_mask_mutated_receipt(self):
        a=synthetic();a[3][1]["detail"]["row_id"]="intake1";a[3][1]["latest_outcome"]="valid"
        self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_CHANGED_HISTORICAL_PAYLOAD")
    def test_appended_correction_keeps_original_review_only(self):
        a=synthetic();a.append((W,row(W,2,action="receipt_source_correction",
               detail={"completes_event":1,"evidence_id":"e","source_id":"src"})))
        self.assertEqual(review(synthetic(),a,True,True),"ELIGIBLE_FOR_QA_HISTORY_REVIEW")
    def test_replacement_correction_without_original_adverse(self):
        a=synthetic();a[3]=(W,row(W,2,action="receipt_source_correction",
               detail={"completes_event":1}))
        self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_MISSING_HISTORICAL_ID")
    def test_bulk_outcome_change_separate_from_validator(self):
        a=synthetic();a[4][1]["outcome"]="same"
        self.assertEqual(review(synthetic(),a,True,True),"ADVERSE_CHANGED_HISTORICAL_PAYLOAD")
    def test_duplicate_event_within_namespace_is_not_history(self):
        a=synthetic();a.append(copy.deepcopy(a[3]))
        self.assertEqual(review(synthetic(),a,True,True),"PENDING_INCOMPLETE_OR_DUPLICATE_IDENTITY")

if __name__=="__main__":unittest.main(verbosity=2)
