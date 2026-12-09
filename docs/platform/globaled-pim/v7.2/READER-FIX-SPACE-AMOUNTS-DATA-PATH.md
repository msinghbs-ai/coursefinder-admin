# Reader fix: space-separated fee amounts and a university's own course data address

**Status:** In release (Pilot pull request, see CURRENT-STATE.md for its number and live read-back).
**Approval (Rule 0.1):** approved by name, in writing, by the Platform Admin on 10 Dec 2026 06:00 AEDT: "Reader: space-separated fee amounts and a university's own course data address" (both parts).
**Kind:** generic engine and reader work. No university, address, host, course code, pattern, amount, year or phrase is written into the code or the migrations (Rule 0.5 and 0.7). Each university's use of it is configuration (its mapping version and reader rules).

## Why

Two gaps stopped fees being read and admitted where the university's own page prints them:

1. **Amounts with a space as the thousands separator.** Some universities print "A$43 600" (a space or a no-break space between the thousands). The fields reader took only a comma as a separator, so the amount was not a number and the fee was never read. The database amount proofs also removed only commas from the quote, so such a quote would have been refused `AUD_VALUE_NOT_IN_QUOTE` even after the reader read it.
2. **Course pages drawn in the browser.** Some universities build the international course page in the browser, and serve the same course data from their own website at a plain data address. The D74 binding check only accepted a page whose address is the course's official link (or the international query view the mapping declares), so readings from the data address were refused `OFFICIAL_COURSE_BINDING_MISSING`.

## What changes

### Part (a): amounts

| Where | Change |
|---|---|
| Fields reader (`supabase/functions/coverage-sweep/ondemand.ts`, shared by the edge engine and the reader container) | `feeAmount`: a space, no-break space or narrow no-break space between a digit and a group of exactly three digits is a thousands separator. Two numbers side by side (for example a year then an amount) are never joined. |
| Fields reader | A figure the fee pattern finds but that no amount form reads is reported as `fee_status` **`amount_unparsed`** (and `fee_refused`), not as `no_match`, so dropped values are visible. |
| `security.fee_amount_forms_rx_v1` | The printed forms (reader rule `fees.amount_forms`) accept the same separators in the whole-part digits only; the template's own text and the cents are unchanged. Used by the D74 fee proof, the mapping sample check and the verified fee-list apply. |

Note: `public.svc_fee_schedule_apply_verified_v1` still requires a "$" before the amount in each row's quote. This fix does not change that requirement (it only widens the printed forms after the "$"); fee lists that print bare amounts under a currency header need their own approved change.

### Part (b): a university's own course data address

A mapping version may declare:

```json
"page_view": {
  "type": "data_path",
  "template": "/<path segments with {year}, {any} and {slug}>",
  "marker": "<optional: words the data page prints for the international view>"
}
```

- `{slug}` (once, required): the last path segment of the course's official link (after the reader rule `all.path_year_segment` sets a year segment aside).
- `{year}`: four digits. `{any}`: one path segment, or part of one (for example a campus code).
- Literal text: letters, digits, `.`, `_`, `~` and `-`. At most 300 characters. The template is a path only; the host must be the official link's own host.

| Where | Change |
|---|---|
| `security.page_view_data_path_rx_v1(template, slug)` (new) | The anchored path pattern for one course slug; null when the template is not valid. |
| `security.d74_same_course_page_v2` (new) | v1's test unchanged (same page, or its declared query view; reader rule `all.path_year_segment`), **or** the source is on the provider's own host and the link's host, and its path matches a `data_path` template of the provider's active, qualified or module-active mapping versions (the same versions that count for `query`). |
| `security.d74_same_course_page_v1` | Keeps its name, signature and grants and returns v2's answer, so its callers (`d74_course_pages_v1`, `course_page_refind_v1`, and any caller the parallel approved gold1-fix pull request adds) take the data address without being edited. v2 was proved equal to v1 on live link pairs with no `data_path` declared before the hand-over. v1 is retired once its callers name v2. |
| `security.uni_adapter_mapping_check_v1` | Accepts `page_view.type = data_path`; refuses one without a valid template. |
| Fields reader `internationalView` | A page at the declared data address is the international view (and, when the mapping names a `marker`, the page must print it). Its year still comes from the mapping's `year_context` and patterns. |
| Page capture (`security.ondemand_page_capture_v2`) | No change: it stores such an address with its path and query (data addresses were already captured on 7 Dec). Note: the plain direct read accepts only an HTML content type, so a data address served as JSON is captured through the paid route in the university's read order. |

### For the university's configuration (COORD)

- Set `page_view` as above on a new mapping version (keep `url_pattern` matching both the official course link and the data address, so the reader job carries the data page and, on a host another university shares, the own-site filter keeps it).
- Add a `year_context` entry that proves the year from the data address or the page text (for example `{"source": "url", "re": "/<segment>/{year}/<segment>/"}`).
- Use `patterns.fee_page_year` with a capture group that includes spaces, for example `([0-9][0-9,\s]*[0-9](?:\.[0-9]{2})?)`, and `fee.year_from_page: true`.
- The global `fees.amount_forms` row is `["{trim}", "{trim}.00"]`; add `"{whole}.{cents2}"` where cents are printed.

## Checks

- Spec `tests/uat/cf-247-reader-fix-space-amounts-data-path-contract.spec.mjs` (Guards: Rule 0.1 approval and this fix).
- Migrations `20261214090000` (amount forms) and `20261214090100` (data address): each live body md5-checked first; the read-backs prove the separator forms, the template validation, the mapping check and v2 = v1 on live pairs.
- After deploy: live function definitions read back, and a rolled-back probe proves `d74_same_course_page_v1` is true for a declared `data_path` example and false otherwise, and unchanged for `query` and `intl_url` views.
