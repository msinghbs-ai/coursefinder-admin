# C6 `admin_catalogue_v1`: design note for the new Admin's native Catalogue (s1948 step 2)

**Status** · Draft for review, 14 Dec 2026 17:25 AEDT. Owner: S1-Build. Verifier: COORD-S1. Approval: UI-AdminCatalogueOperationsParity (Platform Admin by name, PC-V73-20261214-03). No migration has been written from it yet.

## Purpose

Replace the 8 Catalogue interim links of the new Admin (Courses, Providers, Provider contacts, Scholarships, Entry requirements, Rankings & statistics, Destination data, Reference data) with native screens. They must give the same answers as the current Admin, because they read the same server logic.

## Rules this design keeps

| Rule | How |
|---|---|
| s1700: the new Admin never calls the heavy `admin_read` | C6 is a separate purpose-built RPC; the browser never sends `admin_read`. |
| Parity by construction | C6 calls the same `security.*` page and detail functions the current Admin's `admin_read` operations call. No query is copied or re-written. |
| Least privilege | Rank 3 (Curator) on the server for every kind. Higher floors per kind follow the current Admin's (see the table). No write kind. |
| G3 consumer API frozen | Nothing under `public.website_*`, `zoho_*` or `api.*` is touched. |
| G2 | Page sizes come from the existing settings the page functions already read. C6 adds no number. |
| Rule 0 | No catalogue value in code. C6 holds only the list of kinds and the function each one calls. |
| One writer | C6 writes nothing. Edits stay in the current Admin until a write contract is approved separately. |

## Kinds (first release: read only)

| Kind | Current Admin operation | Server function (to be confirmed, see Dependencies) | Floor |
|---|---|---|---|
| `courses_page` | `admin_read('courses_page')` | `security.admin_course_page_fast(jsonb)` | 3 |
| `course_detail` | `admin_read('course_detail')` | to confirm | 3 |
| `providers_page` | `admin_read('providers_page')` | `security.admin_providers_page_v3(jsonb)` | 3 |
| `provider_detail` | `admin_read('provider_detail')` | `security.admin_provider_detail(uuid)` | 3 |
| `campuses_page`, `campus_detail` | `admin_read(...)` | `security.admin_campuses_page_v2`, `security.admin_campus_detail` | 3 |
| `scholarships_page`, `scholarship_detail` | `admin_read(...)` | to confirm | 3 |
| `filter_options` | the Catalogue filter lists | `security.admin_catalogue_filter_page(jsonb)` | 3 |

Provider contacts, Entry requirements, Rankings & statistics, Destination data and Reference data already have their own reads in the current Admin (`admin_aer`, `admin_destination_overview` and others). They are added as kinds only after each read is checked against its deployed definition, as Programme Control asked on 14 Dec 11:52.

## Dependencies (must be closed before the migration)

1. **The operation-to-function routing of `admin_read` is not in either repository.** It is live only, which is a governance gap already noted. Before writing C6, its routing for the kinds above is confirmed through the rolled-back rehearsal probe: the function each operation calls and the md5 of each called function. The md5s become the migration's guards, so a later change to a page function stops C6's migration instead of silently changing its answers.
2. `admin_aer` and `admin_destination_overview`: same check before those kinds are added.
3. The current Admin's role floors per screen (its UI map): Viewer for the five lists, Curator for Destination and Reference data. The new Admin's entry rank is 3, so no screen opens lower.

## Screens (after the migration)

- **List and detail** in the new Admin's style: server search, the same filters as the current Admin, server paging. A frozen window is not needed: catalogue lists are not append-only.
- Deep links `#/courses/<id>`. Evidence and report links go to the existing screens. Errors show a fixed message and the request id, never raw database text.
- The interim link stays on each screen until its native version passes the parity checks: route, roles, list and detail, filters, paging, evidence, audit, report links, deep links, error recovery. It then moves to a "current Admin" link in the detail.

## Tests

- Contract spec: kinds, floors, guards, no `admin_read` from `admin/src`, no write.
- Parity spec (`@deployed`, signed ranks 6, 4 and 2): for a fixed sample, C6 and `admin_read` return the same ids, totals and fields for each kind. Run at 1440 and 412 px.
- The parity matrix (`admin-parity-matrix.md`) moves a destination to "native" only when its parity spec passes.

## Not in this design

Writes and edits, bulk actions, exports beyond the visible list, and any consumer API.
