# On-demand runs for chats (no browser)

CF-247 s2080 Engine-OnDemandRunAPI. Design: `docs/platform/globaled-pim/v7.2/coord-s1/2026-12-20/V743-ONDEMAND-RUN-DESIGN-AMENDMENT.md`, Amendment A. Mandate: `docs/platform/MANDATE-V743.md` (UniAdmit runs the live admissions; S1-Build does not).

The route runs **stored-only steps** (read, admit, validate, publish, report). It reads only in the reader container, using configuration. It never fetches pages or calls AI, and nothing spends. It uses the same server functions and gates as the Run now screen.

## 1. API (lanes with network access)

- **Address:** `POST https://fxcwkweaxjtknorudmwp.supabase.co/functions/v1/ondemand-run`
- **Signing in:** send the lane's own key as `Authorization: Bearer <key>` or `x-api-key: <key>`.
  - There is one key per lane (s935, platform `ondemand`, version `v1`).
  - The key acts as a Pipeline Operator account.
  - A key sees only its own requests.
- **Calls:**

  | Action | Body | Answer |
  |---|---|---|
  | Run | `{"action":"run","universities":["<provider id>"],"steps":["read","admit","validate","publish"]}` | `request` (the request id), `runs`, `refused` |
  | Preview | the same with `"action":"preview"` | what a run would do, and `can_run` |
  | Status | `{"action":"status","request":"<request id>"}` | `state`, `settled`, `runs` and `universities[].fields` |

- **Steps:** these are optional. They default to read, admit, validate and publish. Any other step is refused (`400 INVALID_INPUT`).
- **Per-field result:** `universities[].fields.<field>` holds:
  - `admitted`, `unchanged` and `failed`;
  - `held_by_reason` as `{REASON: n}`;
  - `receipts` as `[{receipt_id}]`.
- **Errors:** fixed codes only:
  - `401 AUTHENTICATION_REQUIRED`;
  - `400 INVALID_JSON`, `INVALID_ACTION` or `INVALID_INPUT` (with the platform's own reason);
  - `403 FORBIDDEN`;
  - `503 SERVICE_UNAVAILABLE`.

## 2. GitHub request route (lanes without network access): Throwaway-GitHubRequestRoute

Temporary: this route retires at the UNTETHER-01 cutover and sits outside the engine (COORD-S1 release 74, design Amendment B). It only calls the API in section 1.

1. Commit a request file to `docs/ondemand/requests/<lane>-<YYYYMMDDTHHMM>.json` on `main`. It holds exactly one of:
   - `{"universities": ["<provider id>", ...], "steps": [...]}` — an on-demand run (steps optional);
   - `{"action": "admit_now", "universities": ["<provider id or code>", ...] or "all", "fields": ["links", "fees", "intakes"]}` (fields optional);
   - `{"action": "admit_now", "courses": ["<course id or code>", ...], "fields": [...]}`.
2. The push starts the **On-demand request** workflow, which submits and returns.
   - It posts the request with that lane's key.
   - It writes the result file straight away, with `state: running` and the `request` id, and ends.
   - Requests from different pushes run in parallel; none waits for another to finish.
3. **Results catch up without a schedule.** Every later run of the workflow refreshes each result file still `running` from the status action and rewrites it once settled (`state: closed`). A later run is the next request push, or **Run workflow** on the Actions tab with no file given.
4. **Where to read the result:** branch `ondemand-results`, at `docs/ondemand/results/<same file name>`. The file holds:
   - `state` (refused, running or closed) and `request`;
   - `universities[].fields` for a run, or `fields` and `universities` for Admit now;
   - `runs`.

## 3. Field coverage (today)

| Field | On demand |
|---|---|
| Intakes | Admitted through the container route |
| Fees | Admitted through the container route, where the university has an active fees module; otherwise `NOT_ACTIVE` |
| Links, deadlines, fee schedules | Held as `HELD:FIELD_NOT_ON_CONTAINER_ROUTE` until their C1 container operation lands |

## 4. Keys

| Lane | Key name | Where it is kept |
|---|---|---|
| UniAdmit | `ondemand-v1-uniadmit` | Supabase Vault secret `ondemand_api_key_uniadmit` (never written anywhere else). Issued 20 Dec 2026 14:12 AEDT after `PASTE-S2080-ONDEMAND-KEY-PLATFORM.sql` ran; acts as the system Pipeline Operator account |

A key is issued with `security.ondemand_api_key_issue_v1(lane, actor)`. Its sha-256 goes in `private.api_keys`; its value goes in Supabase Vault only.
