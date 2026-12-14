-- PASTE-CURTIN-P0-INTAKE-RECOVERY.sql
-- P0 Curtin intake data-integrity recovery. Prepared by S1-Build, 15 Dec 2026, under the Platform Admin's P0 recovery approval (escalation e:
-- "Approved to prepare the governed bulk withdrawal paste … This authorises preparation and rehearsal only"). It is run only by the Platform Admin.
--
-- What it does (one transaction; any difference from the reviewed manifest aborts it and changes nothing):
--   0. Preconditions: Curtin paused; the manifest is exactly the reviewed 485 rows (id md5 455f064f2b0fb7ebe3815f9a9e083a0e); every row is still active
--      with the reviewed course and date; every receipt is the D74 write that created it; no manual intake lock on any manifest course; every
--      restore target is the inactive valid "Semester 2" 2027-07-19 row and no identical active row exists. Idempotent: a second run stops at step 0.
--   A. 379 rows written by D74 inserts: withdrawn through the governed route security.d74_receipt_withdraw_v1, in batches of 50
--      (the d74.withdraw_max_receipts limit). Status becomes 'withdrawn'; nothing is deleted; each row gets its own audit event.
--   B. 106 rows written by D74 supersedes: withdrawn the same way under the governed fence (security.mdg_governed_begin_v1), and the valid row each
--      one replaced is restored (104 "Semester 2" rows, two of them through a two-step chain). Four supersedes replaced rows that were themselves
--      wrong (2027-01-28, 2027-01-14); nothing is restored for them.
--   C. Post-checks inside the transaction, then commit.
-- Classes (each row's date located in its own stored page text): application_window 299 (the "Intake | Applications open | Applications close"
-- table), event_carousel 185 ("Upcoming events … 21 January 2027 Undergrad Discovery Day … Register now"), other_printed 1 (an application round).
-- Preserved: evidence, proofs, queue items, history, valid intakes and manual locks. The restore rows' evidence is their original Semester 2 proof.
-- Rollback: PASTE-CURTIN-P0-INTAKE-RECOVERY-ROLLBACK.sql (reverses exactly the rows this paste changed, from its own audit events).

begin;
set local statement_timeout = '20min';

create temp table p0_manifest (
  row_id uuid primary key, receipt_id bigint not null unique, write_type text not null check (write_type in ('insert', 'supersede')),
  course_code text not null, start_date date not null, class text not null, restore_row_id uuid) on commit drop;
