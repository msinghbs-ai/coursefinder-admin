# Phase 4: pinned copies with no page text reading (release 189 §5)

Read-only, by S1-Build, 25 Dec 2026 08:15 AEDT, for COORD-S1's on-demand `page_text_v1` reads before the run 5 re-pin (release 187 §8). Cohort `AU53`, cutoff `2026-12-24T18:30:00Z`, the pin rule of Pilot #2552 (release 189 §3: only copies that back an active value; an unreadable active copy replaced by its address's own readable copy). Release 187 §8 counted 601 course pages under the earlier rule; under #2552 at this cutoff it is **500 course-page copies on 43 universities**.

## The query the harness uses

A pinned copy has no page text reading when no `page_text_v1` result of that copy and its signed hash holds text (`scripts/untether/equivalence.mjs`, `setSql`, `without_text`):

```sql
not exists (select from pipeline.reader_job_results t
  where t.evidence_id = pins.evidence_id and t.evidence_sha256 = pins.content_hash
    and t.route = 'page_text_v1' and t.status = 'ok' and nullif(t.output->>'text', '') is not null)
```

`pins` is `pinsCte({ cohort: 'AU53', cutoff: '2026-12-24T18:30:00Z' })` of the same file. A reading of the same copy made after this list closes it; the set digest does not change (it holds copies, not readings), but the count `without_text` in the pin does.

## Out of gate C scope (release 187 §8), counted only

| Linked through | Stored as | Copies |
|---|---|---|
| scholarship | scholarship_ai_page, application/gzip | 257 |
| course | regulatory_snapshot, text/csv | 92 |
| campus | regulatory_snapshot, text/csv | 83 |
| provider | regulatory_snapshot, text/csv | 53 |
| course | source_snapshot, application/json | 36 |
| scholarship | source_snapshot, application/json | 31 |
| course | provider_course_page_text, text/plain | 19 |
| scholarship | scholarship_page, application/gzip | 1 |
| scholarship | scholarship_candidate_page, application/gzip | 1 |
| scholarship | layer2_extraction_input, application/json | 1 |

The 36 course `source_snapshot` JSON copies and the 19 coverage-sweep plain text copies are not pages; a copy linked through more than one kind of entity is counted once per kind (866 distinct copies in all).

## Course-page copies by university (evidence ids)

### Adelaide University (1: markdown 1)

Provider `de2201a1-69ee-40ff-b6aa-0e54e535e6c0`

```
959a89f8-9ea4-4f71-a60c-a3672badb82d
```

### Alphacrucis College (2: html 1, markdown 1)

Provider `cb666a5e-3874-45b9-9e77-588cd9f750ab`

```
f91e5bdf-e85e-4c28-b21b-12462466fd06 6fb1f981-2cca-4667-925a-62bb314624a0
```

### Australian Catholic University (5: html 2, markdown 3)

Provider `030992c3-72c6-452d-8a3b-10ceb0fd77f2`

```
71de1e2b-50d8-48ba-8a6e-f03b606c9a75 c14c9c8b-3d0f-4a50-828b-88b89ed63f74 47c32091-5f60-4fdd-a304-b957a4c680c3 cf11e13f-d8ad-452d-af99-12d784232317 d8611eff-bb09-4bc5-a93c-60fc5684fcab
```

### Australian National University (71: html 70, markdown 1)

Provider `e47a940d-186f-4a17-bb22-2b794b73248c`

