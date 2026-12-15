#!/bin/bash
# Proves live-read-request.sql on the throw-away database: its LISTED set must equal what public.portal_course_scholarships_v1 returns, course by course.
# usage: live-read-selftest.sh <pilot-checkout>   (after run-db.sh and link-year-tests.sql)
set -e; H="$(cd "$(dirname "$0")" && pwd)"; Q="psql -h /tmp -p 54377 -U pgsch -d sch -v ON_ERROR_STOP=1 -q"
python3 -I - "$1" "$H" > /tmp/lr.sql <<'P'
import re,sys
B=open(sys.argv[1]+'/supabase/live-capture/baseline/schema.sql').read(); S=open(sys.argv[2]+'/live-read-request.sql').read(); M=open(sys.argv[2]+'/marks-read-request.sql').read()
print('set client_min_messages = warning;')
for a,n in (('pipeline','scholarship_publication_holds'),('scholarship','criteria')):
    t=re.search(r'CREATE TABLE IF NOT EXISTS "%s"\."%s" \(.*?\n\);'%(a,n),B,re.S).group(0); print(re.sub(r'"extensions"\."gen_random_uuid"','"gen_random_uuid"',t))
print("update catalogue.courses c set course_code = 'T'||lpad(x.n::text,6,'0') from (select id, row_number() over (order by canonical_title) n from catalogue.courses) x where x.id=c.id;")
print("update scholarship.scholarships set source_url='https://www.example.edu.au/stories/x' where name='No Year Award';")
k="(select course_code, provider_id from catalogue.courses)"
s=re.sub(r"with k\(code, provider_id\) as \(values.*?\n\), clock", "with k(code, provider_id) as "+k+", clock", S, flags=re.S)
print('create table lr as '+s.rstrip().rstrip(';')+';')
print(r"\pset format csv")
print("""select 'every course: LISTED equals the Portal list' as test, case when bool_and(p.names = l.names) then 'PASS' else 'FAIL' end as result, count(*) as courses, sum(cardinality(p.names)) as awards_listed
 from lr cross join lateral (select coalesce(array_agg(x->>'name' order by x->>'name'),'{}') names from jsonb_array_elements(public.portal_course_scholarships_v1(lr.course_id)->'items') x) p
 cross join lateral (select coalesce(array_agg(a->>'award' order by a->>'award'),'{}') names from jsonb_array_elements(lr.awards) a where a->>'outcome'='LISTED') l;""")
print("""select w.award, w.course, w.expected, a->>'outcome'||coalesce(' '||nullif(a->>'flags','[]'),'') as actual, case when a->>'outcome'||coalesce(' '||nullif(a->>'flags','[]'),'') = w.expected then 'PASS' else 'FAIL' end as result from (values
 ('Example International Scholarship Flagship','Master of Nursing','HIDDEN_ONE_YEAR_BACK'),('Y pair','Master of Later Intake','HIDDEN_SECOND_YEAR'),('Y range','Master of Nursing','HIDDEN_SECOND_YEAR'),
 ('Example International Scholarship','Master of Nursing','NO_LINK_SYSTEM_NONE'),('International Scholarship','Master of Nursing','NO_LINK_SCOPE_PROVED'),('Example PhD Scholarship in Medicine','Master of Nursing','LISTED ["RESEARCH_ONLY"]'),
 ('Honours Scholarship','Master of Nursing','LISTED ["LEVEL_NOT_IN_SENTENCE"]'),('No Year Award','Master of Nursing','LISTED ["ARTICLE"]'),('Y next','Master of Nursing','LISTED')) w(award,course,expected)
 join catalogue.courses c on c.canonical_title=w.course join lr on lr.course_id=c.id left join lateral (select a from jsonb_array_elements(lr.awards) a where a->>'award'=w.award limit 1) z on true;""")
print("update catalogue.providers set canonical_name='Victoria University'; insert into scholarship.criteria(scholarship_id,criterion_type,value_text,value_number,human_text) select id,'academic_minimum','WAM',65,'maintain 65' from scholarship.scholarships where name='Y next';")
print("select 'marks request returns the stored sentence' as test, case when count(*)=1 and min(stored_quote)='maintain 65' then 'PASS' else 'FAIL' end as result from ("+M.rstrip().rstrip(';')+") q;")
P
$Q -f /tmp/lr.sql