insert into p0_manifest values
('009787e3-f0e9-47df-821c-765ed442d3d9'::uuid,206908,'supersede','121378D','2027-07-04'::date,'application_window','2647ebfb-97ce-4a85-9868-3215e7c482ad'::uuid),
('00e725c4-602a-48e5-bfd4-5fe8d6ac267b'::uuid,204048,'insert','085112M','2027-01-21'::date,'event_carousel',null),
('01150a54-3e69-45a8-b124-e5182ce20e3a'::uuid,269905,'insert','073667G','2027-04-30'::date,'application_window',null),
('013fbf95-e7cf-4787-adf8-2498da0a9a78'::uuid,270532,'insert','121216M','2027-01-21'::date,'event_carousel',null),
('025acd20-e1c5-4c90-902b-782c6047aa8c'::uuid,268966,'insert','107627J','2027-03-01'::date,'application_window',null),
('03a3b220-f3ec-488d-82d5-72979b9b276b'::uuid,208597,'insert','096301D','2027-09-06'::date,'application_window',null),
('03a55dcc-9fee-4280-89f7-2969741796d8'::uuid,216830,'supersede','112415A','2027-07-01'::date,'application_window','9b510bfc-fc83-4802-9005-6b1d6056bae1'::uuid),
('03ce7b5c-7918-4a3a-bc81-6721a2822325'::uuid,270218,'insert','118501K','2027-01-21'::date,'event_carousel',null),
('03ebcbe2-692d-4cf2-b878-9daf0aa131b9'::uuid,216835,'insert','0100481','2027-01-21'::date,'event_carousel',null),
('040e97c5-afcb-48b0-af55-88bdc2c6783b'::uuid,270007,'insert','115618K','2027-01-20'::date,'application_window',null),
('042c4de7-e481-44f7-ade3-c47e7f174419'::uuid,208590,'insert','043996F','2027-01-21'::date,'event_carousel',null),
('04f317c7-99db-4ddc-b47f-1c0c7ed588f0'::uuid,206397,'supersede','068620K','2027-07-01'::date,'application_window','c2b64c22-7d42-4f21-82f6-82768ab6fc7e'::uuid),
('05f4ef34-71ee-4128-a060-0cef88a70ba4'::uuid,206935,'supersede','102810F','2027-07-01'::date,'application_window','1b5cced6-51e8-44db-b4d9-eaedd24588e2'::uuid),
('06e8a8cd-c537-4295-b786-b76161441cd9'::uuid,269919,'insert','003868A','2027-03-01'::date,'application_window',null),
('071f1bc3-921c-4f38-ba73-fa4128a8505e'::uuid,206910,'insert','108519E','2027-01-21'::date,'event_carousel',null),
('086b8dab-1677-4e29-8abe-6127afc7d119'::uuid,269989,'insert','068620K','2027-03-01'::date,'application_window',null),
('0894315f-5759-4bba-b671-de2a3302028a'::uuid,206942,'insert','043952G','2027-01-21'::date,'event_carousel',null),
('08b99223-5d58-45c8-927f-db27d1f41920'::uuid,216810,'insert','061491D','2027-01-21'::date,'event_carousel',null),
('0903ffd5-c478-41e2-88c5-d5bc7172baaa'::uuid,216831,'supersede','072467B','2027-07-01'::date,'application_window','fd6b6b1b-16a9-4575-9443-a27132483fef'::uuid),
('09475828-445f-4376-bc20-d56a46a7ed40'::uuid,269982,'insert','114118E','2027-03-01'::date,'application_window',null),
('09ad8af5-9263-48e4-9b38-b04213781a62'::uuid,206902,'supersede','078409G','2027-07-01'::date,'application_window','e2590e6d-f0b8-44bd-a57e-1a9d58789865'::uuid),
('09dad69c-28eb-455a-b3b9-58b2ec609b52'::uuid,268979,'insert','050336F','2027-01-21'::date,'event_carousel',null),
('0a0d7ada-0acf-40b1-ae98-4a4c1f3535ae'::uuid,269923,'insert','068750M','2027-03-01'::date,'application_window',null),
('0a4311db-609c-473a-9beb-c770b3050df5'::uuid,268947,'insert','121217K','2027-01-21'::date,'event_carousel',null),
('0b55768c-e18a-4286-b76f-73ee557f473f'::uuid,206401,'supersede','102738J','2027-07-01'::date,'application_window','db192fd8-281d-431c-bb98-78a1ea39e9ad'::uuid),
('0bb64f06-f963-42e5-9a66-190aa3975897'::uuid,216847,'supersede','107629G','2027-07-01'::date,'application_window','76da36ac-d9cb-4ff2-84fd-f36b225b671b'::uuid),
('0c6d2ac7-8354-4ef8-ac06-17633019d583'::uuid,216845,'insert','061514B','2027-01-21'::date,'event_carousel',null),
('0d39be68-15b7-4771-b5f2-6d7f27a08427'::uuid,208593,'insert','096301D','2027-01-21'::date,'event_carousel',null),
('0e73aca1-0535-4a0b-a570-319abd3259e1'::uuid,268993,'insert','105742M','2027-01-28'::date,'application_window',null),
('0eea20b2-3b95-462e-8a27-b8289713212e'::uuid,208601,'supersede','068615G','2027-07-01'::date,'application_window','2b7bef5e-747c-4d10-ab80-cc920a2456e8'::uuid),
('0efe6c29-477b-42de-a1cb-ba77e49ceddc'::uuid,216836,'insert','0100481','2027-03-01'::date,'application_window',null),
('0fa651f8-0f43-4cea-b42e-669fcc926cc0'::uuid,216834,'insert','043958A','2027-01-21'::date,'event_carousel',null),
('109202d5-d877-49c9-8f9f-66110734932e'::uuid,269895,'insert','043753C','2027-01-28'::date,'application_window',null),
('10a27c39-cd36-4244-ba38-b3754842e58f'::uuid,268575,'insert','121379C','2027-01-28'::date,'application_window',null),
('10f3a064-6571-4e6b-bcae-fb159ccec74f'::uuid,216841,'supersede','050729M','2027-07-01'::date,'application_window','2a19f9b1-a859-4a3a-9b30-770614674c0f'::uuid),
('11092939-36e8-4b87-bbf9-3338d1c3c780'::uuid,269926,'insert','112415A','2027-01-28'::date,'application_window',null),
('11bfce45-729a-4181-876e-f5578f2b1ef0'::uuid,206400,'insert','023971C','2027-01-21'::date,'event_carousel',null),
('11bfde8a-c2bc-4b1c-849c-4c6efedec683'::uuid,206413,'insert','072466C','2027-01-11'::date,'application_window',null),
('11f5b290-1fdb-4974-8b67-fbd94a6a10ba'::uuid,218745,'insert','107687H','2027-01-28'::date,'application_window',null),
('123f631e-b57e-4810-a88d-217869870952'::uuid,206934,'supersede','061485B','2027-07-01'::date,'application_window','831b9a81-12c3-4e93-a57e-6804415386a7'::uuid),
('125056fc-8fb9-40ce-8b13-2a239d383dde'::uuid,270326,'insert','098137F','2027-01-21'::date,'event_carousel',null),
('149cbdc5-f9fc-4cf8-ba48-587b66bbddc3'::uuid,206852,'insert','0101413','2027-01-21'::date,'event_carousel',null),
('15de63ff-cbb0-45c0-aaef-00871cd126c1'::uuid,270330,'insert','102738J','2027-01-28'::date,'application_window',null),
('15fb5241-8b3b-400e-bb45-5bd686491b88'::uuid,218747,'insert','093141F','2027-01-11'::date,'application_window',null),
('15fda89a-1031-4535-835b-68fb0846b3bd'::uuid,206923,'insert','043998D','2027-01-21'::date,'event_carousel',null),
('162b05bc-41dd-4319-8c54-f1acb0b99653'::uuid,269898,'insert','049888F','2027-06-07'::date,'application_window',null),
('165f00fc-9e8b-4b65-888d-a2a8c5028314'::uuid,270328,'insert','098137F','2027-03-01'::date,'application_window',null),
('16b649e5-3500-488b-bf22-6269687766ea'::uuid,208746,'supersede','078137E','2027-07-01'::date,'application_window','473503f4-5c0f-4cf3-898c-cf249b9f19c0'::uuid),
('17690ac0-9c7d-41a1-9b44-a3d16fb45b13'::uuid,206912,'insert','074579M','2027-01-21'::date,'event_carousel',null),
('17a764e6-ed9a-4ef3-adc2-b9d66ae7ea3c'::uuid,204057,'supersede','003868A','2027-07-01'::date,'application_window','f1f7a4e4-7cab-4055-ac1e-380c232e26ea'::uuid),
('1872b640-a3ff-45e4-8667-c29beda5a100'::uuid,206398,'insert','044003M','2027-01-21'::date,'event_carousel',null),
('1876f2b5-7a29-4353-bbf9-b9525dcafdaa'::uuid,269927,'insert','112415A','2027-03-01'::date,'application_window',null),
('19091a8d-e16b-4c47-bb78-1db43eb5df74'::uuid,270329,'insert','102738J','2027-01-21'::date,'event_carousel',null),
('196fe3ca-b01a-432e-a7c4-0a551217e4c9'::uuid,269999,'insert','054627G','2027-01-21'::date,'event_carousel',null),
('197804a5-5015-4d96-9394-b354f03a45d6'::uuid,206863,'insert','018030B','2027-01-21'::date,'event_carousel',null),
('198e1a51-e916-4429-8ed0-d2c582c98a36'::uuid,270317,'insert','110731E','2027-01-28'::date,'application_window',null),
('19f6adcc-8d5a-45b2-be20-c817845c7e2b'::uuid,269972,'insert','029361C','2027-03-01'::date,'application_window',null),
('1a63571e-8a4e-45ba-99b7-5c1df0988def'::uuid,268980,'insert','050336F','2027-01-28'::date,'application_window',null),
('1a8917e6-9cf2-4ead-8e15-6fb7ab4f32d7'::uuid,268986,'insert','116202D','2027-01-21'::date,'event_carousel',null),
('1a981ba8-9359-4047-949d-c33cc92ebe7d'::uuid,216842,'supersede','108990D','2027-07-01'::date,'application_window','8bb7458e-eaec-49fb-84b6-93fde27bfc82'::uuid),
('1b75dbb8-53ae-4027-aa7d-5962a6edfbdd'::uuid,206941,'supersede','102589F','2027-07-01'::date,'application_window','4d46113f-4207-4fde-a368-2a76f3a81ee6'::uuid),
('1bf310f7-f9f8-470a-ae94-198c069e28c6'::uuid,208272,'insert','064467B','2027-06-14'::date,'application_window',null),
('1de26013-b17d-482a-8c60-84b6c53815c8'::uuid,268994,'insert','105742M','2027-03-01'::date,'application_window',null),
('1f65b221-1c85-4381-bbe1-ecb9b71a15b2'::uuid,269980,'insert','114118E','2027-01-21'::date,'event_carousel',null),
('209e475e-9260-49b8-9c45-befe6f4f8680'::uuid,216821,'supersede','027245A','2027-07-01'::date,'application_window','fbf2f379-3b5c-4798-aa63-cf2084149c84'::uuid),
('217e2112-8e43-4385-b0a0-8b9db1a6f8ba'::uuid,206846,'insert','043965B','2027-01-21'::date,'event_carousel',null),
('21c0d2f3-ecf3-42a9-8df0-bbf34d08333d'::uuid,206442,'insert','121211E','2027-01-21'::date,'event_carousel',null),
('21de1066-1636-42a7-900d-633abaabe2e8'::uuid,269904,'insert','073667G','2027-01-28'::date,'application_window',null),
('224144ad-074c-4e45-ab96-ae7cf25f3e57'::uuid,270008,'insert','080069E','2027-01-21'::date,'event_carousel',null),
('22aced54-6fb7-4015-ad18-79cc5321a7a8'::uuid,218752,'insert','093141F','2027-12-16'::date,'application_window',null),
('248a2b88-bfe1-48d9-ac40-e8bce04ec40d'::uuid,216826,'supersede','020852A','2027-07-01'::date,'application_window','fbcc1529-bcfd-4aa2-a431-d8980b513ff0'::uuid),
('24b96c67-d2c6-4ab5-8dfe-5a29fe420ef6'::uuid,269000,'insert','115619J','2027-07-14'::date,'application_window',null),
('24e11366-f522-406f-a4e7-17d1ac89e6e0'::uuid,268627,'insert','079914E','2027-03-01'::date,'application_window',null),
('2500a36a-19a6-4daa-abe8-859bc07d2238'::uuid,206885,'insert','074577B','2027-01-11'::date,'application_window',null),
('2586067f-eb2a-4ad7-823a-3b61fcd38783'::uuid,206431,'insert','043988F','2027-01-21'::date,'event_carousel',null),
('25b714bd-74bd-4af6-ae7e-9934a9691f00'::uuid,206386,'insert','121209K','2027-01-21'::date,'event_carousel',null),
('26e411cd-0016-4c1c-92e5-fcef818a70f7'::uuid,268990,'insert','109150C','2027-01-28'::date,'application_window',null),
('28c42e4e-5bee-4882-9706-d6af4d3a049c'::uuid,270227,'insert','095950A','2027-01-21'::date,'event_carousel',null),
('2923d1c9-2762-4db5-aa05-49c5d4592f80'::uuid,208604,'supersede','0100578','2027-07-01'::date,'application_window','ca97c176-9c0b-4c52-9c11-efef6ae7353a'::uuid),
('293563bb-fe0d-4f64-b245-49724eabc684'::uuid,206393,'insert','023972B','2027-01-21'::date,'event_carousel',null),
('29886159-09ce-4489-8cee-b1fd86ab5580'::uuid,270324,'insert','0100657','2027-01-28'::date,'application_window',null),
('29ccc4df-be6d-462e-97e6-bf7c82fe7c2a'::uuid,216816,'insert','072468A','2027-01-21'::date,'event_carousel',null),
('2a4e6123-2ef1-4c5c-96c4-232845b43a31'::uuid,206407,'insert','098318A','2027-01-21'::date,'event_carousel',null),
('2acd7df2-24d0-4fc5-9560-1e3dc1527e99'::uuid,206853,'insert','0101413','2027-02-11'::date,'application_window',null),
('2b1aa3cf-57b8-4f12-b2d0-148608a3c0d8'::uuid,270309,'insert','108991C','2027-01-21'::date,'event_carousel',null),
('2c791af1-b4b3-4b1e-a776-8a5fe71a215f'::uuid,269891,'insert','051616A','2027-01-21'::date,'event_carousel',null),
('2cfd9629-c61a-4cab-a1a9-b07bb691e475'::uuid,208271,'insert','064467B','2027-01-21'::date,'event_carousel',null),
('2dbec00d-e93b-4ebd-a19c-0a4cef9b5ea2'::uuid,268574,'insert','121379C','2027-01-21'::date,'event_carousel',null),
('2f46b276-57a8-4223-9ac3-98d13b2f04d7'::uuid,204053,'supersede','117076H','2027-07-01'::date,'application_window','00bac10a-4d03-4631-b53d-896e9a54631b'::uuid),
('308e3ab3-3fda-4ab7-8381-c68c47fbc412'::uuid,216840,'supersede','0100817','2027-07-01'::date,'application_window','654f639f-44e9-4e75-99b8-140e1f511a2c'::uuid),
('3117b3ee-36a1-4545-82f1-316ea225e95f'::uuid,208600,'supersede','098139D','2027-07-01'::date,'application_window','d0f1fb49-6ddf-4c6f-819b-a579ca69ce69'::uuid),
('3162a66d-2773-4ecd-80d3-0a2785119869'::uuid,206893,'insert','043997E','2027-01-21'::date,'event_carousel',null),
('324a29c4-c246-42d9-9d32-e8b2f69548a2'::uuid,208606,'supersede','121213C','2027-07-04'::date,'application_window','f47a5509-f750-4049-b136-e7e7e4ccb35e'::uuid),
('32679876-ca08-4989-8622-ac5ac0fb11fb'::uuid,216824,'insert','087732M','2027-01-21'::date,'event_carousel',null),
('32bce1b4-eb0f-481f-9050-5411336985b9'::uuid,270318,'insert','110731E','2027-03-01'::date,'application_window',null),
('34e5c77b-4ddc-4319-823a-80d6b0318593'::uuid,268984,'insert','092979A','2027-01-21'::date,'event_carousel',null),
('34e931f8-a319-43ae-9256-eaa49c44187e'::uuid,270225,'insert','074653F','2027-03-01'::date,'application_window',null),
('3646b88c-5431-41d4-89f0-79c2897ed9d2'::uuid,269977,'insert','105743K','2027-01-28'::date,'application_window',null),
('368d9a07-5461-4777-86ab-41ee44d36f21'::uuid,206385,'supersede','095949E','2027-01-21'::date,'event_carousel',null),
('379f0d68-aee2-45d4-9b75-42518deadc90'::uuid,269918,'insert','003868A','2027-01-28'::date,'application_window',null),
('39060559-d436-4b00-919f-46bdcf6c2e24'::uuid,270228,'insert','095950A','2027-01-28'::date,'application_window',null),
('399224b0-88e5-421f-819a-f2a324b4f2a0'::uuid,268626,'insert','079914E','2027-01-28'::date,'application_window',null),
('3bbbb6e0-a2de-4ed7-a879-42d1d0c0dee3'::uuid,206895,'supersede','074654E','2027-07-01'::date,'application_window','8ddb024a-95cd-4b88-82c4-09e7b257070c'::uuid),
('3bef787a-bba4-460b-978a-b0964a7c873b'::uuid,218749,'insert','093141F','2027-05-17'::date,'application_window',null),
('3ce64f96-2054-490f-9294-b914a2250a55'::uuid,206440,'insert','061545F','2027-01-21'::date,'event_carousel',null),
('3e7bd648-6877-4c47-b41a-aea546fc3073'::uuid,268944,'insert','018629D','2027-01-28'::date,'application_window',null),
('3e92585a-6e07-4dc5-9f3d-45e9bd73f4c7'::uuid,216822,'insert','108987K','2027-01-21'::date,'event_carousel',null),
('3eabbfe2-1456-442f-aa2c-bd6e7c61a30d'::uuid,270229,'insert','095950A','2027-03-01'::date,'application_window',null),
('3ed0d632-9583-49a9-bec1-b30bcc0e646b'::uuid,270238,'insert','117066K','2027-01-28'::date,'application_window',null),
('3f60b638-f217-49fd-95e9-df1d5ad8b100'::uuid,269970,'insert','029361C','2027-01-21'::date,'event_carousel',null),
('3f63724e-e528-480e-8d61-8470782781c1'::uuid,269925,'insert','112415A','2027-01-21'::date,'event_carousel',null),
('3fdd5c07-b01a-4af8-99c2-cf6e1b0da647'::uuid,269896,'insert','049888F','2027-01-21'::date,'event_carousel',null),
('4015a76d-7a95-419d-b303-d4d4aff898f5'::uuid,270327,'insert','098137F','2027-01-28'::date,'application_window',null),
('40e06333-1599-42ac-84cd-1a9ca84abbd5'::uuid,270319,'insert','107669K','2027-01-21'::date,'event_carousel',null),
('4150f19c-4418-49f1-9319-ef56ad5dbeca'::uuid,269893,'insert','051616A','2027-03-01'::date,'application_window',null),
('417f5e64-b893-45e8-8329-fb10dc1d8571'::uuid,206865,'insert','018030B','2027-08-12'::date,'application_window',null),
('42df8843-b4ed-4629-b7fc-04595c509f09'::uuid,206873,'insert','107672D','2027-01-21'::date,'event_carousel',null),
('430d0ace-e17f-4c87-b83c-842c92917775'::uuid,270235,'insert','110733C','2027-01-28'::date,'application_window',null),
('436243b2-64b5-4f59-89ca-c07b01e39e03'::uuid,208599,'supersede','117065M','2027-07-01'::date,'application_window','91660bb2-742b-4209-ae98-eae9f769dc4c'::uuid),
('43fa5f36-c0aa-44c5-b385-b4441e91bfca'::uuid,270224,'insert','074653F','2027-01-28'::date,'application_window',null),
('44250427-8cf1-4a73-a3d1-7311befe4f72'::uuid,206899,'insert','114122J','2027-01-21'::date,'event_carousel',null),
('444de144-a256-4fcd-9638-a25a6fc9b0ed'::uuid,270004,'insert','117067J','2027-04-30'::date,'application_window',null),
('44d6f780-abb2-4848-93ec-a1481c9899c6'::uuid,269921,'insert','068750M','2027-01-21'::date,'event_carousel',null),
('44f8efe8-6d70-4cc7-b109-11bc93126cfd'::uuid,216844,'insert','043949B','2027-01-21'::date,'event_carousel',null),
('46142f10-02a0-49dc-94e2-924c5ae42a49'::uuid,270234,'insert','110733C','2027-01-21'::date,'event_carousel',null),
('46375be2-206c-4b8a-8e3c-041ad3e9feb6'::uuid,206404,'insert','043991M','2027-01-21'::date,'event_carousel',null),
('473f82c9-e10c-4a31-8eac-45951317fe01'::uuid,269914,'insert','092978B','2027-01-28'::date,'application_window',null),
('47ab80ae-b08d-48f5-bcc0-d3524408305b'::uuid,268570,'insert','121207A','2027-01-21'::date,'event_carousel',null),
('488f9841-dc98-41b7-b07e-c8e8e0b689d0'::uuid,269909,'insert','117068H','2027-01-21'::date,'event_carousel',null),
('4956ec2a-2580-4a0a-b211-1a6d1002637f'::uuid,206907,'supersede','117066K','2027-07-01'::date,'application_window','98d6027c-5ef1-4f57-9e08-66d3ea94e7a0'::uuid),
('499b3aed-ab95-4784-8de7-1d2ff44c2c0c'::uuid,216819,'insert','061499G','2027-01-21'::date,'event_carousel',null),
('49a836d2-1018-4785-bba5-89d62da15fcc'::uuid,268572,'insert','121207A','2027-03-01'::date,'application_window',null),
('4a4d6497-9bbf-410c-a4fc-efd622d908d0'::uuid,268630,'insert','121377E','2027-03-01'::date,'application_window',null),
('4b414c3f-3102-465b-995e-c63385b88475'::uuid,206921,'supersede','108524H','2027-07-01'::date,'application_window','5a86d145-d4c0-45a6-88d3-143e92756c07'::uuid),
('4b8f850f-dff5-46db-af88-6a6e763674fc'::uuid,268625,'insert','079914E','2027-01-21'::date,'event_carousel',null),
('4c53a059-181b-46d2-9860-6071ef315304'::uuid,206911,'supersede','098137F','2027-07-01'::date,'application_window','16a1e4ba-d17e-4c5e-93f1-782aafb11947'::uuid),
('4cc47a9a-3010-4090-94db-59a4a1c32835'::uuid,208273,'insert','107667A','2027-01-21'::date,'event_carousel',null),
('4d13822c-05aa-451b-811f-1f8ea452fb96'::uuid,206408,'insert','098318A','2027-02-11'::date,'application_window',null),
('4d2ac8ff-7ccb-442a-9016-6ef2878982f8'::uuid,206412,'insert','072466C','2027-01-21'::date,'event_carousel',null),
('4d3cd25a-76be-4340-a502-c7b5f64de4a3'::uuid,208592,'supersede','103010H','2027-07-01'::date,'application_window','72b7e53b-d8f6-4804-89a4-63be1c69dc93'::uuid),
('4d3cf26a-179d-4325-a86a-d347b45e6987'::uuid,268977,'insert','088215B','2027-04-30'::date,'application_window',null),
('4ef9341e-6da3-4a30-a0ee-ef01d9bbe4f9'::uuid,269916,'insert','092978B','2027-04-30'::date,'application_window',null),
('4f1181e9-dd74-4115-8dc9-3d675cd8a530'::uuid,206396,'insert','043968K','2027-01-21'::date,'event_carousel',null),
('4f3488ad-d107-45fd-87b9-0313afadaca5'::uuid,269979,'insert','105743K','2027-04-30'::date,'application_window',null),
('4f48072d-d0a3-4ab8-b936-c014546d0bd4'::uuid,216829,'insert','107686J','2027-01-21'::date,'event_carousel',null),
('4f76e2ec-bce7-41a5-b0e1-b3cc4fa16378'::uuid,216812,'insert','043989E','2027-01-21'::date,'event_carousel',null),
('4f805505-0f6f-458c-a3ac-8295dd2fd236'::uuid,206944,'insert','102809K','2027-02-11'::date,'application_window',null),
('50309b57-a43a-4518-898e-c45bdb803a49'::uuid,206906,'supersede','032965D','2027-07-01'::date,'application_window','286c15df-2bad-43ab-a2c5-7ac3da949317'::uuid),
('504d99ab-cc94-48ca-9ca2-4d94791bde1b'::uuid,268995,'insert','105742M','2027-07-01'::date,'application_window',null),
('505f1f19-ce6c-4388-88da-54301fae8f5d'::uuid,270221,'insert','114113K','2027-01-21'::date,'event_carousel',null),
('50d783c3-6889-430a-9408-53c279d28349'::uuid,270216,'insert','108524H','2027-01-28'::date,'application_window',null),
('52380a84-a8ef-46e6-876b-47e86939fe4f'::uuid,268999,'insert','115619J','2027-01-20'::date,'application_window',null),
('527ffbb4-62b6-472b-a035-c5e5618f7021'::uuid,206423,'insert','043987G','2027-01-21'::date,'event_carousel',null),
('530d0821-1c7b-4e03-af2b-9b23f2a6204f'::uuid,206387,'supersede','107626K','2027-07-01'::date,'application_window','f250eadd-a9da-4ad3-b644-82ed251644f4'::uuid),
('530fb902-81f5-4e34-aea2-5ed5768e8ed2'::uuid,269910,'insert','117068H','2027-01-28'::date,'application_window',null),
('53875828-6fea-4bfc-a4e5-2116179228c0'::uuid,270217,'insert','108524H','2027-03-01'::date,'application_window',null),
('53a32804-8c0f-4d2e-8369-cf10ee28f749'::uuid,206938,'insert','061535G','2027-01-21'::date,'event_carousel',null),
('53cd8e17-6dc0-4a72-b4d5-d1b0eed7ef7a'::uuid,270314,'insert','066675M','2027-04-30'::date,'application_window',null),
('549eb539-0565-4021-8586-d1830f0c9543'::uuid,208747,'supersede','068750M','2027-07-01'::date,'application_window','48c129ca-639d-4fa7-8b6e-2fcb97e98e90'::uuid),
('553e8c10-4bda-45fc-82f7-a1ae67852338'::uuid,208587,'supersede','027213J','2027-07-01'::date,'application_window','caacb23f-73f6-47c1-9150-f327ff96e8ad'::uuid),
('55a25200-af8e-4b1b-800b-8ee386fbaaf3'::uuid,206929,'supersede','098520K','2027-07-01'::date,'application_window','cf300ac3-d865-4d84-a7a7-91eb91218ccc'::uuid),
('569751de-0365-4e35-8079-b190b21a27e1'::uuid,218743,'insert','061518J','2027-01-21'::date,'event_carousel',null),
('56a077dd-bedb-4146-9f86-dcd769d48668'::uuid,206860,'supersede','0100583','2027-07-01'::date,'application_window','57f699cd-403c-46a5-95fd-7966a54edbc5'::uuid),
('571e23f1-23f2-4495-9aa6-f43b7a28c5fe'::uuid,206939,'insert','097862G','2027-01-21'::date,'event_carousel',null),
('57cfae4d-2cf7-479a-91da-1d384dfd8202'::uuid,218744,'insert','107687H','2027-01-21'::date,'event_carousel',null),
('58e3c8c5-ff23-4fa3-8a99-998d4e29cd4e'::uuid,204052,'insert','044005J','2027-01-21'::date,'event_carousel',null),
('5915a04e-add5-4d7f-a3f6-0a3f6afa0944'::uuid,216803,'insert','033868G','2027-01-21'::date,'event_carousel',null),
('5919f783-ddf6-440e-a565-144aed2f589c'::uuid,206940,'supersede','014167F','2027-07-01'::date,'application_window','3ec67b67-89e8-475d-ad7d-cb6e5b0d685b'::uuid),
('59cb4345-71ee-4798-afe7-fbec36c97511'::uuid,206384,'insert','114705H','2027-01-21'::date,'event_carousel',null),
('5ba8df53-bfea-44d8-8b5d-791e9d2cda62'::uuid,206897,'supersede','105743K','2027-07-01'::date,'application_window','e7f1f34d-1bb3-4599-9d15-ebee9ac50fc7'::uuid),
('5c5957b1-3211-46e1-a72b-26732fe3765a'::uuid,216809,'supersede','108986M','2027-07-01'::date,'application_window','368ffccf-e550-4e47-8527-6db229fe21dc'::uuid),
('5c992651-8fd4-4491-9c46-ac75f7a7d5a7'::uuid,269974,'insert','014167F','2027-01-28'::date,'application_window',null),
('5cb97da6-e303-41eb-beda-8081d500e17e'::uuid,268996,'insert','105742M','2027-04-30'::date,'application_window',null),
('5f3a8aae-1ae2-4079-b87c-f0a56154f3f1'::uuid,206872,'supersede','018629D','2027-07-01'::date,'application_window','4275ed22-5b72-40b5-81b3-c37c41721d0e'::uuid),
('60121684-a156-4558-9884-ce198512340f'::uuid,206427,'insert','0100978','2027-01-21'::date,'event_carousel',null),
('60e69169-59da-4f13-a78a-054e854c7f08'::uuid,216828,'insert','043932M','2027-01-21'::date,'event_carousel',null),
('6100def8-b883-482a-919f-437777f350ee'::uuid,268952,'insert','095951M','2027-01-21'::date,'event_carousel',null),
('61118012-8f01-4fd7-a19a-00562a2d8e23'::uuid,206417,'insert','061531A','2027-01-21'::date,'event_carousel',null),
('62fa25ea-a423-480d-b75a-1e8924b0a73c'::uuid,269899,'insert','049888F','2027-04-30'::date,'application_window',null),
('6337e158-84a4-4135-9ed9-265a6465bbfd'::uuid,270211,'insert','064468A','2027-01-21'::date,'event_carousel',null),
('63412036-2241-4da5-b744-db7d58a68f0a'::uuid,206848,'insert','050596G','2027-01-21'::date,'event_carousel',null),
('646f0603-ac4a-4d58-9b54-27b07ed6ed65'::uuid,206425,'supersede','107621D','2027-07-01'::date,'application_window','02fddbb0-da18-42ef-8f6e-d6cc048383ec'::uuid),
('654da16a-e25a-47a4-bf87-94d641bf7a6e'::uuid,216843,'insert','072469M','2027-01-21'::date,'event_carousel',null),
('6584a311-fdf3-41e0-822c-d0155bee5c7e'::uuid,206439,'insert','061500G','2027-01-21'::date,'event_carousel',null),
('6602b2e6-775b-40c2-9654-6aa1dffa8df2'::uuid,208602,'supersede','118503H','2027-07-01'::date,'application_window','9cffd206-b440-49c4-b8db-0eeba209ce5e'::uuid),
('66133055-5438-4cb5-8312-40e2bcc6e01f'::uuid,206918,'insert','074652G','2027-08-12'::date,'application_window',null),
('6683bb8c-a46f-493c-b892-7990e767f8da'::uuid,268981,'insert','0100582','2027-01-21'::date,'event_carousel',null),
('66f9d795-259e-4371-bdd0-c02e8d43fa0f'::uuid,269983,'insert','107626K','2027-01-21'::date,'event_carousel',null),
('6716c1c0-d482-4857-9dec-4fbe33a119cc'::uuid,206420,'insert','023985G','2027-05-10'::date,'application_window',null),
('67298b23-dfc5-41f2-a303-5a083526572d'::uuid,206882,'insert','0100217','2027-01-21'::date,'event_carousel',null),
('67cb28ea-72df-4ba7-851a-1834c1e76345'::uuid,206862,'insert','107619J','2027-01-21'::date,'event_carousel',null),
('67e9f34e-bc73-471b-808c-21681834f827'::uuid,206409,'insert','098318A','2027-05-10'::date,'application_window',null),
('68061b21-59b0-47f2-ab69-0b879aa39ac5'::uuid,206915,'insert','074652G','2027-01-11'::date,'application_window',null),
('69257e74-a00a-425d-90e8-95c69521405f'::uuid,208594,'insert','096301D','2027-01-18'::date,'application_window',null),
('6928d0eb-abe0-4a41-9e19-80b32c658c9f'::uuid,206402,'supersede','102739H','2027-07-01'::date,'application_window','898303ad-0cbb-4fe6-b732-e8c485c0a341'::uuid),
('69c644ef-cd37-4d9d-9bc7-763d20949fad'::uuid,269922,'insert','068750M','2027-01-28'::date,'application_window',null),
('6a24a147-cef9-49cb-bac1-37d91b552c05'::uuid,270534,'insert','121216M','2027-03-01'::date,'application_window',null),
('6aa55504-384b-4f7d-bdd4-5a1947c17708'::uuid,216838,'insert','107675A','2027-01-21'::date,'event_carousel',null),
('6ade83ed-9e14-42be-a3b9-9b043e70d66d'::uuid,268972,'insert','027245A','2027-01-28'::date,'application_window',null),
('6b1e0fa4-80fa-42b9-a5f1-3d63562ecdd1'::uuid,269924,'insert','068750M','2027-04-30'::date,'application_window',null),
('6b3268b5-40d5-469c-a583-ef62f9b36a14'::uuid,268628,'insert','121377E','2027-01-21'::date,'event_carousel',null),
('6b33debe-7daa-4883-b0d5-6da8d535f6ba'::uuid,270003,'insert','117067J','2027-03-01'::date,'application_window',null),
('6bb172c1-b998-4df1-86bb-05755b32bb63'::uuid,206877,'supersede','109150C','2027-07-01'::date,'application_window','f340a9bf-94d7-4a5f-8739-ce7ffc66a703'::uuid),
('6c696a71-2b75-4150-aae1-ea8420fd81ee'::uuid,268964,'insert','107627J','2027-01-21'::date,'event_carousel',null),
('6cfd96d8-d2eb-438d-af79-efbca733e12a'::uuid,206435,'supersede','108988J','2027-07-01'::date,'application_window','5fb54728-dbaf-40e5-8d2c-7402919b7fc7'::uuid),
('6dd9b21c-26ca-425f-8948-b27de82bc9ef'::uuid,204046,'supersede','121216M','2027-07-04'::date,'application_window','9e173694-d5ed-4e2a-8ad6-d4941b7ca637'::uuid),
('6e4a03e5-4d4f-49d1-8c69-ac22c57b107a'::uuid,206438,'supersede','0100574','2027-07-01'::date,'application_window','e86dee82-430c-4751-b1be-412761d23b8a'::uuid),
('6e58f101-de90-42ea-9afc-87881e5cc6a7'::uuid,216823,'insert','061543G','2027-01-21'::date,'event_carousel',null),
('6f295c46-4e6c-4da6-a144-1d3fde59c2cd'::uuid,268969,'insert','107625M','2027-03-01'::date,'application_window',null),
('6f5f78ef-2cff-49b8-b30c-abf8e16043d5'::uuid,206405,'supersede','029361C','2027-07-01'::date,'application_window','44ee7336-67dc-4581-b3cb-9799aaec9451'::uuid),
('6f742b0d-4f80-49e7-a08a-55ccc16ce656'::uuid,206881,'insert','043971D','2027-01-21'::date,'event_carousel',null),
('6fc0f8ea-8249-4f13-8220-273c836458f7'::uuid,218750,'insert','093141F','2027-08-12'::date,'application_window',null),
('70bd4bbe-e7e5-4e77-a976-1a376287f180'::uuid,270323,'insert','0100657','2027-01-21'::date,'event_carousel',null),
('70e76241-8b1e-4e6c-9b3d-45c8e56befe3'::uuid,269986,'insert','084066J','2027-01-21'::date,'event_carousel',null),
('711e06d1-3445-46a5-9131-cdf9cce6ace6'::uuid,270313,'insert','066675M','2027-03-01'::date,'application_window',null),
('7132e590-c7ed-4601-a098-d642245dd9e4'::uuid,270219,'insert','118501K','2027-01-28'::date,'application_window',null),
('713c9f1e-c793-4d67-9e62-0f4f6f504f35'::uuid,268629,'insert','121377E','2027-01-28'::date,'application_window',null),
('71ab50d2-b7fb-4fc1-9fa1-a7d6b7d5ec45'::uuid,269998,'insert','107621D','2027-04-30'::date,'application_window',null),
('72f1f26c-6ef7-4478-a048-214307ec4994'::uuid,208591,'supersede','003967J','2027-07-01'::date,'application_window','6141bd08-1b04-417d-a067-7b9b8ed18fa2'::uuid),
('7358d671-99d8-4b60-ab70-5f8d4a4346e2'::uuid,269997,'insert','107621D','2027-03-01'::date,'application_window',null),
('7458c342-d52f-46c0-a02c-644f66a666e6'::uuid,206403,'supersede','0100633','2027-07-01'::date,'application_window','2965899b-6ea8-4b71-972b-eaf0451bb3e5'::uuid),
('74fb603f-f94c-4e85-890c-118c5a66b3dc'::uuid,206898,'supersede','121206B','2027-07-04'::date,'application_window','9b217719-375c-4989-b31c-e02411499e58'::uuid),
('751720d3-df8f-49f6-8564-7c520a3f7d34'::uuid,206890,'insert','074577B','2027-12-16'::date,'application_window',null),
('756360e8-2a22-4390-b567-98d82fa140ab'::uuid,206930,'insert','061496K','2027-01-21'::date,'event_carousel',null),
('764d4b99-ead7-49f1-a55f-875e4f3e13a4'::uuid,216832,'insert','043950J','2027-01-21'::date,'event_carousel',null),
('768e49bc-8e92-4583-bef5-d135941f7cb0'::uuid,206871,'insert','077383K','2027-01-21'::date,'event_carousel',null),
('769ff1e3-2514-47bc-a295-9b56a6d02739'::uuid,270316,'insert','110731E','2027-01-21'::date,'event_carousel',null),
('76e334f8-fc73-4033-b287-7c6ece49d87c'::uuid,206943,'insert','102809K','2027-01-21'::date,'event_carousel',null),
('77dc3305-8b95-4317-8be7-cb53d22f647f'::uuid,208749,'insert','043967M','2027-01-21'::date,'event_carousel',null),
('783ed5bd-285e-46f6-ad3a-ce0b43a2892b'::uuid,206880,'insert','114121K','2027-01-21'::date,'event_carousel',null),
('78b590fa-aeb2-4002-a5d0-40127420cc38'::uuid,269987,'insert','068620K','2027-01-21'::date,'event_carousel',null),
('793ecbac-78e7-4dc6-9f10-812cc78055b8'::uuid,206851,'insert','114120M','2027-01-21'::date,'event_carousel',null),
('7a428bf3-3822-4011-8efe-9e56a76a82f1'::uuid,268949,'insert','121217K','2027-03-01'::date,'application_window',null),
('7ac14ba5-f2b5-411a-820f-20c6b14b5e1d'::uuid,269984,'insert','107626K','2027-01-28'::date,'application_window',null),
('7b033909-8506-4fd5-bb4b-06d72c9ca45f'::uuid,206432,'insert','043959M','2027-01-21'::date,'event_carousel',null),
('7ba52437-dbfc-4a35-86bf-32b786ef0479'::uuid,268968,'insert','107625M','2027-01-28'::date,'application_window',null),
('7c7e0eee-963a-4743-8811-636ef7ede38d'::uuid,206429,'insert','061538E','2027-01-21'::date,'event_carousel',null),
('7ddee3f1-f259-4070-bc98-b8f8437e020a'::uuid,206913,'supersede','118950G','2027-07-01'::date,'application_window','4bcae684-8393-49f5-8ae6-206ad39ecef2'::uuid),
('7e1e0066-c1ad-4101-8c80-1ec57f4f01b1'::uuid,268970,'insert','107625M','2027-04-30'::date,'application_window',null),
('7f197909-7c98-4827-b42f-83f4fb5a5e24'::uuid,206904,'supersede','118502J','2027-07-01'::date,'application_window','dbd0b80a-9975-43ef-ab0a-dec54780627d'::uuid),
('7f2acecc-97e7-4902-89be-b33a90f81429'::uuid,206922,'supersede','121208M','2027-07-04'::date,'application_window','2775b709-63b7-4156-b9df-c3ff1dccc8eb'::uuid),
('7f5e4612-fce0-4531-85b9-f85f92a20949'::uuid,206436,'supersede','095951M','2027-07-01'::date,'application_window','da195822-299a-4cf3-871a-a84d20c367bc'::uuid),
('80a3a87e-9899-40df-b156-c605cc1936e5'::uuid,206395,'insert','006095F','2027-01-21'::date,'event_carousel',null),
('828ae272-2f28-4cc2-b6f3-6723b26d2c60'::uuid,206869,'supersede','107627J','2027-07-01'::date,'application_window','f522fb37-14b8-4fbf-8fca-cb2740cafdd0'::uuid),
('8338f4f2-c530-45df-a372-238789f84ea7'::uuid,208589,'insert','118283D','2027-01-21'::date,'event_carousel',null),
('835df78e-1dd1-4705-b99b-e8e6ff669d65'::uuid,269991,'insert','098520K','2027-01-21'::date,'event_carousel',null),
('8413749b-fdb9-4f7c-abd0-8c2308d5bc7d'::uuid,216805,'insert','094933K','2027-01-21'::date,'event_carousel',null),
('84140e77-fd12-4bf2-ba5f-816d78e8562d'::uuid,268967,'insert','107625M','2027-01-21'::date,'event_carousel',null),
('84c9d02e-2927-4612-b543-0e28228903d0'::uuid,206905,'insert','043956C','2027-01-21'::date,'event_carousel',null),
('8517221c-f2ca-4ba7-a03e-d91f8a93f3e7'::uuid,206946,'insert','102809K','2027-08-12'::date,'application_window',null),
('86edcb3b-6c7b-4e94-8075-80f20b949c7b'::uuid,268960,'insert','058728C','2027-01-28'::date,'application_window',null),
('875258fd-a684-416f-80ac-e8d98f9855c5'::uuid,269975,'insert','014167F','2027-03-01'::date,'application_window',null),
('87c96860-4a34-48fb-b863-789a4ef05e1b'::uuid,270311,'insert','066675M','2027-01-21'::date,'event_carousel',null),
('87d36f3a-f011-4f41-81a6-1dc356d824c3'::uuid,269908,'insert','007289K','2027-03-01'::date,'application_window',null),
('8a476d46-97d7-4dfc-a97a-0dd09f8212f9'::uuid,270233,'insert','118950G','2027-03-01'::date,'application_window',null),
('8a4abe21-6ecd-414c-b289-7a3347c4c0ad'::uuid,270226,'insert','121210F','2027-01-21'::date,'event_carousel',null),
('8a8d980d-b7ae-4e7c-a564-627bd812a6f6'::uuid,208683,'insert','043990A','2027-01-21'::date,'event_carousel',null),
('8c201561-e48d-4942-ad84-fcfa3cee6551'::uuid,216839,'insert','050585M','2027-01-21'::date,'event_carousel',null),
('8c32b33c-aed8-45c0-bc4c-40c27980c8cb'::uuid,270215,'insert','108524H','2027-01-21'::date,'event_carousel',null),
('8cae280b-8045-4969-bcd0-87d744f4c16d'::uuid,269976,'insert','105743K','2027-01-21'::date,'event_carousel',null),
('8e3f1c75-ef50-404b-989b-ea32148a40db'::uuid,206441,'insert','061503E','2027-01-21'::date,'event_carousel',null),
('8e4cce6d-6d41-4cd1-aa0a-6f5c6584096c'::uuid,206925,'supersede','098147D','2027-07-01'::date,'application_window','e7b5fd9e-7e2e-43f8-a2b9-f3edf90e8cca'::uuid),
('8e57c62d-42e4-45f3-9d17-3fb28dcf38ae'::uuid,216833,'supersede','117068H','2027-07-01'::date,'application_window','b38087c6-1311-4932-aa12-d76911688f07'::uuid),
('8e6d4bbf-266b-4168-8d76-7574baa1f575'::uuid,269967,'insert','103010H','2027-01-21'::date,'event_carousel',null),
('903383e7-7c89-4128-9df5-70a2ee0eb768'::uuid,206411,'insert','061495M','2027-01-21'::date,'event_carousel',null),
('9066bba2-9aec-4ed3-8267-0c544299a23f'::uuid,216825,'insert','066674A','2027-01-21'::date,'event_carousel',null),
('90744d39-de23-49ce-8abf-818ae215d023'::uuid,268576,'insert','121379C','2027-03-01'::date,'application_window',null),
('90ca4e5c-e864-42d5-81d8-06b93062759a'::uuid,269971,'insert','029361C','2027-01-28'::date,'application_window',null),
('90f78542-b02a-4b56-9b7b-4d204d9fac0a'::uuid,270223,'insert','074653F','2027-01-21'::date,'event_carousel',null),
('91a7f8a3-d039-4e5c-bd2b-07cdcababaec'::uuid,268961,'insert','058728C','2027-03-01'::date,'application_window',null),
('92480370-882f-4e8d-9cf7-4631198f775f'::uuid,218751,'insert','093141F','2027-08-30'::date,'application_window',null),
('9283f318-cbfd-4239-9583-3387397a47f5'::uuid,206870,'supersede','110733C','2027-07-01'::date,'application_window','9ea5bd64-c4b3-42c9-a9a8-a3fca02b6f19'::uuid),
('93cfd6e6-871c-44dc-918d-e906bf86637e'::uuid,268988,'insert','116202D','2027-03-01'::date,'application_window',null),
('93f3f8fa-051b-43e4-8c78-bedbe371522d'::uuid,216811,'supersede','103008B','2027-07-01'::date,'application_window','a0396fd1-2169-443a-b431-cb7fadf4981f'::uuid),
('9457c183-e11f-4398-9bc6-be3d3621dcd2'::uuid,270321,'insert','107669K','2027-03-01'::date,'application_window',null),
('948babad-babd-412c-9f0f-5455d273a6b5'::uuid,270232,'insert','118950G','2027-01-28'::date,'application_window',null),
('965876f6-b4b6-4815-9022-a071f9bbaa1c'::uuid,206410,'insert','098318A','2027-08-12'::date,'application_window',null),
('970f94db-5617-48da-892a-686948bb2e94'::uuid,206392,'insert','050587J','2027-01-21'::date,'event_carousel',null),
('9755bad1-6096-448e-abac-defa23ebb761'::uuid,268987,'insert','116202D','2027-01-28'::date,'application_window',null),
('97a79162-3415-4a58-ab9a-3acbeaf56fd9'::uuid,268976,'insert','088215B','2027-01-14'::date,'other_printed',null),
('984f49ee-7e3b-4910-a3e0-3b18775ddaaf'::uuid,269911,'insert','117068H','2027-03-01'::date,'application_window',null),
('985c0f0b-1016-4936-9402-d291c355657c'::uuid,206888,'insert','074577B','2027-08-12'::date,'application_window',null),
('991ee827-6703-4899-bf6b-0f2dbc3eba96'::uuid,206381,'supersede','095948F','2027-07-01'::date,'application_window','d89da0c2-952c-4578-9a78-b6d561168a78'::uuid),
('99d53c7d-4c67-429f-8abb-54d0fc759726'::uuid,204045,'insert','092772E','2027-01-21'::date,'event_carousel',null),
('9a153b0b-99ca-4a44-aef6-b39385038061'::uuid,268959,'insert','058728C','2027-01-21'::date,'event_carousel',null),
('9a343da3-121d-4ee4-a48e-2a818e77aef3'::uuid,206928,'insert','061509K','2027-01-21'::date,'event_carousel',null),
('9a4af47b-609c-483c-9394-5511bd569203'::uuid,206856,'insert','004005G','2027-01-21'::date,'event_carousel',null),
('9a7406c8-2f14-41cf-a08e-210fb0317499'::uuid,206917,'insert','074652G','2027-05-17'::date,'application_window',null),
('9aba8719-c116-42f9-9b36-52d987b9630e'::uuid,206920,'insert','074652G','2027-12-16'::date,'application_window',null),
('9acb7297-544b-4b4b-98dc-3f758426c2a3'::uuid,217233,'supersede','107625M','2027-07-01'::date,'application_window','93747454-d52b-45c8-9f8b-d2d75f0e0b96'::uuid),
('9ae9eebe-63fa-4772-887e-d8eb8f4903cd'::uuid,268965,'insert','107627J','2027-01-28'::date,'application_window',null),
('9cdf0b1b-1fa3-4d26-9c41-2f9761ec662a'::uuid,206859,'insert','004005G','2027-08-12'::date,'application_window',null),
('9d6a6410-83d1-40e4-8874-c28a4df11142'::uuid,206933,'insert','110823A','2027-01-21'::date,'event_carousel',null),
('9e6944be-ddc4-45d7-8071-06141e27672b'::uuid,206845,'supersede','121214B','2027-07-04'::date,'application_window','d43b3902-5087-4cc6-b09f-65bee419f3ce'::uuid),
('9ed1b6a3-209d-4df3-803f-0b7a14028429'::uuid,270332,'insert','110732D','2027-01-21'::date,'event_carousel',null),
('9f557c56-0151-41e4-af14-a5d76fd37e88'::uuid,206847,'insert','121215A','2027-01-21'::date,'event_carousel',null),
('9fb6ee74-5c8f-44db-be1a-aedbff121775'::uuid,269903,'insert','073667G','2027-01-21'::date,'event_carousel',null),
('9fcaeaae-851a-4484-9d55-4ac911497716'::uuid,204056,'insert','114106J','2027-08-09'::date,'application_window',null),
('a0182f3a-c59a-4487-9a2f-0333f6d6bdfb'::uuid,269915,'insert','092978B','2027-03-01'::date,'application_window',null),
('a0abe41c-1f12-4e01-b99d-dd14db25b98a'::uuid,269990,'insert','097865D','2027-01-21'::date,'event_carousel',null),
('a2138639-fa13-4ac8-bae7-69985bd10d8f'::uuid,269985,'insert','107626K','2027-03-01'::date,'application_window',null),
('a287ac6f-c718-4131-ae7b-2a38b374a164'::uuid,270006,'insert','115618K','2027-04-30'::date,'application_window',null),
('a312432c-f92f-42f6-b68e-c053e34e008d'::uuid,269969,'insert','103010H','2027-03-01'::date,'application_window',null),
('a3279b5b-613c-437c-bf91-0dc41fc2d968'::uuid,206849,'insert','050596G','2027-05-17'::date,'application_window',null),
('a3e4e574-0d6e-499c-a994-403c7fbc1f6d'::uuid,270310,'insert','108991C','2027-01-20'::date,'application_window',null),
('a3f53fd4-9520-4dad-81d3-351e646e08ee'::uuid,269902,'insert','061600D','2027-03-01'::date,'application_window',null),
('a4cbfbb9-3263-4d18-b451-8a881e630d0f'::uuid,270213,'insert','064468A','2027-03-01'::date,'application_window',null),
('a4d3372c-4175-4b65-9657-27bac5a3ba0c'::uuid,269973,'insert','014167F','2027-01-21'::date,'event_carousel',null),
('a62014ed-a202-451f-9110-3338234344bd'::uuid,268577,'insert','121379C','2027-04-30'::date,'application_window',null),
('a714a37a-cae3-40b2-bee1-7bb21a4d750b'::uuid,268975,'insert','088215B','2027-01-21'::date,'event_carousel',null),
('a8b269e2-9b8f-4bc6-93e7-7256fa64e92b'::uuid,269900,'insert','061600D','2027-01-21'::date,'event_carousel',null),
('a8ec7d23-89fe-45a1-a74d-660ee70972a9'::uuid,206844,'supersede','066675M','2027-07-01'::date,'application_window','f9d32233-9447-458f-b0e9-5488588249e0'::uuid),
('a927730b-4bcc-40de-bae1-988c8108668a'::uuid,216804,'insert','121383G','2027-01-21'::date,'event_carousel',null),
('a9eb76bd-9652-4b35-8fd2-44a9ef4c8c7e'::uuid,270239,'insert','117066K','2027-03-01'::date,'application_window',null),
('aa3966d4-16ab-49c9-a048-7860de3038ae'::uuid,268573,'insert','121207A','2027-04-30'::date,'application_window',null),
('ab1c2cf0-47c9-4129-ac34-27178b0e5bf6'::uuid,206867,'supersede','050568A','2027-07-01'::date,'application_window','d619dfb8-db2d-4029-b127-0c01dad08801'::uuid),
('ab1d9a2f-750e-41d5-812d-1416f0ae7170'::uuid,216846,'insert','043954E','2027-01-21'::date,'event_carousel',null),
('ad7f8e1c-629f-409c-b08d-05ce27ad9246'::uuid,206894,'supersede','013905G','2027-07-01'::date,'application_window','7a84c142-6440-4696-b7ee-5a1db5ca6bf6'::uuid),
('adb9d251-d7b9-4c1f-b36c-e59054e281e5'::uuid,268571,'insert','121207A','2027-01-28'::date,'application_window',null),
('adf68f7a-3f33-4c12-959a-318fd80d7deb'::uuid,216837,'insert','0100481','2027-04-26'::date,'application_window',null),
('ae96af94-7a3c-4fe7-b4ea-f086873dfc9b'::uuid,208595,'insert','096301D','2027-04-05'::date,'application_window',null),
('afb4610b-3b87-418e-a5a4-d2a1b06d5897'::uuid,206901,'supersede','058728C','2027-07-01'::date,'application_window','a534e4ad-4c1e-4ec7-8e43-c1c1efa8f7fc'::uuid),
('aff37932-2555-401b-8478-be5d17730fcd'::uuid,216814,'insert','098149B','2027-01-21'::date,'event_carousel',null),
('b01d992e-a78f-4677-99ca-496278a49455'::uuid,204054,'insert','114106J','2027-01-21'::date,'event_carousel',null),
('b1d8d213-24e1-43e7-b56a-f490f08138d0'::uuid,204051,'insert','043995G','2027-01-21'::date,'event_carousel',null),
('b22e5826-9f90-4867-a145-aa856730c2ef'::uuid,208748,'insert','043957B','2027-01-21'::date,'event_carousel',null),
('b2e96574-1e5c-4053-9d9e-44cfc0cade46'::uuid,268985,'insert','092979A','2027-01-28'::date,'application_window',null),
('b31609b8-658b-4b3c-9246-fafbd53b38e8'::uuid,206891,'supersede','104514J','2027-07-01'::date,'application_window','bd4a6f0b-8e78-4904-89c9-cf9be977806b'::uuid),
('b417aa7f-d10a-4725-8e86-b0734a62e1af'::uuid,206424,'insert','043994G','2027-01-21'::date,'event_carousel',null),
('b45cfda7-978e-4e2f-ac1b-006d9c7a133e'::uuid,268971,'insert','027245A','2027-01-21'::date,'event_carousel',null),
('b49fdafa-3ab2-4777-b688-21cdbec6bb9a'::uuid,217232,'insert','118499K','2027-01-21'::date,'event_carousel',null),
('b4e98957-901b-460c-9417-6317a750c788'::uuid,270005,'insert','115618K','2027-01-21'::date,'event_carousel',null),
('b51bfd58-7148-4a59-917d-cab3504aa535'::uuid,206416,'insert','072466C','2027-08-12'::date,'application_window',null),
('b58d5ace-1453-449d-ba8c-1136bbdb484c'::uuid,270320,'insert','107669K','2027-01-28'::date,'application_window',null),
('b82b2907-5bf3-4473-b02c-aac0c5386c7b'::uuid,269994,'insert','098520K','2027-04-30'::date,'application_window',null),
('b876d1bb-038a-4906-9641-8c25f9ff883c'::uuid,206418,'insert','023985G','2027-01-21'::date,'event_carousel',null),
('b8dd81e2-eb91-422e-b2a4-c5f766dab398'::uuid,269917,'insert','003868A','2027-01-21'::date,'event_carousel',null),
('b990014d-014a-403f-8899-a2ac63d0c219'::uuid,206892,'supersede','121207A','2027-07-04'::date,'application_window','1092e21a-7696-4bd1-afa7-da16b1322c91'::uuid),
('ba23768c-7051-4226-9f3a-f663c2a2108f'::uuid,216806,'insert','061517K','2027-01-21'::date,'event_carousel',null),
('ba6e1ee7-8bc8-42fa-b0bc-1dc4c58159e2'::uuid,206434,'supersede','107665C','2027-07-01'::date,'application_window','51ded9ff-f238-4cb0-b73b-a19c90960783'::uuid),
('ba904615-3e6c-4e83-90ff-34ffd26d5311'::uuid,269897,'insert','049888F','2027-01-22'::date,'application_window',null),
('bb6b0b27-bce4-48d8-90af-2591fd73c8f2'::uuid,268957,'insert','095951M','2027-03-01'::date,'application_window',null),
('bca2c994-9edb-4d63-ba48-fc633b7a9357'::uuid,204055,'insert','114106J','2027-06-14'::date,'application_window',null),
('bd0dc544-df49-4ecd-8a0f-9ac997ef30a1'::uuid,268998,'insert','115619J','2027-01-21'::date,'event_carousel',null),
('bdfbfcc9-d2f5-4f0f-a7ae-fee86d10732c'::uuid,206900,'insert','105741A','2027-01-21'::date,'event_carousel',null),
('be5f3b2d-ef33-486e-8b9b-c7f4fe5ea5ad'::uuid,270009,'insert','080069E','2027-01-28'::date,'application_window',null),
('be783f8a-c1e9-4364-9af8-8820d9775351'::uuid,268962,'insert','058728C','2027-04-30'::date,'application_window',null),
('bed97c95-7b79-454b-aaf2-aa75578b6a4a'::uuid,208607,'insert','103850A','2027-01-21'::date,'event_carousel',null),
('bedd9c60-f209-4696-a3a2-c927a8707f54'::uuid,208744,'insert','061497J','2027-01-21'::date,'event_carousel',null),
('bf36e480-bb85-4208-a34d-0f24b42aa7d2'::uuid,206414,'insert','072466C','2027-04-15'::date,'application_window',null),
('c0b3e2bf-85e5-4829-9042-9eb0721d2217'::uuid,268945,'insert','018629D','2027-03-01'::date,'application_window',null),
('c270f931-9d0c-4de2-9486-1f173eec7683'::uuid,270533,'insert','121216M','2027-01-28'::date,'application_window',null),
('c2ce7709-b08b-4bd2-bb85-7d2c3e52541b'::uuid,206886,'insert','074577B','2027-04-15'::date,'application_window',null),
('c312f246-752d-4b3e-a783-39279558767b'::uuid,206931,'supersede','095950A','2027-07-01'::date,'application_window','d1406be5-ae7c-48a7-a523-b75f81bde9ab'::uuid),
('c3a51a0b-2f9a-4bf3-b49c-e658487e8f4f'::uuid,216815,'insert','043964C','2027-01-21'::date,'event_carousel',null),
('c42dcadc-9a59-49c9-ad36-e6ccc77f3888'::uuid,206383,'insert','061504D','2027-01-21'::date,'event_carousel',null),
('c4ca53f7-c2ea-4ee4-a6b4-18a8f374465a'::uuid,206876,'insert','006092J','2027-01-21'::date,'event_carousel',null),
('c4e5925b-0515-4460-9f0c-133071516e49'::uuid,208684,'supersede','079914E','2027-07-01'::date,'application_window','5ad88d1e-88a0-4f8b-8591-64421a12f1cc'::uuid),
('c500b8fd-aa36-4df2-85c0-095e0168952b'::uuid,268983,'insert','0100582','2027-03-01'::date,'application_window',null),
('c5c86eac-558f-49dc-b45b-10c8943640d3'::uuid,270535,'insert','121216M','2027-04-30'::date,'application_window',null),
('c640b09a-2df6-487e-8470-24c9bb1a7f37'::uuid,206887,'insert','074577B','2027-05-17'::date,'application_window',null),
('c6f2d89d-97cf-4965-9e1c-69c385c654ff'::uuid,268943,'insert','018629D','2027-01-21'::date,'event_carousel',null),
('c707f2f4-ff9d-443d-bed3-d5043a8f819b'::uuid,268941,'insert','077744A','2027-01-28'::date,'application_window',null),
('c7325871-d7d2-4052-86b2-0cc881fdefb6'::uuid,208270,'supersede','080069E','2027-07-01'::date,'application_window','3a7885b6-aa87-4431-beb0-bba3305cc2c3'::uuid),
('c74c9176-49ba-42b3-9352-bd946a7e2d84'::uuid,206875,'supersede','018007A','2027-07-04'::date,'application_window','563ab15b-c687-410e-be23-50050771674b'::uuid),
('c7792cc3-5c9c-4bcf-b1a8-488891f50b50'::uuid,270312,'insert','066675M','2027-01-28'::date,'application_window',null),
('c7c6a377-ce08-413d-83db-2586e8051db0'::uuid,206857,'insert','004005G','2027-02-11'::date,'application_window',null),
('c80857d6-7f7e-4dbf-853b-88f89183d05a'::uuid,206428,'insert','080702G','2027-01-21'::date,'event_carousel',null),
('c80f419b-4292-4ab0-99a7-10234c63368e'::uuid,268974,'insert','027245A','2027-04-30'::date,'application_window',null),
('c907a002-fdc3-4450-9f9d-7f5f215d06ee'::uuid,208596,'insert','096301D','2027-06-28'::date,'application_window',null),
('c94ffd51-3611-47e5-a06a-1622f744c3ae'::uuid,268948,'insert','121217K','2027-01-28'::date,'application_window',null),
('c97a1b42-7b22-493d-87ae-a54c289a30a4'::uuid,269920,'insert','003868A','2027-04-30'::date,'application_window',null),
('c990828c-66af-4aa9-9290-872afa78e388'::uuid,206850,'insert','050596G','2027-08-12'::date,'application_window',null),
('c99cc7a5-0e12-44e1-ac12-3f6b1e3e47e5'::uuid,208743,'supersede','112416M','2027-07-01'::date,'application_window','545f11cf-01ad-48cd-a36b-e7d175da3aee'::uuid),
('ca682fb9-1ffa-4d78-b00a-eeb3b2e9ea6f'::uuid,218748,'insert','093141F','2027-04-15'::date,'application_window',null),
('ca8f0f92-f832-41f9-8281-246b1ad7dad9'::uuid,269930,'insert','068615G','2027-03-01'::date,'application_window',null),
('cab23cca-8458-4f4a-9cdb-4db1d613f675'::uuid,206919,'insert','074652G','2027-08-30'::date,'application_window',null),
('caf271f0-a54b-4ced-ba05-99a2568fe9ef'::uuid,268955,'insert','095951M','2027-01-28'::date,'application_window',null),
('cafbace6-27ce-4d73-85c2-099f67177fe1'::uuid,270333,'insert','110732D','2027-01-28'::date,'application_window',null),
('cb36114b-8c09-4683-8f69-3e6b7d355e4c'::uuid,206868,'insert','0100030','2027-01-21'::date,'event_carousel',null),
('cc470f6c-d35f-4a70-9791-e0d1eb1fc771'::uuid,216818,'insert','121385E','2027-01-21'::date,'event_carousel',null),
('cc4cbf12-a942-495a-a755-63239e437672'::uuid,269894,'insert','043753C','2027-01-21'::date,'event_carousel',null),
('ccd7e686-52b3-4675-93c9-98b15d134b20'::uuid,206858,'insert','004005G','2027-05-10'::date,'application_window',null),
('ccec9ebe-7ae6-48b1-8ad9-b8079deec863'::uuid,217231,'insert','0100027','2027-01-21'::date,'event_carousel',null),
('ccf5bfa2-d5ce-4064-be71-24771df33db8'::uuid,208750,'supersede','096505C','2027-07-01'::date,'application_window','b6f436f4-b3e8-443c-96db-c1f699cbbe89'::uuid),
('cd09ccb0-0aa8-4289-a370-bbdac3b31a68'::uuid,206884,'insert','074577B','2027-01-21'::date,'event_carousel',null),
('cd4811f5-51e8-43f5-bd3f-7e3abf90b7c2'::uuid,270315,'insert','079872K','2027-01-21'::date,'event_carousel',null),
('cde9dbfd-1542-436b-a34c-d5bc3d1188e2'::uuid,269892,'insert','051616A','2027-01-28'::date,'application_window',null),
('ce2f8e17-f968-433c-8937-68d0eaab7bfb'::uuid,206426,'supersede','114112M','2027-07-01'::date,'application_window','530705ab-0a2b-4bcb-9cba-c393e720d2a0'::uuid),
('cf53aaf6-3787-49b3-bd82-0e458dfaa419'::uuid,268973,'insert','027245A','2027-03-01'::date,'application_window',null),
('cfee1667-52a1-4127-a714-084becaf0e25'::uuid,206927,'supersede','041280C','2027-07-01'::date,'application_window','9d9ea28f-c679-43a2-bcba-09a453aec2e5'::uuid),
('d03acb0d-3f77-44bb-b156-2ce736a05422'::uuid,208745,'insert','044001B','2027-01-21'::date,'event_carousel',null),
('d0a082e4-ed96-4516-8a03-158f9456f5c6'::uuid,270325,'insert','0100657','2027-03-01'::date,'application_window',null),
('d0c6f52f-4a98-4714-bb9e-953a9b5b9c8a'::uuid,216817,'insert','061492C','2027-01-21'::date,'event_carousel',null),
('d15d4e29-3092-4b08-ade4-1fb24a18900d'::uuid,269907,'insert','007289K','2027-01-28'::date,'application_window',null),
('d19368c4-d8e9-4afa-a49d-38a6b97851e6'::uuid,206399,'supersede','072465D','2027-07-01'::date,'application_window','4245f157-ab7c-401c-80c4-4b59f70fc3bf'::uuid),
('d1b0e502-112a-458e-85ce-3c2e51829d18'::uuid,206879,'supersede','098146E','2027-07-01'::date,'application_window','fb1788a9-b17c-4b6f-b199-6dbbaf117a14'::uuid),
('d1b3f7a3-7424-4a12-ad26-dc7b42c72b42'::uuid,206936,'supersede','121217K','2027-07-01'::date,'application_window','08b616e8-9361-4b7c-8024-a41de5316054'::uuid),
('d2147221-57f8-4a36-a869-c7a036c247e6'::uuid,206889,'insert','074577B','2027-08-30'::date,'application_window',null),
('d2cc3f17-e728-41ba-a7cd-8881e69d627e'::uuid,268950,'insert','121217K','2027-04-30'::date,'application_window',null),
('d2ee1341-145f-400c-a4bc-1e89d071627f'::uuid,206866,'supersede','064462G','2027-07-01'::date,'application_window','9f871163-71e3-4825-a1bc-1efa220c23a2'::uuid),
('d4908fd5-7178-488b-877d-b887845298c6'::uuid,216807,'insert','050586K','2027-01-21'::date,'event_carousel',null),
('d4c9c59f-414c-47ce-98d0-200c3e7e2317'::uuid,269996,'insert','107621D','2027-01-28'::date,'application_window',null),
('d4ddf6a0-6a70-4c33-ac8e-87dda9592335'::uuid,270002,'insert','117067J','2027-01-28'::date,'application_window',null),
('d525a897-44cf-4b13-bbd3-adb779bb7e39'::uuid,206855,'insert','0101413','2027-08-12'::date,'application_window',null),
('d5f249f0-7320-438c-b383-375ce50288e8'::uuid,269981,'insert','114118E','2027-01-28'::date,'application_window',null),
('d61394a4-c1a2-4a06-ab34-9aaa596ca14a'::uuid,216813,'supersede','116202D','2027-07-01'::date,'application_window','bf20b8c9-cf42-45f8-b440-c9b0aeeea029'::uuid),
('d67d6a43-b0da-4473-98d4-2d9bbd9b0c8c'::uuid,270230,'insert','095950A','2027-04-30'::date,'application_window',null),
('d74677e3-8436-4408-a471-bca1008dac37'::uuid,206896,'supersede','117077G','2027-07-04'::date,'application_window','1276dcd5-cf47-4718-8aa3-934e1e93b20a'::uuid),
('d76223e7-7474-4976-8b12-75535a05111c'::uuid,268939,'insert','077744A','2027-01-21'::date,'event_carousel',null),
('d7e0f930-c0a5-4326-9c8e-4c2a24ff1885'::uuid,206389,'insert','043962E','2027-01-21'::date,'event_carousel',null),
('d8f6f724-cc7c-436c-965a-90a132653b72'::uuid,269913,'insert','092978B','2027-01-21'::date,'event_carousel',null),
('d944c9b5-b8f9-4c3a-9ded-91387acfd2fc'::uuid,269993,'insert','098520K','2027-03-01'::date,'application_window',null),
('da36e8e9-bab2-4395-9d41-184e7613c0a4'::uuid,269968,'insert','103010H','2027-01-28'::date,'application_window',null),
('dabbdcbc-fb9c-446e-90e0-05a8a136b3da'::uuid,270240,'insert','117066K','2027-04-30'::date,'application_window',null),
('dbd06c38-dc66-4b41-b42a-a58c0933deb9'::uuid,206924,'insert','065874A','2027-01-21'::date,'event_carousel',null),
('dbf9f255-d492-4031-9fb6-b4319ec02061'::uuid,206878,'supersede','121379C','2027-07-04'::date,'application_window','0c41e336-788c-4461-aec1-9dcd3f7f5d9e'::uuid),
('dc0d999b-ae4a-4397-9115-d9c3518be0c4'::uuid,269992,'insert','098520K','2027-01-28'::date,'application_window',null),
('dc460654-e331-4e42-a1e4-31ecdaadbd0c'::uuid,206903,'supersede','118501K','2027-07-01'::date,'application_window','ed0f4012-7211-4e7c-936f-d938123a883c'::uuid),
('e06eac97-6441-4f3c-8c5f-722c1285c143'::uuid,206394,'supersede','077744A','2027-07-01'::date,'application_window','4aec7a62-6d74-4082-820c-e9c4f6c39362'::uuid),
('e0a3579d-412f-4e74-b928-b24dff90dc3f'::uuid,270222,'insert','114113K','2027-01-28'::date,'application_window',null),
('e0b93840-16db-45e4-909b-1b0c4185a53b'::uuid,206916,'insert','074652G','2027-04-15'::date,'application_window',null),
('e0d589a1-7397-4cbf-aa86-dffd72d6561f'::uuid,269906,'insert','007289K','2027-01-21'::date,'event_carousel',null),
('e118b2da-1abd-4dfd-88b2-e6009da55d93'::uuid,270236,'insert','110733C','2027-03-01'::date,'application_window',null),
('e18577da-8824-4e58-aa56-68151793a1bd'::uuid,216848,'supersede','051616A','2027-07-01'::date,'application_window','f2aa2276-f91a-459a-b875-48f9e37fa6d3'::uuid),
('e1d49c36-544d-41dd-bfc9-d2a7e6ce37d9'::uuid,206437,'supersede','102612A','2027-07-01'::date,'application_window','dfe92de7-5f0c-4e0e-b9e1-8b20e3ab5711'::uuid),
('e1f4a76e-58dd-454c-a282-5b58ae0b0188'::uuid,269929,'insert','068615G','2027-01-28'::date,'application_window',null),
('e1f7a9ec-1cd1-46af-8162-2f8c675fa426'::uuid,268942,'insert','077744A','2027-03-01'::date,'application_window',null),
('e23c7f04-9c74-412d-b864-fa52edc018fd'::uuid,206883,'insert','102741C','2027-01-21'::date,'event_carousel',null),
('e2d00014-8136-45bd-85a3-c80f5305af47'::uuid,206422,'insert','043960G','2027-01-21'::date,'event_carousel',null),
('e2f644ec-f97e-4a82-aa05-34be347c75df'::uuid,270214,'insert','064468A','2027-04-30'::date,'application_window',null),
('e3a4dbb0-45ba-4a54-bec5-51cd822b747e'::uuid,270000,'insert','054627G','2027-04-30'::date,'application_window',null),
('e3b62e9b-dd5a-4ba1-bb36-16f24a1cf5c5'::uuid,206419,'insert','023985G','2027-02-11'::date,'application_window',null),
('e42f1264-56df-4ee5-bb99-dcfba48fa7d6'::uuid,269901,'insert','061600D','2027-01-28'::date,'application_window',null),
('e488645e-536a-4c50-9a1d-b607e83bf01b'::uuid,208586,'supersede','054623M','2027-07-01'::date,'application_window','b81ac3a4-2525-420c-82e1-484cc88f4919'::uuid),
('e4bebe29-9921-4d2a-a62d-3a9b8fcec69c'::uuid,206861,'supersede','020853M','2027-07-01'::date,'application_window','d99e3ac9-eee3-4d76-b06d-d604eec77776'::uuid),
('e63f1a19-c0b3-432a-8da7-9ec75b635591'::uuid,206909,'supersede','064468A','2027-07-04'::date,'application_window','4bf32bf7-0bb0-4b5d-a338-4228a9906f6e'::uuid),
('e6a9cf23-8359-49a6-b533-a652cc52c006'::uuid,206433,'supersede','0100657','2027-07-01'::date,'application_window','e284ad95-7e81-44d2-8bd8-5c4616176c74'::uuid),
('e6d221cd-e1bd-4dda-aadd-85f7bc10ea4c'::uuid,268982,'insert','0100582','2027-01-28'::date,'application_window',null),
('e788577b-a5de-4ddd-a0dd-f2afa5027c0e'::uuid,206415,'insert','072466C','2027-05-17'::date,'application_window',null),
('e7faca88-c5f3-404f-8946-48ae971afc7f'::uuid,206945,'insert','102809K','2027-05-10'::date,'application_window',null),
('e85aa624-6e6d-4d63-adae-0beadc713c1d'::uuid,218746,'insert','093141F','2027-01-21'::date,'event_carousel',null),
('e8632a0d-8bb7-45f8-b14d-a387536cdc5b'::uuid,268978,'insert','088215B','2027-11-30'::date,'application_window',null),
('e8acdce7-d39d-41b9-8178-86c1a4297fb2'::uuid,206854,'insert','0101413','2027-05-10'::date,'application_window',null),
('e91548f4-f25a-4b00-8fce-23c3fc60ea24'::uuid,208598,'supersede','107669K','2027-07-01'::date,'application_window','46ad9233-5d00-46e3-ada7-54ed9c4978de'::uuid),
('e940579c-e793-4ece-adbc-a7e680531653'::uuid,216808,'supersede','064466C','2027-07-01'::date,'application_window','c9246b34-0f87-4557-a5d7-64c7e16cddab'::uuid),
('e9422072-fabd-419d-92d6-8a179c981503'::uuid,270010,'insert','080069E','2027-03-01'::date,'application_window',null),
('e95c8e5e-b14c-4b8a-91f3-bf1f1cfdcde9'::uuid,216827,'supersede','0100582','2027-07-01'::date,'application_window','161326e6-a4d7-4c81-9f0e-70d0b7b9c2b7'::uuid),
('e97ef7df-47de-4ec8-afe7-3e9131c6f816'::uuid,206937,'supersede','074653F','2027-07-01'::date,'application_window','cde6fa7b-9c99-4f8a-9d42-9357ad1e458d'::uuid),
('e98c9776-65d7-40f6-b524-795dd99fb72c'::uuid,216802,'supersede','061600D','2027-07-01'::date,'application_window','d8e5d185-8b62-47fa-b628-bba3baf9a123'::uuid),
('ea098abc-f00d-4b73-bb45-37c85a14d300'::uuid,270231,'insert','118950G','2027-01-21'::date,'event_carousel',null),
('ea5762d1-53ab-4dfc-a352-91d0846d7921'::uuid,268989,'insert','109150C','2027-01-21'::date,'event_carousel',null),
('eadf8a1c-025a-4f8c-b8e8-27168a8f12cf'::uuid,206914,'insert','074652G','2027-01-21'::date,'event_carousel',null),
('eaf6a1ef-15bb-43ea-b2cb-5f5043c55218'::uuid,206391,'insert','043951G','2027-01-21'::date,'event_carousel',null),
('ecf8362b-52dd-4522-a26d-71d7152f2aeb'::uuid,216820,'insert','041070B','2027-01-21'::date,'event_carousel',null),
('ee5d44b8-ea53-4593-8c22-d16effeaeb1d'::uuid,270237,'insert','117066K','2027-01-21'::date,'event_carousel',null),
('ee9836b2-a473-4702-8412-f0847d87fe7e'::uuid,269912,'insert','117068H','2027-04-30'::date,'application_window',null),
('ee98f60d-7cb5-4b59-b401-d2ea084d136e'::uuid,206388,'insert','107671E','2027-01-21'::date,'event_carousel',null),
('f00d21d6-8579-4f13-b8ef-946e9be654f6'::uuid,268991,'insert','109150C','2027-03-01'::date,'application_window',null),
('f05a9a47-8764-42db-aaf4-6d675e20c218'::uuid,206443,'supersede','117067J','2027-07-01'::date,'application_window','37f6fdd1-35a8-4138-9750-f980dc45214b'::uuid),
('f1034dd6-0127-4f2c-8b70-1d7fb8f6ef0b'::uuid,270001,'insert','117067J','2027-01-21'::date,'event_carousel',null),
('f1440978-3cca-40b9-9cab-ca6e3df30528'::uuid,206864,'insert','018030B','2027-05-17'::date,'application_window',null),
('f27e8d37-4d1f-4f85-85bf-2c301d87cc8e'::uuid,269928,'insert','068615G','2027-01-21'::date,'event_carousel',null),
('f2d207b3-6123-4081-8603-aef7db6623f5'::uuid,206430,'supersede','110731E','2027-07-01'::date,'application_window','d7d46aff-b1aa-4e12-9a7b-17b2ad0df934'::uuid),
('f38eefa6-fdec-4f09-84d5-b496cad59946'::uuid,270220,'insert','118501K','2027-03-01'::date,'application_window',null),
('f4677941-1ad3-43d7-a3d7-e410f5c202f6'::uuid,208603,'supersede','092978B','2027-07-01'::date,'application_window','25d299e6-70d5-4cf3-9971-a685d4f1c3de'::uuid),
('f4730bc2-828d-414e-861b-8fb75f659be0'::uuid,216801,'supersede','110732D','2027-07-01'::date,'application_window','3b055fa3-5a64-4496-a7c1-889c69cd996b'::uuid),
('f4dddaad-fdcc-4f3e-adb3-b38f23dfd118'::uuid,206421,'insert','023985G','2027-08-12'::date,'application_window',null),
('f508292b-ea4c-40d4-ab89-af5228124b25'::uuid,208605,'supersede','007289K','2027-07-01'::date,'application_window','1718f515-1ea5-4e6b-89c5-b1926394235e'::uuid),
('f5cbd5e1-9be3-495f-ba2c-60d31256f543'::uuid,206926,'insert','121384F','2027-01-21'::date,'event_carousel',null),
('f6972229-e74b-4213-8465-5e825cc330f1'::uuid,208588,'supersede','121377E','2027-07-04'::date,'application_window','67f2308f-3017-43a1-ab6f-9e1aa58e5f2e'::uuid),
('f6a32e9c-cc63-44a7-b60e-ee0c40dfb560'::uuid,206382,'insert','043999C','2027-01-21'::date,'event_carousel',null),
('f74eb2a9-d8fb-4517-8022-5e41c76d13fc'::uuid,270334,'insert','110732D','2027-03-01'::date,'application_window',null),
('f914d757-6802-4f07-b5df-6cbe63d8000d'::uuid,268631,'insert','121377E','2027-04-30'::date,'application_window',null),
('f98270d8-712e-4bd0-88a8-c5beec512e27'::uuid,270212,'insert','064468A','2027-01-28'::date,'application_window',null),
('fa8019c6-5db4-4d69-845e-9f00851b4fed'::uuid,269988,'insert','068620K','2027-01-28'::date,'application_window',null),
('fae754e5-abb5-4384-82b3-9e3f3f4d327b'::uuid,206406,'supersede','120916B','2027-01-21'::date,'event_carousel',null),
('fc12a9b2-5cfd-433f-8596-06744f0bd68a'::uuid,206390,'supersede','114118E','2027-07-01'::date,'application_window','862b4c26-3eb0-42a0-b601-049ad314c898'::uuid),
('fcb78f7d-05b5-41be-906d-82000e4f1ff9'::uuid,269995,'insert','107621D','2027-01-21'::date,'event_carousel',null),
('fcfee9c6-513e-4b19-b894-c477ce0169de'::uuid,270331,'insert','102738J','2027-03-01'::date,'application_window',null),
('fd16db5d-683c-4786-a2f0-c7d3651b226e'::uuid,269978,'insert','105743K','2027-03-01'::date,'application_window',null),
('fd81e91f-7d24-4fc6-8335-a3094b3d5d99'::uuid,270322,'insert','107669K','2027-04-30'::date,'application_window',null),
('fdd0828f-228b-44ce-a384-364f856e1b68'::uuid,206932,'insert','048085E','2027-01-21'::date,'event_carousel',null),
('fe975b75-9fb6-4ea7-ae6a-401fba7b70f6'::uuid,268992,'insert','105742M','2027-01-21'::date,'event_carousel',null),
('feb0a6f3-d5b5-4cfe-ba42-2baeb3ca1bad'::uuid,208742,'supersede','0100818','2027-07-01'::date,'application_window','02ace6f7-fecf-4807-9b82-a18ee1de9dcd'::uuid);
create temp table p0_state (k text primary key, v bigint) on commit drop;