```
087f1a16-a2ee-4b5c-b80b-3d939bfb7632 08e20de2-4cb6-49a1-b794-6c0a3ab9b2f5 0a8b6f8d-44ba-4638-8427-5b4d6fc6542f 10c07cc5-d5aa-4bbd-9f36-dd1f3a556335 19b918c6-6609-4469-b8b8-a247a0feda44 295880ad-c9bb-42ae-92d8-72abda863f76 33f889e5-cf78-4fb5-851c-0c5109a27acb 35b506f9-6661-407e-afdc-0669e3a84273 3a42138b-da37-4e08-a6b8-287f943da4a3 3f8b8da5-d6d9-4079-a431-e9e1b10f3912 42104fd5-2d08-4ea9-b2b9-24f9e1a807cb 47f94b75-14bc-4b49-9bc4-84caf52c94ab 486d3be8-c701-4cbd-9c51-57012e5e1ad4 49b1cf2d-9906-46ba-8e95-85411eaa9863 4c7f385d-e5df-4f33-bc51-a99b71a524fb 502fd8c5-0d53-475d-b4c1-c180cc8f137a 5241719b-7485-4799-80f3-bf76344dbfd2 52bc99b3-dec3-43e5-bad6-18bb5c3aa834 5356ace5-5ab4-4c3d-a357-ed491ad25520 5a215d86-478b-422e-a927-3f82bb442d1f 5f986611-a10f-40a8-ac45-76568f594e60 61e1b1b9-847e-4c7d-9e8f-a640b5178698 65bf8eb4-aa79-458d-a2ed-7a6c68f77a1c 666ddb56-3792-437c-ad1d-0a48a0d8115b 6678f78c-2046-4075-8cc6-7093e87ecd43 67d002b0-1955-4bb3-9f2a-4b8bea5c42c1 6c154b84-be16-49d0-92bb-b0d105132d01 6fdcc2dc-baba-46b6-91cc-57c3efd41957 7196a2ea-a459-40f1-a3df-f7ee4eac8032 739487b3-d7af-42fe-930b-d93c2ac5be80 79cbfd94-77cd-4e9c-a0ee-2a7813fbff41 79f8b57a-03e6-440b-87dd-a7c75903b9d7 913be268-f631-4a13-8817-c175eb7f0396 915880f0-4dcc-47d2-9c60-9f79249f20f7 92486971-2144-4158-ba9a-247cf525df8b a04acb35-e65d-43f3-8427-7116cbd843bf a1d3060e-9b2b-4269-9f72-11c15e4e607c a6a8cf5c-db23-4b43-a098-8474016e512e a76b7075-45ed-4043-b7f4-a96208b91390 a88c6f4f-1af3-44f0-9799-c614db79b307 ab4cfeb0-eca4-4323-afbc-fc5062be0a8b ac446d89-01e1-4036-837b-d84fd6eec3a9 ad9682a9-3a56-4b1e-87e5-37fe085d1e09 b52a4e75-8d3d-49cf-87cf-3e6e0da77e5a b792f0b4-32ba-43f4-8748-5682dea597be b885ba96-c28d-47be-9c5f-a7d2c65ee4c8 be6a5d4e-7411-4c7c-af38-e690c51bf356 c343fda5-0b57-4421-94cc-9b3197c337cb c5644e15-0cce-4903-912f-5af492b91ce4 c5e4fbdd-bc5d-40d7-b5c1-c01c7d0192d8 c777de0a-9141-47d6-b40c-82ec81ac182b cb52916f-88d2-4f92-b007-6976aaf8314e cd606763-c27f-444f-8cc9-309717adface ce1ce7c9-86e5-440b-b3ce-a84d97801858 ce7d60b2-6a20-406a-b1b5-b03df3b53079 cedf6871-8ba0-47d7-8af7-2e51f3d7efc4 d2ef3367-e229-462a-a485-6fd92fd53275 d520f534-3d42-4a11-8731-4e6a9dbffa38 d8699aaf-d9a4-409d-bdf8-0d65c190105d e1e271c3-38bc-4c46-bf8d-055697c4820b e8105643-3900-4ce8-8d1a-5dd4c10b90ad e818e38e-df55-4801-9d3b-351c26c8b349 e9a21696-d753-4427-a34e-2d8a26e7bb99 eb3a42b0-611f-401d-b45e-d38f0246dde3 ed8c7a35-07c3-4259-ae88-8079051ea111 f4efb088-755a-4b09-97c1-34c1d0ea7006 f63b8fa4-8bf6-4565-8d10-603b6f35b687 f6f86cb1-c9be-4aca-a0b2-7437f26613e2 f80a3bb6-debe-4cc7-b5b3-e671bca92d21 f93d7990-1151-4332-b294-e58cc9b736d6 a9189b15-65f3-440e-8b3f-c38ea9937ba5
```

### Australian University College of Divinity (5: html 5)

Provider `11e427cd-da7a-4f6f-b18a-99426b4d3b25`

```
0db26e82-6410-4b1f-8171-414519b90504 1baf5716-76d0-43c4-ab27-ca2c00efbffb 2f791b0e-a51b-4df0-8dd2-fc612b2a67bf baccf100-460b-4805-8b64-536d21e0cf5b e560fc4d-67f8-4570-b190-3b71d644f724
```

### Australian University of Theology Limited (3: html 2, markdown 1)

Provider `95a1f220-4617-4ea1-81e5-b50debd72404`

```
5d8dcfee-7727-4ca5-b7b1-a53a564fc45a 9552a256-051b-4935-a3f8-d008308f9d36 8ce2f913-6597-4dcd-a399-f8a0cc766cfc
```

### Bond University Limited (2: html 2)

Provider `739948f6-6338-4ee9-8d0c-a8c8e953c29d`

```
ba37b92b-f25f-40ba-8552-2e19fe575b91 d4e6ac48-5a22-453d-8fc6-3435e5ccb3e2
```

### Central Queensland University (4: html 4)

Provider `f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6`

```
04a192d1-01ae-4f46-bd96-01811b5388b9 09232de5-03e5-4625-b5a8-203652176575 6f0ebbdd-229a-4e58-b2c6-c197af50813d b30303b4-fd4f-46bb-9276-818762f78d72
```

### Charles Darwin University (4: html 1, markdown 3)

Provider `6f5cb7f7-7c70-4c06-970f-f368c3a786e2`

```
ae611ff6-980e-42dc-b7b8-f48ab3b7cf21 51af5fe4-3edc-4fe7-94ad-60e0c13c411e 67481fa9-6f56-4f97-89bb-d9671ca40e80 d2f471ea-c511-4737-a8ac-23cdfd30f53b
```

### Charles Sturt University (4: html 2, markdown 2)

Provider `f34fae5e-b5b9-4c82-a6ca-44bf0803020e`

```
3107bb82-9a5b-4999-bac0-6b28ce80e54b edd919c3-8b0c-42b1-8209-9fe1fad62302 0910c7fb-276a-48e0-980e-ed47f4749992 65b3ae21-ff15-40d1-9c74-8979b5fa3ebd
```

