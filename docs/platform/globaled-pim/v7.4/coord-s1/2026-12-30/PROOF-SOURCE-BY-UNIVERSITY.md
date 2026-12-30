# Which writers still use the old database proof, by university and field

S1-Build-2, read live 30 Dec 2026, 23:35 to 23:41 AEDT, read only. Release 546; update cycle piece 5. Reader build 8fd9acd95189, target year 2027, the newest finished read of each field at each university.

**Result: all of them.** No field at any of these 68 universities (67 names: two are called Victoria University) is written from the new reader's own proof today.

| Reason (`security.d74_proof_source_v1`) | Fees | Start dates | English | Closing dates | What would change it |
|---|---:|---:|---:|---:|---|
| not compared (`equivalence_not_clean`) | 29 | 56 | 1 | 13 | the comparison with the old proof, 20 reads of the field on the build with no difference |
| no active setting (`mapping_not_active`) | 2 | 2 | 44 | 5 | an active setting version for the field, read by that job (configuration) |
| rules changed (`rules_changed`) | 1 | 3 | 2 | 0 | a new read on today's rules |
| part of the read (`not_covered`) | 3 | 5 | 1 | 1 | a new read: some pages of that job have no proof |
| **All** | **35** | **66** | **48** | **19** | |

A reason hides the ones after it: the order is no read, part of the read, rules changed, no active setting, not compared.

## By university

"-": no read of this field on this build.

| University | Fees | Start dates | English | Closing dates |
|---|---|---|---|---|
| Adelaide University | not compared | not compared | no active setting | not compared |
| Alphacrucis College | - | not compared | - | - |
| Auckland University of Technology | - | not compared | no active setting | - |
| Aura Education | - | not compared | no active setting | - |
| Australian Catholic University | - | rules changed | no active setting | no active setting |
| Australian College of Applied Professions, ACAP University College | - | not compared | no active setting | - |
| Australian College of Business Intelligence | - | not compared | - | - |
| Australian Institue of Engineering | - | not compared | no active setting | - |
| Australian International Institute of Technology | - | not compared | - | - |
| Australian National University | not compared | part of the read | - | - |
| Australian Technical College Western Australia | - | not compared | - | - |
| Avondale University | - | not compared | - | - |
| Bond University Limited | part of the read | part of the read | - | - |
| Brooklyn International College Pty Ltd | - | not compared | - | - |
| Canberra College of Management and Technology | - | not compared | no active setting | - |
| Central Queensland University | - | not compared | no active setting | - |
| Charles Darwin University | not compared | not compared | no active setting | - |
| Charles Sturt University | - | not compared | rules changed | - |
| Curtin University | not compared | not compared | no active setting | - |
| Deakin University (Deakin) | not compared | not compared | no active setting | not compared |
| Engineering Institute of Technology Pty Ltd | - | not compared | - | - |
| Excelsia University College | - | not compared | no active setting | - |
| Federation University Australia | not compared | not compared | not compared | not compared |
| Flinders University | not compared | not compared | no active setting | not compared |
| Gold Coast Learning Centre | - | not compared | - | - |
| Griffith University | no active setting | not compared | no active setting | - |
| Health Institute Australasia | - | not compared | no active setting | - |
| James Cook University | - | no active setting | - | - |
| La Trobe University | not compared | not compared | no active setting | - |
| Lincoln University | no active setting | not compared | - | - |
| Macquarie University | not compared | not compared | no active setting | not compared |
| Monash University | not compared | no active setting | no active setting | no active setting |
| Moore College | - | not compared | - | - |
| Murdoch University | not compared | not compared | no active setting | - |
| NVR EDUCATION AUSTRALIA | - | not compared | - | - |
| National Institute of Dramatic Art | - | not compared | - | not compared |
| Queensland University of Technology | not compared | not compared | no active setting | - |
| RMIT University (RMIT) | not compared | not compared | no active setting | not compared |
| SAE University College | not compared | not compared | no active setting | - |
| SOUTH SYDNEY COLLEGE (SSC) | - | not compared | no active setting | - |
| Skills Australia Institute, Western Australia College lnternational | - | not compared | - | - |
| Southern Cross University | not compared | not compared | no active setting | - |
| Stanley College | - | not compared | no active setting | - |
| Swinburne University of Technology | not compared | not compared | no active setting | - |
| The Australian Institute of Music | - | not compared | - | - |
| The University of Melbourne (UniMelb) | not compared | not compared | no active setting | no active setting |
| The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | not compared | not compared | no active setting | - |
| The University of Queensland | not compared | not compared | no active setting | - |
| The University of Sydney | not compared | rules changed | no active setting | not compared |
| The University of Western Australia | - | not compared | no active setting | not compared |
| Torrens University Australia; Torrens University Language Centre; Chifley Business School at Torrens University Australia CBS at Torrens University Australia Blue Mountains International Hotel Management School at Torrens University Australia BMIHMS at To | - | not compared | no active setting | - |
| UNSW Sydney | not compared | not compared | no active setting | - |
| UQ College Limited | - | not compared | no active setting | not compared |
| USQ - Sydney Education Centre | - | not compared | no active setting | - |
| UWS College, Western Sydney University The College,UWS Enterprises Pty Limited | - | - | no active setting | - |
| University of Canberra | not compared | not compared | no active setting | - |
| University of Canterbury | rules changed | rules changed | no active setting | not compared |
| University of Divinity | not compared | - | - | - |
| University of New England | - | not compared | - | not compared |
| University of Southern Queensland | not compared | part of the read | no active setting | not compared |
| University of Tasmania (UTas) | not compared | not compared | no active setting | - |
| University of Technology Sydney (UTS) | not compared | not compared | no active setting | - |
| University of Wollongong | not compared | not compared | no active setting | - |
| University of the Sunshine Coast | not compared | not compared | no active setting | no active setting |
| Victoria University (read jobs d9147db9, b7e77b80) | not compared | not compared | rules changed | no active setting |
| Victoria University (second provider of this name, read job 6898320b) | part of the read | part of the read | part of the read | part of the read |
| Victoria University of Wellington | - | not compared | - | - |
| Western Sydney University | part of the read | part of the read | no active setting | - |

## Writers that take their rows from this choice

| Field | Writer | Chooses through |
|---|---|---|
| Fees | `security.d74_fee_batch_v1` | `d74_fee_proofs_pick_v1` |
| Start dates | `security.d74_intake_batch_v1`; `admit_intake_writer_rows_v1` makes the same choice | `d74_intake_proofs_pick_v1` |
| English | `security.d74_english_batch_v1`, `security.admit_now_english_v1` | `d74_english_proofs_pick_v1` |
| Closing dates | `security.d74_deadline_batch_v1` (Admit now included) | `d74_deadline_proofs_pick_v1` |
| Duration | `security.d74_duration_batch_v1` | `d74_duration_proofs_pick_v1` |
| Official link by D74 | `security.d74_link_batch_v1` | `d74_link_proofs_v1` directly: it has no other proof |

Not in this list, because they never use it: fee lists (`fee_schedule_block`), entry wording (`entry_clause`) and entry ranks read the container's signed answer; Admit now links read the bound page.

Signed: S1-Build-2
