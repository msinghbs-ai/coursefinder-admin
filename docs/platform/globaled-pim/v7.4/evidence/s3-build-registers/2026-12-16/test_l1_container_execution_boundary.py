"""PC-CONTAINER-BOUNDARY-20261216-01 / PC-V74-PARALLEL-01.

Source-only L1 register contribution to COORD's single D82 inventory.
Pilot main 7ea1ef132fb59456d228d785c00e7ba1871fbefa, blob and local MD5 pins below.
No runtime telemetry, route activation, source download, SQL, DB calls,
Pilot edit or new processing route. This is a disposable acceptance oracle.
"""
import hashlib
import unittest
from dataclasses import dataclass, replace
from pathlib import Path

SRC=Path(__file__).resolve().parent/"container-source"
PINS={
    "layer1-register-etl.ts":("cff11a54c20a84a3be2eba9674500407a580a77a","f919479e6c085f02e8d823bd1edd1ece"),
    "layer1-operations-control.ts":("a9c1ddc4e65306a4b0ecbcd7eb2d447a58d9005b","e091e5326be8f78aae514b01e95293f3"),
    "layer1-operations-scheduled.ts":("9b2d8736a504d239853e620e630d1d819d96c540","3c8dd1b2847952723de32687965ed1b6"),
    "layer1-au-depth.ts":("3f4c2b65f8fd05b202274a7ff4e6f0ab2d6f61e9","e8177b73662e1dc58e604014d7736072"),
    "layer1-au-cricos-facts.ts":("f488223541a7cda07fcd4d3f5c71877b0d3dc7b9","2b57e96d66d8c2c171926376385f8ada"),
    "layer1-declarative-runner.ts":("47c330b2edd5cb2962db89b2b6176144305473e6","f31d752455d36ca991b9de2c5b1fd16c"),
    "layer1-nz-live.ts":("2dc59a1818c75aee914358ee187a860f6dbe67bb","f203036770e75a7aaca6fddc53b848e0"),
    "layer1-ca-live.ts":("bfbc38afd4558baeb236308d19dc3194ba580baa","30d535fc266778f68fde62d0f35b8e72"),
    "layer1-ca-firstparty-catalogues.ts":("51a29947c5f14b4d68f59a6de9b9c34175ea0af2","1ab7a845f44cb9feada06d07c86c667f"),
    "layer1-provider-facts.ts":("7c261b5325405ed493914dc880f86770808fee10","7087bc8788a09865739b24bcc8a14c39"),
    "reader-gateway.ts":("2760cfa7fe39f486a025f470dc8a1e95c1fe7ef7","eceacdd1c48b1301173fa1058d0b799b"),
    "reader-server.ts":("762bf5413578e71294f5937c33774170e423ee90","7340604cf220c843098fabdb9a69c172"),
}

def read(n):
    b=(SRC/n).read_bytes()
    git=hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()
    assert (git,hashlib.md5(b).hexdigest())==PINS[n], "source pin differs"
    return b.decode("utf-8")

# Source-only labels. Actual caller/deployed host/settings/runs/time are UNKNOWN
# until COORD checks the existing live catalogue and telemetry.
SOURCE_CANDIDATES={
 "layer1-operations-control.ts":("AU/NZ/manual, delegated CA/GLOBAL/statistics","MOVE/REUSE"),
 "layer1-operations-scheduled.ts":("AU/NZ/scheduled, delegated CA/GLOBAL/statistics","MOVE/REUSE"),
 "layer1-register-etl.ts":("AU forwarder, GB/DE and seed paths","MOVE/REUSE"),
 "layer1-au-depth.ts":("AU planning/full ZIP/planned slices","MOVE/REUSE"),
 "layer1-au-cricos-facts.ts":("AU child facts/direct path","MOVE/REUSE"),
 "layer1-declarative-runner.ts":("source-configured dry-run/apply","MOVE/REUSE"),
 "layer1-nz-live.ts":("NZ listings/details/qualifications and fallback","MOVE/REUSE"),
 "layer1-ca-live.ts":("CA IRCC DLI provider gate","MOVE/REUSE"),
 "layer1-ca-firstparty-catalogues.ts":("CA scoped catalogue WP/Drupal/JSON-LD","MOVE/REUSE"),
 "layer1-provider-facts.ts":("source-configured CSV/NZQA facts","MOVE/REUSE"),
}