### Curtin University (5: html 4, markdown 1)

Provider `982fb12f-41ed-4358-9d1b-d7422b3089dd`

```
4f36cd13-435c-4f90-b4f3-0c7050be1070 5584075d-c107-45e6-978e-0d4e5694155e b4510778-7b17-4e03-bc9d-9c77de861109 ce9a1ded-378e-47ea-8927-25cf420623b9 271d7a18-24f7-465d-9483-60bfb5491a72
```

### Deakin University (Deakin) (1: markdown 1)

Provider `c5c5d225-3d4c-4e41-8275-78eddd261073`

```
93c20b20-0036-452e-b8fb-23cd5ca37501
```

### Edith Cowan University (8: html 7, markdown 1)

Provider `fac03540-a412-4c76-a5ab-cd338d7760db`

```
03f83d08-0f78-453f-923b-86a5f6e7c0bd 2169afcc-30c5-4801-9f42-005573ef6520 8b65c2e6-ffc0-46b2-a2fc-9b25042e081b b3e7b960-cd8d-4f08-8d64-304aba7180c8 cd70b56b-86b4-47ae-8ae2-f829dca6222d fd0d9487-edae-43b4-b92c-b6651a9268f2 fe9e2029-9ed0-4f0b-8820-5ac15b41ab61 3fbbcb50-8a72-487f-8b8a-cf1a78a7a6e7
```

### Excelsia University College (1: html 1)

Provider `c537423d-028a-4b06-b135-003f2c6c393d`

```
72510807-e6d7-49a5-bf84-e1df8c0b9cdb
```

### Federation University Australia (23: pdf 1, html 3, markdown 19)

Provider `9cc8ef21-52ec-4c18-849a-598ba1072459`

```
8a79576f-136e-4571-bf62-98dac3fa48a0 525d8135-22cf-4c05-ac50-2a8c462d9a16 64eb8cc5-b8e3-40eb-8b48-621d1b00309b b0782b4c-fc77-4a7c-b5f4-7e22c8020e76 02f67a60-2419-40a2-89a9-337162846c32 16f8b63f-6ec9-4f72-b688-7a696e2c232c 235e9190-0023-4267-bb68-9551cb1a6a90 2f7fd9cf-cfd5-485d-bc67-50282241747b 3c3092e7-f221-45f5-adc4-3a389e3d66c0 47677167-30aa-4202-ad68-5fec0393d96d 5a67aca4-9d6b-4b65-a2c5-8744330291dd 61109e23-73ce-4d7c-8fd8-f5dc91cc82f3 68b43d70-aadb-4b79-8a8f-aedd2a77fa2c 84e8ba9f-01d4-4a04-a6f9-7962a288ef92 91506b77-34c5-4b30-9871-4501cf5bfd8d 9ecec931-ba0a-4ab2-a054-70e383c7a362 a538bb3b-9200-4892-a871-b980ba4d2451 a8fbac6d-9a07-4f9a-ac51-8792fcb5163f ab3f4b22-c615-4559-ab4a-1e80eb9f8e8c deb710d5-74dc-4e43-85c1-81b390124ff3 e98ff147-14a3-4131-bb67-81088ab18829 e9d0d46d-9486-4a76-9e78-31fabc0245f7 edd6e2f7-afc0-4782-8af1-a2aac86a6df9
```

### Flinders University (31: html 31)

Provider `0a42da16-8df1-4439-a929-4dfdd04b6d83`

```
0686d709-7548-4a80-88ba-7830e42bab09 09e783fe-91df-4f26-8a48-9c5a86341e02 0b2b4c39-6e28-4a1c-bb6b-877f6c6b5fb6 13c7861d-f36e-44d5-90eb-68413e22dc25 14275010-c6ef-443f-aafe-08fd7282b35c 221babf8-83d3-47dd-af5f-627bc38cc0d7 231f0efa-ac03-42cf-85d3-73545f399158 33a8d453-9e1c-4574-bcbe-852a9e2e6fde 38f537ff-e7ab-418c-8b42-724a936da2dc 66a9c2ef-f0f2-43a2-a23e-00f68501fad4 7092b869-25a8-42bb-8f17-8abb342529b9 72d9a186-889f-4187-af9f-deebaefebbcf 871fab42-b777-4be6-8a2b-b8b6a5403c02 89c34388-d0dc-4590-b6fa-b7a7e04a1b1f 8e74c443-7694-490e-8f83-3df5dd322772 90174125-42df-4539-a011-cc86b3e5edd2 9b04c196-94bd-4c3d-97e3-406f581b948b a0e53513-e47f-4cbf-9381-3786cbbb1748 a2cf0ce2-b86e-4193-a620-c9e70a2f80a0 ae46d624-0346-4b15-9dff-5169bbd6a8ca b04bc0bd-b3af-4134-8f4c-e49b92299fa1 b5ead22f-805e-4885-9845-cbe08c5cb5eb bd8c93e2-bddd-4e93-9018-6fa703f93e22 c0f705dd-d339-4694-88d2-89bec41d87a2 c8923bb8-b4f0-4267-826c-369c191a7113 ceeef44b-35c6-4d52-9ffc-087b53132079 ebed8f6f-fb56-49ee-a93a-0a880071a86e ee004e0c-64b9-45ae-b9f2-c9c2d36db21c f65bf9a7-70d7-4c39-8580-477e3c6d0d43 fa6e9a64-f55a-4403-8316-4c2007bd3fb3 fc8034f1-a06b-4837-8dd9-bd839499b957
```

