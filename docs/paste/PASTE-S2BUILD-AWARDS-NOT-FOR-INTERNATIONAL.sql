-- For the Platform Admin to paste, once S2-Acceptance has read it. Author: S2-Build, 1 Jan 2027. In place of PASTE-S2BUILD-AWARDS-CITIZENS-ONLY.sql (HOLD of 1 Jan, 10:10).
-- What: takes 16 awards off the website and Zoho that an international student cannot get, each with its true reason as S2-Acceptance read it on the award's stored page:
--       1 for citizens and permanent residents (Rowe Scientific); 15 for Aboriginal or Torres Strait Islander students (Charles Sturt 3, Monash 12; ALIA also names South Sea Islanders).
--       The other 7 of the first list stay on.
-- How:  the live step of the closed awards (s2325), one receipt each; both feeds are read after each one. All or nothing: an award that is not shown now stops everything.
-- Nothing is deleted; every award can be put back by its receipt.
do $paste$
declare
  x record; n integer := 0; e bigint;
begin
  for x in select * from (values
    ('d4225574-4d02-5682-a6e6-dc77473d3327'::uuid, 'for Australian citizens, New Zealand citizens and Australian permanent residents only'),  -- Charles Sturt University: Rowe Scientific Scholarship
    ('0be57204-2b38-59aa-a0da-7fed4f79b16f'::uuid, 'for Aboriginal, Torres Strait Islander or South Sea Islander students only'),  -- Charles Sturt University: Australian Library and Information Association Scholarship
    ('75d60285-c791-53ad-ae78-1ab48c085021'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Charles Sturt University: The Elecnor Australia - Energy Connect First Nations Scholarship
    ('c65a3186-ba33-5cab-a6ee-7e4b92e61d35'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Charles Sturt University: Western NSW Primary Health Network Scholarship
    ('1f77d1d2-1457-5eac-a210-4f368776ef73'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: BAE Systems Aust First Nations Scholarship in Engineering
    ('e8bc7091-1549-5ae2-a244-fd056aa0effa'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: Calleo Indigenous Scholarship
    ('9db12799-7fde-5b4b-a792-0c2e16782f0c'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: Colin and Eleanor Bourke Indigenous Postgraduate Scholarship
    ('59723d87-dafa-59e1-ac3a-16a41bb9fa1b'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: Commonwealth Indigenous Access Scholarship
    ('b184898b-119a-5a9a-a31d-90a5e41ae27a'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: Commonwealth Indigenous Relocation Scholarship
    ('c3b517d9-055c-594b-af61-957d994c14dd'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: Gama-gji Indigenous Masters Scholarship
    ('c81c9e6e-0686-5bde-a478-4a37fd04cf46'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: HMC Capital Indigenous Leaders Scholarship
    ('ba9031a5-c5fe-58ac-a28b-a0e1bb4ccbfc'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: Information Technology Indigenous Study Support Scholarship
    ('ce92446e-236a-5538-ad99-2bb0ea15ff86'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: John Renison Indigenous Support Scholarship
    ('49a3cab7-9fd5-5558-a15e-1c01c38842e2'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: MADA Indigenous Undergraduate Scholarship
    ('df8c57c5-435e-5a0d-a55f-eb833cd95201'::uuid, 'for Aboriginal or Torres Strait Islander students only'),  -- Monash University: Mediserve Indigenous Nursing Scholarship
    ('a712a30e-669a-5414-a3bc-c0515354a54e'::uuid, 'for Aboriginal or Torres Strait Islander students only')   -- Monash University: Monash Business School Indigenous Study Support Scholarship
  ) v(id, why) loop
    if not exists (select 1 from scholarship.scholarships s where s.id = x.id and s.publication_status = 'published') then raise exception '% is not shown now; nothing is changed', x.id; end if;
    e := security.scholarship_round_change_v1(x.id, 'scholarship_not_for_international', jsonb_build_object('publication_status', 'withdrawn'), x.why,
           jsonb_build_object('approved_ref', 'PA-2027-01-01-AWARDS-NOT-FOR-INTERNATIONAL', 'acceptance_ref', 'S2-Acceptance 1 Jan 2027 10:10 section 2'));
    perform security.scholarship_feeds_agree_v1(x.id, false);
    n := n + 1;
  end loop;
  if n <> 16 then raise exception 'only % done; nothing is changed', n; end if;
end $paste$;

-- Read back: 16 receipts, each award withdrawn
select e.id receipt, e.detail->>'name' award, e.detail->>'reason' why, s.publication_status from pipeline.admin_control_events e join scholarship.scholarships s on s.id::text = e.target
 where e.area = 'scholarships' and e.action = 'scholarship_not_for_international' order by e.id;

-- The way back (any of them, by receipt):
-- select security.scholarship_round_put_back_v1(array[<receipt ids>]::bigint[], 'reason in a few words', 'Platform Admin');
