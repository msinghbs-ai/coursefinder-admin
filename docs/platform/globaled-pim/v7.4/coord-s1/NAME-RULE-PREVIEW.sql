-- Name rule, comparison in one query. Read only. COORD-S1, 3 January 2027.
-- Put in the university's id, the address pattern of its programme pages, and your list of patterns. Every pattern runs on the whole title, ending included.
-- Pages without text: public.svc_ondemand_submit_v1(<provider>,'page_text_v1',<evidence ids>,null,'{}'::jsonb,2027,<reason>,null,null), at most 300 a job.
-- Then save: security.reader_rule_draft_save_v1('provider',<provider>,null,'all','identity_title_ignore_patterns',<list>,<reason>,'lane:<chat>') and hand in the draft number.
set transaction read only; set local statement_timeout='90s';
with par as (select '<provider uuid>'::uuid p, '<address pattern>'::text rx, '["\\s+\\|.*$"]'::jsonb v),
q as (select distinct on (a.source_url) a.id, a.source_url from pipeline.evidence_artifacts a, par where a.source_url ~ par.rx and a.source_url !~ '\.pdf' order by a.source_url, a.captured_at desc),
k as (select q.*, t.title, security.course_identity_title_key_v1(security.identity_title_strip_v1(t.title,par.v)) tk from par, q join lateral (select substring(x.output->>'text' from '^[^\n\r]{0,200}') title from pipeline.reader_job_results x where x.evidence_id=q.id and x.route='page_text_v1' order by x.recorded_at desc limit 1) t on true),
c as (select c.id, c.canonical_title ours, security.course_identity_title_key_v1(security.identity_title_strip_v1(c.canonical_title,par.v)) kk from par join catalogue.courses c on c.provider_id=par.p and c.lifecycle_status='active')
select c.id, c.ours, count(k.id) pages, string_agg(k.title||' | '||k.id::text||' | '||k.source_url, E'\n') pairs, (select count(*)-count(distinct kk) from c) names_that_became_one
from c left join k on k.tk=c.kk group by c.id, c.ours order by pages desc, c.ours;
