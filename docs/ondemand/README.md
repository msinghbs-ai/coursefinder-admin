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

## 2. GitHub request route (lanes without network access)

1. Commit a request file to `docs/ondemand/requests/<lane>-<YYYYMMDDTHHMM>.json` on `main`. The file holds only `{"universities": ["<provider id>", ...], "steps": [...]}`, and `steps` is optional.
2. The push starts the **On-demand request** workflow. It runs the request with that lane's key, waits until the request settles (up to 90 minutes), and commits the result.
3. **Where to read the result:** branch `ondemand-results`, at `docs/ondemand/results/<same file name>`. The result file holds:
   - `state` (refused, running, closed or still_running);
   - `request`;
   - `universities[].fields`;
   - `runs`.

## Admit now (temporary)

CF-247 Throwaway-BasicAdmitNow (COORD-S1 UI-11 to UI-15). It retires at the UNTETHER-01 cutover.

Admit now writes three basic fields straight away, through the existing writers and receipts. It needs no reason. Each write keeps the old value in its receipt.

| Field | What it writes |
|---|---|
| `links` (always first) | The course's official link becomes the URL of its bound page, when the page was proved by CRICOS code or exact title, its stored copy is kept, and the link has no manual lock. An empty link is filled; a different link is replaced. A pending Layer 4 course-link review, or a page that was replaced, rejected or held, keeps the link as it is. |
| `fees` | The latest container-proven international fee for the reporting year (bulk admission). A different live value is replaced when it is on the same fee basis and not locked. |
| `intakes` | Empty intake dates, from the intake dates writer. |

**Scope:** give exactly one of these in each call.
- `"universities"`: provider ids or provider codes (for example CRICOS provider codes), or `"all"`. Every active course of each university is included.
- `"courses"`: course ids or course codes (for example course CRICOS codes). The courses can belong to more than one university.

**Fields:** `"fields"` is optional. Without it, all three fields are written.

**Calling it:**
- **API:** `POST https://fxcwkweaxjtknorudmwp.supabase.co/functions/v1/ondemand-run` with the lane's key (`Authorization: Bearer <key>`, for UniAdmit `ondemand-v1-uniadmit`).

  | Action | Body |
  |---|---|
  | Admit now | `{"action":"admit_now","universities":["00003G"],"fields":["links","fees","intakes"]}` or `{"action":"admit_now","courses":["083698G","<course id>"],"fields":["fees"]}` |
  | Status | `{"action":"status","request":"<request id>"}` |

  The Admit now call returns `request` (the request id) at once. The work is done on the server, in chunks of `admit_now.batch_courses` courses, one university at a time. A university that is already queued or running joins that work, so nothing is written twice.
- **GitHub request file:** the same folder and workflow as section 2. The file holds `{"action":"admit_now", "universities" or "courses": [...], "fields":[...]}`. The result arrives on branch `ondemand-results`, as in section 2.
- **Button:** **Admit now** on Admission › Data delivery (choose universities, All, or paste course codes) and on each row of Reader workbench › Universities. It needs Pipeline Operator or above.

**Status answer** (the same for the API, the result file and the button):

```json
{ "request": "...", "kind": "admit_now", "state": "running|done|failed", "settled": false,
  "universities": [ { "provider_id": "...", "name": "...", "courses": 0, "state": "queued|running|done|failed",
      "links":   { "filled": 0, "replaced": 0, "held": {"<reason>": 0}, "unchanged": 0, "failed": 0 },
      "fees":    { "filled": 0, "replaced": 0, "held": {"<reason>": 0}, "unchanged": 0, "failed": 0 },
      "intakes": { "filled": 0, "replaced": 0, "held": {"<reason>": 0}, "unchanged": 0, "failed": 0 },
      "receipts": 0 } ] }
```

A request whose writes all fail ends as `failed`, never `done`. Unmatched universities or courses are listed in `refused`, with the reason.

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