@dataclass(frozen=True)
class Artifact:
    source_id: str
    edition: str
    zip_evidence: str
    zip_sha: str
    role_hashes: tuple # exact four unique (role, evidence id, sha256)
    parser_revision: str
    rule_digest: str
    build: str

@dataclass(frozen=True)
class Prepared:
    artifact: Artifact
    cohort: tuple # unique exact canonical course keys; synthetic here
    qualified: bool
    result_digest: str
    preparation_job: str

@dataclass(frozen=True)
class Slice:
    artifact: Artifact
    plan_id: str
    keys: tuple
    claim_generation: int
    claimed: bool
    protected: bool=False

@dataclass(frozen=True)
class ExecutionReceipt:
    host: str
    actual_job_id: str
    plan_id: str
    claim_generation: int
    artifact: Artifact
    keys: tuple
    prepared_digest: str
    terminal: str
    authenticated: bool
    telemetry_ref: str

def qualified_artifact(a):
    return (all([a.source_id,a.edition,a.zip_evidence,a.zip_sha,
                  a.parser_revision,a.rule_digest,a.build])
       and len(a.role_hashes)==4
       and {x[0] for x in a.role_hashes}=={"institutions","courses","locations","course_locations"}
       and all(x[1] and x[2] for x in a.role_hashes))

def review_slice(plan,prepared,receipt=None):
    """Review-only; detached source computation cannot authorize DB writes.
    Immutable prepared artifact reusable only for a newly qualified exact slice.
    Actual receipt still requires authenticated caller and current claim.
    """
    if not plan.claimed or plan.protected or not plan.plan_id or plan.claim_generation<=0:
        return "HOLD_CLAIM_OR_PROTECTION"
    if not qualified_artifact(plan.artifact) or not prepared.qualified or not prepared.result_digest or not prepared.preparation_job:
        return "HOLD_QUALIFIED_ARTIFACT"
    if plan.artifact!=prepared.artifact:
        return "HOLD_ARTIFACT_OR_RULE_REVISION"
    if not plan.keys or len(set(plan.keys))!=len(plan.keys) or len(set(prepared.cohort))!=len(prepared.cohort) or not set(plan.keys)<=set(prepared.cohort):
        return "HOLD_EXACT_SLICE"
    if receipt is None: return "READY_FOR_OWNER_REVIEW_NO_EXECUTION_RECEIPT"
    if not receipt.authenticated or not receipt.telemetry_ref or not receipt.actual_job_id:
        return "HOLD_RECEIPT_PROVENANCE"
    if (receipt.plan_id,receipt.claim_generation,receipt.artifact,receipt.prepared_digest)!=(plan.plan_id,plan.claim_generation,plan.artifact,prepared.result_digest):
        return "HOLD_STALE_OR_MISMATCHED_RECEIPT"
    if len(receipt.keys)!=len(set(receipt.keys)) or set(receipt.keys)!=set(plan.keys):
        return "HOLD_RECEIPT_SLICE"
    if receipt.host!="cloudflare_container": return "HOLD_NONCONTAINER_OR_UNKNOWN_HOST"
    if receipt.terminal!="success": return "HOLD_EXECUTION_NOT_SUCCESS"
    return "CONTAINER_RECEIPT_REVIEW_ONLY" # never admission, scope release or two-cycle PASS