### Griffith University (3: html 2, markdown 1)

Provider `36086f5e-9fe0-4878-aa40-1897a7d8cb24`

```
33afa0f9-87d0-4904-97c1-1352e67e45c3 7c817792-6f4f-4921-9327-e590c2eac79f 37dea896-4285-4d09-8cbf-c6f119437755
```

### James Cook University (1: markdown 1)

Provider `fe6af182-f5ca-4a3c-bfb4-b0773ff1b113`

```
e2bd9738-76f6-4965-91ac-006c4e2bd6e9
```

### La Trobe University (22: html 21, markdown 1)

Provider `4f86e09a-557c-4544-a0a3-3eb5dc8468a9`

```
0206ff55-f101-40da-9d61-563df99d9de9 0b0c02b7-9f0b-4abd-a952-5d68f12888ee 2bf6c424-3110-4206-b21d-1bb8465ef94b 3035cdc4-8eaa-4df4-bd9b-1558e2cbfb1c 3c645bef-2866-4ace-94a4-90c18be325d0 530df559-8d59-4d72-9bcf-1c1698d9f6bd 5eac2b40-2276-475e-bcc5-7b22fa7e79b1 61ea30db-83d6-461c-8a5b-1ae3b0c0f92a 88069055-906d-4ed4-aa6e-1fb674352026 8d78fe79-6663-498e-a96e-04d995c4f1cd 96a4a7b7-fd7a-42d3-8347-549122683e87 a74a021f-a5a3-47c2-a204-bf2f7a9062f5 ae08b6b9-74e1-4e05-8034-a2803206b783 b52d2263-cd24-4d1e-8afd-fd727df5e1f3 c676d3ed-1b76-4922-9906-fe2baf740ea6 c9a951fd-c4a7-4780-b9b7-bf9d22c6ec97 d100f073-3657-472d-b4e4-1f99283cc41c de29eba3-785e-4e24-935f-1ae984e589ab dee6f9e6-9834-4e90-a802-e8091dd40717 ff92cf20-8953-4a0d-bf4c-5bc87a9254f5 ffb80010-2447-4f87-bfcf-d540135ebf4f 1ab18d64-384e-405c-9690-dad972387d6f
```

### Macquarie University (61: html 61)

Provider `188103a5-1aba-4f99-bd3e-0416659086d3`

```
05c72a78-6bbe-4872-8ad5-f4be6676c255 078abe95-a7ea-445a-accf-dce2165ce83b 0b54bec1-f890-4aa6-8cbf-19a14286d4b6 103613ba-985e-4646-a004-78060480dd31 19378b89-5de7-444d-b2a8-1b82fa771f33 2bc42daf-e1dc-49ef-b369-c9f958642ec1 3024e826-6f20-4ade-b6f3-f365cb289f44 358e6245-4200-4a97-a338-4772f1b3b4ab 3c2190f5-6b11-4b88-b9ec-f154aced04ea 3cd3ad8f-88f7-401d-bcf7-390d50210fc7 3f47949a-9873-474f-943a-07f20c23ac4c 4095d246-7ad0-43c1-87ac-1f5f0e94e871 4602cbaa-b663-4f3b-9625-179df0624c6b 4b227413-5fb6-4a21-9977-627ad36bad49 4b31686c-dfff-4e1a-99aa-81166659e1c6 4c87a260-cb2b-442b-a42b-86a04db73b0c 4ea0d0be-3021-4c2e-9b2a-a37a9aa2c8aa 51a900c6-cd45-4804-90d0-59ace68a8021 546e85d3-538d-410e-9f73-663f64524e2e 59f94f0e-0fe9-4a30-9e3f-a94da4b01d8f 67f38671-fa6e-467e-8f92-f3748abdb2fa 6ea7abdc-5efc-42ce-9f4f-31b52396efed 772de99e-34af-4e5b-a445-765352866473 793d610a-35f6-4310-8880-94c89fec8990 7cfcc66d-cc41-4564-8f0b-3db52263ffc6 7e4c94f0-dd53-4083-b8f7-8c82395b8e0e 81a87323-52e6-4867-99c9-3e7d318d7b44 84c51f3a-9995-4e2f-97aa-17007a92c400 8543ba67-a22e-4c1e-ae54-5e819d0a67fd 9224a1b7-8a50-4eff-88cb-c4c3756fac98 9a2b9199-b3f7-40f3-b57d-7f61f9929263 9a2bf852-de2e-40f9-abb6-4fb94a03f354 9bc1667e-475e-4000-a9cf-edf10e6876a8 9c24e75f-0367-46a2-95cf-ed57ebee6d02 9d9cfa17-79f2-4f40-894b-227c315428a4 a107a621-40c8-4b05-a131-8589cdd459f4 a1c76122-9f85-499d-8ec7-c82ffb141463 a283ab39-900f-4a33-ab03-e0d5344fe3e5 b7818b99-e8c7-4be6-a2ea-7c77241cf5b1 bb812f91-7b1b-469e-9da2-565b406c3744 c1ab7721-db80-40c6-b141-05e07c2fb49c c381a321-707e-4521-b3ab-952abdbbf612 c5f8421c-723d-40a7-b3bc-94a0f4f1701e c7b63c13-e657-4e4e-85b9-8c4e7e12ab2f c94c8eb0-f976-4a59-9a52-e0f8e40387c8 c9f9ebaf-c0c8-4ad0-ab0c-3b590fee0ae5 ce4cb146-0360-469c-8512-ba2479d86e88 d47f5d91-a9ac-4703-b924-be9a54667abc daaa3de4-f861-4186-9db2-7b75c0d937c8 df210656-0471-4576-90df-41cde4365f1a df8fdbd4-5f20-43df-b540-b14e31e29e5b dfcee1c8-0d0d-4ef8-8ef4-22dbedbc53de e025dd86-a052-47aa-883a-b800a8b1607d e6068185-894a-4bd3-a54d-26717bd8436d e925a31b-a87f-4abd-8150-6a2354d39dc6 ee31a9ca-ba9f-4490-92cd-ecdd3ccc3a9e f4736e80-cdfc-4424-9762-7895c87ad99d f5f64ccb-a59e-44b5-aa6a-024411fd94c6 f8bd0325-a087-4c74-9be9-6f4e77c81724 fbacdf03-b183-4c92-aaee-3aa4f38ab2a4 fdc1c23d-0394-436b-a9e4-040d2d692f7b
```

