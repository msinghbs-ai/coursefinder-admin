-- DO NOT PASTE. HOLD by S2-Acceptance, 1 Jan 2027 10:10: 7 of these 23 stay on, and the reason given is wrong for 15. Use PASTE-S2BUILD-AWARDS-NOT-FOR-INTERNATIONAL.sql.
do $stop$ begin raise exception 'held: use PASTE-S2BUILD-AWARDS-NOT-FOR-INTERNATIONAL.sql'; end $stop$;
-- For the Platform Admin to paste, only after S2-Acceptance has read each award and struck out any that stays. COORD-S1 release 668 section 6. Author: S2-Build, 1 Jan 2027.
-- What: takes awards off the website and Zoho whose own page limits them to citizens and permanent residents and does not mention international students.
--       23 awards as listed (Charles Sturt 10, Monash 13). More than 20, so it needs the Platform Admin's own yes; pasting it is that yes.
-- How:  the live step of the closed awards (s2325), one receipt each; both feeds are read after each one. All or nothing: any award that no longer fails the check stops everything.
-- Nothing is deleted. Tried on 1 Jan 2027 on two of them (one a university), taken off, put back and rolled back.
do $paste$
declare
  v uuid; n integer := 0; e bigint;
  c_ids constant uuid[] := array[
    '0be57204-2b38-59aa-a0da-7fed4f79b16f',  -- Charles Sturt University: Australian Library and Information Association Scholarship
    'e64beb5f-94af-58db-ac66-b3e4df5a02df',  -- Charles Sturt University: Colgate Accommodation Scholarship
    'c8b0fe4d-72dd-501f-ae67-6ea9166e5b38',  -- Charles Sturt University: Lam Medical Scholarship
    '0966e770-45f0-5358-a74e-fbe57df9d49b',  -- Charles Sturt University: Orange City Council Scholarship
    '47cccca4-7a95-5877-a47c-ab09a3a647f2',  -- Charles Sturt University: Percy Allan Foundation Accommodation Scholarship
    'be1c7aa6-0683-52e2-ab10-c8c73c909ebb',  -- Charles Sturt University: Rotary Club of Yenda, Dick and Lavelle Wallace Memorial Scholarship
    'd4225574-4d02-5682-a6e6-dc77473d3327',  -- Charles Sturt University: Rowe Scientific Scholarship
    '385d2b2e-9f16-5fcd-aeb6-c38c08ce5cbb',  -- Charles Sturt University: St Martins College Richard Johnson 1st Year Scholarship
    '75d60285-c791-53ad-ae78-1ab48c085021',  -- Charles Sturt University: The Elecnor Australia - Energy Connect First Nations Scholarship
    'c65a3186-ba33-5cab-a6ee-7e4b92e61d35',  -- Charles Sturt University: Western NSW Primary Health Network Scholarship
    'ab47af5d-5603-5dcb-a8a7-c912dc14ec91',  -- Monash University: Achieving Potential Care Leaver Scholarship
    '1f77d1d2-1457-5eac-a210-4f368776ef73',  -- Monash University: BAE Systems Aust First Nations Scholarship in Engineering
    'e8bc7091-1549-5ae2-a244-fd056aa0effa',  -- Monash University: Calleo Indigenous Scholarship
    '9db12799-7fde-5b4b-a792-0c2e16782f0c',  -- Monash University: Colin and Eleanor Bourke Indigenous Postgraduate Scholarship
    '59723d87-dafa-59e1-ac3a-16a41bb9fa1b',  -- Monash University: Commonwealth Indigenous Access Scholarship
    'b184898b-119a-5a9a-a31d-90a5e41ae27a',  -- Monash University: Commonwealth Indigenous Relocation Scholarship
    'c3b517d9-055c-594b-af61-957d994c14dd',  -- Monash University: Gama-gji Indigenous Masters Scholarship
    'c81c9e6e-0686-5bde-a478-4a37fd04cf46',  -- Monash University: HMC Capital Indigenous Leaders Scholarship
    'ba9031a5-c5fe-58ac-a28b-a0e1bb4ccbfc',  -- Monash University: Information Technology Indigenous Study Support Scholarship
    'ce92446e-236a-5538-ad99-2bb0ea15ff86',  -- Monash University: John Renison Indigenous Support Scholarship
    '49a3cab7-9fd5-5558-a15e-1c01c38842e2',  -- Monash University: MADA Indigenous Undergraduate Scholarship
    'df8c57c5-435e-5a0d-a55f-eb833cd95201',  -- Monash University: Mediserve Indigenous Nursing Scholarship
    'a712a30e-669a-5414-a3bc-c0515354a54e'   -- Monash University: Monash Business School Indigenous Study Support Scholarship
  ]::uuid[];
begin
  foreach v in array c_ids loop
    if not exists (select 1 from scholarship.scholarships s where s.id = v and s.publication_status = 'published') then raise exception '% is not shown now; nothing is changed', v; end if;
    if not exists (select 1 from security.scholarship_publishability_for_v1(array[v]) f where 'provider page limits it to citizens and residents' = any (f.missing)) then
      raise exception '% no longer fails the check; nothing is changed', v; end if;
    e := security.scholarship_round_change_v1(v, 'scholarship_not_for_international', jsonb_build_object('publication_status', 'withdrawn'),
           'its own page limits it to citizens and permanent residents', jsonb_build_object('approved_ref', 'PA-2027-01-01-AWARDS-CITIZENS-ONLY'));
    perform security.scholarship_feeds_agree_v1(v, false);
    n := n + 1;
  end loop;
  if n <> cardinality(c_ids) then raise exception 'only % done; nothing is changed', n; end if;
end $paste$;

-- Read back: one receipt an award
select e.id receipt, e.detail->>'name' award, s.publication_status from pipeline.admin_control_events e join scholarship.scholarships s on s.id::text = e.target
 where e.area = 'scholarships' and e.action = 'scholarship_not_for_international' order by e.id;

-- The way back (any of them, by receipt):
-- select security.scholarship_round_put_back_v1(array[<receipt ids>]::bigint[], 'reason in a few words', 'Platform Admin');
