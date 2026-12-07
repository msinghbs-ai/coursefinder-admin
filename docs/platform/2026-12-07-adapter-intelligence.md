# Adapter intelligence v1.0: identity strategies and fee-basis calculation in the engine

COORD, 07 Dec 2026 11:10 AEDT. Platform Admin, 11:04: "We can't be this strict about course page matching to extract fees. NZ, Canadian and future countries don't have a regulatory body, and every university presents information differently. That is why we have adapters, readers and mapping. When pages or documents are on the provider's website, reader and mapping must work them out straight away. You need calculation for credit- or semester-based fees; use a container. It is mostly twice a year. Put this intelligence into the engine."

Decisions recorded: **D77** (identity strategies per adapter) and **D78** (derived fees with quoted inputs). D76 (La Trobe) becomes one case of D77.

## 1. Identity: how a page or schedule row is tied to a course (D77)

Each adapter's `identity` block lists the strategies to try, in order. The engine runs them and records which one bound each row. A country sets the default list, and a university can override it in its adapter.

| Strategy | Binds when | Typical use |
|---|---|---|
| `code_on_page` | A registered course code is printed on the page (CRICOS, a provider course code, a programme code) | AU with CRICOS; any provider printing its own codes |
| `schedule_row_code` | A fee or intake schedule row carries a course code or CRICOS that matches one course | Fee lists and course summaries (VU, UWA) |
| `official_link` | The page URL is the course's active official link (canonical comparison, s1754) | Every country |
| `url_slug` | The page's course slug matches exactly one course of the provider, by the adapter's slug rule | Universities with stable course URLs |
| `exact_title_level` | The exact normalised title and level match exactly one active course of the provider | NZ, CA, colleges, La Trobe (D76) |
| `registry_crosswalk` | A national or provincial register ID matches (NZQA qualification, provincial program ID) | NZ, CA, future countries |

Never: a partial or fuzzy title on its own, or a match to more than one course. Those rows go to Layer 4. Expanded-title matches always go to Layer 4 (charter).

Country defaults: AU = code_on_page, schedule_row_code, official_link, url_slug, exact_title_level. NZ and CA = official_link, schedule_row_code, url_slug, registry_crosswalk, exact_title_level.

## 2. Fees: every published basis becomes an annual fee (D78)

| Published basis | Annual fee | Inputs that must be quoted from the provider's own page or document |
|---|---|---|
| Per year | As printed | The amount, AUD (or local currency), year, international |
| Per semester, trimester or term | Amount × standard full-time periods per year | The amount, and the periods per year (from the page, the fee document or the approved academic calendar) |
| Per credit point, unit of credit or unit | Rate × standard full-time annual load | The rate, and the standard annual load as the provider states it (for example UNSW "48 UOC is the standard full-time load for one year") |
| Per program (total) | Total ÷ the full-time duration in years | The total and the printed duration |
| By discipline prefix (UNSW) | Rate of the program's discipline × the annual load | The discipline rate table, the program's discipline, and the annual load |

Each derived fee stores: the annual amount; `fee_basis = derived`; the formula; and each input with its quote and page hash. Website and Zoho show the annual figure, and the basis stays available for "indicative, calculated from the published per-semester fee". G3 is unchanged: v2 keeps its shape, and the derivation sits beside it in new columns. If a consumer field must change, the change stops and goes to the Platform Admin.

D74 admits a derived fee when every input is proven on the stored page. A contradiction with an admitted value is held. The plausibility bands per level still apply.

## 3. Where it runs: a container job about twice a year

- **Trigger:** a new fee edition, which is detected when the official fee document or page changes (the monitor) or by the yearly rollover setting (`fees.edition_months`, for example Aug and Oct). It also runs on demand from a pilot or the brain.
- **Run:** in the container (reader-burst worker), the fee-schedule reader parses PDF tables and HTML tables into rows. Identity (D77) binds the rows, the basis normaliser (D78) computes the annual fees, and the rows go through D74.
- **Cost:** Tier 1 HTTP first; Firecrawl only for pages that need rendering; no AI unless the D73 reader is qualified.

## 4. What the adapter holds (configuration, no code per university)

```
identity: { strategies: [...], slug_rule?, title_normaliser? }
fee: { sources: [course_page | schedule_pdf | schedule_html | discipline_table],
       basis: per_year | per_semester | per_credit | per_program | discipline_rate,
       periods_per_year_quote?, annual_load_quote?, currency, audience: international }
```

## 5. Owners and order

| Item | Owner | Order |
|---|---|---|
| Identity strategy runner (D77) in the binder and builder; country defaults as settings | S2-Build | 1 |
| Fee-schedule reader (PDF and HTML tables) and basis normaliser (D78) as a container job | S2-Build | 2 |
| D74 proof for derived fees (every input quoted; formula stored) and the identity method in receipts | S2-Dev-C | 1, after the stuck-run fix |
| VU (fee per semester × 2, from the 2027 International Course Summary) and UNSW (program-page fee, or discipline rate × 48 UOC) as the first two adapters | S2-Adapters | Now, as configuration; they run as soon as the engine items land |
