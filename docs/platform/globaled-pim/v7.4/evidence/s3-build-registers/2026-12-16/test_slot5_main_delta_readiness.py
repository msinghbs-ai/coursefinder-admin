"""Offline slot 5 current-base delta after owner #2267 merged 06:02:05.
Facts from exact GitHub connector compare/blob and open PR migration reads.
No Pilot edit, branch, actual reservation, runtime proof or release. This is
limited to the observed main delta, not a full effective function/live checksum
or an exclusive file/function claim. Synthetic variants exercise stale bases.
"""
import unittest
from copy import deepcopy

OBSERVED = {'base': 'c0267ba15d0729b2eb13433c994371510561968b',
 'head': '7ea1ef132fb59456d228d785c00e7ba1871fbefa',
 'compare_status': 'ahead',
 'ahead': 2,
 'behind': 0,
 'changed': ['cloudflare/reader-burst/container/Dockerfile',
             'cloudflare/reader-burst/container/server.ts',
             'cloudflare/reader-burst/src/index.ts',
             'supabase/functions/coverage-sweep/d74-proof.ts',
             'supabase/functions/coverage-sweep/ondemand-calendar.ts',
             'supabase/functions/coverage-sweep/ondemand.ts',
             'supabase/functions/coverage-sweep/typed-candidates.ts',
             'supabase/migrations/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql',
             'tests/fixtures/reader-typed-candidates/cases.mjs',
             'tests/fixtures/s1959/e-presence-recheck-acceptance.sql',
             'tests/fixtures/s1959/qa-1835-concurrent-settlement.sh',
             'tests/fixtures/s1959/qa-1835-findings.sql',
             'tests/fixtures/s1959/qa-split-active-version-case.sql',
             'tests/uat/cf-247-s1959-v74-reader-admission-alignment-contract.spec.mjs',
             'tests/uat/cf-247-v74-reader-typed-candidates-contract.spec.mjs'],
 'scope': [['supabase/functions/layer1-operations-scheduled/index.ts',
            '9b2d8736a504d239853e620e630d1d819d96c540',
            '9b2d8736a504d239853e620e630d1d819d96c540'],
           ['supabase/functions/layer1-operations-control/index.ts',
            'a9c1ddc4e65306a4b0ecbcd7eb2d447a58d9005b',
            'a9c1ddc4e65306a4b0ecbcd7eb2d447a58d9005b'],
           ['src/ui-v1/Layer1RegisterView.jsx',
            '15a5669fefcd236c828d613dad7a98f1adcc47a6',
            '15a5669fefcd236c828d613dad7a98f1adcc47a6'],
           ['tests/uat/cf-247-layer1-schedule-contract.spec.mjs',
            'ba0760f13137e4057312b41f81c87e367a7d50bf',
            'ba0760f13137e4057312b41f81c87e367a7d50bf'],
           ['tests/uat/cf-247-layer1-background-runs-contract.spec.mjs',
            'a24db10b84d7184dbf11a9b19c8adcff4a654172',
            'a24db10b84d7184dbf11a9b19c8adcff4a654172'],
           ['tests/uat/cf-247-layer1-closure-contract.spec.mjs',
            'd7d11efb4a07cf9685116fe210d09b83ff9aa6be',
            'd7d11efb4a07cf9685116fe210d09b83ff9aa6be'],
           ['tests/uat/cf-247-s624-layer1-register-due-roll-reconcile-contract.spec.mjs',
            'fa7fe1a9e6c56a30be25a1c3b314b9c74e4ecc19',
            'fa7fe1a9e6c56a30be25a1c3b314b9c74e4ecc19'],
           ['tests/uat/cf-247-s714-layer1-register-health-contract.spec.mjs',
            '6cc2c7af0144839c4ed30e09975a3fbab84549b2',
            '6cc2c7af0144839c4ed30e09975a3fbab84549b2'],
           ['tests/uat/cf-247-s1960-cricos-retirement-async-contract.spec.mjs',
            '2af6f3f7df28aa90715cadfddc0ad27df4dc3321',
            '2af6f3f7df28aa90715cadfddc0ad27df4dc3321']],
 'migrations': [{'pr': 2266,
                 'path': 'supabase/migrations/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql',
                 'head': '7ea1ef132fb59456d228d785c00e7ba1871fbefa',
                 'sha': '82ccd60a072dae96900bf24e49771305a79d3164',
                 'matches': []},
                {'pr': 2262,
                 'path': 'supabase/migrations/20261217170600_cf247_v74_declared_view_acquisition.sql',
                 'head': '9d65543d0e87b02479d599bdcba39ee0614ed929',
                 'sha': '6ed3ed556d1d9a02e02bbb68ed0d6851ffde367a',
                 'matches': []},
                {'pr': 2264,
                 'path': 'supabase/migrations/20261217170400_cf247_v74_link_state_reconciliation.sql',
                 'head': '8262870ace0ef0004b5b0d9429a86c336c0847c8',
                 'sha': '16e3c573acba311d0eb7e28a9b7bc64c55f6b307',
                 'matches': []},
                {'pr': 2268,
                 'path': 'supabase/migrations/20261217170900_cf247_s1962_card_fee_year_parity.sql',
                 'head': '50854bd3eaa3634c81698d1300f8c499b6a71256',
                 'sha': 'd292fa23e96fbb0987347db30bf39b90207b7f7e',
                 'matches': []},
                {'pr': 2269,
                 'path': 'supabase/migrations/20261217171000_cf247_s1964_english_band_phrases.sql',
                 'head': '7613938a0814537ec43d0304d25cc67dd655eb4b',
                 'sha': '75665af58865630431210c29c2db51d926cd6b07',
                 'matches': []}],
 'open_pr_paths': {'2262': ['supabase/migrations/20261217170600_cf247_v74_declared_view_acquisition.sql',
                            'tests/uat/cf-247-v74-declared-view-acquisition-contract.spec.mjs'],
                   '2263': ['src/ui-v1/StudySearchCoverage/activity.jsx',
                            'src/ui-v1/StudySearchCoverage/coverage.js',
                            'src/ui-v1/StudySearchCoverage/dashboard.jsx',
                            'src/ui-v1/StudySearchCoverage/index.jsx',
                            'src/ui-v1/StudySearchCoverage/operations.js',
                            'src/ui-v1/StudySearchCoverage/panels.jsx',
                            'src/ui-v1/StudySearchCoverage/report.js',
                            'tests/uat/cf-247-s1946-ui-coverage-completeness-contract.spec.mjs'],
                   '2264': ['supabase/migrations/20261217170400_cf247_v74_link_state_reconciliation.sql',
                            'tests/uat/cf-247-v74-link-state-reconciliation-contract.spec.mjs'],
                   '2268': ['supabase/migrations/20261217170900_cf247_s1962_card_fee_year_parity.sql',
                            'tests/fixtures/s1962/card-fee-year-cases.sql',
                            'tests/uat/cf-247-s1962-card-fee-year-parity-contract.spec.mjs'],
                   '2269': ['supabase/functions/coverage-sweep/d74-proof.ts',
                            'supabase/functions/coverage-sweep/ondemand.ts',
                            'supabase/migrations/20261217171000_cf247_s1964_english_band_phrases.sql',
                            'tests/fixtures/s1964/band-cases.json',
                            'tests/fixtures/s1964/config-values.json',
                            'tests/uat/cf-247-s1964-english-band-phrases-contract.spec.mjs']}}