-- 0. Preconditions (read only)
do $$
declare v_pv uuid := '982fb12f-41ed-4358-9d1b-d7422b3089dd'; n int; v_md5 text; v_bad text;
begin
  if not exists (select 1 from pipeline.engine_provider_controls c where c.provider_id = v_pv and c.paused) then
    raise exception 'P0_ABORT: Curtin is not paused (engine_provider_controls); nothing changed'; end if;
  select count(*), md5(string_agg(row_id::text, ',' order by row_id::text)) into n, v_md5 from p0_manifest;
  if n <> 485 or v_md5 <> '455f064f2b0fb7ebe3815f9a9e083a0e' then raise exception 'P0_ABORT: manifest is not the reviewed one (% rows, md5 %)', n, v_md5; end if;
  if (select count(*) from p0_manifest where write_type = 'insert') <> 379 or (select count(*) from p0_manifest where write_type = 'supersede') <> 106
     or (select count(*) from p0_manifest where restore_row_id is not null) <> 104 then raise exception 'P0_ABORT: manifest counts differ'; end if;
  -- idempotency: a completed run leaves every manifest row withdrawn
  select count(*) into n from p0_manifest m join catalogue.course_intakes i on i.id = m.row_id where i.status = 'withdrawn';
  if n = 485 then raise exception 'P0_ALREADY_APPLIED: every manifest row is already withdrawn; nothing changed'; end if;
  if n > 0 then raise exception 'P0_PARTIAL_STATE: % manifest rows are already withdrawn; investigate before any change', n; end if;
  -- every row exactly as reviewed
  select string_agg(m.row_id::text || ':' || coalesce(i.status, 'missing'), ', ') into v_bad
    from p0_manifest m left join catalogue.course_intakes i on i.id = m.row_id left join catalogue.courses c on c.id = i.course_id
   where i.id is null or i.status <> 'active' or i.intake_year is distinct from 2027 or i.start_date <> m.start_date
      or c.provider_id is distinct from v_pv or c.course_code is distinct from m.course_code;
  if v_bad is not null then raise exception 'P0_ABORT: rows changed since review: %', left(v_bad, 900); end if;
  -- every receipt is the D74 write that created the row
  select string_agg(m.receipt_id::text, ', ') into v_bad from p0_manifest m
   where not exists (select 1 from pipeline.admin_control_events e where e.id = m.receipt_id and e.target = m.row_id::text
                       and e.action = 'pilot_write_v1' and e.detail->>'by' = 'D74' and e.detail->>'write' = m.write_type
                       and e.detail->>'table' = 'catalogue.course_intakes');
  if v_bad is not null then raise exception 'P0_ABORT: receipts do not match: %', left(v_bad, 900); end if;
  -- manual protections are preserved: no manual intake lock on any manifest course
  select string_agg(distinct m.course_code, ', ') into v_bad from p0_manifest m join catalogue.course_intakes i on i.id = m.row_id
    join pipeline.manual_locks k on k.entity = 'course' and k.entity_id = i.course_id and k.field in ('intakes', 'all');  -- as security.manual_fact_guard reads them
  if v_bad is not null then raise exception 'P0_ABORT: manual intake lock on: % (review these courses separately)', v_bad; end if;
  -- restore targets: the inactive valid Semester 2 row of the same course, with no identical active row
  select string_agg(m.restore_row_id::text, ', ') into v_bad from p0_manifest m join catalogue.course_intakes w on w.id = m.row_id
    left join catalogue.course_intakes r on r.id = m.restore_row_id
   where m.restore_row_id is not null
     and (r.id is null or r.status <> 'inactive' or r.course_id <> w.course_id or r.start_date <> date '2027-07-19' or r.intake_label <> 'Semester 2'
          or exists (select 1 from catalogue.course_intakes x where x.course_id = r.course_id and x.id <> r.id and x.status = 'active'
                       and x.start_date = r.start_date and lower(btrim(x.intake_label)) = lower(btrim(r.intake_label)) and x.intake_year is not distinct from r.intake_year
                       and x.campus_id is not distinct from r.campus_id and x.id not in (select row_id from p0_manifest)));
  if v_bad is not null then raise exception 'P0_ABORT: restore targets not as reviewed: %', left(v_bad, 900); end if;
  insert into p0_state values ('curtin_active_2027_before',
    (select count(*) from catalogue.course_intakes i join catalogue.courses c on c.id = i.course_id where c.provider_id = v_pv and i.status = 'active' and i.intake_year = 2027));
  raise notice 'P0 preconditions passed: 485 rows, 379 insert, 106 supersede, 104 restores; Curtin active 2027 intakes before: %',
    (select v from p0_state where k = 'curtin_active_2027_before');
