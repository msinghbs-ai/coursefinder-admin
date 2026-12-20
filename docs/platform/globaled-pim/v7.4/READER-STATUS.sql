-- Reader status per AU university: is the fees and intakes reader switched on, and was it checked on the current reader build? Read only.
-- Lists only universities where fees or intakes is "not switched on" or "older build". Also counts mapping versions that are neither active nor retired.
with au as (select unnest(array['de2201a1-69ee-40ff-b6aa-0e54e535e6c0','cb666a5e-3874-45b9-9e77-588cd9f750ab','030992c3-72c6-452d-8a3b-10ceb0fd77f2','ac672bf2-086b-4d9f-8aa6-6f3057f58a51','ba4385a8-3d29-49ed-a779-ba30cb4b469f','e47a940d-186f-4a17-bb22-2b794b73248c','11e427cd-da7a-4f6f-b18a-99426b4d3b25','95a1f220-4617-4ea1-81e5-b50debd72404','fd815678-46ec-49f1-bcc4-ac9b5880d76c','739948f6-6338-4ee9-8d0c-a8c8e953c29d','f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6','6f5cb7f7-7c70-4c06-970f-f368c3a786e2','f34fae5e-b5b9-4c82-a6ca-44bf0803020e','982fb12f-41ed-4358-9d1b-d7422b3089dd','c5c5d225-3d4c-4e41-8275-78eddd261073','fac03540-a412-4c76-a5ab-cd338d7760db','c537423d-028a-4b06-b135-003f2c6c393d','9cc8ef21-52ec-4c18-849a-598ba1072459','0a42da16-8df1-4439-a929-4dfdd04b6d83','36086f5e-9fe0-4878-aa40-1897a7d8cb24','fe6af182-f5ca-4a3c-bfb4-b0773ff1b113','4f86e09a-557c-4544-a0a3-3eb5dc8468a9','188103a5-1aba-4f99-bd3e-0416659086d3','543b87b8-f0dd-4bc7-80d6-76252cfaabec','a2a42020-d3ed-495d-8bb6-7418253260af','fbe38fea-5f2c-4946-9097-1de27ea0940f','ec5e44d4-33c9-4d0f-89b1-02fce066d591','2c4f515c-c146-4e90-ba8a-294130aa1f40','8e1adb6c-e069-43db-9584-bd054255e702','141c895b-9fd5-4c10-9427-bf457593de37','f30cd2cd-01fc-458e-a061-b7aa5faa8a00','349da14b-66b1-4c57-9dfd-6f9c36412432','de6d32b0-f91b-4dd0-a3da-a542f1aba5f2','1822b40a-8b13-44dc-8c37-106ae31bb447','dce54a01-39c1-4bdf-877d-b67da3afc81e','e55396d2-869a-46ef-9d17-841c7eab1313','68022bdf-43e8-44b3-ac14-e9eed9f71e83','9109fe0c-9f44-4e2d-a136-eb00dec24701','fec52f92-a8a3-4de8-a862-06f355e4e2f7','0e1532b8-de30-4761-87fe-460684608633','f4ed3151-b81e-46d9-8a6c-d7e302ab63ae','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2','551383f9-7732-4588-a843-dd2b97c13f6f','719403bc-6957-4d21-af69-2b3b102df578','9d22a19e-c3f7-4012-b738-17bc0b481e7f','42ea5eb7-d243-4e4d-a780-22858a090377','62e61a02-9fcb-4c5e-bb11-1c43bed6eee6','22657140-1cb0-4fa7-91df-90518ea8b35b','4d6daad6-d58d-43b3-ad22-9a5571aa4048','58238b5c-07df-4140-b90f-0280f925f0c7','bac82321-ded7-4e10-a71d-b18f3ae4d1c7','0f5373c8-d724-4303-9267-739530a5ce53','1719c3ba-1ddf-483e-935e-c750124ba99c']::uuid[]) id),
b as (select s.value #>> '{}' build from pipeline.platform_toolset_settings s where s.toolset_key = 'pipeline' and s.key = 'cycle.intended_reader_build'),
st as (select au.id, m.module, (select s.active_version from pipeline.mapping_module_state s where s.provider_id = au.id and s.module = m.module) av
         from au cross join (values ('fees'), ('intakes')) m(module)),
st2 as (select st.*, case
          when av is null then 'not switched on'
          when (select x.qualification->>'reader_build' from pipeline.uni_adapter_mapping_versions x where x.provider_id = st.id and x.version = st.av) = (select build from b)
            or exists (select 1 from pipeline.mapping_module_qualifications q, b where q.provider_id = st.id and q.version = st.av and q.module = st.module
                        and q.reader_build = b.build and coalesce((q.result->>'passed')::boolean, false)) then 'current'
          else 'older build' end s from st)
select p.canonical_name university, p.id provider_id,
       (select count(*) from catalogue.courses c where c.provider_id = p.id and c.lifecycle_status = 'active') courses,
       max(case when module = 'fees' then s end) fees, max(case when module = 'fees' then av end) fees_active_version,
       max(case when module = 'intakes' then s end) intakes, max(case when module = 'intakes' then av end) intakes_active_version,
       (select count(*) from pipeline.uni_adapter_mapping_versions x where x.provider_id = p.id and x.state not in ('retired', 'active')) old_versions_not_retired
  from st2 join catalogue.providers p on p.id = st2.id
 group by p.id, p.canonical_name
having max(case when module = 'fees' then s end) <> 'current' or max(case when module = 'intakes' then s end) <> 'current'
 order by 3 desc;
