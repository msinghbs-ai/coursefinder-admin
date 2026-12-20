# Pilot #2444 (UI-RunNowReceiptLinks), head 1408a39: evidence for QA-10 / COORD-S1 UI-29 §3

Captured 21 Dec 2026 by S2-Build (session …Ow6zR), signed in at rank 4 (Pipeline Operator), at 1440 wide (`desktop-*`) and Pixel 7 (`phone-*`).

**Fixture evidence, not deployed server fields.** Every figure here is from the mocked admin (the spec `cf-247-ui-runnow-receipt-links-ui.spec.mjs`, `runFor` and `admitNewly` fixtures). `receipt_href`, `trace_href` and `newly_covered` are the fields S1-Build adds on the server (release 92 §2). Until those are live, the deployed screen shows receipt ids as text and no Newly covered column.

One chain, followed through:
1. `*-1`: rank 4 shell.
2. `*-2`: Data delivery › Run now for **RMIT University** (the course fixture's provider). Every row names the university. On phone, each row is a stacked, labelled block, including the Receipts entry.
3. `*-3`: receipt `rcpt-fees-0001` with its trace link (the server's addresses).
4. `*-4`: the second entry point, Reader workbench › Universities row › Run now for **Example University** (the first row of the fixture).
5. `*-5`: the receipt opens **Associate Degree in Business** (course detail).
6. `*-6`: Field processing status and diagnosis, open on Fees, with "Opened from receipt rcpt-fees-0001".
7. `*-7`: Admit now for RMIT University, with Newly covered beside Filled (0, 1, and not known).