end $$;

-- A. 379 insert receipts through the governed route, batches of 50
do $$
declare b bigint[]; r jsonb; tot int := 0;
begin
  for b in select array_agg(receipt_id order by receipt_id) from (select receipt_id, (row_number() over (order by receipt_id) - 1) / 50 g from p0_manifest where write_type = 'insert') x group by g order by g loop
    r := security.d74_receipt_withdraw_v1(b,
      'P0 Curtin intake recovery (Platform Admin approval 15 Dec 2026, escalation e): the date is an application opening or closing date, or an events-carousel date, read by mapping v29-v31 dated pattern; not a commencement date',
      'Platform Admin (PASTE-CURTIN-P0-INTAKE-RECOVERY)');
    if coalesce((r->>'withdrawn')::int, -1) <> cardinality(b) then
      raise exception 'P0_ABORT: a batch withdrew % of %: %', r->>'withdrawn', cardinality(b),
        left((select jsonb_agg(x) from jsonb_array_elements(r->'receipts') x where not (x->>'withdrawn')::boolean)::text, 900); end if;
    tot := tot + cardinality(b);
  end loop;
  if tot <> 379 then raise exception 'P0_ABORT: % insert receipts withdrawn, 379 expected', tot; end if;
  insert into p0_state values ('insert_withdrawn', tot);