CANONICAL_VIEW = "src/ui-v1/Layer1RegisterView.jsx"
ORIGINAL_SCOPE = frozenset(path for path,_,_ in OBSERVED["scope"])
OLD_MIGRATION_REFERENCE = "20261217170700"

def classify(f):
    if f.get("compare_status")!="ahead" or f.get("behind")!=0:
        return "PENDING_COMMON_BASE"
    scope=f.get("scope",[])
    if len(scope)!=len(ORIGINAL_SCOPE) or {x[0] for x in scope}!=ORIGINAL_SCOPE:
        return "PENDING_EXACT_SCOPE"
    if any(not old or not new for _,old,new in scope):
        return "PENDING_EXACT_BLOB"
    if ORIGINAL_SCOPE.intersection(f.get("changed",[])) or any(old!=new for _,old,new in scope):
        return "SCOPE_CHANGED_OWNER_REVIEW"
    paths=f.get("open_pr_paths",{})
    if any(ORIGINAL_SCOPE.intersection(p) for p in paths.values()):
        return "OPEN_FILE_OVERLAP_OWNER_REVIEW"
    migrations=f.get("migrations",[])
    if len(migrations)!=5 or any(not x.get("sha") or x.get("matches") is None for x in migrations):
        return "PENDING_MIGRATION_SOURCE"
    if any(x["matches"] for x in migrations):
        return "FUNCTION_REFERENCE_OWNER_REVIEW"
    # Absence of textual overlap is not ownership, deployed state or proof of
    # every dynamic rewrite. This returns a narrow source-only classification.
    return "NO_LITERAL_OVERLAP_IN_OBSERVED_DELTA"

