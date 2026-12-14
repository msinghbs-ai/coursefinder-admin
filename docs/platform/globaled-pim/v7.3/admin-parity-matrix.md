# New Admin parity matrix (UI-AdminCatalogueOperationsParity, s1948)

**Status** · 14 Dec 2026 18:25 AEDT, step 2 live and signed (Pilot #2255, Deployed UAT run 49231238000: Courses, Providers and Scholarships native at 1440 and 412 px, ranks 6 and 4; rank 2 no access); step 1 (Platform Admin approval by name, PC-V73-20261214-03). Owner: S1-Build. Verifier: COORD-S1.
**Source** · Pilot branch `ui/admin-catalogue-parity`. The rows below are generated from the new Admin's screen register (`admin/src/lib/screens.js`), the Shell's built-screen list and the counterpart routes in `admin/src/lib/pilotAdmin.js`. Spec `s1948` checks every counterpart route against the current Admin's generated UI map.

## How to read it

- **Now** is what a person with the role sees in the new Admin after step 1.
  - *Native screen*: the new Admin's own screen.
  - *Interim link*: one labelled link to the matching screen of the current Admin. It opens in a new tab, reads nothing, and carries no control. The current Admin checks the role again.
  - *Not available in either Admin*: there is no matching screen anywhere yet; the page says so.
- **Role** is the lowest role that can open it in the new Admin (Curator is the entry role). It is never lower than the current Admin's role for the same screen.
- **Parity** follows the specification's rule: a link or a placeholder never counts as parity.
  - *Not parity*: interim access only.
  - *Not yet assessed*: a native screen whose checks against the current Admin are still to be done (route, roles, list and detail, filters, paging, actions, evidence, audit, report links, deep links, error recovery).
  - *No counterpart*: a capability the current Admin does not have, so there is nothing to match.

## Matrix (39 destinations)

| # | Section | Destination | New Admin route | Role | Now | Current Admin counterpart (its role) | Parity |
|---|---|---|---|---|---|---|---|
| 1 | Home | Home | `/` | Curator | Native screen | `#dashboard` (Viewer) | Not yet assessed |
| 2 | Catalogue | Courses | `/courses` | Curator | Native, partial (C6: search, paging, detail; filters and edits in the current Admin) | `#courses` (Viewer) | Not yet assessed |
| 3 | Catalogue | Providers | `/providers` | Curator | Native, partial (C6: search, paging, detail; filters and edits in the current Admin) | `#providers` (Viewer) | Not yet assessed |
| 4 | Catalogue | Provider contacts | `/provider-contacts` | Curator | Interim link | `#provider-contacts` (Viewer) | Not parity |
| 5 | Catalogue | Scholarships | `/scholarships` | Curator | Native, partial (C6: search, paging, detail; filters and edits in the current Admin) | `#scholarships` (Viewer) | Not yet assessed |
| 6 | Catalogue | Entry requirements | `/entry-requirements` | Curator | Interim link | `#entry-requirements` (Viewer) | Not parity |
| 7 | Catalogue | Rankings & statistics | `/rankings` | Curator | Interim link | `#statistics-rankings` (Viewer) | Not parity |
| 8 | Catalogue | Destination data | `/destination-data` | Curator | Interim link | `#destination-data` (Curator) | Not parity |
| 9 | Catalogue | Reference data | `/reference-data` | Curator | Interim link | `#reference-data` (Curator) | Not parity |
| 10 | Autonomy | Roadblocks | `/roadblocks` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 11 | Autonomy | University funnel | `/university-funnel` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 12 | Autonomy | Playbooks | `/playbooks` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 13 | Autonomy | Exceptions | `/exceptions` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 14 | Autonomy | Onboarding | `/onboarding` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 15 | Autonomy | Learning | `/learning` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 16 | Autonomy | Digest | `/digest` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 17 | Configuration | Configuration | `/configuration` | Curator | Native screen | none | No counterpart (new capability) |
| 18 | Configuration | Universities & mappings | `/mappings` | PIM Admin | Native screen | `#layer-2-discovery` (Curator) | Not yet assessed |
| 19 | Configuration | Rules | `/rules` | Curator | Native screen | none | No counterpart (new capability) |
| 20 | Configuration | Sources & editions | `/sources` | Curator | Interim link | `#layer-1-register` (Curator) | Not parity |
| 21 | Configuration | Routes & builds | `/routes` | PIM Admin | Not available in either Admin | none | Not parity |
| 22 | Configuration | Jobs, burst & spend | `/jobs` | PIM Admin | Native screen | `#scheduled-jobs` (Pipeline Operator) | Not yet assessed |
| 23 | Configuration | Workflow & automations | `/workflow` | Curator | Native screen | `#scheduled-jobs` (Pipeline Operator) | Not yet assessed |
| 24 | Configuration | Layer 4 inbox | `/layer4` | Curator | Native screen | `#layer-4-review` (Curator) | Not yet assessed |
| 25 | Control plane | Requests inbox | `/requests` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 26 | Control plane | Maintenance & freshness | `/freshness` | Curator | Native screen | `#coverage` (Viewer) | Not yet assessed |
| 27 | Control plane | Countries | `/countries` | PIM Admin | Not available in either Admin | none | Not parity |
| 28 | Quality | Evidence | `/evidence` | Curator | Interim link | `#evidence` (Curator) | Not parity |
| 29 | Quality | Human edits | `/human-edits` | Pipeline Operator | Interim link | `#human-edits-audit` (Pipeline Operator) | Not parity |
| 30 | Consumers & AI | Consumers & API | `/consumers` | Pipeline Operator | Interim link | `#environment?tab=api` (Pipeline Operator) | Not parity |
| 31 | Consumers & AI | AI routes | `/ai` | Curator | Interim link | `#models-services?tab=ai` (Curator) | Not parity |
| 32 | Portal | Portal settings & branding | `/portal-settings` | Platform Admin | Native screen | `#environment?tab=portal` (Pipeline Operator) | Not yet assessed |
| 33 | Portal | Branches & teams | `/branches` | Platform Admin | Native screen | none | No counterpart (new capability) |
| 34 | Access | Users & roles | `/users` | Platform Admin | Native screen | `#users-roles` (Platform Admin) | Not yet assessed |
| 35 | Access | Sign-in & email | `/sign-in` | Platform Admin | Native screen | `#users-roles` (Platform Admin) | Not yet assessed |
| 36 | Governance | Owners & approvals | `/owners` | Curator | Not available in either Admin | none | Not parity |
| 37 | Governance | Settings | `/settings` | Platform Admin | Interim link | `#environment` (Pipeline Operator) | Not parity |
| 38 | Governance | Go-live checklist | `/go-live` | Platform Admin | Interim link | `#environment-migration` (Platform Admin) | Not parity |
| 39 | Help | Guides | `/guides` | Curator | Interim link | `#platform-guide` (Viewer) | Not parity |

## Totals after step 1

| Now | Count |
|---|---|
| Native screen | 20 |
| Native, partial on C6 (step 2) | 3 |
| Interim link | 13 |
| Not available in either Admin (Routes & builds, Countries, Owners & approvals) | 3 |
| Counted as parity | 0 |

## Next steps (same approval, in this order)

1. Signed acceptance of step 1 on the live new Admin: ranks 6, 4 and 2, at 1440 px and 412 px (deployed spec `s1948-admin-parity-roles-deployed`), with the build commit the page names.
2. Native Catalogue screens (Courses, Providers, Provider contacts, Scholarships, Entry requirements, Rankings & statistics, Destination data, Reference data), reusing reads that are already live. Contract C6 (`admin_catalogue_v1`) is checked against the deployed definitions before any screen depends on it.
3. Native replacements for the other 11 interim or missing destinations.
4. Criterion-by-criterion assessment of the 20 native screens against the current Admin.

The current Admin is not changed or retired by any of this.