class SourceTests(unittest.TestCase):
    def test_all_12_source_blob_and_md5_pins(self):
        self.assertEqual(len(PINS),12)
        for file in PINS: self.assertTrue(read(file))
    def test_source_candidates_not_active_inventory(self):
        self.assertEqual(len(SOURCE_CANDIDATES),10)
        self.assertTrue(all(v[1]=="MOVE/REUSE" for v in SOURCE_CANDIDATES.values()))
    def test_manual_and_scheduled_parse_in_worker(self):
        for n in ("layer1-operations-control.ts","layer1-operations-scheduled.ts"):
            s=read(n)
            for a in ("archiveCourse(unzipSync(", "activeCourseCount(", "parseNzProviders(", "svc_layer1_record_validation", "invokeReader"):
                self.assertIn(a,s)
        self.assertIn("svc_layer1_run_claim",read("layer1-operations-control.ts"))
        self.assertIn("svc_pilot_consume_nonce",read("layer1-operations-scheduled.ts"))
    def test_au_plan_retained_archive_still_reprocessed_by_slice(self):
        s=read("layer1-au-depth.ts")
        for a in ("runtime:\"supabase_edge\"", "courseFingerprints(parts)", "svc_layer1_plan_changes", "svc_layer1_plan_slice", "reg=await storedRegister(service,slice)", "registerParts(zipBytes)", "unzipSync(zipBytes)", "adapterBatch(reader.spec,zipBytes", "scanCourses(new TextDecoder().decode(courses.bytes)", "invokeFactsWorker(", "svc_layer1_plan_mark_applied"):
            self.assertIn(a,s)
    def test_au_existing_evidence_dedup_and_hash_checks_preserved(self):
        s=read("layer1-au-depth.ts")
        for a in ("svc_layer1_evidence_by_hash", "if(existing)return{id:existing,hash}", "slice.zip_hash&&await sha(zipBytes)!==slice.zip_hash", "slice?.course_hash&&slice.course_hash!==courseHash"):
            self.assertIn(a,s)
    def test_facts_child_stored_path_and_current_metadata_boundary(self):
        s=read("layer1-au-cricos-facts.ts")
        for a in ("runtime:\"supabase_edge\"", "fetchT(RESOURCE_META", "storedPath=clean(body.evidencePath)", ".download(storedPath)", "body.expectedHash", "adapterFacts(reader.spec", "scanCsv(new TextDecoder().decode(bytes)", "p_source_snapshot_at:resource.last_modified", "svc_layer1_apply_course_regulatory_facts"):
            self.assertIn(a,s)
    def test_legacy_etl_all_country_routes_not_live_proof(self):
        s=read("layer1-register-etl.ts")
        for a in ('["AU", "GB", "DE", "CA", "IE", "NZ", "US"]', "functions/v1/layer1-au-depth", "parseCSV(text)", "runGB(", "runDE(", "runSeed("):
            self.assertIn(a,s)
    def test_nz_html_dedup_and_batch_still_local(self):
        s=read("layer1-nz-live.ts")
        for a in ("runtime:\"supabase_edge\"", "parseProviders(page.html,page.type)", "parseQualifications(qualsHtml)", "htmlAdapterRows(reader.spec,acquired)", "svc_layer1_apply_register_records"):
            self.assertIn(a,s)
    def test_ca_ircc_and_scoped_catalogue_independent(self):
        for a in ("parseDliProviders", 'runtime: "supabase_edge"', "svc_layer1_apply_ca_ircc_providers"):
            self.assertIn(a,read("layer1-ca-live.ts"))
        for a in ('runtime:"supabase_edge"', "jsonldCourses(landing.text)", "wpDetail(d.text", "drupalDetail(d.text", "svc_layer1_apply_scoped_course_records"):
            self.assertIn(a,read("layer1-ca-firstparty-catalogues.ts"))
    def test_declarative_and_provider_facts_read_parse_and_write_boundaries(self):
        d=read("layer1-declarative-runner.ts")
        for a in ("fetchBytes(url", "readTable(bytes", "applySpec(spec", "rowKeyAndHash", 'runtime: "supabase_edge"', "svc_layer1_apply_register_records"):
            self.assertIn(a,d)
        f=read("layer1-provider-facts.ts")
        for a in ("readNzqa(meta, domains)", "extractFacts(new TextDecoder().decode(bytes)", "svc_provider_register_facts_put"):
            self.assertIn(a,f)
    def test_existing_container_gateway_no_inference_of_register_zip_capability(self):
        g=read("reader-gateway.ts"); s=read("reader-server.ts")
        for a in ("m.route === \"pdf_tables\"", 'm.route === "page_text_v1"', 'm.route === "calendar_v1"', 'x-ss-source-sha256'):
            self.assertIn(a,g)
        self.assertIn("gunzipCapped",s)
        # Only a targeted source audit of this gateway/server, not every
        # container or an inference of actual deployed feature availability.
        self.assertNotIn('layer1-au-depth',g+s)
        self.assertNotIn('cricos_change_plan',g+s)