def current_reservation_status(base, owner):
    # The old reservation reference or a newer repository head does not confer
    # authority. Keep release confirmation and the current base together.
    if not owner.get("claim_ref") or not owner.get("s1_handover_ref"):
        return "PENDING_EXCLUSIVE_OWNER_HANDOVER"
    if owner.get("base")!=base:
        return "STALE_BASE_OWNER_RECONFIRM"
    if not owner.get("actual_live_head_ref") or not owner.get("migration_reservation_ref"):
        return "PENDING_ACTUAL_MIGRATION_RESERVATION"
    seq=owner.get("migration")
    if not isinstance(seq,str) or len(seq)!=14 or not seq.isdigit():
        return "PENDING_ACTUAL_MIGRATION_RESERVATION"
    live=owner.get("actual_live_head")
    if not isinstance(live,str) or len(live)!=14 or not live.isdigit():
        return "PENDING_ACTUAL_MIGRATION_RESERVATION"
    if seq<=live or seq in owner.get("other_reserved_migrations",[]):
        return "MIGRATION_ORDER_OR_COLLISION_OWNER_REVIEW"
    return "CURRENT_RESERVATION_EVIDENCE_ONLY"

def synthetic_owner():
    return dict(claim_ref="fictional COORD claim",s1_handover_ref="fictional S1 handover",
                base=OBSERVED["head"],actual_live_head="20261217170300",
                actual_live_head_ref="fictional live head receipt",
                migration=OLD_MIGRATION_REFERENCE,migration_reservation_ref="fictional exact reservation",
                other_reserved_migrations=["20261217170400","20261217170600","20261217170900","20261217171000"])

class Tests(unittest.TestCase):
    def test_actual_main_delta(self):
        self.assertEqual(OBSERVED["ahead"],2)
        self.assertEqual(len(OBSERVED["changed"]),15)
        self.assertEqual(len(OBSERVED["scope"]),9)
        self.assertEqual(classify(OBSERVED),"NO_LITERAL_OVERLAP_IN_OBSERVED_DELTA")
    def test_correct_view_path_and_ui_still_gated(self):
        self.assertIn(CANONICAL_VIEW,ORIGINAL_SCOPE)
        self.assertNotIn("ui-v1/Layer1RegisterView.jsx",ORIGINAL_SCOPE)
    def test_missing_blob_fails_closed(self):
        a=deepcopy(OBSERVED);a["scope"][0][2]=None
        self.assertEqual(classify(a),"PENDING_EXACT_BLOB")
    def test_same_name_modified_blob_requires_review(self):
        a=deepcopy(OBSERVED);a["scope"][0][2]="new"
        self.assertEqual(classify(a),"SCOPE_CHANGED_OWNER_REVIEW")
    def test_file_claim_overlap(self):
        a=deepcopy(OBSERVED);a["open_pr_paths"]["2269"].append(CANONICAL_VIEW)
        self.assertEqual(classify(a),"OPEN_FILE_OVERLAP_OWNER_REVIEW")
    def test_function_name_reference_requires_review(self):
        a=deepcopy(OBSERVED);a["migrations"][0]["matches"]=["svc_layer1_plan_changes"]
        self.assertEqual(classify(a),"FUNCTION_REFERENCE_OWNER_REVIEW")
    def test_unread_draft_migration_not_clear(self):
        a=deepcopy(OBSERVED);a["migrations"][0]["matches"]=None
        self.assertEqual(classify(a),"PENDING_MIGRATION_SOURCE")
    def test_old_base_not_current(self):
        a=synthetic_owner();a["base"]=OBSERVED["base"]
        self.assertEqual(current_reservation_status(OBSERVED["head"],a),"STALE_BASE_OWNER_RECONFIRM")
    def test_actual_no_claim(self):
        self.assertEqual(current_reservation_status(OBSERVED["head"],{"migration":OLD_MIGRATION_REFERENCE}),"PENDING_EXCLUSIVE_OWNER_HANDOVER")
    def test_no_live_head_from_git_merge_alone(self):
        a=synthetic_owner();a.pop("actual_live_head_ref")
        self.assertEqual(current_reservation_status(OBSERVED["head"],a),"PENDING_ACTUAL_MIGRATION_RESERVATION")
    def test_range_reference_not_exact_reservation(self):
        a=synthetic_owner();a["migration"]="202612171707xx"
        self.assertEqual(current_reservation_status(OBSERVED["head"],a),"PENDING_ACTUAL_MIGRATION_RESERVATION")
    def test_higher_live_head_makes_old_reference_stale(self):
        a=synthetic_owner();a["actual_live_head"]="20261217171000"
        self.assertEqual(current_reservation_status(OBSERVED["head"],a),"MIGRATION_ORDER_OR_COLLISION_OWNER_REVIEW")
    def test_new_reservation_collision(self):
        a=synthetic_owner();a["migration"]="20261217170900"
        self.assertEqual(current_reservation_status(OBSERVED["head"],a),"MIGRATION_ORDER_OR_COLLISION_OWNER_REVIEW")
    def test_full_synthetic_reservation_not_clearance(self):
        self.assertEqual(current_reservation_status(OBSERVED["head"],synthetic_owner()),"CURRENT_RESERVATION_EVIDENCE_ONLY")

if __name__ == "__main__":
    unittest.main(verbosity=2)
