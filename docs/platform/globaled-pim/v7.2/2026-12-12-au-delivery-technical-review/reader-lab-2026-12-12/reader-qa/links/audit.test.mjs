import test from 'node:test';
import assert from 'node:assert/strict';
import { audit } from './audit.mjs';
import profile from './unsw-profile.mjs';
const url='https://www.unsw.edu.au/study/undergraduate/bachelor-of-arts';
const sha='a'.repeat(64);
const course={code:'001916C',title:'Bachelor of Arts',owners:1,registered:true,
  official:null,locked:false,pending:false};
const page={requested:url,final_url:url,source_url:url,content_hash:sha,page_sha:sha,
  read_sha:sha,truncated:'false',title:course.title,evidence_id:'sample',page_status:'200',
  labels:['001916C'],parsed_codes:[{code:'001916C',kind:'cricos'}],programs:['3409']};
const result=(p={},c={})=>audit([{...page,...p}],[{...course,...c}],profile)[0].status;
const cases=[
  ['single corroborated identifier is review only',{}, {},'candidate_review'],
  ['linked code',{}, {official:url},'same_link_code'],
  ['URL already linked to a different registration',{labels:['111111A'],parsed_codes:[{code:'111111A'}]}, {official:url},'link_collision'],
  ['rule ignores unrelated code kinds',{parsed_codes:[{code:'001916C',kind:'other'}]}, {},'check_code_extraction'],
  ['code parser conflict',{labels:['110660D']},{},'check_code_extraction'],
  ['title alone remains a lead',{labels:[],parsed_codes:[]},{},'title_lead_only'],
  ['conflicting title',{title:'Bachelor of Arts and Law'}, {},'title_review'],
  ['programme with multiple codes',{labels:['001916C','001919M']},{},'multiple_codes'],
  ['shared registration',{}, {owners:2},'registration_hold'],
  ['pending decision',{}, {pending:true},'governance_hold'],
  ['manual lock',{}, {locked:true},'governance_hold'],
  ['on-site redirect',{requested:url+'-old',redirect:url}, {},'redirect_review'],
  ['foreign suffix',{final_url:'https://www.unsw.edu.au.example.com/study/undergraduate/example'}, {},'outside_provider'],
  ['redirect to listing',{final_url:'https://www.unsw.edu.au/study/find-a-degree-or-course/degree-search-results'}, {},'non_course_path'],
  ['domestic query',{requested:url+'?studentType=domestic'}, {},'domestic_view'],
  ['wrong evidence address',{source_url:url+'-old'}, {},'source_mismatch'],
  ['HTTP failure',{page_status:'404'}, {},'http_refusal'],
  ['reader stale',{read_sha:'b'.repeat(64)}, {},'no_matching_read'],
  ['capture hash mismatch',{page_sha:'b'.repeat(64)}, {},'invalid_hash'],
  ['truncated',{truncated:'true'}, {},'incomplete_read']
];
for (const [name,p,c,status] of cases) test(name,()=>assert.equal(result(p,c),status));
