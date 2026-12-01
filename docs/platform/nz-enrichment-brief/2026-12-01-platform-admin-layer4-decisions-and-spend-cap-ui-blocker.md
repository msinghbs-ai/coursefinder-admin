# Platform Admin review decisions and spend-cap UI blocker — 1 December 2026

Authority: Platform Admin's explicit request in this browser session to approve Gamma review 18e2c32b, reject Melbourne Polytechnic de0663ab, and raise combined daily spend to US$25 and container daily compute to US$10, with 3–4 slots and six-domain routing once S1-Build updates container configuration. Actions performed through the existing signed-in Platform Admin UI at https://coursefinder-pilot.techm.workers.dev/ (PIM Admin v2.17.0). No engineering release, SQL, paid reader call or consumer verification was performed.

## Completed and confirmed by UI receipts

| Review | Course | Result | Decision | Audit |
|---|---|---|---|---|
| 18e2c32b-3ea6-4119-ae7b-4cf68feb62da | Gamma Education & Training Pty Ltd, Certificate IV in Leadership and Management, CRICOS 103988E | Approve all rows: admitted, 3 rows active | 1d96dcf5 | #70529 |
| de0663ab-198d-49b8-a81f-f4224d0a157f | Melbourne Polytechnic, Certificate IV in Interior Decoration, CRICOS 111971C | Reject the read: closed without admitting a value, 1 row inactive | d387cfc6 | #70535 |

Gamma audit reason saved: "Platform Admin authorised 1 Dec 2026: approve all three rows for Gamma 103988E, review 18e2c32b, intake a49affc6. S1-Build to verify canonical and consumer readback and hand receipt to s1-GDAM DW-32.N1."

Melbourne Polytechnic audit reason saved: "Platform Admin authorised rejection 1 Dec 2026: de0663ab, Melbourne Polytechnic 111971C. Domestic VCE quotation was incorrectly stored on an international student row; audience mismatch. Reject the read and admit no rows."

Gamma approval is confirmed by the UI admission receipt. Separate canonical and Website/Zoho consumer readback remains for S1-Build; the intake reference a49affc6 comes from the user's instruction and was included in the saved reason, not independently matched in the UI.

## Authorised but blocked in deployed Settings

Settings > Advanced System Keys shows:

| Control | Stored value | UI maximum | Requested |
|---|---:|---:|---:|
| Paid spend: platform cap a day (Firecrawl and AI together), budgets.paid_daily_cap_usd | US$5/day | US$5/day | US$25/day |
| Cloudflare burst reader: daily compute ceiling | US$2/day | US$2/day | US$10/day |
| Cloudflare burst reader: container slots | 1 | 1 | 3–4 after S1-Build config update |
| Cloudflare burst reader: monthly compute ceiling | US$20/month | US$20/month | No new monthly amount supplied in this request |

Entering 25 in the platform cap and supplying a reason leaves Save disabled with "Between 0 and 5." The draft value was restored to 5. No budget or container setting was saved; no cap-change audit receipt exists. The container daily control's DOM value and max both read 2. Entry PDFs is the available enabled container routing control; six-domain routing was not activated or verified.

The Dashboard's US$10 daily display differs from the combined paid-cap setting of US$5; do not conflate the separate AI and combined controls.

## Next executable action — S1-Build

1. Use decision 1d96dcf5 / audit #70529 to run Gamma canonical and consumer readback and pass the actual receipt to s1-GDAM for DW-32.N1. Preserve rejection d387cfc6 / audit #70535.
2. Implement the already authorised US$25/day combined and US$10/day container limits through the existing governed configuration route, raising the maximums before the values. Then save with the Platform Admin reason and verify effective readback.
3. Complete and verify 3–4 slots and routing for AER PDFs, fees, course descriptions, provider descriptions, scholarships and intakes through the existing runtime. Do not infer that the larger configuration is live from this approval or from these UI actions. Record the actual settings/audit receipts and effective routing before releasing CONTAINER_CONFIG_NOT_LIVE.

No new approval is requested for the specific daily limits or slot/domain scope authorised above. Monthly limits, routing readiness and actual throughput remain distinct from daily spend approval.
