# AER Provider Entry Tables in the Reader Container (s1590)

> **Status (S1-Build, 3 Dec 2026 22:10 AEDT):** not deployed as s1590. Pilot #1911 was closed unmerged and its content is integrated as s1588 (Pilot #1914, migration `20261213051000`). The record below describes the design; the live state follows s1588.

**Date:** 3 December 2026
**Lane:** S1-BrainMap-AER&SCh (independent pilot). S1-Build owns permanent integration.

**Authority:** Platform Admin, in chat:
- PC-20261203-PILOT-CONTAINER-FIRST (20:32 AEDT)
- PC-20261203-CONTAINER-ALIGNMENT-V1.1 (20:39 AEDT)
- Gate Upgrades charter item 1: AER v2 proven-structure sources, HTML_TABLE.

**Design references:**
- v7.1 Shared Container Allocation v1.0 (Google Doc 15ybA7El…).
- `docs/platform/ondemand/ONDEMAND-ENGINE-DESIGN.md` (DR-1).

## 1. Why

Provider entry tables for large universities fail on the edge worker. They time out during the model read ("Signal timed out", "time budget"): UWA's page needed 13 model slices. The pages that fail fall into these shapes:

- **Country × study-level grids of qualification statements**, such as Manukau and NMIT. The `html-table-v1` reader does not prove these.
- **Per-country rank-to-score ladders** (ANU indicative entry pages).
- **Large course grids**: UWA ladders and UOW (56 tables).
- **Pages with no table at all**: UTS, Newcastle and Wellington. Their requirements are drawn by script.

## 2. What s1590 adds (common execution contract)

| Part | What it does |
|---|---|
| Container `POST /entry-tables-v1` | Takes one stored HTML provider entry page. Uses the mapping reader `aer-table-map-v1` where the source has a mapping, otherwise `html-table-v1`. Every row goes through `entryMatrixParsed` unchanged. Returns the entry-matrix result and the page's table outline. Fetches nothing and writes nothing. |
| Mapping shapes (data) | **`label_by_level`:** one row per country, board or international qualification, and one column per study level. Each cell's words become the requirement, with a number only when one is printed. **`band_ladder`:** the country comes from the page address or a fixed code; each row pairs a rank column with a score column. Empty, "unavailable" and contact-us cells give no row and are named in the result. |
| `pipeline.aer_table_mappings` | Holds the mappings: versioned, in states trial, qualified, active and retired. Never code. |
| `security.aer_container_submit_v1` | Submits stored entry sources as container jobs of at most `aer_container.job_items_max` (500) items each. The reader version carries the mapping-set hash, so a changed mapping never reuses an earlier result (v7.1 review P0). |
| `security.aer_container_admit_v1` | Sends proven readings to the unchanged `public.svc_entry_matrix_record` on each source's current run. Its completeness guard, Layer 4 and the machine rule decide. A run the edge worker holds is left alone. Each item's outcome is kept in `pipeline.aer_container_outcomes`. |
| Settings | `cloudflare_reader.route_ondemand_entry_tables_v1` (on) and `aer_container.job_items_max` (500). |

## 3. Envelope (V1.1 items 4 to 7)

- **Input:** job id, evidence id and SHA-256, route, reader version (with the mapping-set hash), and a settings snapshot containing:
  - country references;
  - qualifications;
  - aliases;
  - options;
  - mappings keyed by evidence id.
- **Output for each item:**
  - `proven`;
  - `reader`;
  - `result`: rows, each with its exact quote, country, level, minimum, scale and conditions. Conditions carry the reader, the audience and the table or column;
  - dropped items, each with a reason;
  - completeness;
  - `mapping_version`;
  - `outline`;
  - `wall_ms`.
- **Delivery:** an item is complete only when the callback has accepted it (existing gateway checkpoint). A lost callback leaves the item due: delivery is retried, not parsing.

## 4. Local qualification (before deploy)

| Shape | Fixture | Rows | Parsed by `entryMatrixParsed` | Completeness |
|---|---|---|---|---|
| `label_by_level` | Manukau-shaped grid: 7 countries × 2 levels, with an empty cell and a contact-us cell | 10 | 10, nothing dropped | complete (the contact-us cell named `no_minimum_published`) |
| `band_ladder` | ANU Bosnia page, `bosnia-herzegovina-…` address | 2 (and 1 "unavailable" named) | 2 | complete |

## 5. Not covered yet

- PDF tables already have the container route `pdf_tables`.
- Pages with no table need a rendered capture.
- Ladders that map a score to a course's ATAR need a course-level resolver.
- Each new provider shape needs a mapping, and that mapping is qualified on its stored page before it is used.