class ReviewTests(unittest.TestCase):
    def setUp(self):
        self.a=Artifact("synthetic-source","2026-12-01","zip-id","zip-sha",
            tuple((r,r+"-id",r+"-sha") for r in ("institutions","courses","locations","course_locations")),
            "adapter-1","rules-1","build-1")
        self.p=Prepared(self.a,("A","B","C"),True,"result-sha","prep-job")
        self.s=Slice(self.a,"plan",("A",),1,True)
        self.r=ExecutionReceipt("cloudflare_container","job","plan",1,self.a,("A",),"result-sha","success",True,"synthetic:receipt")
    def check(self,s=None,p=None,r=None):
        return review_slice(self.s if s is None else s,self.p if p is None else p,r)
    def test_scheduled_or_prepared_not_execution(self):
        self.assertEqual(self.check(),"READY_FOR_OWNER_REVIEW_NO_EXECUTION_RECEIPT")
    def test_distinct_exact_slice_reuses_qualified_artifact(self):
        self.assertEqual(self.check(s=replace(self.s,keys=("B","C"))),"READY_FOR_OWNER_REVIEW_NO_EXECUTION_RECEIPT")
    def test_edition_must_come_from_pinned_snapshot(self):
        self.assertEqual(self.check(s=replace(self.s,artifact=replace(self.a,edition="2027-01-01"))),"HOLD_ARTIFACT_OR_RULE_REVISION")
    def test_rule_or_build_revision_disallows_reuse(self):
        for a in (replace(self.a,rule_digest="rules-2"),replace(self.a,build="build-2"),replace(self.a,parser_revision="adapter-2")):
            self.assertEqual(self.check(s=replace(self.s,artifact=a)),"HOLD_ARTIFACT_OR_RULE_REVISION")
    def test_raw_zip_and_role_hash_pin(self):
        b=replace(self.a,zip_sha="new-zip")
        c=replace(self.a,role_hashes=self.a.role_hashes[:-1]+(("course_locations","different","other"),))
        for a in (b,c): self.assertEqual(self.check(s=replace(self.s,artifact=a)),"HOLD_ARTIFACT_OR_RULE_REVISION")
    def test_incomplete_or_duplicate_role_hold(self):
        for a in (replace(self.a,role_hashes=self.a.role_hashes[:3]),replace(self.a,role_hashes=self.a.role_hashes[:3]+(self.a.role_hashes[0],))):
            self.assertEqual(self.check(s=replace(self.s,artifact=a)),"HOLD_QUALIFIED_ARTIFACT")
    def test_missing_claim_or_protected_hold(self):
        for s in (replace(self.s,claimed=False),replace(self.s,protected=True),replace(self.s,claim_generation=0)):
            self.assertEqual(self.check(s=s),"HOLD_CLAIM_OR_PROTECTION")
    def test_unqualified_prep_not_reusable(self):
        self.assertEqual(self.check(p=replace(self.p,qualified=False)),"HOLD_QUALIFIED_ARTIFACT")
    def test_unknown_duplicate_and_empty_slice(self):
        for keys in (("Z",),("A","A"),()):
            self.assertEqual(self.check(s=replace(self.s,keys=keys)),"HOLD_EXACT_SLICE")
    def test_unauthenticated_or_missing_actual_job(self):
        for r in (replace(self.r,authenticated=False),replace(self.r,actual_job_id=""),replace(self.r,telemetry_ref="")):
            self.assertEqual(self.check(r=r),"HOLD_RECEIPT_PROVENANCE")
    def test_late_callback_after_new_claim(self):
        self.assertEqual(self.check(s=replace(self.s,claim_generation=2),r=self.r),"HOLD_STALE_OR_MISMATCHED_RECEIPT")
    def test_changed_result_digest_or_wrong_plan(self):
        for r in (replace(self.r,prepared_digest="different"),replace(self.r,plan_id="other")):
            self.assertEqual(self.check(r=r),"HOLD_STALE_OR_MISMATCHED_RECEIPT")
    def test_same_count_wrong_course_and_duplicate_callback_keys(self):
        for r in (replace(self.r,keys=("B",)),replace(self.r,keys=("A","A"))):
            self.assertEqual(self.check(r=r),"HOLD_RECEIPT_SLICE")
    def test_edge_and_unknown_host_not_container_receipts(self):
        for host in ("supabase_edge","unknown","worker_gateway"):
            self.assertEqual(self.check(r=replace(self.r,host=host)),"HOLD_NONCONTAINER_OR_UNKNOWN_HOST")
    def test_failed_or_running_never_success(self):
        for terminal in ("failed","running"):
            self.assertEqual(self.check(r=replace(self.r,terminal=terminal)),"HOLD_EXECUTION_NOT_SUCCESS")
    def test_complete_synthetic_receipt_is_review_only(self):
        self.assertEqual(self.check(r=self.r),"CONTAINER_RECEIPT_REVIEW_ONLY")

if __name__=="__main__":unittest.main(verbosity=2)
