import {test} from 'node:test';
import assert from 'node:assert/strict';
import {review,replay} from './review.mjs';
import {readFileSync} from 'node:fs';
const x=JSON.parse(readFileSync(new URL('./review-inputs.json',import.meta.url))).checks[0];
const r={provider_id:'6f5cb7f7-7c70-4c06-970f-f368c3a786e2',course_id:x.course_id,course_code:x.code,title:x.title,
 outcome:'other_value',plan:'default',prior_ielts:0,history:0,locked:false,review:false,existing:{PTE:50},
 stored:true,reader_build:x.page_text_build,field_build:x.fields_build,field_job:x.fields_job,job_id:x.page_text_job,
 evidence_id:x.evidence_id,truncated:'false',content_hash:x.sha256,read_sha:x.sha256,status:'bound',read_status:'read',
 url:x.url,source_url:x.url,official:x.url,printed:[x.code],owners:1,registered:true,
 pgtitle:x.title+' (TEST - 2027) | Charles Darwin University',international_view:true,study_level:'graduate_certificate',
 proof:[[1,'DOMESTIC STUDENTS'],[10,'INTERNATIONAL STUDENTS'],[19,'^English tests - approved tests and minimum scores'],[20,x.header],[22,x.quote]],
 scoped:[{line:22,quote_ok:true,block:{overall:6.5,complete:false,reason:'IELTS_BLOCK_INCOMPLETE'}}],
 requirements:[{test_code:'IELTS',overall_score:6.5,component_scores:x.components}]};
test('international section retains native hold',()=>{
 assert.equal(review(r).overall,6.5);assert.equal(review(r).reason,'REVIEW_POLICY_AGREES');
 assert.equal(review(r).native_section,'IELTS_BLOCK_INCOMPLETE');assert.equal(replay([r]).review_only,true);
});
test('no fallback on conflicting policy',()=>assert.equal(review({...r,requirements:[]}).reason,'HOLD_COURSE_EXCEPTION'));
test('reject ambiguous or protected records',()=>{
 for(const m of [{read_sha:'x'},{url:'x'},{printed:[x.code,'111111B']},{international_view:false},{history:1},{locked:true},{prior_ielts:1},{review:true},{pgtitle:r.pgtitle.replace('2027','2026')},{proof:r.proof.slice(0,2)},{proof:[...r.proof,r.proof.at(-1)]},{scoped:[]},{study_level:'bachelor'}])
 assert.equal(review({...r,...m}).quote,undefined);
 assert.throws(()=>replay([r,r]));
});
