-- Independent diagnostic only, no admissions. All SQL is read-only. Replace the VALUES scope with current preflight results before any later trial.
with focus(course_id,evidence_id,sha,prep) as (values ('02b43391-f687-4c93-95fc-e86448a340e1'::uuid,'1a25d043-a4d2-48cd-9834-dda364ef3557'::uuid,'ab74bcab3429eede995c7e5cabf9ec8d7e0b079331428b72cdf4905d3bdd158d','2026-12-10 23:45:43.452281+00'::timestamptz),
('06609e49-67d9-41ec-9933-31efba73421c'::uuid,'eec1cbfb-fac7-4cbd-8896-a9841bde9c77'::uuid,'78839bbac4805f994d5d38bfeb4c2b142011b77122970d61d9c2d4b1b28cc5e1','2026-12-10 23:49:48.210664+00'::timestamptz),
('082906fd-9a87-4880-b137-1d4dd3da885a'::uuid,'2b8c5656-cc59-4bb2-bff9-38f712e2de34'::uuid,'a53487527da4af56ed93e416344790206c35d5ce459a2674f25f0c0de390aa72','2026-12-10 23:46:07.153861+00'::timestamptz),
('0a563639-77aa-45a1-937c-1aaee3248dd9'::uuid,'18782a4e-4657-4a1a-9807-bc95615d55d9'::uuid,'da75d8f5767c7a17a53b9187f1d225cffedab8e0b71ad7f2e9a2fa99bf037b2a','2026-12-10 23:45:35.905287+00'::timestamptz),
('0f554e10-d9ed-4fea-88c8-db4009bca51b'::uuid,'d4c7c748-d8a7-45f8-a4b7-67db16527e57'::uuid,'1349826b238225c507414313b45709fec31d851ce6448348cb62f915e1976b84','2026-12-10 23:49:15.689288+00'::timestamptz),
('17046ed0-11ac-486b-91d8-4103fce1102b'::uuid,'43940ab4-b53b-447f-8c1c-afa72243d730'::uuid,'e108bb137a733acc32b669e34f7d24a6b7efa236d46046035edf4f51450e5bd3','2026-12-06 08:10:22.864308+00'::timestamptz),
('189fe625-4e31-4423-b1a4-5c4a694dc077'::uuid,'59499c7d-17e9-42ac-a901-43ab08ba9333'::uuid,'7c20ea7ca492120afdde57cea52c43e2e8e26bca2ed1241a5a51d7d8f9a0a71d','2026-12-10 23:47:01.657308+00'::timestamptz),
('18f647f7-7d37-4689-95d6-b5fe61401adf'::uuid,'cac158ee-c639-41ae-a2c5-5fc3c16cb8da'::uuid,'a2cd6bd8b3740925d942d8b52a0d068297e9aa415b99c6d6579e5d956f66628a','2026-12-10 23:49:06.511008+00'::timestamptz),
('19a02c0e-2042-45d8-9d7d-ec5f4b35a5b0'::uuid,'77b4aff0-b8c1-4f94-ac0d-7b376aba5987'::uuid,'b18b7db6f8708f1c4d73e32326d829bc80b6093a6967b3646c26d4db18c90e71','2026-12-10 23:47:43.914188+00'::timestamptz),
('1a519635-fd48-4539-be8c-de31b75b5133'::uuid,'37d0ed44-f241-4a28-98e0-03aa8f79adf9'::uuid,'ba2f6213f100511baa06c33d32016b0a6c247594ce3f05c2c8be5fc05e989210','2026-12-10 23:46:20.280299+00'::timestamptz),
('20c942f4-96ad-47dc-9d6d-99f4e836d301'::uuid,'1a108287-7e6d-4294-9dbe-769e13a931b5'::uuid,'814b7e45afebaffb10929235b11cb65d24cd425476a3ef3183460b82b6be707d','2026-12-10 23:45:42.512011+00'::timestamptz),
('23fbf59f-6352-4bdb-a80a-115301e10e3d'::uuid,'7e3afb15-5c2b-4ac8-b828-9921e1aa1eff'::uuid,'015b4763d2612fe83eaac53f116802b46fd440cd83bb14da41fbc30fc2a56b3b','2026-12-10 23:47:51.001051+00'::timestamptz),
('2bc98808-548a-4c6d-b3b6-d2343a237afe'::uuid,'c246c933-3971-4ef0-be10-c036a489ccad'::uuid,'7f67ff8738ddb779b960c3ce20337ed32ba575952ed3a616e273ddf33b06cf6e','2026-12-10 23:48:52.367292+00'::timestamptz),
('2e452606-f51c-40b4-819a-734afcd92c38'::uuid,'3220e4fc-eb8f-423c-b747-bc93229b6e6a'::uuid,'6c7a181b44f5164ce9211f02b92ed9dd16931374532972f9608f75ede6a79268','2026-12-10 23:46:13.265051+00'::timestamptz),
('32720ec2-4e5a-4941-ad0c-08fbf8902d3f'::uuid,'726aa85c-3d5a-41c7-91c7-77da4da78af3'::uuid,'4e472b28e90806114f3f874f40dcda8ca019ea6cadd708fb222a2d9311778a43','2026-12-10 23:47:35.916286+00'::timestamptz),
('32c4fd4b-3d0b-4427-9dce-bf352bb39344'::uuid,'5413fead-8059-4ac1-8440-7eb6ea8e90aa'::uuid,'f1a75b924baf04afed473af7db5162b5ec5f0e99f3bbfb502c5a777abb8b17f3','2026-12-10 23:46:55.202912+00'::timestamptz),
('369b0bdd-8986-41d2-a528-136bbb4fa1c7'::uuid,'9da84f45-1e83-430b-be39-e5aa1290eefb'::uuid,'f7f8b4b22c15db70d943355e8944ac9d2f1e54816a9719bb4ff7f6afccb46f26','2026-12-10 23:48:21.826289+00'::timestamptz),
('3a029012-34cc-4d72-8965-a23a6e29f672'::uuid,'e773d96d-4d3d-4559-beef-e64aa08e9fad'::uuid,'a97b613fb4cac3b4926b8449555ac368bd5e5110675096b1bb70ea9f365d9ccc','2026-12-10 23:49:37.991285+00'::timestamptz),
('3a119f9e-bd5d-43be-a17e-f843d37caca1'::uuid,'30d413d5-4029-4e6d-b552-d88fb9f76590'::uuid,'d4e064f8f026cefcfb7b16290730a623b219298609cd968c1a29e57cb3deed98','2026-12-10 23:46:11.607332+00'::timestamptz),
('3a4487e5-023f-4164-8a3d-7111ebb81049'::uuid,'b81bdd91-3c61-4768-9714-742f2c309976'::uuid,'c9c960bc0df323fb9e12b35210b8f76866d8faff0b27f67611cb942cd865fb68','2026-12-10 23:48:41.406275+00'::timestamptz),
('44c4be70-4097-4c43-99c6-389ad2d088eb'::uuid,'0d8f58d8-b6cb-4a90-a15f-685ce054b77c'::uuid,'f789dbea48cce9e34cd32faa5177d6625976ecb1e4d865f04b08fff7e8398262','2026-12-06 08:09:42.368204+00'::timestamptz),
('46ec57de-0b6a-4e27-86a7-e0656158dd41'::uuid,'64781d20-f511-4e4d-8c48-317175db94ac'::uuid,'6f8a45db457a6f78528f3224b836f56cec49730db34f265ee58427855291c027','2026-12-10 23:47:23.057284+00'::timestamptz),
('4903eba6-5ccb-4e8a-bfb4-97c979974d08'::uuid,'e0319465-9e7c-4a29-92c3-ed47d5ad6547'::uuid,'1127f282028812c14c592f0a10348a0ef32c4f4caf64a0d01e1fdd2506ffd4c9','2026-12-06 08:12:02.040456+00'::timestamptz),
('4a8d5965-07f6-4fed-8ab5-63071c362291'::uuid,'d5fd14dd-a48e-47f7-bbd6-ba088e55fbb6'::uuid,'519c82caefc75f6079678f9bc9ae550216e109b314fcaaf2c91914e5df26f7a5','2026-12-10 23:49:16.554719+00'::timestamptz),
('4deae9c5-b7dd-47be-b7ef-e22dc1f968d6'::uuid,'32fbaa21-a602-44ad-b79c-a61d84f4fef5'::uuid,'d64d5897f22d0b300c91bfa29341bb2c2e4354fbf555b5c2dd53f9aff68b6d29','2026-12-10 23:46:16.436288+00'::timestamptz),
('4e40204c-4066-41ed-a421-798ac54f669a'::uuid,'443e6671-4a2f-4f54-af5a-4a2c8a3daa51'::uuid,'2a37fb7f1beff07bc7c93b5d7ee8fdbf0c70e0cc665ffb1dbd01e6fadf22c82d','2026-12-10 23:46:31.571522+00'::timestamptz),
('4f400e89-2b47-4a8d-878f-ba6d504f78b0'::uuid,'4cfcc35b-d405-4729-96b4-211baa5036ff'::uuid,'783c14499dbf7d41d733a0ff7c18f48bac0fe23acc47cf2a254bb73a25bc25f2','2026-12-10 23:46:44.831694+00'::timestamptz),
('4fed8f80-2f24-4a26-abbc-42df228700be'::uuid,'cbaddc4b-1880-416d-8a69-70f844b52606'::uuid,'cf4ab22c9f712d7d314a0d2349e783f88fd765b6f5809fd3ab1698726e35c232','2026-12-10 23:49:07.360293+00'::timestamptz),
('51c76ffe-29cc-479c-9126-7055c1df4941'::uuid,'b0ecc476-f052-4c17-afb9-9849c310c064'::uuid,'cefca0dbde76d8d27c4212986a98405c8d627e6ec08205289c750951d0746d19','2026-12-10 23:48:35.430104+00'::timestamptz),
('5251e61e-a749-4ba3-9d08-f44b983a2401'::uuid,'b9c95655-232a-4fff-9210-cacafb433562'::uuid,'22f7153a23860ccaa2c42237bc6a8cc1e03170ed882d4826ad494de309ec9df0','2026-12-10 23:48:44.773826+00'::timestamptz),
('53591f42-e5bd-475c-8c49-c0d0fde30807'::uuid,'0f4a891f-4616-454b-8296-c6b4e8f4ab35'::uuid,'5061d9d5624eedcfbb0f41fdcaeb4f0e47d3b0a202f3f8ec87ad76e42df7a403','2026-12-10 23:45:22.303291+00'::timestamptz),
('568ebbe5-546c-40cc-8b60-c1d652edf88c'::uuid,'c30b4137-b7d3-4b0b-8727-53b8bd61a4c6'::uuid,'e35345f0c8ea26232b1d26680942dca2c46465560a2310fa0616e79208b726af','2026-12-10 23:48:53.064798+00'::timestamptz),
('5692f74c-917a-4b37-95ae-585e4436879e'::uuid,'1d41e4a7-e3f4-4b11-a785-a5c71d32e4c6'::uuid,'e2ff23ed5aec7a787c898131cc0aae87d9afb5851b0b3cd39de2770104cc305d','2026-12-10 23:45:46.83313+00'::timestamptz),
('58bd55cf-9400-4b80-a356-c3f5bceffe43'::uuid,'63d9badc-e663-42fc-be36-8767c90d7e9c'::uuid,'2d4b1f3ab4c128b6c067090e003839e51b69065bf1c05276ce33c45a0d449d0e','2026-12-10 23:47:21.429827+00'::timestamptz),
('5b6c2427-70a3-4100-8d95-bd235d6df3a0'::uuid,'c1e26e50-55f2-42c3-8da6-7ed72b558ae8'::uuid,'84bd0f30ccc16105a2f337c5260f673c1892926c7c6ec6069650bff3b2d09302','2026-12-10 23:48:50.963165+00'::timestamptz),
('5cda67b9-936e-4335-a648-bd17b8549324'::uuid,'c3b4ca45-2bb7-4c41-aa69-db4fe3ea1b3f'::uuid,'5b2c0aacf1d919f73474b295e9d579b7d926e863683c069806108be05a312258','2026-12-10 23:48:55.682287+00'::timestamptz),
('5d4635b2-d41a-4b21-8e84-f0ad5dfe8e0c'::uuid,'28e96420-c3f8-4b9d-a840-a3438fcbfc1f'::uuid,'6e1c298a01dddbbe7d08698b2e5c3eaf09efb4b03a02d131ae8d4249b59cea4a','2026-12-10 23:46:01.327263+00'::timestamptz),
('5e0eb887-64af-4dc5-bb17-a7365d6b34f0'::uuid,'5b282fed-27bd-4d2f-873a-1cb199d11052'::uuid,'6c0ab183f16ce05e616e16d199d4d1bcd90bbe9096cc113a82070704cc89fffd','2026-12-06 08:10:41.400317+00'::timestamptz),
('5f3ce7c8-6b0c-4111-b2f2-49c4c58392d6'::uuid,'1cc0fb26-00d7-4efa-aea2-f7f766360f1f'::uuid,'f71131c3203cb945b0ad882f697b15f111d5cb6f8fc78fd6b637383c487ce691','2026-12-10 23:45:45.512432+00'::timestamptz),
('606b5aa5-db37-44c0-9538-7ed890e15e66'::uuid,'eb3a8f9c-842a-4cbb-a851-b115cd57ea45'::uuid,'aac7c5357ece0f838f1546308cb4e05beb74e19d92e2d29654f019ba77d0a311','2026-12-10 23:49:41.801531+00'::timestamptz),
('62476958-9406-4e17-95f8-e0acb32ab5f3'::uuid,'761a4409-d173-4d89-bc6c-343fb91ecbad'::uuid,'0d8c7dab8ce381be2dd9f647acd7d227b80c5b5a238f21aebafa0915f584119f','2026-12-06 08:11:06.903185+00'::timestamptz),
('6b7298fd-e5b4-47db-9cd0-7974c2323a32'::uuid,'e14fdcd7-5b5b-413f-bc6b-8c3e5c62964f'::uuid,'035e70c87c308c5dbdc3394870dda342d176b1a6c1a7758c3250ea8536dfa262','2026-12-06 08:12:04.269454+00'::timestamptz),
('6c3167f1-879a-499b-85b0-b1c3dbce5e6f'::uuid,'0c6101a4-370e-46dd-bb24-ba7c0c4dc71c'::uuid,'cac787414f197d9c8a912d369785c339505f6b16f37d40a9e2ec68d29f35afe7','2026-12-10 23:45:19.748294+00'::timestamptz),
('6d803bc7-c816-4a43-8096-d8908c9f5758'::uuid,'504e6ce5-df7f-4a14-bd19-b2d89b438c54'::uuid,'1efcb796a363468355a7f08dae055cd985544c910e9daabcdfea4c64dfe15024','2026-12-10 23:46:50.101148+00'::timestamptz),
('6f01982a-a711-4417-8bb3-97427e38c0f5'::uuid,'012404c2-95ac-47b8-94f2-e4afdeee4b09'::uuid,'7ee47c4a4f8ee31c97b405ac6e6d813834c9b62a99b8855d3c08c5feee2a85ea','2026-12-10 23:45:09.484147+00'::timestamptz),
('745d837b-5894-4601-8b81-94329f24bd93'::uuid,'34958b67-08af-4632-8d50-81b17cea4b72'::uuid,'adeacd775d93aeffc3ac49a62008585d524ec26e11ca933d0be89d5a65ce3e51','2026-12-10 23:46:18.72381+00'::timestamptz),
('74bfae52-e951-440a-88a7-4694d7ec57f6'::uuid,'2b0b7b58-49fd-48ac-8abb-ba0e4639a784'::uuid,'dbe5946abd7110a87eeeb3693e024caa7acac15da70a740c5563d7effff9d887','2026-12-06 08:10:14.9243+00'::timestamptz),
('7f7cface-8f1a-46d3-8a63-fd97cd48b6ed'::uuid,'b0957d6b-c996-4028-9ede-88fe1467ade7'::uuid,'1d87782e85703432711ef1fc09a5a09955305d9a41c3b04fc2748a71cbc9bf29','2026-12-10 23:48:33.978293+00'::timestamptz),
('8f2b8933-c1d3-4376-b0c8-2305032a6729'::uuid,'197e61d2-eb82-45f7-9fa6-b1cffbe3f5d8'::uuid,'6828c8c4fdcb7d5596ab7c841c8246f207f8c088392e3c29679db858c9b7a592','2026-12-06 08:09:56.473854+00'::timestamptz),
('a4e78f47-c46f-4b94-b8b7-04276864368d'::uuid,'4a302831-039e-4d3b-830b-d4e4cf9d0e37'::uuid,'249e7efd1934cc394f2b0a4119497a349d0942aadac8318b26f308f502736902','2026-12-06 08:10:28.894297+00'::timestamptz),
('ac11eee4-f569-447f-9a9f-3b55536ed4dc'::uuid,'ef97797d-8c52-426f-ba21-36f26474157e'::uuid,'5816c323ee342c365735c2729b496092a09f98257d2230367783b68896cddedd','2026-12-06 08:12:15.447287+00'::timestamptz),
('bf8ac6fc-f2a2-41cd-929c-f64f3bea1413'::uuid,'ae1d7534-62a2-4779-8d5b-925cbf4395fe'::uuid,'455c18e5fccde10c9d86e6c30b462a8a907c5b0138f6178d17853e8453e41b5a','2026-12-06 08:11:35.04362+00'::timestamptz),
('c18349e9-b997-4c85-98b4-c5cf427ee8f8'::uuid,'78004062-1436-467b-814a-79cd698b7b30'::uuid,'77045c06a93fb46bd805d408446f6d18a8817364c313c4fd1a5f54464b4ee597','2026-12-06 08:11:09.498291+00'::timestamptz),
('c257fc43-eaf0-4bfe-a7e9-bccf3d82a74c'::uuid,'688f4ebe-34ef-40d2-bcc8-8362eea09a3a'::uuid,'4d8c472ea41917e36a55220703806a7e882504ed6216464a0c9781e33e87755d','2026-12-11 08:49:07.831312+00'::timestamptz),
('c3e17032-73f8-4155-98ca-84ad9afc8ab3'::uuid,'b30d35f0-c3c1-47fc-91f0-8c6426ca12f6'::uuid,'d6834b50a37ca263f96d4ecfbc34e6deaa7eb5b6306bb2cedef19d08aca49491','2026-12-06 08:11:37.919303+00'::timestamptz),
('c454582d-1d41-42ba-99e5-4ea7606d7a85'::uuid,'5fa5d0a5-dec3-4407-a5cd-60c818ac5fa2'::uuid,'3cea9b5116e8ddd932bb1428094d3d0d4b87258b846eb761c0e8b17db97603c0','2026-12-06 08:10:48.348136+00'::timestamptz),
('d12ce8ce-47d1-4e2b-932e-3e43b941e61e'::uuid,'fd441200-fa96-461a-a34a-0a4f84eaad49'::uuid,'37ba3e24f82bbb9d017c1bff408db3fbba0485ccece9873fa61f558cea436722','2026-12-06 08:12:31.13314+00'::timestamptz),
('d35770c8-5689-426a-98aa-491de26f0917'::uuid,'8109c765-57d4-4598-8a2b-2eae880d67d3'::uuid,'4fc61e076abc36a53634f844ac3e7309fcc7575a9615cc9f8cd80b029293c0c6','2026-12-10 23:47:52.422688+00'::timestamptz),
('d8fe343d-0d9c-4145-a8d2-bb76bcb00c8b'::uuid,'050dd2a5-ce83-4e8d-a2fd-8c636ca45b07'::uuid,'b3c0ca6e614880b095b766b3320e42bdbe8c5c9c9c7cb493f2c961cccb7f88f2','2026-12-06 08:09:38.177646+00'::timestamptz),
('de06de0f-4984-4e15-93bc-dbc99a83e576'::uuid,'12963a5b-e93d-4671-a4f2-314b10daffa0'::uuid,'c8ad95c0c08f18a56e86baa3340b37c85278f13eb999f76d3b2b5bbd5e7d627e','2026-12-10 23:45:29.343538+00'::timestamptz),
('ee395e46-d03e-4970-a30b-4e6aec7652cc'::uuid,'27ca904b-855b-4d2b-af23-a2ff7453000a'::uuid,'b2e01f9e3bb690373d7425351311126d9fb0fc6cd5c5a1c2a4881888d0951b2b','2026-12-08 01:15:44.363758+00'::timestamptz),
('f99c515f-34d9-4593-9326-4be0fd5f2f3b'::uuid,'1d9b4bea-c584-430c-aba4-6d7127c629cb'::uuid,'003b49bca3c7e488867d9aa43c13d8427efd90f3d47326f46d7953eedb2621e4','2026-12-06 08:09:59.930471+00'::timestamptz))
, docs as materialized (
 select c.course_code code, e.id as evidence_id,e.content_hash,lower(j.output->>'text') as body,length(j.output->>'text') as chars,
 security.aer_heading_section_mapping_v1(security.reader_rule_v1(c.provider_id,'aer','heading_sections',null)) as m
 from focus w join catalogue.courses c on c.id=w.course_id join pipeline.evidence_artifacts e on e.id=w.evidence_id and e.content_hash=w.sha join pipeline.reader_job_results j on j.evidence_id=e.id and j.evidence_sha256=e.content_hash and j.route='page_text_v1' and j.status='ok' and j.recorded_at=w.prep
), lines as materialized (
 select code, evidence_id,m, string_to_array(body,E'\n') a from docs
), starts as materialized (
 select code,evidence_id,m,ln.n::integer n from lines t, unnest(t.a) with ordinality ln(line,n)
 where btrim(ln.line)='entry requirements'
), tails as materialized (
 select s.*,l.a[s.n+1] following,array_to_string(l.a[s.n+1:],E'\n') tail
 from starts s join lines l using(code,evidence_id)
), sections as materialized (
 select code,evidence_id,m,following,
 left(tail,coalesce((select min(nullif(strpos(tail,lower(s)),0)) from jsonb_array_elements_text(m#>'{section,stop}') s),length(tail)+1)-1) snippet
 from tails
), hits as materialized (
 select code,evidence_id,
 (following like '%internationalctatext%' or following like '%internationalctalink%') as page_settings,
 exists(select 1 from jsonb_array_elements(m#>'{section,kinds}') k cross join lateral jsonb_array_elements_text(k->'contains') term where length(term)>0 and strpos(snippet,lower(term))>0) as kind_hit
 from sections
), agg as (select code,evidence_id,count(*) as aligned_starts,count(*)filter(where not page_settings and kind_hit) later_signals from hits group by 1,2)
select d.code,d.evidence_id,d.content_hash,d.chars,
 substr(d.body,strpos(d.body,'entry requirements'),420) like '%internationalctatext%' as first_in_settings,
 h.aligned_starts,h.later_signals
from docs d left join agg h using(evidence_id,code) order by d.code;