### Monash University (3: html 3)

Provider `543b87b8-f0dd-4bc7-80d6-76252cfaabec`

```
0021caa5-6323-47e0-a810-2d1042cde246 2a77795c-8688-41a7-8985-18ab54ff0663 7f18a6f8-bd05-4fc3-9215-164bdb4a89d7
```

### Murdoch University (18: html 17, markdown 1)

Provider `fbe38fea-5f2c-4946-9097-1de27ea0940f`

```
0cdc8416-9e77-4856-8221-0b6932f87b79 396a5efe-44aa-48c3-bab9-6e3b4440a35b 4324f162-7009-4b9e-9231-0b765adf4984 51f9efab-bf1e-43c4-88d2-f5a237b42322 5d2441ec-35bf-40b5-b318-5499e8e20b67 789c8030-a130-43ff-94a1-03484a0fe264 89a79f46-87f8-4845-b083-6dd13dd7cacc a3e34374-7a13-4773-a8d4-24100e742bcc b5217d35-b83c-474e-97b9-a8abbb60037b c3ae4369-6dcd-4dea-9c9f-16b07df80e0e c5765ace-cad5-45b4-82e2-eabef24426c3 ca36e6ae-ccf1-4e56-a026-6eef34f2c916 dec21bd8-94d8-4d8c-96f4-ae238012ced1 df959c26-050b-439a-b668-831d717b0243 ed538c43-f78d-4730-9fae-330b96fcab33 f48d6022-7135-4de8-aa0e-ba40b28b1f08 fbfb6656-9715-4c97-bde3-e0494557d0cf 29655324-e3cc-426d-8628-9e243f7e3771
```

### Queensland University of Technology (1: markdown 1)

Provider `2c4f515c-c146-4e90-ba8a-294130aa1f40`

```
719d9b21-1b89-40b3-b6fe-a496cf6843a3
```

### RMIT University (RMIT) (10: html 8, markdown 2)

Provider `8e1adb6c-e069-43db-9584-bd054255e702`

```
117ccea0-8f28-41f0-ad59-8a561d21cf4d 15cb7e56-ee7d-4ae5-b57c-e925bdc9d61e 1929e8b9-01e2-42eb-b459-a359f36817c6 232aac9b-dec4-4fc6-95d3-b861f615b240 32afb126-411c-4c54-97cd-b2f361cd430c 53749049-6886-4dbc-9578-f6387be106cf 54490141-906a-4b62-b7d1-90a168da561d 602ab4a7-53e3-419d-a7a1-2f06d54da8fc 03b3aae8-6a9d-42d8-b293-97883f49ea38 6e2a4899-3533-4a3c-a310-7315200b5111
```

### SAE University College (2: html 2)

Provider `141c895b-9fd5-4c10-9427-bf457593de37`

```
353bc0b0-ff70-4aca-90f6-c9420fe15a7d a342726a-5380-4fcb-b431-07680bf155e3
```

### Swinburne University of Technology (5: html 4, markdown 1)

Provider `349da14b-66b1-4c57-9dfd-6f9c36412432`

```
38d92fca-ee57-4406-8026-fe6be636d044 755ab2d3-ecbd-42f1-8575-993008bf25b1 d77ce801-6e13-4dd2-948a-ecc800d1adde d98ec164-9f87-4b6e-a9bf-aca9e980a7fe 71c30abd-7319-49bf-971a-64719e65eee2
```

### The University of Melbourne (UniMelb) (23: pdf 1, html 21, markdown 1)

Provider `de6d32b0-f91b-4dd0-a3da-a542f1aba5f2`

