# Untether phase 4: stored copies that fault (S1-Build, 24 Dec 2026; COORD-S1 release 154 D3)

From the phase 4 pin `eed8ff0b44fde2171d7a8d428bc02b3769b28b2670c481f06ad9273a2dafb4aa` (re-pin run 51484788748 on Pilot main 7484bf77, set `484a736a…f0cb`), whose run log now lists every faulted copy. **166 copies: 165 Markdown copies `STORED_COPY_UNREADABLE` and 1 PDF `PDF_PAGES_UNREADABLE`.** Every one is a run fault; gate C needs zero. They are captured again by COORD-S1 through the on-demand route (captures are not Build's), never excluded; S1-Build then re-pins once.

## Cause, found read-only

- **The 165 Markdown copies have no stored object.** Each evidence row has a storage path and a signed content hash, but no object of that name exists in the `evidence` bucket (`storage.objects`): the GET fails, so the runner cannot read the bytes. All 165 were captured on 3 Dec 2026 and their paths sit under one top folder (`pilot-au5`). Exactly 165 of the 336 pinned Markdown copies lack their object; every pinned HTML (7,556) and PDF (10) copy has one. The row says a page was stored; the store does not hold it.
- **The 1 PDF** is stored and its bytes are the signed ones, but the container's own PDF extraction (unpdf at the version `server.ts` imports, `pdf.ts pdfPages`) cannot read it into pages. A fresh capture of the same document may read; if it does not, it stays a run fault with that reason.

## By university

| University | Markdown copies without a stored object |
|---|---:|
| Flinders University | 135 |
| Swinburne University of Technology | 19 |
| The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | 7 |
| Western Sydney University | 4 |
| **Total** | **165** |

## The PDF the extraction cannot read

| Evidence id | University | Address | Captured | Pinned for |
|---|---|---|---|---|
| `19b8ad48-b1ab-452f-a560-95bd696a5e28` | Charles Sturt University | https://www.csu.edu.au/current-students/financial-and-scholarship/fees/course-fees/international-students | 2026-12-09 | 3 course entities |

## The 165 Markdown copies

| Evidence id | University | Address | Captured | Pinned for |
|---|---|---|---|---|
| `00a98be8-ef2b-4a77-ab73-f19b6a00e444` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `00d0bd89-f7cf-4199-8a8d-d8e5af963971` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `024e6b60-4e88-4af3-8eee-3c726be17178` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `03fc5f41-b0d4-4268-b849-4bd8c4b27922` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `05d8ae01-c143-4ce7-bbfa-a311cdc1a377` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `0858cf88-cc9c-4c68-9f8f-95796c4295b7` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `08c43140-8e37-4342-95e6-1c6b22a3090f` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `095f1d87-35bb-4111-9063-94c9f6c84d38` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `0eacdaeb-ae94-4c8f-8935-829fa06558a5` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `0f1ef0aa-6caf-473f-9881-c43baa8b4421` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `143414e0-78aa-42ff-9d72-8bb05ae531d1` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `15a19c9c-5bb3-4567-884e-0c3266f3a431` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `176b11b3-003b-4357-99d2-29a8ba54de32` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `1a802ca7-a206-48b4-ae45-5646e6cf1f1a` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `1abb9de1-61f9-4997-ba2f-eaa0662accc5` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `1aee075e-2dfd-49e8-8fcd-9a09adb63389` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `1d1166ee-ffa4-4d24-8422-fec066f69dc7` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `1d25b2fb-2fa3-4ea9-afa5-5fb1e36b0f35` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `1e630324-ba94-4964-9614-c9e4f63bfbab` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `216f7c12-d7ef-40fe-9e4c-e551459064b9` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `2190750f-63b9-4b58-949e-166d2b89fe2b` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `22b3a2da-57a5-4419-8a30-f503a5bb5930` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `2cc0b44d-8e69-4621-880c-8653c84a98dd` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `2f75ea40-f1ae-49b4-b09d-78a7f8e79443` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `32ed3ff4-601c-4aaf-ac4f-d9add03f0cc3` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `352f123f-a68b-45ba-9ffa-76282a7d1551` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `38834850-93a0-4a06-aa11-c81fd6985c6d` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `3906eebb-2824-46fd-b41a-1e0d10d3fa92` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `3c7753fc-10cd-43a3-bba6-bffea714c555` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `3c7dd08f-f3c7-4246-bf6f-c87cc5aa4b59` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `3cc240c1-187d-4057-85a2-8e1a7d53f9e4` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `3e71e414-d775-4ad0-9206-06b3dd05f96a` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `3fd88de8-0744-4f52-9e8a-1b3107b633d5` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `4180e61e-6536-4527-abc0-3560985b81b5` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `41ded532-6e49-4ed7-a7ac-a87e241d6ef9` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `4399acc0-56f9-4f8a-9a43-0eb308cc5b43` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `4af82da3-7b2c-410c-b343-6532f4c19447` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `4da7526d-ffc4-4cfa-85c3-71ee730273b1` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `4e09e637-6663-4676-8cc7-a389e78fbcee` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `50678149-d63f-4550-8bc9-f7042310fb21` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `53de562f-67da-4d67-bc68-690fa6d54f39` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `571c6c81-1973-435e-b2a7-d0088eb8a897` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `5b13e47e-23f8-4fe6-b418-2d93136a9ce7` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `5e237931-8fe1-439d-9b19-f58d5c1b4c42` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `5ed946b8-d697-43c0-b9f6-2ec23c076d93` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `5f854360-9191-42a9-967d-fe61f4b9c80d` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `5fbe9e6c-28cb-4065-98f8-fa7a2fa31825` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `62c4c1d1-6ac7-4365-ab37-e1bb60422dad` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `631819ba-c567-4f05-9561-433b6356bb78` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `652b3406-880a-4b5e-8180-84ec1dc13ad6` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `6570623c-2310-4b0d-8893-ce59cdd77446` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `6575c1d5-9999-42ef-949c-be22dd4f5b91` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `65a4b385-8cef-4c61-9697-cc02cf5c756b` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `68ba6954-2cea-4843-baad-b02c49da6689` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `68e8a49d-9f0a-4b2c-95e0-4ee0aafb0efd` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `6b0a8c42-7e1e-4b51-be95-0ed6f978f0d1` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `6b388e5f-9d89-45e4-9ef9-a39c6e838d8d` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `6b4bec48-4f7a-4633-9a4a-52401ec27208` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `6d86b886-6266-4ce5-b9e9-9555bc69f6c8` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `71ad7363-2fb6-4c06-a8a9-d53a90d0209a` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `71fa82ef-810a-4543-9fd9-80228ade312f` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `72319aca-2ee4-42cf-9f23-3b43b36f028c` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `74a5f78e-9658-430c-94f2-4e01656faab0` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `74dbc940-382b-4af3-b51d-9ec3dd2c9746` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `7630304d-20e2-4896-aa91-a97384e6701c` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `76ee4536-112c-429e-9ecb-0e40d8257c24` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `778dcf87-81a7-4301-8bd8-a4b7eae7eb62` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `7a197944-9f50-485f-8f31-d0038c36ba92` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `7cccf22c-5848-4ce9-89e4-d21b57ab7867` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `8195c6a5-1fd6-461d-a8a4-824d0808b76c` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `829f7762-aaaa-4bf8-9320-7ec2efb32736` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `8386f37e-6ce8-4342-a420-f842386201a6` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `8ad921c6-d524-4dbb-83e4-3a333529f9da` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `8b748d8c-b14c-4c44-8814-4b8825b4cbda` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `8cb62b03-1dfd-4605-9461-068b0f551d13` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `8cc7b883-22d5-4cac-82be-1ffdf3418975` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `8e372117-5dc4-4bf3-ad7d-882cc35890aa` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `9327195d-a39f-4c2e-981f-22b0f6c00d41` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `93d7a976-b27f-4677-959f-d2bbfa823584` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `95d31f39-b9ad-47dd-b80f-becf501c9ad1` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `963b3f91-1808-4df4-ac59-8b8128ed2c10` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `990a4566-96e7-470a-9e69-67e9e26245f9` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `9c8f9c79-8205-421f-8657-34d468329324` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `9e0c4b77-4bfb-4e89-b673-7aae814dad8f` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `a04d7719-a28f-4fc1-856e-0e82c93f5873` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `a1f324d7-b831-4994-95c7-8a218fff2dd1` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `a2932f6c-8ac3-4a5e-86ef-d41073b6b321` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `a4f32453-71ff-4813-af9a-ecaa8192e649` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `a59dc9fe-2c5e-45fc-a3ea-fcd50ebe2a26` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `a5a96717-a33e-4eff-8532-e512e6e7d024` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `a7951143-d609-4956-a52e-55fc61c86550` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ab1ad060-7102-4dfe-bac1-fa0a181e5d01` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ab3e8c0b-1124-43ff-a660-43bbbfd66d41` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `abd17b1a-1190-4053-b95b-768e13ae884b` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ad60ddd7-6cd1-46d0-9638-4bc58289b0f8` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ad9bde11-03b8-4de2-a4f8-baf9c5a1ebbc` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ae093c81-8aa6-451a-a7a5-7c4db52bf385` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `af6e14f3-a1fd-45cf-a235-0fe6e6b87ce8` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `b091c67b-f93f-4170-9883-0cdaa8e912e3` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `b0b8cbc1-a722-4885-8b8f-6bd3a02a3506` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `b4407b49-792e-49e7-945c-6e2dff2dc2d6` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `b48e2ba7-b193-4af6-a3d5-bff9196be72e` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `b6eeaf55-1c34-4dc4-bb71-1f16f7ff0167` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `b6fb58d0-5229-4923-9bc7-264b42c1ce23` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ba40767e-7714-4c2b-bda5-edc48c5284d4` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `bc64cae1-b9c1-4164-83d3-21120f890f64` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `c18cae0a-c568-444a-957b-43cbe5a22caf` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `c20075da-4588-4520-8df5-4079459b30a8` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `c550d77e-c493-42cb-bca6-32d700e41992` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `c581b0bf-814c-4623-8ed3-7f49e32a0967` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `c75677d7-3780-4cb3-a043-c6bd2f53f595` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `c8d3ee39-8f68-4c61-9d29-a9a0940fe372` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ca831890-9eb7-4f36-96e4-f7b2ace063e5` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `cae067f1-9d83-4f6c-80c4-9584a67a046e` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `d598b106-08ed-4b03-a3ff-c60c6478c8e7` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `daccaf6e-ed48-469e-8a7c-91a213661322` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `df742489-b466-45c8-918b-19ce002d364c` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `dfcae5b4-1410-4fee-bd11-bf3e8e8b1225` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e25b7979-40f3-4af6-b8f6-cdd1b73dee28` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e3761c10-e5f1-45ba-9398-353bf7cbc38e` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e4a553a9-9391-4864-b004-997f4e9e02a7` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e4babe2b-82ae-46dd-877a-cca6aeadfd7e` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e52fa8fa-8e5f-4937-9f0d-08b472d7ef9a` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e60fe71b-4ebd-4ffa-9cda-0b31f5bc0a1a` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e66121c7-9cdc-4601-a58b-05a38e3d2da2` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e7fb5c2b-1fed-44b3-84e6-7f11919c63cd` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `e832a535-6d28-4f24-a765-17c2a6cd69a2` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `eae8020f-abce-42ee-ad62-8492ef0d072f` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `eda20673-249d-46ff-b0cb-fe6656e3c177` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `ee685494-bd93-4099-8882-6e41c8c211e0` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `f4b79f8d-2bd3-478b-bd65-15eab5b118fb` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `f4d216bd-0e24-4d77-9668-4514d83ffcce` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `f71de3a9-9cfa-4240-99b7-90f38b7b43f2` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `f74fb313-da4f-4f6a-956d-3d06175c360e` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `f923737f-1e33-4e67-8906-3fabf4a0e510` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | 2026-12-03 | 1 course |
| `75e6ae3d-83d9-41ad-a574-b19d3ff5be08` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Postgraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `7fb66437-9df1-413a-8cf9-d385345eef17` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Postgraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `2e2d775e-96d8-4c53-8fae-fe5f0253b1e0` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Postgraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `318ff65c-282b-4122-8aae-225fd6c78488` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `340adfbb-d360-4702-bd15-0c985c1516bc` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `4a0d73d7-7f22-4ba4-a46b-db1e7d4985b8` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `85ab564e-806a-44f4-a384-7204fa4d8f3f` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `8be11ca3-7273-4b4c-9de5-3324d880fb8b` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `9dc30845-6dc2-4286-9acc-c299d926736f` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `a1eb7fae-4c0d-46b0-bfb2-33512bf97e85` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `ace3edc6-2938-4cc3-b439-85e59f458785` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `b75699ef-321a-4145-922a-ebbcb60b78df` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `d4bfaa96-7873-4b1d-a899-fa1a2c4bd18a` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `ea5ffd04-0d2e-4ba0-ab97-661af220f3f6` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `fc31e0c5-3c61-46d7-8f7a-b74ad08c7aa8` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `fce5ab4d-733e-494d-b22d-6cfe30e93b6c` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `0e68cf32-511e-4400-9de9-3653be8621f6` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `192af1d9-c495-44a8-a023-a63bb352d9ee` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `31317c51-89dd-4c96-9ec3-1723aa657597` | Swinburne University of Technology | https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf | 2026-12-03 | 1 course |
| `513ce8bc-5992-490a-91f5-eca735794b5f` | The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | 2026-12-03 | 1 course |
| `68b36442-4b22-4203-83a8-2a8e1d660f64` | The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | 2026-12-03 | 1 course |
| `8537c11f-cadc-4752-bfeb-8fee0743af76` | The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | 2026-12-03 | 1 course |
| `ac3909bf-ba5d-44fb-b4b1-0ac1a24b2302` | The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | 2026-12-03 | 1 course |
| `afc7ae96-3502-41a9-bbc9-1093a2c8323f` | The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | 2026-12-03 | 1 course |
| `deca50b9-62f7-4676-bb24-695bd2b617d8` | The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | 2026-12-03 | 1 course |
| `fb9aa8f0-acb2-4b31-968d-1e8cdc80f1ef` | The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | 2026-12-03 | 1 course |
| `0192fa2a-9377-4b66-9bd5-9c9e84163f79` | Western Sydney University | https://www.westernsydney.edu.au/content/dam/digital/pdf/international/pg-intl-fees-2027.pdf | 2026-12-03 | 1 course |
| `4d8aaab0-c2af-4ef6-afdc-61c1bd4aef18` | Western Sydney University | https://www.westernsydney.edu.au/content/dam/digital/pdf/international/pg-intl-fees-2027.pdf | 2026-12-03 | 1 course |
| `f6818a6d-c205-4952-89cc-3d5826a502d9` | Western Sydney University | https://www.westernsydney.edu.au/content/dam/digital/pdf/international/pg-intl-fees-2027.pdf | 2026-12-03 | 1 course |
| `85faf321-b2b6-4757-b2e4-84ae207c81d8` | Western Sydney University | https://www.westernsydney.edu.au/content/dam/digital/pdf/international/ug-intl-fees-2027.pdf | 2026-12-03 | 1 course |

Read-only: nothing was written, captured or spent to produce this list. When the captures land, the re-pin reads the newest copy at or before the cutoff only if the capture predates the cutoff; a capture made now is after the cutoff `2026-12-23T15:45:00Z`, so the set definition keeps the old copy. COORD-S1 decides whether the phase 4 cutoff moves (a new set digest and a re-pin) once the captures are in.

## The 4 fee schedule copies the fee parser does not read (release 156 item 3)

Each registration has no `html` format, so today's fee reader (fee-schedule-etl) and the harness both take the registered document to be a PDF: a non-Markdown copy goes to the PDF row reader. Each stored copy below is **not a PDF**: the address is the university's PDF, but the bytes stored are an HTML page or a JSON document (the capture stored a converted or wrapped form instead of the file's own bytes). The parser stops at the first step: the bytes do not open as a PDF (no `%PDF` signature), so no row is read. Today's reader would stop the same way on these bytes.

| Evidence id | University | Address (the registered document) | Stored as | Captured | Registration format |
|---|---|---|---|---|---|
| `b4ad6ab8-b251-4971-929c-591852eabc52` | Flinders University | https://www.flinders.edu.au/content/dam/documents/study/international/2027-international-commencing-tuition-fee-schedule.pdf | text/html (`.html.gz`) | 2026-12-08 | none (PDF) |
| `759c05c7-cffa-40dd-bd18-97dee7f03c6f` | The University of Newcastle | https://www.newcastle.edu.au/__data/assets/pdf_file/0006/1159899/2027-International-Full-Fee-Paying-Undergraduate-Indicative-Annual-Fees.pdf | text/html (`.html.gz`) | 2026-12-08 | none (PDF) |
| `7fb1394f-67ec-4c6d-af9b-a36582dcf1b4` | The University of Newcastle | https://www.newcastle.edu.au/__data/assets/pdf_file/0007/1159900/2027-International-Fee-Paying-Postgraduate-Coursework-Indicative-Annual-Fees.pdf | text/html (`.html.gz`) | 2026-12-08 | none (PDF) |
| `de682157-e68c-4485-9a0d-1679c2aaf061` | The University of Melbourne | https://study.unimelb.edu.au/__data/assets/pdf_file/0034/462949/2027-International-Fee-Tables.pdf | application/json (`.json.gz`) | 2026-12-13 | none (PDF) |

S1-Build's reading (COORD-S1 decides): a capture of each file's own PDF bytes (configuration and capture, not engine) makes each a readable case; no engine change is indicated. They stay run faults until then.