end $$;

-- B. 106 supersede receipts: withdraw the wrong row and restore the valid row it replaced, under the governed fence
do $$
declare v_courses uuid[]; v_claimed uuid[]; v_fence jsonb; s record; n_w int := 0; n_r int := 0;
        v_reason text := 'P0 Curtin intake recovery (Platform Admin approval 15 Dec 2026, escalation e): a D74 supersede replaced a valid commencement with an application or event date';
        v_actor text := 'Platform Admin (PASTE-CURTIN-P0-INTAKE-RECOVERY)';
begin
  select array_agg(distinct i.course_id) into v_courses from p0_manifest m join catalogue.course_intakes i on i.id = m.row_id where m.write_type = 'supersede';
  v_fence := security.mdg_governed_begin_v1('p0-curtin-recovery:' || txid_current(), v_courses, array['intakes'], null);
  v_claimed := array(select x::uuid from jsonb_array_elements_text(coalesce(v_fence->'claimed', '[]'::jsonb)) x);
  if exists (select unnest(v_courses) except select unnest(v_claimed)) then
    raise exception 'P0_ABORT: courses held by another governed writer; run again later'; end if;
  perform security.mdg_present_v1(v_fence);
  for s in select p.*, i.course_id from p0_manifest p join catalogue.course_intakes i on i.id = p.row_id where p.write_type = 'supersede' order by p.row_id loop
    update catalogue.course_intakes set status = 'withdrawn' where id = s.row_id and course_id = s.course_id and status = 'active';
    if not found then raise exception 'P0_ABORT: % changed while it was being withdrawn', s.row_id; end if;
    insert into pipeline.admin_control_events(area, action, target, detail, actor)
    values ('intakes', 'd74_receipt_withdraw', s.row_id::text, jsonb_build_object('decision', 'P0 Curtin intake recovery paste: withdraw of a D74 supersede',
            'paste', 'PASTE-CURTIN-P0-INTAKE-RECOVERY', 'receipt_id', s.receipt_id, 'write', 'supersede', 'table', 'catalogue.course_intakes', 'row_id', s.row_id,
            'course_id', s.course_id, 'class', s.class, 'before', jsonb_build_object('status', 'active'), 'after', jsonb_build_object('status', 'withdrawn'),
            'restore_row_id', s.restore_row_id, 'reason', v_reason, 'actor', v_actor), null);
    n_w := n_w + 1;
    if s.restore_row_id is not null then
      update catalogue.course_intakes set status = 'active' where id = s.restore_row_id and course_id = s.course_id and status = 'inactive';
      if not found then raise exception 'P0_ABORT: restore of % did not apply (changed, or the same-month guard held an identical row)', s.restore_row_id; end if;
      insert into pipeline.admin_control_events(area, action, target, detail, actor)
      values ('intakes', 'd74_supersede_restore', s.restore_row_id::text, jsonb_build_object('decision', 'P0 Curtin intake recovery paste: restore of the valid row a wrong D74 supersede replaced',
              'paste', 'PASTE-CURTIN-P0-INTAKE-RECOVERY', 'withdrawn_row_id', s.row_id, 'receipt_id', s.receipt_id, 'table', 'catalogue.course_intakes',
              'course_id', s.course_id, 'before', jsonb_build_object('status', 'inactive'), 'after', jsonb_build_object('status', 'active'), 'reason', v_reason, 'actor', v_actor), null);
      n_r := n_r + 1;
    end if;
  end loop;
  perform security.mdg_governed_end_v1(v_fence, 'p0_curtin_recovery');
  perform security.gdam_publish_v1(v_courses, 'courses', 'intakes');  -- search follows the withdrawn and restored rows
  if n_w <> 106 or n_r <> 104 then raise exception 'P0_ABORT: % supersedes withdrawn (106 expected), % restored (104 expected)', n_w, n_r; end if;
  insert into p0_state values ('supersede_withdrawn', n_w), ('restored', n_r);