```
c929065c-dcc4-46de-bf76-ebe6401ecb57 0215f90b-af72-4843-8aef-80689f733e90 10a048a2-a90d-4f18-9ae8-50729928a39d 22e869cd-385a-49fe-822f-068928588155 23ff2b7f-afe5-4372-9eaa-6cee58d74258 2460d017-0dc3-40b4-8ee9-551fa4742293 3853ce08-b0da-4395-a705-e8f65f9d2c8d 4b08b453-c695-4729-9a51-5ce151fafe67 52730f43-68bf-432d-88ce-86b6686c680f 55043d3f-0a89-4341-b6b8-fa6aea3a63f3 5c644ace-1de7-48d8-a1ee-5776a7ffcf43 648e6296-3115-4fd2-b7cd-1ea4fe52de30 6942a32e-21da-4572-88dd-84f9b2681639 70dd2c68-fc5e-49ba-8ee3-72cb082c3c39 8d30c69d-1b8d-4c97-8663-b9eea8777326 94d3e9d2-d9ba-44b0-a1f5-21e6650dd8b3 b1468261-1308-4d22-ae52-8dcc616e01a6 b46f70e5-cb10-4498-96f6-4e4d181228eb c1ef935f-37d8-4e42-ad85-ae6b09bc42c7 c69cdb14-7610-42cb-8c1d-dc781be482b1 e344fbf0-6618-4394-b064-29586510012f f91bd9ac-613d-449e-9c04-3a2b3a01612f 59c21439-484b-41e5-88d8-6cafa314f9d1
```

### The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney (13: pdf 1, html 2, markdown 10)

Provider `1822b40a-8b13-44dc-8c37-106ae31bb447`

```
21d65cbe-5b40-4bda-9c0f-aa2e0306bc06 85437245-5e58-4b31-b9c7-a9485470f267 fdfce412-caea-4831-8f90-22c5ee3af5e4 2d3e9431-bc92-4091-8bdf-ae8bae0e2203 48eb006a-c478-43cf-9e29-1570dabd190d 5bcb2d42-2ff6-4374-8c96-0e2c8d6b718b 78bb6069-d558-4a60-b1b0-a55b1240a987 7dc36118-e5d5-4516-bc1d-48c960fb9583 a3bcb743-d4f4-4b13-b0f7-b6c5cbfc9048 b7481d58-dc52-4282-8868-d3dd077f3502 b766472a-93ac-41ed-9168-cc2db8e63bff cafadba0-441f-45b4-b27a-721b3b36c705 e6f9da48-06c4-4629-8465-cbd959080e03
```

### The University of Queensland (15: pdf 2, html 12, markdown 1)

Provider `e55396d2-869a-46ef-9d17-841c7eab1313`

```
12b74f38-5beb-4ced-8e20-1d9f8bb4127c de8b78db-b924-4ff8-b51e-a0d02b17ff9a 16015786-fcb5-40d1-8c2d-13c539be90f1 23d4e5f9-f48c-4bb3-8a29-bc5bfcec9b7e 3dc4567c-f58b-455a-89eb-ac2ff3fd74fa 496a690f-2c8c-46c1-ae18-892c12b81031 7afb5d63-79c9-485a-a8d6-6943c0ec08b8 87a7545d-a9d5-4384-b532-373f741f37a8 949c44b0-3249-4605-ad32-d0c6fef31a46 9b37db92-7735-46f6-926c-add0692b6f07 a2e2be4b-e656-4408-9b6a-5d6dd41d3d47 bb29fa80-f892-4430-9cc2-c9fa6e3a464e d3e72f53-7f9f-41f9-8c37-f073c77b2a12 f8dfe32f-656f-4ce4-9951-6744eaa378da bafacaaf-b073-4c4b-9ad8-0f51b473a27c
```

### The University of Sydney (26: html 26)

Provider `68022bdf-43e8-44b3-ac14-e9eed9f71e83`

```
03386b21-21e6-4289-8604-8fde8ae363d4 07baa1e9-531b-49cc-a584-ba9e3e5549b3 0f66d96b-6312-43ee-8e28-fd7089733dae 17dede98-daa4-488f-848b-9db5124fa1bd 1c978f2f-88e7-406a-a689-3869962073b9 23bae23f-4645-489a-9b41-eefc51135642 2798534a-4f74-4b70-9154-455e97f96b7b 460fab9f-d424-4feb-9e5f-696c2958cdfb 4770d870-b1ed-43a5-b7b7-9448725d8a16 52808cdb-0583-432e-8868-80c9542a6759 5e0bd146-6aeb-41d6-85fc-4da49f487624 62141753-c7fc-4b79-8f60-67f6d816365f 6d8089bb-efe5-4efd-8712-a1d6fabe345f 75ef6062-352d-4fe0-8e9e-1d0beaacade9 8507aa7d-718f-4170-9944-4c29918e259a 89349a0c-80e4-456f-9878-d723f3696570 945b96d2-8b0d-401f-982e-f40e49932ef2 97264afe-6ea5-4a7c-ad25-22bf34a0bd9d 9eb22be1-f7f0-49c7-8b0a-0ae24db6df68 aa13b014-168d-4678-8162-449050a54ee9 ab4f6bb8-b1cd-4b66-9168-363a8a55c4d5 b1079ddb-04ab-4ad1-8f63-880152d8d318 b70b718b-8f47-4687-9d8b-db432ad06efb d02cbed3-c1b3-4623-8f6b-af7a0d187d02 e03357c2-36d7-4353-9e8e-d814e8001308 ec2912b0-378b-421f-9130-de1814614af3
```

