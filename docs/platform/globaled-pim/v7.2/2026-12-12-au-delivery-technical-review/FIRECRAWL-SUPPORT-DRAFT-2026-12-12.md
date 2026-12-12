# Firecrawl support draft · 12 December 2026

**Draft only.** Use a private support case on the affected account. No message has been sent. Share only the text below with the account owner’s consent. Keep internal SQL, course records, keys, headers, tokens, bulk URLs and the provider inventory private.

---

**Subject — Help tracing v2 scrape timeouts, action failures and credits before expanding an education catalogue**

Hi Firecrawl Support,

We capture public university course, entry requirement and scholarship pages. We process HTML, text and original documents ourselves. Before expanding from Australia to New Zealand and Canada, we would like to reconcile a sample of requests with your service logs and agree on a safe dispatch pattern.

Our client recorded **11,009 POST /v2/scrape calls** between 11 December 2026 13:00 UTC inclusive and 12 December 2026 00:19 UTC exclusive. The client requested rawHtml and markdown, with optional browser actions. The recorded bodies omitted timeout and maxAge. Our client aborts at 45 seconds.

1. **Timeout and charging.** We logged 501 client timeouts with no HTTP status or scrape ID. Can you tell us how to establish which requests reached your queue, ran after disconnect, completed and consumed credits? Can we retrieve a completed response without paying for a second scrape? Is there a supported client correlation or idempotency key for this endpoint, and which request or response field should we retain on failures? Please advise how to reconcile the sample to account usage.
2. **Queueing.** Among calls with a concurrency flag, 2,644 returned true and 7,375 false. Their respective p95 client durations were 34.002 and 19.723 seconds. We captured no HTTP 429 in this set. What exactly sets concurrencyLimited, including on a cache hit? Can support distinguish queue time, browser time, actions and response transfer? Please confirm our account’s concurrent browsers, endpoint-specific rates, queue ceilings, timeout behaviour and recommended headroom for a 45-second client deadline.
3. **Failures and actions.** We recorded 480 HTTP 500 responses, 309 containing an action-related error, and one 502. Some selectors were applied to incompatible templates on our side and we are correcting those. Can you distinguish selector failure from browser or upstream failure, identify the failing action index and final URL, and advise which error codes are safe to retry? For accordions and international views, which output reflects the post-action DOM, and how can we detect a missing section, truncation or fallback?
4. **Freshness and variants.** We saw 538 reported cache hits charged one credit each, with the largest observed age about 40.8 hours. This is consistent with the documented default. Which combinations of final URL, query parameters, locale, location, browser actions, headers and requested formats distinguish cached variants? What metadata confirms the page, capture time and variant when the status or cache state is missing?
5. **Batching and documents.** Please confirm the current URL count, request and response byte limits, costs, concurrency sharing, pagination, result expiry, partial-failure recovery and retry semantics for /v2/batch/scrape on this team. How should we retrieve long tables, dynamic award lists and original linked PDFs without losing rows, text, page boundaries or paying for unintended parsing? Are there known limits on requesting original bytes versus rendered text?

Here are examples from our ledger. Times are UTC logging times, potentially after dispatch. Please match within the preceding 45 seconds as well. We can supply the corresponding public URL and sanitised options privately if needed.

| Logged UTC | Example | Duration | Scrape ID |
|---|---|---:|---|
| 11 Dec 23:46:27.580 | Client timeout, no HTTP response | 45.009 s | None received |
| 11 Dec 23:48:49.392 | Cache hit, concurrencyLimited true | 4.157 s | 01a26782-518d-709f-a2d1-a027e0b909c2 |
| 11 Dec 23:50:56.031 | HTTP 500, action error | 33.780 s | None recorded |
| 11 Dec 23:51:06.750 | HTTP 200, actions, concurrencyLimited true | 44.876 s | 01a26783-ca70-71c8-b709-f5f82d9a46ce |
| 12 Dec 00:12:20.592 | HTTP 500, no browser actions | 30.848 s | None recorded |

For the first response, the most useful items are a trace of the timed-out request if available, the credit-reconciliation procedure and our account limits. Please advise before any billable recreation or plan change.

Thank you.