end $$;

-- C. Post-checks inside the transaction (any failure rolls everything back)
do $$
declare v_pv uuid := '982fb12f-41ed-4358-9d1b-d7422b3089dd'; n_wd int; n_act int; n_res int; v_after bigint; v_before bigint;
begin
  select count(*) filter (where i.status = 'withdrawn'), count(*) filter (where i.status = 'active') into n_wd, n_act
    from p0_manifest m join catalogue.course_intakes i on i.id = m.row_id;
  select count(*) into n_res from p0_manifest m join catalogue.course_intakes i on i.id = m.restore_row_id where i.status = 'active';
  select v into v_before from p0_state where k = 'curtin_active_2027_before';
  select count(*) into v_after from catalogue.course_intakes i join catalogue.courses c on c.id = i.course_id where c.provider_id = v_pv and i.status = 'active' and i.intake_year = 2027;
  if n_wd <> 485 or n_act <> 0 or n_res <> 104 or v_after <> v_before - 485 + 104 then
    raise exception 'P0_ABORT: post-check failed (withdrawn %, still active %, restored %, Curtin active 2027 before % after %)', n_wd, n_act, n_res, v_before, v_after; end if;
  raise notice 'P0 recovery applied: 485 withdrawn (379 governed route, 106 supersede), 104 restored; Curtin active 2027 intakes % -> %', v_before, v_after;
end $$;

commit;

-- Post-execution verification (read only; run after the commit):
-- select i.status, count(*) from catalogue.course_intakes i join catalogue.courses c on c.id = i.course_id
--  where c.provider_id = '982fb12f-41ed-4358-9d1b-d7422b3089dd' and i.intake_year = 2027 group by 1;
-- select count(*) from pipeline.admin_control_events where detail->>'actor' = 'Platform Admin (PASTE-CURTIN-P0-INTAKE-RECOVERY)';   -- 485 withdraw + 104 restore events
-- Website v3 / Zoho v3: S1-Build runs the consumer read-back workflow for a sample of the affected courses and checks every revocation.
-- Re-admission: Curtin stays paused; the 312 queued keys keep their proofs untouched until the mapping is corrected and qualified.