### The University of Western Australia (2: html 1, markdown 1)

Provider `9109fe0c-9f44-4e2d-a136-eb00dec24701`

```
5a80aac0-992b-4e9f-ac68-c0842e41b404 a72fb7c8-e4cf-4a77-a13c-ad6d29c2ca66
```

### UNSW Sydney (1: html 1)

Provider `22657140-1cb0-4fa7-91df-90518ea8b35b`

```
8d1970ab-0284-4453-86fb-00c843a00ec1
```

### University of Canberra (1: html 1)

Provider `0e1532b8-de30-4761-87fe-460684608633`

```
b3ddbebf-86d4-432f-963f-f11ac49bade7
```

### University of Divinity (1: markdown 1)

Provider `f4ed3151-b81e-46d9-8a6c-d7e302ab63ae`

```
2a91a258-ca0e-4171-8cfb-98441a11c5b7
```

### University of New England (1: html 1)

Provider `fa0e0d13-838a-42ff-b6a3-9cea84bd80b2`

```
d21942dd-5486-4a98-b9d7-55d92e64585b
```

### University of Southern Queensland (1: html 1)

Provider `551383f9-7732-4588-a843-dd2b97c13f6f`

```
fa65b0c6-648d-43e6-93e3-b8b7094fc49e
```

### University of Tasmania (UTas) (4: html 2, markdown 2)

Provider `719403bc-6957-4d21-af69-2b3b102df578`

```
27f34cef-88e4-4a70-8c66-435871164e89 74261c6a-cb0b-4eda-bed1-a25768822851 6d5d62c1-6d30-46dc-b6fa-e9aa014f5ee3 b760216f-d60d-42b7-a419-362f57181e80
```

### University of Technology Sydney (UTS) (6: html 6)

Provider `9d22a19e-c3f7-4012-b738-17bc0b481e7f`

```
49018fe0-b7ca-405e-859f-d69c9d1d21e0 789b1e0c-59c8-470a-82ac-dfa0c849b6dc 88af1a9b-30c2-418b-90f2-3a8f31a538d7 95f29071-2981-4a8d-8f9e-bae43f1dcb43 c2089260-5d01-4438-9d27-1fd5e68eeb6b fddb22e2-6abe-407f-b817-e85d808a158e
```

### University of Wollongong (88: html 47, markdown 41)

Provider `62e61a02-9fcb-4c5e-bb11-1c43bed6eee6`

```
0173b1f0-de50-4e19-a5c2-642ae364093b 1029018d-858d-4b3e-ab27-33a5602e8f7b 240492a6-b325-4e21-a90f-4c1da94f359f 25c12ea1-28ab-4569-8dec-564b22308748 2aea3f1b-59a5-467d-8538-716dbd773e88 32ff2036-5ab5-406c-9a4d-ff1383d702ba 35c3dbad-300a-4db4-b855-82bf1b0d69da 36a4d0d4-2124-42fd-93ff-c1a4cc5eac32 39d9f767-f574-45a8-94a7-54bcf4d08dc5 3a49c802-b43c-40af-a3e2-814f85bfb97c 3bfc81ff-0021-4177-823c-3de752cdcbea 4407dc46-c317-4f2a-993b-314560ae6b9d 4b399afa-7dad-4758-b43a-ffa618ed0a94 50937488-93d6-42ec-bc9b-64954c4131d4 5337d7b5-02d4-481a-8da6-9e86d33c4f27 55f7fb0a-cc2a-454d-8fb1-24fe22e601fe 59d1df69-2604-447c-ad52-b54ed3fd6c5c 5ac91f58-2bd0-49e4-9c62-346e0eb06b97 5c15cabc-92cf-4e6a-86f5-d7f83db37213 5d164ef2-ba50-4934-b0e2-9b333b66b0cc 60ec4173-a41a-42bb-ab6c-6f64158b4fea 64b460e8-b664-4e2b-918c-d31affda1f2b 7703114a-26fe-444b-8a74-55c379de717b 7b32f872-538f-48b4-913a-af1134621900 7efca8a4-df15-44c3-957b-cc2baa593b50 82083443-26cd-417a-822b-c038c4cfe68f 84e3ad3f-ee4a-45a6-9903-8caecfa0be8f 86cc77e9-9eef-475a-aaa1-1ff6a361d454 97b784b2-5c8e-4641-8430-1b9d561e5503 9bd370b4-d561-4d40-b885-746d1a720c6e 9d8933cb-8862-49b4-8c2c-2b4acafd7348 9ebce765-e2f3-4b12-8256-64e1b36c86a8 a6766ba9-1941-43d9-854c-d40f901da8bf a95b6d98-4e98-45b9-be58-9841b7e8ef08 b6f3610c-5a39-4ff6-8ab6-21e21c0eeb5c bb6691fa-2c54-4526-aa17-d8aff701e7cf bfbd4e7e-2990-4cdf-aecf-4d9b9f728775 c5065063-81e3-4384-b693-4f0a6870ca4e c82cd5c0-d511-4870-9d18-ea832a20a6a1 c880d7db-3f38-4287-adce-e73c53f59a24 cbfbb322-50d1-4a5a-87b7-9097601dfcc5 d6b91826-0831-42d0-8238-a6b70f939787 da55b28d-edd1-4bdf-afd6-22497f6c5294 e6927bf2-cf2a-4747-9d84-6ca830f6c116 ed2131ce-df46-4062-bc97-e949239948c4 fd301864-4ae2-4e57-86d2-3868b3251155 fde1c335-7062-4b1a-beb3-2bf94e1a8afa 08a95352-054c-4419-a4d9-511c84da7222 08cc4076-adbf-4187-ae5c-d82aad31d7db 08d8d525-981e-4aa3-a49c-abe3c67529f8 0a4b7bb9-70ec-4370-bd03-a2d851c65b44 0ba47959-4ab7-49d9-9901-65067ac3e535 161bf9ec-77e1-4689-becd-19be9a0b4a7f 2345ad22-8b3e-43e5-bb55-f4208e5fce73 2902c858-3b62-4d58-a787-c1a9b5642cbd 2eeb8ce3-8c06-4b9f-8e8e-53e33df99819 355ff9d3-b38b-4413-8f5e-fbd5f5e7f0e4 3690c845-d702-4a54-9785-6d7b3e429596 3c7e5a99-5539-4f4f-adcb-3f25cbe3a1e2 3f87aa42-c49b-47ad-893f-d4c96debc4c3 43a5ab7f-b8ec-4600-9fe2-62ec95869365 495455e6-d898-44ec-bcec-e69c12287b03 54b62f16-bfc3-4d32-b37c-cdaab751346e 738b9672-86d5-4baf-812a-af2a3049163b 7acc7247-cbf3-4899-a60f-74e71da71479 7d104292-b531-4c3b-8568-91beda075b59 7e071380-2a60-4a08-94dc-bda1e68dfda8 80c3cb21-e5f1-4eb5-a88f-47bf99caeff5 8399bdf3-3d64-4215-8f0a-41b67c0958e7 8beee4a9-37e4-480b-aad8-8a8b9d27655f 9b2374eb-7a57-449b-a257-b734d8915c59 9f394271-f97c-4477-8f76-55a3d07406b8 a061f8e3-7737-417e-a30b-8ac69003f67f a2d37390-47c9-4a25-8f55-5d60abc1f987 ac7c42c7-ff45-4292-93cc-df61d3adba27 b0b18a58-118d-4467-b131-da296dad3c0f b37908d4-95ba-4fa1-b82d-d5c4009e2ffd be11e8a4-c8a0-418f-82e9-6ef2fe62aab5 c179bda9-ef5d-4dba-a47b-beed705652e8 cd9fb333-d978-4842-ad61-356135ee9ebf db9f48fb-cab2-43d0-8221-75226acc0ebe de06b47e-7cee-446c-9925-ff27c189e521 def88d15-8adb-48ba-bd5f-754473db5316 e10c8633-27f4-40b2-8229-6b82c4ba3cee e68573c3-f348-4cbb-ac01-d40c29c81c0f f4ae0cc5-5eef-4730-976c-d333c9374bbe fc70bb80-026a-4d3d-87a5-d639721d72c8 fde11cc4-7d5a-4124-a089-8933f77f39a6
```

### University of the Sunshine Coast (4: html 3, markdown 1)

Provider `42ea5eb7-d243-4e4d-a780-22858a090377`

```
ab06f8af-7ea1-4a29-b4c4-1cca1ff9ce41 cdb85000-057c-4ea3-8488-a2ee1f8b8890 ecd0b08f-6377-43a6-875d-d164c82ead90 659fcb5b-a6b2-4a37-8a5b-0689657271a2
```

### Victoria University (12: html 9, markdown 3)

Provider `bac82321-ded7-4e10-a71d-b18f3ae4d1c7`

```
08f6639d-bf8a-4be2-8149-cd2f9ec5ebe4 2212ad7b-9c4e-4d5b-9569-7cfa0fea7aca 45a78bf3-1dae-4ca1-bf52-3ed8580d263f 60afc357-7862-4342-a302-219f4f2d531b 7f18a9ef-df13-4ea0-8a86-e01dba2024d3 ae7b1d93-7928-42c3-96bd-bb08382e555d cd9cf658-bec6-499a-91d7-b68ed03b0a6a d6acc512-5b3d-4ccb-aefa-31f1dccc4462 e08d63e5-182f-41eb-8511-c572d9c62b2d 32c9ac00-2340-4456-928e-de29a934e0d1 4c1f9cc6-650e-45f7-9f5b-7066feeb4205 b4c143d5-1697-4f9e-961d-938082d76a0a
```

### Victoria University (Sydney and Brisbane) (1: markdown 1)

Provider `0f5373c8-d724-4303-9267-739530a5ce53`

```
8b139156-2d98-4576-bcfd-fc44b4fdc0f7
```

### Western Sydney University (5: html 4, markdown 1)

Provider `1719c3ba-1ddf-483e-935e-c750124ba99c`

```
16854e91-c9c9-40df-8e06-413743281c97 449877d7-2a5e-426e-9e08-233c85bb2659 b6695937-b7f7-473e-817d-a0805e1335d7 ca861441-664a-4526-aabc-3fb0d456f108 de9c9270-8790-4a90-b9fe-aa46fcba5512
```
