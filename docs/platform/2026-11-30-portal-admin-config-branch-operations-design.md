# StudySearch Portal: configuration and counsellor branch operations (detailed design)

**Instruction:** PC-20261130-PORTAL-FEEDBACK-PLAN (SS-Programme-Control, 30 Nov 2026; Admin #1293 comment 7272912144), approved with final S1 naming as PC-20261130-PORTAL-FEEDBACK-AUTHORISED (Admin #1293 comment 7273226163). Platform Admin assignment to chat `S1-Portal-Admin-Config`, 30 Nov 2026 19:39 AEDT.
**Chat:** `S1-Portal-Admin-Config` (Claude Code, Opus 5.5). Design only.
**Status:** v1.6 DESIGN APPROVED — decisions D1–D10 and the Portal UX decisions recorded (section 20). **Phase 2A authorised** (PC-20261130-PORTAL-PHASE2A-AUTHORISED, Admin #1293 comment 7274365923): S0 read-only preflight, S6a time zone and S7a student-country quick-select only, beside S1-Portal-UX-Search's search corrections. Every branch, branding, branch-localisation and reporting slice stays **held** (section 24). Nothing in this document is built, migrated, deployed, scheduled or paid for yet.
**Design authority:** this file (repository first, PC-20261129-REPO-DESIGN-AUTHORITY). Drive and M3 hold links only.
**Coordinates with:** `S1-Portal-UX-Search` (Portal screens, search, PDF templates), `S1-Feedback-Closure` (acceptance coordination for the Feedback register), `S1-Build` (sole integration and release), `S2-Build` (Portal and feature build, Portal single writer).
**Feedback register items extended, not duplicated:** FB-8A.01 (time zone), FB-8A.02 (country quick-select), FB-4A.6-02 (issue reporting from the course record).

---

## 1. Executive summary

Study Square's counsellors and subagents work from offices in several countries (Australia, Nepal, India and more to come). The Portal today treats every counsellor as one team in Melbourne: one role scale, one time zone, one country quick-select list, one proposal header ("StudySearch") and no disclaimer. Issue reports can only be raised against a course, with no screenshots.

This design adds, on the existing Supabase backend and shared sign-in:

1. **An organisation, country office and branch register** with address, city, contact details, IANA time zone and active status.
2. **Branch membership** for each Portal user (staff or subagent), a default branch, switching between authorised branches only, and least-privilege rules (subagents see only their own proposals and never internal notes or Study Square route labels).
3. **Branded proposals per country and branch**: header, footer, logo, contact block and disclaimer, resolved from global defaults, then country overrides, then branch overrides.
4. **Immutable presentation snapshots** on every saved proposal version, so a PDF printed again later looks exactly as it did when it was saved and sent.
5. **Time zones done properly**: every instant stored in UTC (already true), shown in the viewer's time zone (user, then branch, then global default) with a visible label; date-only values (intakes, deadlines) are never shifted; daylight saving is handled by the IANA database.
6. **Configurable quick-select lists** for student countries and destinations, per country office and branch.
7. **Structured Portal issue reporting** that extends the existing Reported data issues store (`pipeline.counsellor_feedback`) to cover screens, search, proposals and access, not only course data; promotion of a software defect to the existing integration issue register (`pipeline.integration_issues`).
8. **Secure screenshot attachments** in a private bucket, reached only through an authorised edge function, with client-side redaction, metadata stripping, short-lived signed links, retention and a full audit trail.
9. **Reporter status, duplicate detection across reporters, owner routing, in-app resolution notices and stakeholder reporting**, all on the existing R1 and R3 contracts.
10. **Admin screens** under the existing Users & roles page (Branches, Branch access) and Settings, with a role matrix, data and API contracts, row-level security and negative security tests.

Everything is additive: no new authentication system, no second issue tracker, no new cron job or schedule, no spend, and no consumer API (G3) object touched. The Platform Admin decided D1–D10 on 30 Nov 2026 (section 20). Delivery is split into eleven slices (section 19). Phase 2A is authorised: the S0 preflight, the time zone (S6a) and the student-country quick-select (S7a); the branch, branding, branch-localisation and reporting slices stay held (section 24).

## 2. What was read (evidence base)

| Source | What it established |
|---|---|
| `docs/platform/AGENT-OPERATING-MODEL.md` v1.28 | Chat identification and handover; repo-first design; DR-19; learning mandate (reuse `pipeline.integration_issues`); merge and release rules; no new schedules |
| M3 `00 — Chats operating protocol` and SS-Programme-Control document (PC-20261130-PORTAL-FEEDBACK-PLAN) | Scope of this chat; extend FB-8A.01 and FB-4A.6-02; Phase 2 not approved; no register or status changes by this chat |
| `docs/platform/2026-11-25-studysearch-portal-design-decisions-and-plan.md` | Portal decisions: own Worker, shared Supabase users, roles managed only in Admin, all counsellors one team (25 Nov), minimal student identity, proposal contract and as-built tables |
| `docs/platform/STUDYSEARCH-PORTAL-BUILD-DOCUMENT.md` | Outstanding privacy notice wording; 12-month proposal retention; S2-Build is Portal single writer |
| `docs/platform/2026-11-26-reported-data-issues-ui-mockups.md`, `2026-11-26-reported-issues-r1-backend-contract.md`, DR-19 design §8 | R1 contract (submit, summary, inbox, detail, acknowledge, verification), R2 reporter UI not yet built for the Portal, R3 Layer 4 unified view, R4 Zoho held |
| Pilot migrations s1025, s1143, s1210, s1222, s1281, s1285, s1344 and `supabase/live-capture/baseline/schema.sql` | Exact tables, functions, role checks, settings and storage pattern quoted in section 3 |
| Pilot `portal/src` (`lib/roles.js`, `lib/format.js`, `lib/proposals.js`, `lib/markets.js`, `screens/ProposalSheet.jsx`, `screens/Dashboard.jsx`, `screens/BrandPanel.jsx`, `wrangler.jsonc`) | Role gate by rank only; `Australia/Melbourne` written into four places; date-only values already formatted in UTC; sheet header written as "StudySearch"; Worker serves static assets only |
| `docs/UI-MAP.md` | Users & roles (`#users-roles`, Platform Admin, tabs Users & roles and Links & Email Templates); Settings (`#environment`) |
| Feedback 3–6 Fix & Acceptance Register (Drive) | FB-8A.01 to 8A.07, FB-8B.*, FB-9.*, FB-4A.6-01 to 03: wording and current state |
| Portal Phase 1 mock-up design documents v1 and v2 (Drive, mock-up 1796016796-2c93) | Counsellor and Subagent switch; Study Square logo colours `#CC2034` and `#484445`; standard disclaimer wording and its general and personalised sentences; counsellor contact block; subagent sees a different set |

Pilot was read at `b485877f` (#1815) and Admin at `f526e3e5`, both 30 Nov 2026 about 19:40 AEDT. The live migration head reported by Programme Control at 19:08 AEDT (`20261205031000`) equals the newest migration on Pilot main. No live database query was run by this chat (section 23 lists the read-only checks S1-Build runs at slice 0).

## 3. Current state and proven gaps

Each gap is proven from the repository. A gap is a reason for a change; anything not listed here is reused as it is.

| # | Area | Current state (evidence) | Gap |
|---|---|---|---|
| G1 | Organisation and branches | No table, column or function for organisation, office, branch or city of a counsellor anywhere in Pilot migrations, baseline schema or `portal/` (search for `branch`, `office_id`, `organisation_id`, `org_unit`: no match). `portal_user_prefs.office` is a free-text line printed on the sheet. | No register of offices; nothing to hang time zone, contacts or branding on |
| G2 | Who may use the Portal | `security.portal_rank_v1(p_min)` checks only `security.current_role_rank()` (max rank of active, unexpired roles). Any user with rank 2 or more, including Admin-only staff (Curator 3 to Platform Admin 6), gets full Counsellor capability in the Portal. | Portal capability is not separated from Admin rank; no branch scope |
| G3 | Subagents | Roles are `viewer` 1, `counsellor` 2, `curator` 3, `pipeline_operator` 4, `pim_operator` 5, `platform_admin` 6 and `dot_submitter` 0 (s1344). No subagent role. The mock-up shows a Counsellor / Subagent switch. | A subagent can only be given rank 2, which also opens Admin's counsellor screens |
| G4 | Proposal visibility | `portal_proposals_read` policy and every `portal_proposal_*` function allow any rank 2+ user to list and edit every proposal (Platform Admin decision 25 Nov: one team "for now"). | No branch or ownership scoping when branches and subagents arrive |
| G5 | Proposal branding | `ProposalSheet.jsx` prints a fixed "StudySearch" brand; no logo, no footer, no disclaimer. `pipeline.portal_counsellor_json_v1` reads the owner's name, title, phone and office **live** at read time. | Old proposals change when a counsellor edits their phone; no per-country or per-branch branding; no disclaimer |
| G6 | Version immutability | `pipeline.portal_proposal_versions` is append-only (trigger) and holds content and course snapshots, but nothing about presentation. | Presentation is not part of the immutable version |
| G7 | Time zone | `Australia/Melbourne` is written into `portal/src/lib/format.js` (instants), `lib/roles.js` (greeting), `lib/proposals.js` (save times) and `screens/Dashboard.jsx` (today's date). No user or office time zone is stored. Date-only values are already formatted in UTC (`format.js` `dateParts`), which keeps them unshifted. | FB-8A.01: a counsellor in Nepal sees Melbourne times with no label |
| G8 | Quick-select | One global setting `portal.priority_source_countries` (`["IN","NP"]`, s1222) orders student-country lists; destinations ("Study in") come from live published providers. | FB-8A.02: no per-office list; nothing for destinations; nothing per user |
| G9 | Report scope | `pipeline.counsellor_feedback.course_id` is `NOT NULL` (s1025). Categories are all data categories. | A screen, search, proposal, PDF, access or speed problem cannot be reported |
| G10 | Attachments | No attachment column, table or bucket for reports. Precedent for private uploads: bucket `data-intake` with no storage policies, reached only by the edge function `dot-intake` through `public.svc_data_intake_v1` (s1344); image type checks in `provider-asset-upload`. | No secure screenshot route |
| G11 | Duplicates and routing | R1 de-duplicates only the same person's open report on the same course and field. No owner routing; promotion to engineering is manual and unlinked. `security.integration_issue_upsert_v1` exists. | Same problem from five counsellors becomes five unlinked items; no owner shown |
| G12 | Portal reporter UI | Admin has s1044 Report a data issue and My reports; R2 (the R1-aware reporter UI in Admin and Portal) is not built; the Portal has no report entry. | Portal users cannot report at all today |

## 4. Design rules

1. **Three countries kept apart.** Every record names which country it means:
   - `destination_country` — where the course is taught (catalogue, `ref.countries`);
   - `student_country` — the student's country of education or nationality (`portal_proposals.source_country`, quick-select lists of student countries);
   - `office_country` — the country of the counsellor's office (`org_units.office_country_code`).
   They never default from each other. A Nepal office can advise an Indian student about an Australian course.
2. **One sign-in, separate authorisation.** Supabase Auth and `security.user_roles` stay the only identity and role source, managed in Admin › Users & roles. The Portal adds a membership check on top; it never issues tokens, passwords or keys (section 6).
3. **Reuse first.** Extend `portal_*` tables and functions, `pipeline.counsellor_feedback`, `pipeline.integration_issues`, `pipeline.platform_toolset_settings`, `pipeline.admin_control_events` and the existing Settings and Users & roles screens. New tables only where section 3 proves a gap.
4. **Server decides.** Branch filtering, capability and resolved configuration are worked out in SECURITY DEFINER functions with `set search_path = ''`; the browser only displays.
5. **Append, never overwrite history.** Memberships end by date, overrides are superseded by new rows, versions are append-only, attachments are purged by a recorded, authorised action.
6. **Settings, not code (G2).** Every limit, list and default is a registered setting with a label, range and reason; dynamic lookups (s930) for countries, subdivisions and time zones.
7. **Protected controls unchanged.** G3 75 functions / 48 relations, 7,585 manual locks, active cron ≤ 140 (no job added), no AI or Firecrawl spend, nothing dropped or deleted by an applied migration.

## 5. Organisation, country office and branch register (item 1)

### 5.1 Model

One table, three levels, held as a tree:

```
Organisation (Study Square)                      kind = organisation
 ├─ Country office: Australia                    kind = country_office, office_country_code = AU
 │   ├─ Branch: Melbourne HQ                     kind = branch
 │   └─ Partner agency: <name>                   kind = partner_agency (subagents)
 ├─ Country office: Nepal                        office_country_code = NP
 │   ├─ Branch: Kathmandu
 │   └─ Branch: Pokhara
 └─ Country office: India                        office_country_code = IN
     └─ Branch: New Delhi
```

- **Organisation** holds the global brand and legal entity. One row today; the model allows more (for a future white-label partner) without change.
- **Country office** is the "country override" level. There is at most one per organisation and office country. Its `office_country_code` is inherited by every branch below it and cannot differ.
- **Branch** is where people work. Proposals belong to a branch.
- **Partner agency** is a branch-level unit for a subagent business, so a subagent's PDF can carry the agency's own contact block (mock-up v2, open point "Counsellor contact").

### 5.2 Table `pipeline.portal_org_units` (new; G1)

| Column | Type | Rule | Notes |
|---|---|---|---|
| `id` | uuid | PK | |
| `kind` | text | `organisation`, `country_office`, `branch`, `partner_agency` | |
| `parent_id` | uuid | null only for `organisation`; `country_office` under `organisation`; `branch` and `partner_agency` under `country_office` | Enforced by trigger, so the tree is always three levels |
| `code` | text | unique, `^[A-Z0-9-]{2,24}$` | e.g. `SSQ`, `SSQ-NP`, `SSQ-NP-KTM` |
| `name` | text | 1–120 | Shown in menus and PDFs |
| `legal_name` | text | ≤ 200, optional | Printed in the footer when set |
| `office_country_code` | char(2) | required below organisation; must exist in `ref.countries` | Office country (rule 4.1) |
| `subdivision_code` | text | optional; must exist in `ref.subdivisions` for that country | State or province |
| `city` | text | ≤ 80, required for branch and partner agency | Plain text; cities have no reference table (`destination.localities` is destination data, not office data) |
| `address_lines` | text[] | ≤ 4 lines, ≤ 120 each | |
| `postcode` | text | ≤ 16 | |
| `phone` | text | ≤ 40, E.164 recommended | Office phone |
| `email` | text | ≤ 254, email shape | Office email, never a personal address |
| `website` | text | `https://` only | |
| `iana_timezone` | text | required for branch and partner agency; optional above (inherits); validated against `pg_timezone_names` | Section 9 |
| `locale` | text | default `en-AU`; `^[a-z]{2}-[A-Z]{2}$` | Number and date formatting |
| `status` | text | `active`, `inactive` | |
| `status_reason` | text | required when `inactive` | |
| `effective_from`, `effective_to` | date | optional | Planned openings and closures |
| `created_at`, `created_by`, `updated_at`, `updated_by` | | | Every change also writes `admin_control_events` (area `portal_org`) with the before and after values |

Comment on table: purpose, owner, and "reached only through `admin_org_*` and `portal_*` functions".

### 5.3 Rules

- **Effective status** is `active` only when the unit and every ancestor are active and today (office time zone) is inside its effective dates. A function `pipeline.portal_org_unit_effective_v1(id)` returns it; nothing else computes it.
- **Inactive branch:** members cannot switch to it or create proposals in it; its proposals stay readable by people who could read them before, read-only, and can be transferred (section 6.6). Its configuration and every proposal snapshot stay as they are.
- **Inactive country office:** every branch below is effectively inactive.
- **No deletion.** A unit is closed by status. Codes are never reused.
- **Validation** uses live lookups (s930): `ref.countries`, `ref.subdivisions`, `pg_timezone_names`.

## 6. Membership, default branch, switching and least privilege (item 2)

### 6.1 Principle

Admin rank still decides Admin. The Portal decides Portal capability from **global role plus an active membership**. This separates the two applications on one sign-in, without a second identity system.

### 6.2 Table `pipeline.portal_memberships` (new; G2, G3)

| Column | Type | Rule |
|---|---|---|
| `id` | uuid | PK |
| `user_id` | uuid | `auth.users` |
| `org_unit_id` | uuid | a `branch` or `partner_agency`, or a `country_office` when `scope = 'subtree'` |
| `membership_type` | text | `staff` or `subagent` |
| `branch_role` | text | `member` or `lead` (lead: sees branch report status and branch figures; no configuration rights unless decision D4 says so) |
| `scope` | text | `unit` (this branch) or `subtree` (every branch under a country office; staff only) |
| `is_default` | boolean | exactly one active default per user (partial unique index) |
| `valid_from` | timestamptz | default now |
| `valid_to` | timestamptz | null for staff allowed; **required** for subagents and no further ahead than `portal.subagent_membership_max_days` (365) |
| `granted_by`, `granted_at`, `ended_by`, `ended_at`, `end_reason` | | ending a membership sets `valid_to = now()`; rows are never deleted |

### 6.3 Subagent role (G3)

- New role row `portal_subagent`, rank **0**, description "Portal subagent: Portal only, through a membership; no Admin, table or storage access". This follows the proven `dot_submitter` precedent (rank 0, every Admin function refuses it; s1344 rehearsal 28 Nov 2026).
- A subagent therefore has no Admin access at all, and Portal access only through an active `subagent` membership with an end date.

### 6.4 Portal principal

New function `security.portal_principal_v1()` (SECURITY DEFINER, `search_path ''`, granted to nobody; called by every `portal_*` function). It returns:

| Field | Meaning |
|---|---|
| `user_id`, `global_rank`, `global_role` | from `security.user_roles` and `security.roles` (active, unexpired) |
| `access` | `none`, `viewer`, `unassigned` (transition only, D2), `counsellor`, `subagent`, `support` (see 6.5) |
| `memberships` | active, effective memberships with unit details |
| `active_branch_id` | from `portal_user_prefs.active_branch_id` if still allowed, else the default membership, else null |
| `allowed_branch_ids` | units covered by active memberships (`subtree` expanded), effectively active ones only |
| `readable_branch_ids` | allowed plus inactive branches the user was a member of (read-only) |

`security.portal_rank_v1` stays (other callers) but every `portal_*` function moves to `security.portal_require_v1(capability, branch_id default null)`, which raises `42501` with a plain message when the capability is missing.

### 6.5 Access rules

| Global role | Membership | Portal access |
|---|---|---|
| none, or only `dot_submitter` | any | `none` |
| `portal_subagent` (rank 0) | active `subagent` membership | `subagent` |
| `portal_subagent` | none | `none` |
| Viewer (1) | any or none | `viewer` (browse only; membership only sets time zone and quick-select) |
| Counsellor (2) | active `staff` membership | `counsellor` |
| Counsellor (2) | none, during the transition window (D2) | `unassigned`: own proposals only, organisation branding only |
| Counsellor (2) | none, after the window | `viewer` (and the Dashboard says "Ask your Platform Admin to add you to a branch") |
| Curator (3) to PIM Operator (5) | active `staff` membership | `counsellor` |
| Curator (3) to PIM Operator (5) | none | `viewer` (least privilege: Admin rank alone no longer grants Portal counsellor work); during the D2 window, `unassigned` if they own a proposal |
| Platform Admin (6) | none | `support`: reads every branch, can switch to any active branch for support, every switch and every write is audited and labelled "Platform Admin (support)" |
| Platform Admin (6) | active `staff` membership | `counsellor` in that branch, plus `support` when chosen |

**Transition (decision D2, Platform Admin 30 Nov 2026: no blanket backfill):**

1. **Preassign verified branches first.** Slice S2a ships the membership table, Admin Branch access and a **Portal access readiness** list before any enforcement. The list shows every user who holds rank 2 or more, or has Portal activity, or owns a proposal, with: role, proposals owned, last Portal use, branch assigned (verified by the Platform Admin) or *unresolved*. The Platform Admin assigns each person's real branch; nothing is guessed from email, name or activity.
2. **Existing ownership is preserved.** `portal_proposals.owner_id` never changes. A proposal's `branch_id` is set only from its owner's **verified** default branch; an owner without one leaves it `null` (*branch unassigned*). No proposal is placed in a branch it cannot be shown to belong to.
3. **Controlled arrangement for unresolved people, without expanding access.** When enforcement goes live (S2b), a person still unresolved gets the transitional access `unassigned`: they can open, edit and print **their own** proposals only and create new ones, which are also *branch unassigned*. They see no other person's proposal, cannot switch branch and are shown "Ask your Platform Admin to assign your branch" on every Portal page. The arrangement ends after `portal.transition_unassigned_days` (30): the person then has Viewer access until assigned. Every unresolved person is listed on the readiness list until resolved.
4. **No incorrect branch branding.** A *branch unassigned* proposal is printed with the organisation-level branding and the counsellor's own work contact only, with no branch address, phone, logo variant or disclaimer addition. When the branch is later assigned, the counsellor is offered "Use current details" (a new version); earlier versions keep their snapshots.
5. **Verify before and after.** S2b's rehearsal and its live read-back compute, for every user, the set of proposals they can read before and after. The release fails if any user can read a proposal after that they could not read before (no expansion); every reduction is listed on the readiness list for the Platform Admin to see. Counts of users by Portal access level before and after are recorded in the release evidence.

### 6.6 Default branch, switching and transfer

- **Default branch:** the membership with `is_default`; set in Admin, or by the user among their own memberships.
- **Switching:** a branch picker in the Portal header lists `allowed_branch_ids` only. `public.portal_branch_switch_v1({branch_id})` checks membership and effective status, stores `portal_user_prefs.active_branch_id`, writes `admin_control_events` (area `portal_branch`, action `switched`) and returns the new context. The active branch is server-side state, so a tampered request cannot act in another branch: every write function re-checks the branch it writes to against the principal.
- **What the active branch decides:** where a new proposal is created, which branding is used when a proposal is saved, the default list filter, the time zone (unless the user set their own) and quick-select lists.
- **Transfer:** `public.portal_proposal_transfer_v1({id, branch_id, reason})` moves a proposal to another branch when the caller is a member of both (or `support`). It saves a new version with the reason; earlier versions keep their snapshots.

### 6.7 Least privilege for subagents (mock-up: "A subagent sees a different set")

| Item | Staff counsellor | Subagent |
|---|---|---|
| Courses, providers, scholarships, entry requirements | Yes | Yes |
| Study Square route labels, partner badges, internal provider notes | Yes | **No** (removed by the server from every `portal_*` response when `access = subagent`) |
| Proposals | Every proposal in the branches they belong to (D1), enforced by the server | **Own proposals only** (`owner_id = auth.uid()`) |
| Counsellor (internal) note on a proposal | Yes | Own proposals only |
| Edit another person's proposal | Yes, within branch scope | No |
| Transfer a proposal | Between branches they belong to | No |
| Report an issue, see own reports | Yes | Yes |
| Branch figures, branch report status | Lead only | No |

## 7. Country and branch proposal branding, headers, footers, contacts and disclaimers (item 3)

### 7.1 What can be configured

Global defaults are existing-style settings rows (toolset `portal_brand`, new rows in `pipeline.platform_toolset_settings`, shown on the existing Settings screen with reason and audit). Overrides are rows in a new table (section 8). Contact details come from the org unit record itself, not from keys.

| Key | Kind | Global default (proposed) | Override at | Printed | Notes |
|---|---|---|---|---|---|
| `brand.display_name` | text ≤ 80 | "Study Square" | country, branch, partner agency | Header | |
| `brand.logo` | asset from the approved logo library | Study Square logo (content-addressed path) | country, branch, partner agency | Header | Variants only from the Platform Admin's approved library (section 7.3, D7) |
| `brand.header_colour` | colour | `#CC2034` | none (D7: fixed corporate colours) | Header bar | |
| `brand.footer_colour` | colour | `#484445` | none (D7: fixed corporate colours) | Footer bar | |
| `pdf.header_tagline` | text ≤ 120 | "Study options prepared for you" | country, branch | Header | |
| `pdf.footer_text` | text ≤ 300 | legal name and website | country, branch, partner agency | Footer | |
| `pdf.registration_text` | text ≤ 200 | empty | country, partner agency | Footer | Local agent licence or registration line |
| `pdf.disclaimer_standard` | text ≤ 1,200 | the Platform Admin's wording (mock-up v2 §1) | none (D7) | Every page | Never replaced at country or branch |
| `pdf.disclaimer_addition` | text ≤ 600 | empty | country, branch, partner agency | Every page, after the standard wording | D7: approved local additions only; cannot remove or change the standard wording |
| `pdf.disclaimer_general_suffix` | text ≤ 300 | "No individual eligibility assessment has been performed for this general proposal." | none | Every page, general proposals | |
| `pdf.disclaimer_personalised_suffix` | text ≤ 300 | "Assessments shown compare the profile with published requirements only; the provider makes the final decision." | none | Every page, personalised proposals | |
| `pdf.contact_fields` | list, from `name`, `title`, `email`, `work_phone`, `office`, `office_address`, `office_phone`, `office_email` | `["name","title","email","work_phone","office"]` | country, branch | Counsellor block | D9: work contact details only; no personal mobile number field exists |
| `portal.default_theme` | text (one of `portal.themes`) | `studysquare` | country, branch | No | User may still change |
| `portal.quick_select_student_countries` | list of ISO codes | the existing `portal.priority_source_countries` value | country, branch | No | Section 10 |
| `portal.quick_select_destinations` | list of ISO codes | empty (= live order) | country, branch | No | Section 10 |
| `portal.default_timezone` | IANA name | `Australia/Melbourne` | org unit field, not a key | No | Section 9 |

Text keys are plain text (no HTML, no links other than the website field), trimmed, length-checked and stored as given. The PDF renders them as text, never as markup.

### 7.2 Contact block resolution

The counsellor block on a PDF is built at save time from: the proposal owner's name (`portal_user_label_v1`), title and work phone (`portal_user_prefs`), the branch's office name, address, phone and email, and for a subagent the partner agency's contact details. Which fields print is `pdf.contact_fields`.

### 7.3 Logos and brand assets

- Private bucket `portal-branding` (no storage policies), written only by the edge function `portal-files` (section 12.2) with purpose `brand_asset`, Platform Admin only.
- **Approved logo library (D7):** every uploaded logo is a row in `pipeline.portal_brand_assets` (`id`, `sha256`, `path`, `label`, `approved_by`, `approved_at`, `status` `approved` or `retired`). A `brand.logo` override can only name an approved asset; retiring an asset never changes a version that already printed it.
- PNG, JPEG or WebP; SVG refused (script risk in a print context); at most `portal.brand_asset_max_bytes` (1 MB) and 2,000 px on the long side.
- Path is content-addressed (`brand/<sha256>.<ext>`) and never overwritten, so a version snapshot that names a logo hash always prints the same logo.
- The sheet loads logos through a short-lived signed link issued to a signed-in Portal user for a proposal they can read.

## 8. Configuration inheritance and immutable proposal-version snapshots (item 4)

### 8.1 Overrides table `pipeline.portal_config_overrides` (new)

| Column | Rule |
|---|---|
| `id` | identity |
| `org_unit_id` | the unit the override applies to |
| `key` | a key whose registry row allows overrides at this unit's level |
| `value` | jsonb, validated by key kind |
| `state` | `active`, `superseded`, `cleared` |
| `set_by`, `set_at`, `reason` | reason required |
| `superseded_at`, `superseded_by` | |

Insert-only (a trigger refuses update except setting `state` from `active` to `superseded` with `superseded_at` and `superseded_by`, and refuses delete). One `active` row per unit and key (partial unique index). "Clear" inserts a `cleared` row and supersedes the active one, so the unit inherits again and the history shows when.

### 8.2 Key registry `pipeline.portal_config_keys` (new, data)

`key`, `kind` (`text`, `colour`, `asset`, `list_country`, `list_text`, `theme`, `boolean`), `max_chars`, `override_levels` (`{country_office, branch, partner_agency}` subset), `printed` (boolean), `setting_toolset`, `setting_key` (the global default row in `platform_toolset_settings`), `help`. The Admin editor is generated from these rows; no key is written into a screen.

### 8.3 Resolution

`pipeline.portal_config_resolve_v1(p_unit uuid)` returns, for every registered key, `{value, source: 'branch' | 'partner_agency' | 'country_office' | 'organisation' | 'global', source_unit_id, override_id}` by walking unit → parent → parent → global setting. Organisation-level overrides are allowed for keys that list `organisation` (none in release 1; the global setting is the organisation default).

### 8.4 Presentation snapshot on every version (G5, G6)

- `pipeline.portal_proposals` gains `branch_id uuid` (required for new proposals; backfilled to the owner's default branch for existing ones, reported) and `presentation_hash text`.
- `pipeline.portal_proposal_versions` gains `branch_id uuid`, `presentation jsonb not null default '{}'` and `presentation_hash text`. Adding columns does not fire the append-only row trigger; existing versions keep `{}`.
- `portal_proposal_save_v1` builds the snapshot with `pipeline.portal_presentation_snapshot_v1(branch_id, owner_id, mode)` and stores it on the new version:

```json
{
  "schema": 1,
  "resolved_at": "2026-12-04T03:12:09Z",
  "branch": {"id": "…", "code": "SSQ-NP-KTM", "name": "Kathmandu", "office_country_code": "NP",
             "city": "Kathmandu", "address_lines": ["…"], "phone": "+977…", "email": "…", "website": "https://…"},
  "organisation": {"name": "Study Square", "legal_name": "…"},
  "brand": {"display_name": "Study Square", "logo": {"sha256": "…", "path": "brand/….png"},
            "header_colour": "#CC2034", "footer_colour": "#484445"},
  "pdf": {"header_tagline": "…", "footer_text": "…", "registration_text": "…",
          "disclaimer": {"standard": "…", "addition": "…", "general_suffix": "…", "personalised_suffix": "…"},
          "contact_fields": ["name", "title", "email", "work_phone", "office"]},
  "counsellor": {"name": "…", "title": "…", "email": "…", "work_phone": "…", "office": "Kathmandu",
                 "membership_type": "staff", "agency": null},
  "timezone": {"iana": "Asia/Kathmandu", "label": "Kathmandu time"},
  "locale": "en-AU",
  "sources": {"pdf.disclaimer_standard": "country_office", "brand.logo": "global"}
}
```

- `presentation_hash` is the md5 of the snapshot without `resolved_at`. An ordinary save keeps the previous version's snapshot when the hash of a freshly resolved snapshot is the same; when it differs, the editor shows "Branding or contact details have changed since this version" with **Use current details** (new version) or **Keep as saved** (no change). This mirrors the existing data-refresh choice; nothing changes on its own.
- **Printing reads only the version's snapshot.** `ProposalSheet.jsx` takes header, footer, logo, contact block, disclaimer and the prepared-at time zone from `presentation`. A version with `{}` (saved before this release) prints exactly as today and is labelled "Prepared before branch branding" in the editor, never on the PDF.
- **Sent stays sent.** Marking a version `sent` records which version was sent (existing `last_pdf_version`); that version's snapshot is never recomputed.
- The PDF template choice (`pdf_template`, mock-up v2) is a property of the version and belongs to `S1-Portal-UX-Search`'s template work; it is stored beside `presentation` (not inside it) so the two lanes do not edit the same JSON.

## 9. Time zones (item 5; FB-8A.01)

### 9.1 Three kinds of time, kept apart

| Kind | Example | Stored as | Shown as |
|---|---|---|---|
| **Instant** | proposal saved, report updated, last checked | `timestamptz` (UTC) — already true | Converted to the viewer's display time zone, with a short label |
| **Calendar date** | intake start, application deadline, scholarship close, fee year | `date` or ISO `YYYY-MM-DD`, or a month or year with a precision | Never converted. Printed as the provider published it, with "(provider's date)" where a deadline is shown |
| **Platform business date** | today's Melbourne date used for fee year choice, scholarship status | computed on the server in `Australia/Melbourne` (existing rules) | Unchanged in release 1; labelled "as at <date> (Melbourne)" where shown |

### 9.2 Display time zone

Effective display zone, first match wins:

1. `portal_user_prefs.timezone` (new, nullable; the user's own choice);
2. the active branch's `iana_timezone`;
3. the country office's `iana_timezone`;
4. the organisation's `iana_timezone`;
5. setting `portal.default_timezone` (`Australia/Melbourne`).

`public.portal_context_v1()` returns `display.timezone` and `display.timezone_source`. Every screen and the greeting use it; the four hard-coded `Australia/Melbourne` uses in `portal/src` are replaced by one helper (`instantText(iso, tz)`) and a guard spec refuses any IANA name written into `portal/src` again.

### 9.3 Labels

- Instants on screen: "9:44 am" with the zone shown in the detail view and on hover ("Kathmandu time, UTC+05:45"). Lists show the label once in the column header ("Updated (Kathmandu time)").
- The Dashboard shows the user's local date and a small "Times shown in Kathmandu time · Change" link.
- PDFs: "Prepared 4 Dec 2026, 2:12 pm Kathmandu time" from the version snapshot.
- Deadlines: "Applications close 30 Jan 2027 (provider's date)".

### 9.4 Validation and lookup

- `public.portal_timezones_v1()` lists canonical IANA names from `pg_timezone_names` (excluding `posix/`, `right/`, `SystemV/` and abbreviations) with the current offset and whether daylight saving is in force. No list in code (s930).
- Every write of a time zone is checked against `pg_timezone_names`. Offsets are never stored.

### 9.5 Advisory "closed" checks on dates

A Portal warning that an intake or deadline has passed (mock-up v2 board 4 "Before you export") must not show "closed" while it may still be open where the provider is. Recommended rule for `S1-Portal-UX-Search`: a provider date counts as passed only when it is earlier than today in the westernmost time zone of the destination country (or UTC−12 when the country spans many zones). This is a display rule; admission data is untouched.

### 9.6 Daylight saving fixtures (computed from the IANA database)

| Zone | Change | Test |
|---|---|---|
| `Australia/Melbourne` | 5 Apr 2026 03:00 → 02:00 (AEDT → AEST); 4 Oct 2026 02:00 → 03:00; 4 Apr 2027; 3 Oct 2027 | A save at 2026-10-03T15:30Z shows 4 Oct 2026, 3:30 am AEDT; a save at 2026-04-04T15:30Z shows 5 Apr 2026, 2:30 am AEDT and one at 2026-04-04T16:30Z shows 5 Apr 2026, 2:30 am AEST (repeated hour labelled by abbreviation) |
| `Asia/Kathmandu` | none, UTC+05:45 | 2026-11-30T03:59Z shows 30 Nov 2026, 9:44 am (FB-8A.01's reported clock) |
| `Asia/Kolkata` | none, UTC+05:30 | |
| `Pacific/Auckland` | 5 Apr 2026; 27 Sep 2026; 4 Apr 2027; 26 Sep 2027 | |
| `America/Toronto` | 8 Mar 2026; 1 Nov 2026; 14 Mar 2027; 7 Nov 2027 | |
| `Australia/Adelaide` (half-hour with DST) | 5 Apr 2026 03:00 → 02:00 (UTC+10:30 → +09:30); 4 Oct 2026 02:00 → 03:00; 4 Apr 2027; 3 Oct 2027 | 2026-11-30T03:59Z shows 2:29 pm ACDT |
| `Australia/Eucla` (quarter-hour, no DST) | none, UTC+08:45 | 2026-11-30T03:59Z shows 12:44 pm |
| `Pacific/Chatham` (quarter-hour with DST) | 5 Apr 2026 03:45 → 02:45 (UTC+13:45 → +12:45); 27 Sep 2026 02:45 → 03:45; 4 Apr 2027; 26 Sep 2027 | 2026-11-30T03:59Z shows 5:44 pm |
| any | date-only `2027-02-24` | shows 24 Feb 2027 in every zone, including UTC−12 and UTC+14 |

## 10. Country quick-select and Portal preferences (item 6; FB-8A.02)

| List | Used where | Default | Override | Personal |
|---|---|---|---|---|
| Student countries first | Entry Requirements, Course details, Universities & Providers, Proposals student country | existing setting `portal.priority_source_countries` (`["IN","NP"]`) | `portal.quick_select_student_countries` at country office or branch | optional pins (up to `portal.quick_select_max`, 8) |
| Destinations first ("Study in") | Courses, Providers, Scholarships, Saved | live destinations with published providers, in live order | `portal.quick_select_destinations` at country office or branch | optional pins |

- A listed code that the live list does not hold is ignored, never shown (existing `orderMarkets` rule kept).
- "Show all" always lists every live country A to Z after the quick-select row.
- Personal preferences (new nullable columns on `portal_user_prefs`): `timezone`, `active_branch_id`, `pinned_student_countries text[]`, `pinned_destinations text[]`. Theme stays as it is. Card or list view stays a browser preference.
- **FB-8A.02 cause (confirmed by `S1-Portal-UX-Search` from the reporter's screenshots, their design §16):** the Course details "Student's country of education" select moves priority countries to the top and removes them from their A to Z place (s1222 `orderMarkets`), so a counsellor scrolling to N does not find Nepal. Rule from here: the quick-select row shows the resolved list, and **every country also keeps its A to Z place** in the full list.
- **FB-8A.01 screen (confirmed, their §16):** the Dashboard greeting and date (`lib/roles.js`, `screens/Dashboard.jsx`) use Melbourne time; S6a covers them with every other instant.

## 11. Structured Portal issue reporting (item 7; FB-4A.6-02)

### 11.1 One store, extended

`pipeline.counsellor_feedback` stays the single in-app store (R1 and R3 read it). No second tracker. Additive columns:

| Column | Type | Rule |
|---|---|---|
| `report_kind` | text | `data` (default, current behaviour), `screen`, `search`, `proposal`, `access`, `performance`, `other` |
| `course_id` | uuid | `NOT NULL` lifted; new check: `report_kind <> 'data' or course_id is not null or provider_id is not null or scholarship_id is not null` |
| `scholarship_id` | uuid | optional subject |
| `proposal_id`, `proposal_version` | uuid, int | optional subject (only a proposal the reporter can read) |
| `context` | jsonb ≤ `feedback.context_max_kb` (8) | route, screen name, app version, measured viewport `{w,h,dpr}`, browser family, display time zone, active filters and query **with student names removed**; built by the client, re-validated by keys on the server |
| `branch_id` | uuid | reporter's active branch at submission |
| `impact` | text | reporter's choice: `blocking`, `workaround`, `suggestion` |
| `severity` | text | set by triage: `P0` to `P3` (null until triaged) |
| `routed_owner`, `routing_rule_key`, `routed_at` | text, text, timestamptz | section 13.3 |
| `dedupe_key`, `duplicate_of` | text, uuid | section 13.2 |
| `integration_issue_id` | bigint | link to `pipeline.integration_issues` when promoted |
| `external_ref` | text | Feedback register Tracking ID (e.g. `FB-8A.01`) when a register item is linked (S1-Feedback-Closure) |

`pipeline.counsellor_feedback_categories` gains `report_kind` (existing rows become `data`) and new rows: `screen_layout` "Layout or display", `screen_wording` "Wording or label", `search_results` "Search results", `search_filter` "A filter was not applied", `proposal_editing` "Proposal editing", `proposal_pdf` "Proposal PDF", `access` "I can't open or do something", `performance` "Slow or not loading", `date_time` "Date or time looks wrong". Categories stay rows (s930).

### 11.2 Submit

`public.counsellor_feedback_submit_v1(p_args)` keeps its signature and R1 behaviour and accepts the new optional keys. Authorisation: `origin = 'admin'` keeps the rank 2 check; `origin = 'portal'` uses the Portal principal (`counsellor`, `subagent` or `support`), so subagents can report. Viewers: see section 11.4 (D-PUX-4).

### 11.3 Entry points (screens owned by `S1-Portal-UX-Search` and the R2 owner)

- Course details drawer: "Report a data issue" (kind `data`, field preselected when opened from a field).
- Portal header (every screen): "Report a problem" (kind chosen in the form; route and context filled in).
- Proposal editor and sheet: "Report a problem with this proposal" (kind `proposal`, proposal and version attached).
- Courses results: "These results look wrong" (kind `search`, query and chips attached).

### 11.4 Viewer reporting (D-PUX-4: all report kinds, least privilege)

**Decision (Platform Admin, 30 Nov 2026, PC-20261130-PORTAL-PHASE2A-AUTHORISED):** Viewers may report every kind (`data`, `screen`, `search`, `proposal`, `access`, `performance`, `other`). This is design policy only: it is built in S8 (held) and **nothing in R1 is switched on for Viewers now**. Until S8 is released, `counsellor_feedback_submit_v1` keeps its rank 2 check and Viewers see no report entry point.

**Least privilege when S8 is released:**

| Rule | How it is enforced |
|---|---|
| Portal only | A Viewer can submit only with `origin = 'portal'`; the Admin origin keeps rank 2 |
| Subject must be visible to the Viewer | A `course_id`, `provider_id` or `scholarship_id` must pass the same scope checks the Viewer's Portal reads use (published providers and scholarships, searched courses, s1143 and s1153 rules); anything else answers `P0002`, the same as a missing id |
| No confidential records | A Viewer cannot name a `proposal_id` or `proposal_version` (Viewers cannot read proposals): `P0002`. A `proposal` kind report from a Viewer is about a screen they can see, with no proposal reference. Internal notes, Study Square route labels, other people's reports and Layer 4 detail are never read or returned |
| Context limited to what the Viewer saw | `context` and `displayed_snapshot` accept only the keys of the Viewer screens (route, query, chips, viewport, display time zone, course or provider values shown); unknown keys refused (`22023`); no student details (Viewers have none) |
| Own reports only | R1's reporter-owned reads (`report_summary_v1`, `report_inbox_v1`, `report_detail_v1`, `report_ack_v1`) return the Viewer's own reports only; a duplicate notice says "a colleague has reported this" with no name, count of reporters only |
| Own screenshots only | Same S9 rules as every reporter: upload to own open report, view own attachments only, no one else's |
| No triage, routing or engineering detail | Viewers see the routed owner label only (e.g. "Portal team"), never the lane, integration issue body or operator notes; the engineering reference (IQ number) is shown as a plain reference |
| Abuse limit | Own daily cap `feedback.viewer_max_per_user_day` (5, 1–20), inside the existing `feedback.max_per_user_day` |

## 12. Secure screenshot attachments (item 8)

### 12.1 Storage

- Private bucket `feedback-attachments`: `public = false`, no storage policies (so no signed-in user can read or write it directly), `file_size_limit` 5 MB (bucket ceiling; the setting below is lower), allowed types `image/png`, `image/jpeg`, `image/webp`.
- Immutable path: `feedback/<yyyy>/<mm>/<feedback_id>/<sha256>.<ext>`.
- New table `pipeline.counsellor_feedback_attachments`: `id`, `feedback_id`, `storage_path`, `sha256`, `bytes`, `mime`, `width`, `height`, `uploaded_by`, `uploaded_at`, `redaction` (`client_redacted`, `client_none`, `operator_redacted`), `state` (`available`, `withheld`, `replaced`, `purged`), `withheld_by/at/reason`, `replaced_by`, `retention_until`, `retention_hold`, `hold_reason`, `hold_by`, `hold_at`, `purged_at`, `purged_by`, `purge_reason`. Rows are never deleted; purging removes the stored object only.

### 12.2 One edge function, `portal-files`

Follows the `dot-intake` pattern (s1344): verifies the caller's JWT, calls a SECURITY DEFINER gate `public.svc_portal_files_v1(action, args)` that decides, and only then uses the service role on storage. Purposes `feedback_attachment` and `brand_asset`; actions:

| Action | Who | What it checks |
|---|---|---|
| `upload` | reporter of an open report (own, within 24 h of submission or while `awaiting_input`) | kill switch `feedback.attach_on`; count ≤ `feedback.attach_max_files` (3); bytes ≤ `feedback.attach_max_bytes` (2 MB); daily cap `feedback.attach_daily_max_per_user` (20); magic bytes match PNG, JPEG or WebP; declared type equals sniffed type; width and height ≤ `feedback.attach_max_px` (4096); **metadata refused**: JPEG with APP1 (EXIF or XMP) or APP13, PNG with `tEXt`, `iTXt`, `zTXt` or `eXIf` chunks, WebP with `EXIF` or `XMP ` chunks; SHA-256 computed on the server; the "I have covered any personal details" confirmation is present |
| `view` | the reporter (own); Curator (3) and above for triage; Platform Admin for withheld items | issues a signed link valid `feedback.attach_url_ttl_seconds` (120); `cache-control: no-store`; every issue logged |
| `withhold` | Curator and above | hides it from everyone except Platform Admin at once, with a reason |
| `replace` | Curator and above | uploads an operator-redacted copy (same checks); the original becomes `replaced` and is due for purge |
| `purge` | Platform Admin | only when `retention_until` has passed or a privacy request is recorded, and never under `retention_hold`; removes the stored object; keeps the row, hash and audit; reason required |
| `hold` | Platform Admin | sets or lifts `retention_hold` with a reason |

### 12.3 Redaction and privacy

- **Before upload (client):** the screenshot opens in a small editor that draws solid black boxes and then re-draws the whole image onto a new canvas and exports PNG or WebP. This flattens the boxes into the pixels (nothing underneath survives) and drops all file metadata. The form asks the reporter to cover student names, references, emails and phone numbers, and will not send until the box "I have covered any personal details" is ticked.
- **No automatic text recognition** (no AI spend). The server refuses metadata it can see; it cannot see names in pixels, which is why the reporter confirmation and operator withholding exist.
- **Who sees what:** a reporter sees only their own attachments; another reporter of a duplicate never sees them; subagents only their own; Viewers none.
- **Retention (D6):** `retention_until` = the report's **verified** closure (stage `fixed` or `not_changed` reached through verification or a recorded decision) + `feedback.attach_retention_days` (180), subject to privacy requirements. Due items are listed on the Layer 4 Reported data issues view with a Platform Admin **Purge due attachments** action: manual, bulk, reason required, count shown before and after, every purge audited. **No automatic purge** and no schedule.
- **Retention hold:** `retention_hold` (boolean), `hold_reason`, `hold_by`, `hold_at` on the attachment. A held attachment is never offered for purge and the purge action refuses it (privacy investigation, complaint, legal request). Only a Platform Admin sets or lifts a hold, with a reason.
- **Records kept:** purging removes the stored image only. The report, its timeline, the attachment row (hash, size, type, who uploaded, who viewed) and every audit entry are kept.
- **Privacy request:** a Platform Admin can purge a report's attachments at once.

### 12.4 Audit

Every upload, view link, withhold, replace and purge writes `pipeline.admin_control_events` (area `feedback_attachment`) with actor, report, attachment id, hash and outcome. A refused upload logs the reason code (no image bytes).

## 13. Reporter status, duplicates, routing, notifications and stakeholder reporting (item 9)

### 13.1 Reporter status

Reuses R1 unchanged: stages `received`, `investigating`, `awaiting_input`, `awaiting_verification`, `fixed`, `not_changed`; unread state per person; summary, inbox, detail with a reporter-safe timeline; acknowledge and archive. Additions to `report_detail_v1`: `report_kind`, attachments (metadata and a "view" action for own), `engineering_ref` (e.g. "Logged for engineering as IQ-00712"), `duplicate` (`{of_report: true, others: 4}` with no names), `owner` (the routed team label, e.g. "Portal team", never a person's name).

### 13.2 Duplicate detection across reporters

- `dedupe_key` is built on the server: `data` reports → kind, course or provider or scholarship, field (or sorted categories); other kinds → kind, route, category and app major version.
- When an open report with the same key exists (any reporter, within `feedback.dedupe_window_days`, 30), the new report is saved with `duplicate_of` = the oldest open one and the reporter is told "A colleague has already reported this. You'll get the same updates." It still counts in figures as a reporter, not as a new problem.
- Triage decisions on the primary (Investigating, Ask the reporter, Fixed, Not changed) are applied to its duplicates by the same function, in the same transaction, each with its own timeline entry. "Ask the reporter" goes to the primary's reporter only.
- R1's same-person duplicate rule (return the existing report) is unchanged.

### 13.3 Owner routing

- New data table `pipeline.report_routing_rules`: `rule_key`, `report_kind`, `category` (or null), `field_family` (or null), `origin` (or null), `owner_label` (plain label shown to reporters, e.g. "Portal team"), `owner_lane` (e.g. `S1-API-Frontend-Delivery`, `S2-Build`, `S1-ELR`, `S2-AER`, `S1-Data-Gaps`, `S1-Scholarship-Claude`), `default_severity`, `sort`, `active`. Most specific match wins.
- Routing runs at submit and again when triage changes the kind or field. It never assigns a person.
- Initial rules (data, editable on the Layer 4 view by Pipeline Operator and above): fees → fee lanes; English → `S1-ELR`; academic entry → `S2-AER`; intakes, campus, course link → `S1-Data-Gaps`; scholarship → `S1-Scholarship-Claude`; screen, search, proposal, date_time → Portal team (`S1-Portal-UX-Search` design, `S2-Build` build); access → Platform Admin; performance → `S1-Build`.

### 13.4 Promotion to engineering

Layer 4 action **Log engineering defect** (Curator and above) calls the existing `security.integration_issue_upsert_v1` with fingerprint `feedback:<dedupe_key>`, layer `Portal` or the data layer, workstream = `owner_lane`, the report ids as evidence references (never attachment bytes or student text), and sets `integration_issue_id` on the report and its duplicates. When the integration issue is closed with a passing verification, the reports move to `awaiting_verification`; for `data` reports the R1 catalogue and consumer read-back decides; for other kinds the integration issue's `verified_at` and deployed version close them as `fixed`, and the reporter may press **Still happening** within `reports.reopen_window_days` (14), which opens a linked new report and reopens the integration issue as a regression through the existing transition function.

### 13.5 Notifications

In-app only initially (decision D5): the R1 unread state, a My reports badge in the Portal menu and a Dashboard card "2 of your reports were updated". No email, push, polling job or new channel. A daily email digest would use the existing Resend sender and is a separate decision because it is external communication.

### 13.6 Stakeholder reporting

`public.admin_reported_issues_v1` (R3) gains `mode: 'summary'` with counts by kind, origin, office country, branch, owner lane, severity, stage and age band (0–2, 3–7, 8–30, 30+ days), duplicates folded, median time to fix, reopened count, and the list of items past `reports.sla_days` by severity (P0 2, P1 7, P2 30, P3 none). It is shown on the existing Layer 4 Reported data issues view and exported as CSV from that view. `S1-Feedback-Closure` reads it (and `external_ref`) to update the Feedback register; no runtime Drive access is added (AOM learning mandate rule 8).

## 14. Admin Settings UI (item 10)

Interactive mock-up: published Design canvas "StudySearch — Portal configuration and branch operations (Admin and Portal mock-ups)", https://claude.ai/artifact/Bg8fvCBBJHVmWusxBEm51Y (private to the Platform Admin until shared). No new menu item: everything sits under the existing **Users & roles** page and the existing **Settings** register.

| Screen | Route (proposed) | Who | What it does |
|---|---|---|---|
| Users & roles › **Branches** (new tab) | `#users-roles?tab=branches` | Platform Admin (Pipeline Operator and above read-only) | Tree of organisation, country offices, branches and partner agencies with status, city, time zone, member count; **+ Add country office**, **+ Add branch**; filter by status and country |
| Branch drawer | same tab | Platform Admin | Tabs: **Details** (fields of 5.2), **Contact**, **Branding & PDF** (every key with its value, where it comes from, Override or Clear, live PDF header and footer preview for General and Personalised), **Portal preferences** (quick-select lists, default theme), **Members**, **History** (every change with who, when, reason) |
| Users & roles › Branches › **Portal access readiness** (D2) | `#users-roles?tab=branches&view=readiness` | Platform Admin | Every person affected by enforcement: role, proposals owned, last Portal use, verified branch or *unresolved*, days left in the transition window, and after S2b the before/after access difference; **Assign branch** inline |
| Users & roles › user drawer › **Branch access** (new section) | `#users-roles` | Platform Admin | Memberships with type, branch role, scope, default, valid to; **Add branch access**; **End access** (reason); warning when a subagent has no end date or a staff counsellor has no branch |
| Create user wizard | existing | Platform Admin | New optional step "Branch access" after the role step |
| Settings › Portal branding defaults | `#environment` (existing register, section "Portal branding") | Platform Admin | The global default rows (toolset `portal_brand`) with reason and audit, as every setting |
| Layer 4 › Reported data issues (R3, extended) | existing | Curator and above | Kind and origin chips, owner, duplicates "+4", attachments (view, withhold, replace), Log engineering defect, routing rules editor (Pipeline Operator and above), summary and CSV |

Portal (screens owned by `S1-Portal-UX-Search`, shown in the canvas for context): branch picker in the header, "Times shown in … · Change", Report a problem with the screenshot editor, My reports with status and duplicate notice.

### 14.1 Field definitions (Branch drawer › Details)

| Label | Field | Required | Help text |
|---|---|---|---|
| Type | `kind` | yes | Country office, Branch or Partner agency |
| Belongs to | `parent_id` | yes | The country office a branch sits under |
| Code | `code` | yes | Short, unique and permanent, e.g. SSQ-NP-KTM. Cannot be changed later. |
| Name | `name` | yes | How the office appears in menus and on proposals |
| Office country | `office_country_code` | country office only | The country this office is in. Not the student's country and not the study destination. |
| State or province | `subdivision_code` | no | From the live list for that country |
| City | `city` | branch, agency | |
| Address | `address_lines`, `postcode` | no | Printed on proposals when "office" is a contact field |
| Phone, email, website | `phone`, `email`, `website` | no | Office contact details; never a personal phone or email |
| Time zone | `iana_timezone` | branch, agency | e.g. Asia/Kathmandu. Times in the Portal show in this zone unless a person chooses their own. Daylight saving is automatic. |
| Language and format | `locale` | no | Default en-AU |
| Status | `status`, `status_reason` | yes | Inactive offices cannot be chosen; their proposals stay readable |
| Opens, closes | `effective_from`, `effective_to` | no | |

## 15. Role matrix

| Action | Viewer 1 | Counsellor 2 + staff membership | Subagent (rank 0) + membership | Branch lead | Curator 3 | Pipeline Op 4 | PIM Op 5 | Platform Admin 6 |
|---|---|---|---|---|---|---|---|---|
| Browse courses, providers, scholarships | ✓ | ✓ | ✓ (no internal labels) | ✓ | Portal: as membership | as membership | as membership | ✓ (support) |
| Create, edit proposals | – | ✓ in allowed branches | own only | ✓ | with membership | with membership | with membership | ✓ support (audited) |
| See internal counsellor note | – | ✓ | own only | ✓ | with membership | with membership | with membership | ✓ |
| Switch branch | own memberships | own memberships | own memberships | own | own | own | own | any active (support) |
| Transfer proposal | – | between own branches | – | ✓ | with membership | with membership | with membership | ✓ |
| Report an issue (Portal) | ✓ all kinds from S8 (D-PUX-4, §11.4); none today | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| See own reports and attachments | ✓ own only, from S8 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| See branch report status | – | – | – | ✓ (no attachments, no notes) | ✓ | ✓ | ✓ | ✓ |
| Triage, withhold, replace attachments | – | – | – | – | ✓ | ✓ | ✓ | ✓ |
| Edit routing rules | – | – | – | – | – | ✓ | ✓ | ✓ |
| Purge attachments | – | – | – | – | – | – | – | ✓ |
| Read org units | own branches | own branches | own unit | own branches | ✓ | ✓ | ✓ | ✓ |
| Edit org units, memberships, overrides, brand assets | – | – | – | – (D4) | – | – | – | ✓ |

A person in the transitional `unassigned` state (D2) has the Counsellor column's rights for **their own proposals only**, cannot switch branch or transfer, and prints with organisation branding only.

## 16. Data and API contracts

All functions: one `p_args jsonb` (except where noted), SECURITY DEFINER, `set search_path = ''`, `revoke all from public, anon`, `grant execute to authenticated`, errors `22023` (invalid input), `42501` (not allowed), `P0002` (not found or not readable — the same answer for both, so ids cannot be probed).

### 16.1 Portal

| Function | Args | Returns |
|---|---|---|
| `public.portal_context_v1()` | – | `{user:{id,name}, global_role:{code,rank}, access, capabilities[], memberships:[{unit_id, code, name, kind, office_country_code, city, membership_type, branch_role, is_default, valid_to, effective_status}], active_branch:{…} or null, display:{timezone, timezone_source, locale, theme}, quick_select:{student_countries[], destinations[]}}` |
| `public.portal_branch_switch_v1` | `{branch_id}` | `{ok, active_branch}`; `42501` not a member; `P0002` inactive |
| `public.portal_prefs_save_v1` (extended) | adds `timezone` (null clears), `pinned_student_countries`, `pinned_destinations`, `default_branch_id` | as today plus the new fields |
| `public.portal_timezones_v1()` | – | `[{name, utc_offset, abbreviation, is_dst}]` |
| `public.portal_proposal_list_v1` (extended) | adds `branch_id`, `scope: mine | branch | allowed` | items add `branch {id, name}` |
| `public.portal_proposal_get_v1` (extended) | – | adds `presentation`, `presentation_outdated` (bool), `branch` |
| `public.portal_proposal_save_v1` (extended) | adds `presentation_decision: keep | use_current` | snapshot rules of 8.4 |
| `public.portal_proposal_transfer_v1` | `{id, branch_id, reason}` | `{status:'saved', version}` |
| `public.portal_brand_asset_link_v1` | `{proposal_id, version}` | `{logo_url, expires_at}` signed for the version's logo |
| `public.counsellor_feedback_submit_v1` (extended) | adds `report_kind`, `scholarship_id`, `proposal_id`, `proposal_version`, `context`, `impact` | adds `duplicate_of_existing` (bool), `owner_label` |
| `public.report_detail_v1` (extended) | – | adds fields of 13.1 |
| edge function `portal-files` | `{purpose, action, …}` | section 12.2 |

### 16.2 Admin

| Function | Who | Args | Returns |
|---|---|---|---|
| `public.admin_org_units_v1` | Pipeline Operator read, Platform Admin | `{mode:'tree'|'get', id}` | tree with effective status and counts; one unit with members, overrides and history |
| `public.admin_org_unit_save_v1` | Platform Admin | fields of 5.2 plus `reason` | the saved unit |
| `public.admin_portal_memberships_v1` | Platform Admin | `{user_id}` or `{unit_id}` | memberships |
| `public.admin_portal_membership_save_v1` | Platform Admin | `{id?, user_id, unit_id, membership_type, branch_role, scope, is_default, valid_from, valid_to, reason}` | the row; ending = `{id, end: true, reason}` |
| `public.admin_portal_readiness_v1` | Platform Admin | `{filter: 'unresolved'|'all'}` | rows of the readiness list (D2) with before/after readable-proposal counts once S2b has run |
| `public.admin_portal_config_v1` | Platform Admin | `{unit_id}` | resolved values with source and override history |
| `public.admin_portal_config_set_v1` | Platform Admin | `{unit_id, key, value | null, reason}` | new resolved value |
| `public.admin_portal_config_preview_v1` | Platform Admin | `{unit_id, mode:'general'|'personalised'}` | a presentation snapshot built with sample counsellor data, for the drawer preview |
| `public.admin_reported_issues_v1` (extended) | Curator and above | adds `mode:'summary'`, filters `kind`, `office_country`, `branch_id`, `owner_lane`, `severity` | section 13.6 |
| `public.admin_report_routing_rules_v1` / `_save_v1` | read Curator, write Pipeline Operator | rule rows | |
| `public.admin_report_promote_v1` | Curator and above | `{report_id, severity, note}` | `{integration_issue_ref}` |
| `public.admin_brand_assets_v1` / `_approve_v1` / `_retire_v1` | Platform Admin | asset id, label, reason | the approved logo library (D7) |

### 16.3 Settings (G2, all with label, help, range, unit, `used_by`, reason)

`portal.default_timezone` (text, IANA), `portal.subagent_membership_max_days` (365, 1–730), `portal.transition_unassigned_days` (30, 0–90; D2), `portal.quick_select_max` (8, 3–20), `portal.brand_asset_max_bytes` (1,048,576), `feedback.context_max_kb` (8), `feedback.dedupe_window_days` (30), `feedback.attach_on` (1), `feedback.attach_max_files` (3, 0–5), `feedback.attach_max_bytes` (2,097,152), `feedback.attach_max_px` (4096), `feedback.attach_daily_max_per_user` (20), `feedback.attach_url_ttl_seconds` (120, 30–600), `feedback.attach_retention_days` (180), `reports.reopen_window_days` (14), `feedback.viewer_max_per_user_day` (5, 1–20; D-PUX-4, S8), `reports.sla_days` (list by severity), plus the `portal_brand` default rows of 7.1.

## 17. Row-level security and access model

- New tables (`portal_org_units`, `portal_memberships`, `portal_config_overrides`, `portal_config_keys`, `counsellor_feedback_attachments`, `report_routing_rules`): RLS on; `revoke all from public, anon, authenticated`; reached only through the functions above. Policies are kept as a second layer that states the same rule if a grant is ever added by mistake:
  - `portal_org_units`: select where the unit is in `portal_principal.readable_branch_ids` (or an ancestor of one), or rank ≥ 4.
  - `portal_memberships`: select own rows, or rank 6.
  - `portal_config_overrides`, `portal_config_keys`, `report_routing_rules`: select rank ≥ 3; no insert, update or delete policy.
  - `counsellor_feedback_attachments`: select own (`uploaded_by = auth.uid()`) or rank ≥ 3; no write policy.
- Existing `portal_proposals_read` and `portal_proposal_versions_read` policies are replaced by branch-aware ones (`branch_id = any(allowed)` per D1, subagent own only). The functions apply the same rule explicitly.
- Buckets `feedback-attachments` and `portal-branding`: private, **no storage policies**; only the service role through `portal-files`.
- The Portal Worker stays a static-asset Worker; it holds no secret and no service key.
- Post-checks in every migration: `has_table_privilege` false for `authenticated` and `anon` on every new table; `has_function_privilege` false for `anon` on every new function; helpers granted to nobody; G3 75/48 no drift; cron count and manual locks unchanged; bucket `public = false`.

## 18. Negative security tests

Each is a spec with a `// Guards:` line naming this design (section number) and runs in the rolled-back live rehearsal with test users created inside the transaction.

| # | Attempt | Expected |
|---|---|---|
| N1 | Anonymous call to any new `portal_*`, `admin_*` or `svc_*` function | `42501` / no execute |
| N2 | Signed-in user with no role calls `portal_context_v1` | `access: none`; every other portal function `42501` |
| N3 | `dot_submitter` or `portal_subagent` (rank 0) calls any Admin function or `admin_read` | refused, as s1344 |
| N4 | Subagent without membership calls proposal functions | `42501` |
| N5 | Subagent lists proposals | only own; a colleague's id returns `P0002` |
| N6 | Subagent reads course or provider data | no Study Square route labels, partner badges or internal notes in the response |
| N7 | Counsellor in branch A opens, saves, refreshes or archives a branch B proposal by id | `P0002` (D1 = allowed branches) |
| N8 | Counsellor switches to a branch they are not a member of | `42501`; active branch unchanged |
| N9 | Counsellor switches to an inactive branch of theirs | `P0002` |
| N10 | Save with a forged `branch_id` in the payload | ignored; the server uses the active branch |
| N11 | Membership expired one minute ago | access recalculated at once; writes refused |
| N12 | Curator (3) with no membership saves a proposal | `42501` (least privilege) |
| N13 | Non-admin calls `admin_org_unit_save_v1`, `admin_portal_membership_save_v1`, `admin_portal_config_set_v1` | `42501` |
| N14 | Platform Admin sets an override at a level the key does not allow | `22023` |
| N15 | Override value with HTML or a `javascript:` link | stored as text; sheet renders it as text; spec checks no `innerHTML` path |
| N16 | Update or delete of a proposal version, override row or attachment row | refused by trigger |
| N17 | Re-print an old version after the branch phone, logo and disclaimer change | PDF identical to the stored snapshot (byte-compare of the rendered header and footer text and logo hash) |
| N18 | Upload an SVG, GIF, PDF or HEIC renamed `.png` | refused (magic bytes) |
| N19 | Upload a JPEG with EXIF GPS, or a PNG with a `tEXt` chunk | refused, reason `METADATA_PRESENT` |
| N20 | Upload a 4,097 px wide image, or a fourth file, or over 2 MB | refused with the setting named |
| N21 | Upload to someone else's report, or to a closed report | `P0002` / `42501` |
| N22 | Reporter B requests a view link for reporter A's attachment (including on a duplicate) | `P0002` |
| N23 | Direct `storage.from('feedback-attachments')` read or list with a user token | refused (no policies) |
| N24 | Signed link used after `feedback.attach_url_ttl_seconds` | refused by storage |
| N25 | View of a withheld attachment by its reporter or a Curator | `P0002`; Platform Admin allowed and logged |
| N26 | Purge by anyone but Platform Admin | `42501` |
| N27 | Report `context` with an unknown key or over 8 KB | `22023` |
| N28 | Time zone `Mars/Olympus` or `+05:45` | `22023` |
| N29 | Date-only `2027-02-24` rendered in `Pacific/Kiritimati` and `Etc/GMT+12` | shows 24 Feb 2027 in both |
| N30 | G3 check after every migration of every slice | 75/48, no drift |
| N31 | (D2) For every user, proposals readable after S2b ⊆ proposals readable before | release fails on any addition; reductions listed |
| N32 | (D2) `unassigned` user opens, saves or prints a colleague's proposal | `P0002` |
| N33 | (D2) `unassigned` user calls `portal_branch_switch_v1` or `portal_proposal_transfer_v1` | `42501` |
| N34 | (D2) A *branch unassigned* proposal is printed | organisation branding only: no branch address, phone, logo variant or disclaimer addition in the snapshot |
| N35 | (D2) Transition window passed (`portal.transition_unassigned_days`) | access drops to `viewer`; own proposals no longer editable until assigned |
| N36 | (D2) Backfill sets `branch_id` from anything but a verified default membership | none: every non-null `branch_id` matches its owner's verified default at backfill time |
| N37 | (D7) Override `pdf.disclaimer_standard`, `brand.header_colour` or `brand.footer_colour` at any unit | `22023` |
| N38 | (D7) `brand.logo` override naming an asset not in the approved library, or a retired one | `22023` |
| N39 | (D7) `pdf.disclaimer_addition` set | printed after the unchanged standard wording; standard text byte-equal to the global setting |
| N40 | (D6) Purge an attachment before `retention_until` without a recorded privacy request | refused |
| N41 | (D6) Purge an attachment under `retention_hold` | refused, also for a Platform Admin, until the hold is lifted with a reason |
| N42 | (D6) After purge | report, timeline, attachment row, hash and audit entries still present; storage object gone |
| N43 | (D9) Any attempt to add `mobile` to `pdf.contact_fields` | `22023` (not an allowed field) |
| N44 | (D8) A version printed again after the branch time zone changes | prepared-at time zone and label from the version snapshot, unchanged |
| N45 | (D-PUX-4, now) Viewer calls `counsellor_feedback_submit_v1` before S8 is released | `42501`, as today; no Viewer report entry point rendered |
| N46 | (D-PUX-4) Viewer submits with `origin = 'admin'` | `42501` |
| N47 | (D-PUX-4) Viewer submits about an unpublished provider, a scholarship outside Portal scope or a course with no search document | `P0002` (same answer as a missing id) |
| N48 | (D-PUX-4) Viewer submits with any `proposal_id` or `proposal_version`, including a real one | `P0002` |
| N49 | (D-PUX-4) Viewer `context` with an unknown key, a student field or over 8 KB | `22023` |
| N50 | (D-PUX-4) Viewer calls `report_detail_v1` or `report_inbox_v1` for another person's report, including the primary of their own duplicate | `P0002` / not listed |
| N51 | (D-PUX-4) Viewer's duplicate notice | shows "a colleague", never a name, email or branch |
| N52 | (D-PUX-4) Viewer requests a view link for another reporter's attachment | `P0002` |
| N53 | (D-PUX-4) Viewer reads Layer 4 detail, operator notes, routing lane or the integration issue body | not returned by any Viewer-callable function |
| N54 | (D-PUX-4) Viewer submits more than `feedback.viewer_max_per_user_day` in 24 hours | refused with the setting named |
| N55 | (S6a) `portal_prefs_save_v1` with `timezone` `Mars/Olympus`, `+05:45` or 300 characters | `22023`; stored value unchanged |
| N56 | (S6a) Another user's preferences read or written through `portal_prefs_save_v1` or `portal_context_v1` | impossible: both act on `auth.uid()` only |
| N57 | (S7a) `pinned_student_countries` with an unknown code, a duplicate or more than `portal.quick_select_max` | `22023` |
| N58 | (S6a, S7a) G3 75/48, manual locks, cron count and `portal_*` row counts before and after the migration | unchanged except the new preference columns and setting rows |
| N59 | (S6c) Each removed kind of §24.7 in a typed search | absent from the embedding request, the query cache and `portal_activity` |
| N60 | (S6c) `security.portal_query_scrub_v1` called by `authenticated` or `anon` | no execute |
| N61 | (S6c) A course code held in the catalogue (for example a CRICOS code) | kept and searched |
| N62 | (S6c) `portal_search.scrub_on` set to 0 without a reason, or by a non-Platform Admin | refused by the Settings writer |
| N63 | (S7c) User A's write or Clear history | user B's rows unchanged |
| N64 | (S7c) Clear history while a colleague has the proposal open | the colleague notice still shows within `edit_lock_minutes` |
| N65 | (S7c) Trimming or clearing | row counts of proposals, versions, reports, settings, `security.*` and `admin_control_events` (except the one new event) unchanged |
| N66 | (S7c) `portal_activity_clear_v1` by `anon` | no execute |

## 19. Delivery slices, owners, dependencies and acceptance

Owners follow PC-20261129-PARALLEL-RESET: `S2-Build` builds complete features (database and `portal/`, Portal single writer); Admin screens by `S2-Build` or `S1-API-Frontend-Delivery` as Programme Control assigns; `S1-Build` integrates, rehearses, releases and regenerates registers; this chat owns the design and writes acceptance; `S1-Portal-UX-Search` owns Portal screen design and the PDF templates; `S1-Feedback-Closure` coordinates acceptance against the Feedback register. Spec and migration numbers are claimed by the building lane from S1-Build at build time (requested block in section 21).

| Slice | Scope | Owner | Depends on | Acceptance (production, signed-in, desktop 1440 px and phone 412 px measured) | Est. hours |
|---|---|---|---|---|---|
| **S0** Live baseline (**authorised**) | Read-only checks of section 23 and 24.3 through the existing live-dry-run workflow | S1-Build | – | Every check answered and recorded in the release evidence; md5 of `public.portal_prefs_save_v1` and `security.portal_rank_v1` captured as the S6a/S7a pre-change guard; any live-only object found is logged as a governance gap | 2–4 |
| **S6a** Time zone (FB-8A.01) (**authorised**) | Contract 24.4: `portal_user_prefs.timezone`, setting `portal.default_timezone`, `portal_timezones_v1`, `portal_context_v1` (Phase 2A shape), `portal_prefs_save_v1` extended, one time helper replacing the four hard-coded zones, labels, fixtures | S2-Build (design: this chat; screens: S1-Portal-UX-Search; acceptance: S1-Feedback-Closure) | S0 | A Nepal user who sets `Asia/Kathmandu` sees 9:44 am for 03:59Z with the label, and the Dashboard greeting and date in Kathmandu time; date-only values unchanged in all zones; every §9.6 daylight saving, half-hour and quarter-hour fixture passes; guard spec refuses IANA names in `portal/src`; S1-Portal-UX-Search fixture units for 8A.01 pass | 12–18 |
| **S7a** Student-country quick-select (FB-8A.02) (**authorised**) | Contract 24.5: quick-select row from personal pins then `portal.priority_source_countries` on every student-country list, every country also kept in its A to Z place; personal pins for student countries only (destination lists stay as they are until S7b) | S2-Build with S1-Portal-UX-Search | S0 | On Course details, Nepal is in the quick-select row and in its A to Z place; Show all keeps every live country; S1-Portal-UX-Search fixture unit U-8A02 passes | 4–8 |
| **S1** Branch register | `portal_org_units`, effective status, Admin Branches tab and drawer (Details, Contact, History), seed root organisation and one Australia office and Melbourne HQ only (other offices entered by the Platform Admin) | S2-Build | S0 | Platform Admin creates a Nepal office and a Kathmandu branch with `Asia/Kathmandu` in the live UI; history shows the change with reason; N13, N28 pass | 24–36 |
| **S2a** Membership and readiness (no enforcement) | `portal_memberships`, `portal_subagent` role, Users & roles Branch access and wizard step, Portal access readiness list | S2-Build | S1 | Platform Admin preassigns verified branches in the live UI; the readiness list shows every affected user with assigned or unresolved; no Portal behaviour changes | 16–24 |
| **S2b** Enforcement and transition | `portal_principal_v1`, `portal_require_v1`, every `portal_*` function moved to it, `portal_context_v1` full, branch switch, `unassigned` transitional access (D2) | S2-Build; S1-Build reviews the shared security change | S2a, readiness list reviewed by the Platform Admin | N1–N4, N8, N9, N11, N12, N31–N33, N35 pass in the rolled-back rehearsal and on live; before/after access evidence recorded; a test subagent signs in and sees only the Portal | 24–36 |
| **S3** Proposal branch scope | `branch_id` on proposals and versions from verified default branches only (D2), branch-based visibility (D1), transfer, subagent own-only, internal labels removed for subagents | S2-Build | S2b | N5–N7, N10, N36 pass; every proposal has a verified branch or is *branch unassigned*; Proposals list filters by branch | 20–30 |
| **S4** Configuration and branding | `portal_config_keys`, `portal_config_overrides`, resolver, `portal_brand` defaults, approved logo library, Branding & PDF and Portal preferences tabs with preview, `portal-branding` bucket and `portal-files` brand action | S2-Build | S1 | Country and branch overrides shown with the right source; clearing returns to inherited; N14–N16, N37–N39, N43 pass | 28–40 |
| **S5** Snapshots and branded PDF | presentation snapshot on save, outdated notice, sheet reads snapshot only, header, footer, logo, contact block, disclaimer on every page, prepared-at time zone | S2-Build with S1-Portal-UX-Search (templates) | S3, S4, S6a | N17, N34, N44 pass; a General and a Personalised PDF from a Kathmandu branch print the standard disclaimer plus the Nepal addition and the branch contacts; a version saved before the change prints as before | 24–36 |
| **S6b** Branch time zones | branch, office and organisation levels in the resolution order; issued versions keep their snapshot zone (D8) | S2-Build | S1, S6a | A user with no personal zone in the Kathmandu branch sees Kathmandu time | 4–6 |
| **S7b** Office quick-select | country office and branch overrides for both lists | S2-Build | S4, S7a | Kathmandu branch shows NP, IN first; a Melbourne branch shows its own list | 4–8 |
| **S8** Structured reporting | columns, categories, submit extension, dedupe across reporters, routing rules, promotion, stakeholder summary, `external_ref`; Portal Report a problem and My reports (R2 Portal) | S2-Build (backend), R2 owner / S1-Portal-UX-Search (screens) | R1, R3 live (they are) | A Portal screen report without a course is accepted, routed and visible in Layer 4; a second reporter's same problem becomes a duplicate; promotion creates or links one IQ; N27 passes; FB-4A.6-02 accepted by S1-Feedback-Closure | 36–52 |
| **S9** Attachments | bucket, attachments table, `portal-files` feedback actions, redaction editor, triage viewer, withhold, replace, purge, audit | S2-Build; S1-Build reviews the edge function | S8 | N18–N26, N40–N42 pass; a redacted screenshot uploaded from a phone at 412 px is viewable by the reporter and a Curator only, each view logged; a held attachment cannot be purged | 32–44 |
| **S10** Notifications and reporting | in-app badges and Dashboard card, SLA list, CSV, register linkage | S2-Build with S1-Feedback-Closure | S8 | A fixed report shows as unread to every reporter of it and its duplicates; summary figures equal a hand count on the live data | 12–18 |
| | | | | **Total** | **242–360** |

Every slice also: migration pre-flight and rolled-back rehearsal; consumer API guard; documents updated in the same release (this design's as-built section, UI map, role guides, SOP mirror, test register, component register, CURRENT-STATE); immediate live activation (no shadow) unless a decision says otherwise; autonomous production UAT per AOM.

## 20. Decisions (Platform Admin, 30 Nov 2026)

Recorded from the Platform Admin's answer in chat `S1-Portal-Admin-Config`. These are design approvals; build is authorised only for Phase 2A (section 24.1); every other slice waits for its own approval (section 24.2). Individual design details covered here are not to be asked again.

| ID | Decision | Effect in this design |
|---|---|---|
| D1 | Branch-based proposal visibility, enforced through backend authorisation | §6.7, §17, N5–N7; setting `portal.proposal_visibility` dropped (no one-team switch) |
| D2 | No blanket backfill into Melbourne HQ. Preassign verified branches, preserve existing ownership, a controlled transitional arrangement for unresolved memberships without expanding access; verify before and after access; prevent incorrect branch branding | §6.5 transition steps 1–5, slices S2a and S2b, `unassigned` access, N31–N36 |
| D3 | Rank-0 Portal-only subagent role, own proposals only, dated membership, no Admin access | §6.3, §6.7, N3–N6 |
| D4 | Platform Admin only edits branch configuration initially | §15; branch leads have no configuration rights |
| D5 | In-app notifications initially | §13.5 |
| D6 | 180-day screenshot retention after verified closure, subject to privacy requirements; controlled, audited manual purge with retention-hold protection; issue records and audit history kept; no automatic purge | §12.1–§12.3, N40–N42 |
| D7 | Fixed Study Square corporate colours; approved country and branch contact details, addresses, logo variants and disclaimer additions allowed | §7.1 (`pdf.disclaimer_addition`, logo at branch), §7.3 approved logo library, N37–N39 |
| D8 | Branch IANA time zone with a personal display override; issued proposals keep their branch time zone and configuration snapshots; timestamps in UTC; date-only academic values preserved | §8.4, §9, N29, N44 |
| D9 | Work contact details only; no personal mobile number | §7.1 `pdf.contact_fields`, N43 |
| D10 | S0 preflight first, then S6a (time zone) and S7a (country quick-select); remaining branch, branding and reporting slices prepared in parallel where dependencies allow | §19 order, §24 |

**Phase 2A and the Portal UX decisions (Platform Admin, 30 Nov 2026, PC-20261130-PORTAL-PHASE2A-AUTHORISED):**

| ID | Decision | Effect here |
|---|---|---|
| D-PUX-1, 2, 5, 6 | Approved as recommended in S1-Portal-UX-Search's design (named programme as a hard constraint; level-then-fee default sort; `portal_course_search_v2` with v1 kept; alternatives always computed) | Their search corrections; no change to this design |
| D-PUX-3 | Covered by D9 | §7.1 |
| D-PUX-4 | Viewers may report all kinds; design policy only, least privilege, no access to confidential records or other reports, no R1 activation now | §11.4, §15, N45–N54 |
| D-PUX-7 | Delegated to engineering | S2-Build / S1-Build |
| D-PUX-8 | Initial Phase 2 only: S0, S6a, S7a and the Feedback 8A/8B search corrections CR-S1 to CR-S6, CR-C1, CR-C2 as required; everything else held | §24 |


## 21. Coordination and requests to other chats

- **S1-Portal-UX-Search:** owns the Portal screens for the branch picker, time zone label, quick-select rows, Report a problem form and screenshot editor, My reports, and the PDF templates that read `presentation`. Inputs it needs from here: sections 7, 8.4, 9.3, 9.5, 10, 11.3, 12.3, 13.1 and the canvas. **Reconciled (Admin #1447, their design §16–§17):** FB-8A.01 and FB-8A.02 screens confirmed; they use `portal_context_v1`, the display time zone order and label of §9, the passed-date rule of §9.5 and the report kinds of §11; their CR-R1 to CR-R3 are withdrawn in favour of S8 and S9; their D-PUX-3 is covered by D9. Open with them: Viewer reporting (their D-PUX-4; this design keeps Viewers out until the Platform Admin decides).
- **S1-Feedback-Closure:** links register items through `external_ref`, uses section 13.6 for status, and accepts FB-8A.01, FB-8A.02 and FB-4A.6-02 against the slice acceptance in section 19. This chat makes no register or status change (PC-20261130-PORTAL-FEEDBACK-PLAN).
- **S1-Build:** runs S0 (section 23); reviews the shared security change in S2 (`portal_principal_v1`, role row) and the `portal-files` edge function; allocates spec numbers and migration versions to the building lane (requested: a spec block of 20 numbers above `s1470` and an `S2-Build` migration band); integrates and releases. No release is requested by this design.
- **S2-Build:** builds the slices on approval; Portal single writer remains.
- **S1-API-Frontend-Delivery:** R2 reporter UI owner for Admin; Admin Branches and Branch access screens if Programme Control assigns them there.

## 22. Risks and hidden effort

| Risk | Effect | Mitigation |
|---|---|---|
| Least-privilege change removes Portal counsellor work from Admin-only staff | Some staff lose proposal access | D2: preassigned verified branches, `unassigned` own-proposal access for 30 days, readiness list, before/after access evidence |
| Moving every `portal_*` function to the new principal | Large shared change | One helper, guarded by N1–N12; S1-Build review; rehearsal against live definitions with md5 |
| Snapshot size on every version | Table growth | About 2 KB a version; snapshot reused when unchanged |
| Screenshots contain personal information | Privacy | Client redaction, metadata refusal, confirmation tick, withhold, retention, audit; privacy notice wording still outstanding |
| No virus scanning | Malicious image | Images only, type sniffing, no SVG, served with `nosniff`, never executed |
| Platform business date stays Melbourne | A Nepal user near midnight sees "as at" a different day | Labelled; changing business rules is out of scope |
| Free Cloudflare plan | One build at a time | No Worker change beyond static assets |
| Privacy notice and legal disclaimer wording | Needed before real student data and before overseas offices print PDFs | Platform Admin wording; per-country disclaimer key is ready |
| Hidden effort | Role guides, SOPs, UI map, test register, inline help in both apps | Included in every slice |

## 23. Not verified here (S0 read-only checks for S1-Build)

1. No live-only object named like `org_unit`, `branch`, `office`, `membership` in `pipeline`, `security`, `portal` or `public` (repository search found none).
2. Live definitions and md5 of `security.portal_rank_v1`, every `public.portal_*` function and `public.counsellor_feedback_submit_v1` equal Pilot main.
3. Counts: users by role; users with rank ≥ 2 who have Portal activity or own proposals (transition size); proposals and versions; reports by origin and status.
4. Bucket list (names in use) and that no bucket named `feedback-attachments` or `portal-branding` exists.
5. `pg_timezone_names` contains `Asia/Kathmandu`, `Asia/Kolkata`, `Australia/Melbourne`.
6. Whether any live Portal screen already reads `portal.priority_source_countries` for the row in FB-8A.02.

## 24. Phase 2 scope: what is authorised now and what is held

### 24.1 Authorised now (Phase 2A, PC-20261130-PORTAL-PHASE2A-AUTHORISED)

S2-Build is the sole Portal writer; S1-Build is the sole integrator and releaser; S1-Portal-UX-Search owns the screens and fixtures; S1-Feedback-Closure gives independent signed-in acceptance. No new permission, spend, schedule, G3 change or unrelated production change. No repeat approval is needed within this scope.

| Order | Slice | Owner | Contract | Acceptance | Feedback item |
|---|---|---|---|---|---|
| 1 | S0 read-only preflight | S1-Build | 24.3 | §19 S0 | – |
| 2 | S6a time zone | S2-Build | 24.4 | §19 S6a and 24.6 | FB-8A.01 |
| 2 | S7a student-country quick-select | S2-Build | 24.5 | §19 S7a and 24.6 | FB-8A.02 |
| 2 | Search corrections CR-S1 to CR-S6, CR-C1, CR-C2 | S2-Build (design and fixtures: S1-Portal-UX-Search) | `docs/platform/portal-ux-search/2026-11-30-portal-mockup-v3-ux-search-design.md` | Their §12 and fixtures v2 | Feedback 8A.07, 8B |
| 2 | S6c AI search privacy guard (P1) | S2-Build, inside the search corrections release | 24.7 | 24.6 A11–A13 | – |
| 2 | S7c Recent-activity limit and Clear history (P2) | S2-Build, with the S6a/S7a migration | 24.8 | 24.6 A14–A16 | – |

S6a, S7a, S7c and the search corrections with S6c may ship in one Portal release to save a CI cycle; their migrations take versions from S1-Build's allocation for S2-Build. **All Phase 2A development and testing uses synthetic data only**; real student data stays gated by the privacy notice (§25, P1).

### 24.2 Held (each needs its own approval; design stays as recorded, D1–D10 preserved)

| Slice | What | Why held |
|---|---|---|
| S1, S2a, S2b, S3 | Branch register, memberships and subagents, enforcement with the D2 transition, branch scope of proposals | PC-20261130-PORTAL-PHASE2A-AUTHORISED |
| S4, S5 | Configuration, approved logo library, branded PDFs and snapshots | same; privacy notice and disclaimer wording still the Platform Admin's |
| S6b, S7b | Branch, office and organisation time zones; office quick-select lists and destination pins | depend on S1 |
| S8, S9, S10 | Structured reporting (including D-PUX-4 Viewer reporting), screenshots, notifications and stakeholder reporting | same; no R1 change now |

Estimate: S0, S6a and S7a are 18–30 hours, S6c and S7c a further 8–14 hours; the held slices are 224–330 hours of the original 242–360 total.

### 24.3 S0 preflight (read-only, through the live-dry-run workflow)

1. Live migration head and count equal Pilot main.
2. md5 of `pg_get_functiondef` for `public.portal_prefs_save_v1`, `public.portal_settings_v1`, `public.portal_lookups_v1`, `security.portal_rank_v1` equal Pilot main (the S6a/S7a pre-change guard).
3. Columns of `pipeline.portal_user_prefs` equal the s1210 definition (no live-only column).
4. `pipeline.platform_toolset_settings` rows for toolset `portal`, including `priority_source_countries` and its current value; no `default_timezone` or `quick_select_max` row yet.
5. No function named `portal_context_v1` or `portal_timezones_v1` exists.
6. `pg_timezone_names` contains `Australia/Melbourne`, `Asia/Kathmandu`, `Asia/Kolkata`, `Australia/Adelaide`, `Australia/Eucla`, `Pacific/Chatham`.
7. Counts: `portal_user_prefs` rows; users by role rank (for the context read).
8. G3 75/48 with no drift, manual locks, active cron count: recorded as the before values for N58.
9. The other §23 checks (branch objects, buckets, transition counts) are recorded for the held slices.
10. **Privacy facts for the notice (P1):** the Supabase project's region; the OpenRouter route of the `portal_search_embed` worker mode (model, provider list, `data_collection` setting as actually sent); the live values of `portal.proposal_retention_months`, `portal_search.query_cache_hours` and any other retention setting the notice names; whether `portal_activity.state` holds the typed query text today. Each recorded with its source; anything that differs from §25.2 is corrected there.

### 24.4 S6a contract (additive)

**Database (one migration, Replaces: nothing, Retires: nothing):**
- `alter table pipeline.portal_user_prefs add column timezone text` (null = follow the default). Validated in the function against `pg_timezone_names` (canonical names only: not `posix/`, `right/`, `SystemV/`; `UTC` allowed).
- Setting `('portal', 'default_timezone', 'Portal: default display time zone', kind 'text', value "Australia/Melbourne", used_by 'public.portal_context_v1')`, `control_class` `human`. A write of an invalid name is refused by the Settings writer's validation for this key.
- `public.portal_timezones_v1()` → `[{name, utc_offset, abbreviation, is_dst}]`, Viewer and above, ordered by offset then name.
- `public.portal_prefs_save_v1` extended: accepts `timezone` (a canonical name, or `''`/`null` to clear); returns `timezone` (stored, or null), `timezone_effective` and `timezone_source` (`user` or `default`) beside today's keys. Existing callers are unaffected.
- `public.portal_context_v1()` (new, Viewer and above, `auth.uid()` only), Phase 2A shape; later slices add values without changing keys:
  ```json
  {"user": {"id": "…", "name": "…"},
   "global_role": {"code": "counsellor", "rank": 2},
   "access": "counsellor",
   "capabilities": [],
   "memberships": [],
   "active_branch": null,
   "display": {"timezone": "Asia/Kathmandu", "timezone_source": "user", "locale": "en-AU", "theme": "…"},
   "quick_select": {"student_countries": ["NP", "IN"], "destinations": []}}
  ```
  `access` here is only `viewer` or `counsellor` from today's rank rule (rank 1, rank 2 and above); it changes nothing about who can do what. `timezone_source` is `user` or `default` until S6b adds `branch`, `country_office` and `organisation`.
- Guards in the migration: G3 75/48 no drift; manual locks and cron count unchanged; `portal_*` row counts unchanged; new functions not executable by `anon`.

**Portal (`portal/src`):**
- One helper module (for example `lib/time.js`): `instantText(iso, tz, style)`, `dateOnlyText(iso, precision)` (never converts; the existing UTC rule), `tzLabel(tz, at)` ("Kathmandu time, UTC+05:45").
- Replaces the four hard-coded uses (`lib/format.js` instants, `lib/roles.js` greeting, `lib/proposals.js` save times, `screens/Dashboard.jsx` date) with the zone from `portal_context_v1`.
- Dashboard: "Times shown in Kathmandu time · Change"; the Change control lists `portal_timezones_v1` and saves through `portal_prefs_save_v1`.
- Guard spec: no IANA zone name appears in `portal/src` outside the helper's tests.

### 24.5 S7a contract (additive)

**Database (same migration as S6a, or its own):**
- `alter table pipeline.portal_user_prefs add column pinned_student_countries text[] not null default '{}'`.
- Setting `('portal', 'quick_select_max', 'Portal: most countries in a quick-select row', kind 'number', 8, min 3, max 20, unit 'countries')`.
- `public.portal_prefs_save_v1` accepts `pinned_student_countries` (ISO alpha-2 codes that exist in `ref.countries`, no duplicates, at most `quick_select_max`).
- `portal_context_v1.quick_select.student_countries` = personal pins, then `portal.priority_source_countries`, de-duplicated, codes not in the live market list dropped, cut at `quick_select_max`. `destinations` stays empty until S7b.

**Portal:**
- Every student-country list (Entry Requirements, Course details selector, Universities & Providers student market, Proposals student country) shows the quick-select row from `portal_context_v1`, then the full A to Z list in which **every country keeps its place**, the quick-select ones included (fix for FB-8A.02). `lib/markets.js` `orderMarkets` returns `{pinned, all}` instead of removing pinned codes from the rest.
- "Pin" and "Unpin" on a country in the list saves through `portal_prefs_save_v1`.

### 24.6 Phase 2A acceptance (production, signed-in, measured 1440 px and 412 px; recorded by S1-Feedback-Closure)

| # | Check | Pass |
|---|---|---|
| A1 | S0 results recorded before the first migration | all §24.3 answers present |
| A2 | Rolled-back rehearsal of the S6a/S7a migration on the live head | passes; N55–N58 pass |
| A3 | Viewer and Counsellor test accounts: Dashboard greeting, date and saved times with no personal zone | Melbourne time, labelled |
| A4 | Same accounts after choosing `Asia/Kathmandu` | 30 Nov 2026 03:59 UTC shows 9:44 am Kathmandu time; greeting matches the local hour |
| A5 | §9.6 fixtures in the unit suite | all pass, including Adelaide, Eucla and Chatham |
| A6 | A month-only and a dated intake, and an application deadline | unchanged in every zone; deadline labelled "(provider's date)" |
| A7 | Course details student-country select | Nepal in the quick-select row and at its A to Z place; Show all lists every live country |
| A8 | Pin a third country, reload, sign in on another browser | pin kept (server-side); ninth pin refused with the limit named |
| A9 | Protected controls | G3 75/48 no drift, manual locks and cron count unchanged, US$0 |
| A10 | Held slices | no branch, membership, branding, report or bucket object created |
| A11 | (S6c) Searches containing an email address, a phone number, a passport-like code, a student reference or a given name held on a proposal | the embedding request carries none of them (worker request log and fixture); results still come back by words |
| A12 | (S6c) The person's recent searches after A11 | stored with the same items removed |
| A13 | (S6c) A course word that is also a given name (for example "Grace" in a college name) | not removed when it is in the course vocabulary |
| A14 | (S7c) 205 activity rows written for one synthetic user | 200 kept, the 5 oldest removed on write; another user's rows untouched; setting changed to 150 trims on the next write |
| A15 | (S7c) Clear history | the person's activity rows removed except proposal opens inside `edit_lock_minutes`; proposals, versions, reports, settings, security and audit rows unchanged; one audit event with the count only |
| A16 | (S7c) Rolled-back rehearsal | trimming and clearing proven on live structure with synthetic users; no job or schedule added |

FB-8A.01 and FB-8A.02 close only on A3 to A8 passing in production (S1-Feedback-Closure). A11 to A16 are required for the Phase 2A release but do not hold the FB-8A items.

### 24.7 S6c AI search privacy guard contract (P1)

Purpose: no student-identifying information reaches the embedding provider, whatever a counsellor types.

- **Where:** in the search function before a topic is queued for embedding (`portal_course_search_v2` per D-PUX-5, owned with S1-Portal-UX-Search's corrections), and in `portal_activity_touch_v1` before a search is stored. One shared helper, for example `security.portal_query_scrub_v1(text) returns jsonb {clean, removed_kinds[]}`, granted to nobody.
- **Removed, deterministically (no AI):**
  - email addresses, web addresses with a person's path, phone numbers (7 or more digits with separators), dates in day-month-year form;
  - passport-like and identity-like codes (letters and digits mixed, 6 to 12 characters) that are not course codes held in the catalogue (CRICOS, NZQA, MTCU codes stay);
  - Portal student references (`SS-` plus digits) and the mock-up's `STU-` form;
  - any word equal to a `given_name` held in `pipeline.portal_proposals` that is **not** a word in the course search vocabulary (titles, provider names, fields of education, places).
- **Behaviour:** the cleaned text is the only text embedded, cached or stored; the search still runs on the remaining words; the screen shows "We left out something that looked like personal details" when `removed_kinds` is not empty. Nothing removed is logged, only the kinds and a count.
- **Settings (G2):** `portal_search.scrub_on` (1; off only by a Platform Admin with a reason), `portal_search.scrub_min_name_len` (3).
- **Tests:** N59–N62.

### 24.8 S7c Recent-activity limit and Clear history contract (P2)

- **Setting (G2):** `('portal', 'activity_max_rows_per_person', 'Portal: recent activity kept per person', kind 'number', 200, min 20, max 1000, unit 'rows')`.
- **Trim on write:** `public.portal_activity_touch_v1` (and the two proposal functions that write `portal_activity`) delete the caller's own oldest rows beyond the limit after each write, never a row seen within `edit_lock_minutes` (those feed the colleague notice on proposals). No job, no schedule.
- **Clear history:** `public.portal_activity_clear_v1()` (Viewer and above, `auth.uid()` only): removes the caller's rows except proposal opens inside `edit_lock_minutes`; returns `{removed}`; writes one `admin_control_events` row (area `portal_activity`, action `cleared`, detail `{removed}`), no content.
- **Preserved:** proposals, proposal versions, reports, preferences, settings, security and audit records are never touched by trimming or clearing.
- **Screen:** "Clear history" on the Dashboard resume panel, with a confirm step (S1-Portal-UX-Search).
- **Tests:** N63–N66.

### 24.9 Handoff to the single Portal lane (PC-20261130-WEEKEND-24X7-DELIVERY)

From PC-20261130-WEEKEND-24X7-DELIVERY (Admin #1293 comment 7275605749), `S1-Portal-UX-Search` is the single Portal-specific delivery lane once S1-Build and S2-Build acknowledge the Portal-only ownership handover. It owns `portal/src`, Worker-specific implementation and testing. Shared RPCs, security functions and migrations stay with their existing owners, and S1-Build stays the sole integrator. This lane (`S1-Portal-Admin-Config`) keeps the design and the privacy gate and does not write Portal code.

**S0 as reported by S1-Build (Admin #1455, 30 Nov 2026 21:00 AEDT):** §23 items 1–6 answered. There are no live-only branch objects; 21 live definitions equal Pilot main; 25 users hold rank 2 or above, 2 of them with Portal activity or proposals; there are 3 proposals, 0 reports and 0 preference rows; there are six private buckets and no new ones; `priority_source_countries` is `["IN","NP"]`. Claims: specs `s1471`–`s1490`, migrations `20261205042000`–`20261205049999`.

**Still open in S0:** the privacy facts of §24.3 item 10 (hosting region, the `portal_search_embed` route and its data-collection setting, retention values, whether `portal_activity.state` holds typed text). They were added in v1.4 after S1-Build's run. Answering them is a prerequisite for the notice (P1), **not** for building S6a, S7a, S6c or S7c on synthetic data.

**Who builds which object:**

| Contract | Object | Kind | Owner |
|---|---|---|---|
| S6a §24.4 | `pipeline.portal_user_prefs.timezone`; setting `portal.default_timezone`; `public.portal_timezones_v1`; `public.portal_context_v1`; `public.portal_prefs_save_v1` (extended) | Shared database (in S1-Build's claim) | Existing database owner (S2-Build); S1-Build integrates |
| S6a §24.4 | Time helper, the four Melbourne replacements, Dashboard "Times shown in …", time zone picker, guard spec | `portal/src` | **S1-Portal-UX-Search** |
| S7a §24.5 | `portal_user_prefs.pinned_student_countries`; setting `portal.quick_select_max`; `portal_prefs_save_v1` pins; `portal_context_v1.quick_select` | Shared database (in the claim) | S2-Build; S1-Build integrates |
| S7a §24.5 | `orderMarkets` returning `{pinned, all}`, quick-select row on every student-country list, Pin and Unpin | `portal/src` | **S1-Portal-UX-Search** |
| S6c §24.7 | `security.portal_query_scrub_v1`; its call in `portal_course_search_v2` and `portal_activity_touch_v1`; settings `portal_search.scrub_on`, `portal_search.scrub_min_name_len` | Shared security and database | S2-Build (search v2 owner); S1-Build integrates. **Not yet in S1-Build's claim list: add within `s1471`–`s1490`** |
| S6c §24.7 | Search box helper line; "We left out something that looked like personal details" notice | `portal/src` | **S1-Portal-UX-Search** |
| S7c §24.8 | `portal_activity_touch_v1` (and the two proposal writers) trimming; `public.portal_activity_clear_v1`; setting `portal.activity_max_rows_per_person` | Shared database | S2-Build; S1-Build integrates. **Not yet in the claim list: add within `s1471`–`s1490`** |
| S7c §24.8 | Clear history with confirm on the Dashboard resume panel | `portal/src` | **S1-Portal-UX-Search** |

**Acceptance stays §24.6 A1–A16** and tests N55–N66 (S1-Feedback-Closure is independent). Synthetic data only; no live student data.

**This lane after the handoff:** it answers design questions on §24.4–24.8 and keeps the privacy gate (§25). It is parked for S1, S2a, S2b, S3, S4, S5, S6b, S7b, S8, S9 and S10 until each is approved.

### 24.10 Design-conformance review of S6a and S7a as merged (Pilot #1818, s1471, 30 Nov 2026 22:37 AEDT)

Read-only review by this lane of migration `20261205042000_cf247_s1471_portal_timezone_quick_select.sql` and `portal/src/lib/time.js` on Pilot `main` (`1cf8a1ac`). Live deployment and production acceptance (§24.6) are S1-Build's and S1-Feedback-Closure's to confirm; nothing here is a release verdict.

| Contract point | As built | Verdict |
|---|---|---|
| `portal_user_prefs.timezone`, null follows the default (§24.4) | Column added; `portal_prefs_save_v1` accepts a canonical name, or `''`/null to clear; only changes it when the key is sent | Conforms |
| Validation against `pg_timezone_names`, canonical names only | `security.portal_timezone_ok_v1`: `UTC` or region/city names present in `pg_timezone_names`; `posix/`, `right/`, `SystemV/` and `Etc/` refused; abbreviations such as `EST` refused (post-check) | Conforms (also excludes `Etc/`, which the design allowed implicitly) |
| `portal.default_timezone` setting | Row added; an invalid value falls back to `UTC` with source `default_invalid` | Conforms, with one **additive** source value; the screen should label it "UTC (Portal default not set)" (S1-Portal-UX-Search) |
| `portal_timezones_v1` | Canonical list with offset, abbreviation and daylight-saving flag; `authenticated` only | Conforms |
| `portal_context_v1` Phase 2A shape | Same keys as §24.4, plus `quick_select.pinned_student_countries` and `quick_select.max` (additive); `access` from today's rank rule only | Conforms |
| Pins (§24.5) | `pinned_student_countries`, codes in `ref.countries`, no duplicates, at most `portal.quick_select_max`; quick-select = pins then `priority_source_countries`, de-duplicated, cut at the maximum | Conforms. Codes are checked against `ref.countries`; the Portal's own market list still drops a code it does not hold (existing `orderMarkets` rule) |
| One time helper, calendar dates never converted (§9) | `lib/time.js`: `instantText` (display zone), `dateOnlyText` (formats in UTC, never shifted), `tzLabel` ("Kathmandu time, UTC+05:45", offset at the given moment), `zoneDay`/`zoneHour`; `UTC` shown until the context answers, never a guess | Conforms |
| Protected controls | Post-checks: G3 75/48 no drift, locks and cron unchanged, Portal rows unchanged, no `anon` execute, helper not executable by `authenticated` | Conforms |

**Still open after #1818:** S6c and S7c are not in the claim list or built yet (§24.9). The S0 item 10 privacy facts are unanswered. A3–A8 production acceptance is not yet recorded.

## 25. Privacy notice and disclaimer boundaries (PC-20261130-2028-PORTAL-RECONCILE)

This section draws the line between what is decided, what this design fixes in the product, and what stays the Platform Admin's own wording. It does not reopen D1–D10 or D-PUX-4. It is not legal advice and has not been reviewed by counsel; it follows the method of `docs/studysearch-legal-transparency-pack-v0.1.md`, whose privacy draft (section 3) predates the Portal and still says StudySearch holds no student records.

### 25.1 Where each item stands

| Item | Status | Where |
|---|---|---|
| Viewer reporting | **Decided** (D-PUX-4): all kinds from S8, least privilege, no R1 change now | §11.4, N45–N54 |
| Standard proposal disclaimer | **Decided**: the Platform Admin's wording in Portal mock-up v2 §1, with the general and personalised sentences; fixed for every office (D7) | §7.1 |
| Country or branch disclaimer additions | **Decided (P3):** each overseas office needs an approved addition or an explicitly recorded "none" before its S5 release; the standard disclaimer and saved snapshots stay as they are | §7.1, §8.4, 25.3 item 5 |
| Proposal retention | **Decided** 26 Nov 2026: 12 months after the last save (`expires_at`); removal only by a Platform Admin paste file | Portal build document §5 |
| Screenshot retention | **Decided** (D6): 180 days after verified closure; manual audited purge; hold | §12.3 |
| Report records | **Decided** (D6): kept with their audit history | §12.3 |
| Portal privacy notice wording | **Decided (P1):** kept as a draft pending legal review; the facts it states are verified at S0 (§24.3 item 10); real student data stays gated; Phase 2A uses synthetic data | 25.4 |
| Recent-activity rows (`portal_activity`) | **Decided (P2):** configurable 200 per person, trimmed on write, with Clear history; nothing else touched | §24.8 (S7c) |
| Typed search text sent for meaning search | **Decided (P1):** student-identifying information never reaches the AI request | §24.7 (S6c) |

### 25.2 Personal information the Portal holds (for the notice and the legal pack)

| Who | What | Why | Who can see it | Kept | Where |
|---|---|---|---|---|---|
| Students (through counsellors) | Reference, given name, family initial; country of education, qualification, result, English result, destination, preferred intake, budget. Never family name, contact, passport or birth date (s1210 checks) | To prepare and print a study proposal | Counsellors in the branches the proposal belongs to (D1); subagents their own (D3); never Viewers | 12 months after last save | Supabase, Mumbai (India) |
| Counsellors, subagents, staff | Name, work email, role; work title, work phone, office (preferences); branch memberships (held slices); time zone and pinned countries (S6a, S7a) | Sign-in, printing the counsellor block, local time | The person; Platform Admin; colleagues see names on proposals and the printed work details | While the account is active; memberships and audit kept after they end | Supabase, Mumbai |
| Reporters (S8, S9) | The report, context of the screen, optional screenshot | To fix the problem and tell the reporter | The reporter (own only); Curator and above for triage | Report kept (D6); screenshot 180 days after verified closure | Supabase, Mumbai (private bucket) |
| Everyone using search | Recent searches and opened items (`portal_activity`) | Dashboard "resume where you left off" | The person only | 200 per person, trimmed on write; Clear history (P2) | Supabase, Mumbai |
| Typed search topics | The words left after filters are recognised and after the S6c guard removes personal details (P1), sent to an embedding model | Meaning-based ranking | Model provider through OpenRouter, with data collection denied | Query vector cached `query_cache_hours` (24) | OpenRouter and the model provider (overseas) |

### 25.3 Boundaries set by this design

1. **No student contact details anywhere in the Portal.** Already enforced for proposals (s1210). Reports (S8) refuse student fields in `context` (N49 for Viewers, N27 for all). The Report form and screenshot step tell people to cover student names (§12.3).
2. **Search text (P1).** The search box helper line says "Describe the course, not the student. Don't type names or contact details." (S1-Portal-UX-Search screen), and the S6c guard (§24.7) removes student-identifying items before anything is embedded, cached or stored.
3. **Recent activity (P2).** At most `portal.activity_max_rows_per_person` (200) rows per person, trimmed on write, and Clear history (§24.8). No job and no schedule.
4. **Notices shown in the product** (screen owner S1-Portal-UX-Search; text from 25.4):
   - Portal sign-in page: one line and a link to the privacy notice;
   - Proposal editor, student section: the collection notice;
   - Report form: the privacy line (already in their design §7.2);
   - PDF: the standard disclaimer (S5).
5. **Gates.** Real student data is not entered before the privacy notice is published (existing build-document dependency). S8 and S9 are not released before the reporter notice line is in place. S5 is not released for an overseas office before its disclaimer addition is approved or explicitly recorded as "none" (P3): `pdf.disclaimer_addition` then holds either text or the explicit value `{"none": true}` at that office's country office or branch, and the S5 release check lists any overseas office with neither. Real student data is not entered before the notice is published after legal review (P1).

### 25.4 Draft wording for the Platform Admin (DRAFT, not reviewed by counsel)

> **StudySearch Portal: how we handle personal information.** Counsellors use the StudySearch Portal to find courses and prepare study proposals. For a proposal we keep a student reference, the student's given name and family initial, and the academic details needed to compare courses (country of education, qualification, result, English result, preferred destination, intake and budget). We do not keep a student's family name, contact details, passport or date of birth. Proposals can be seen by counsellors in the office that prepared them and are kept for 12 months after they were last saved. For Portal users we keep a name, work email, role, office and work contact details, and the time zone and countries they choose. Problem reports and any screenshots attached to them are used only to fix the problem; screenshots are deleted 180 days after the problem is closed. Our database and files are hosted in India; typed search topics are sent to an overseas AI service to rank results, with provider data collection turned off. You can ask to see, correct or remove information about you by contacting [privacy contact].

> **Collection notice (proposal editor, student section).** Enter only the student's given name, family initial and academic details. Do not enter contact details, passport numbers or dates of birth. [Link: How we handle personal information]

### 25.5 Decisions P1–P3 (Platform Admin, 30 Nov 2026, Admin #1452 follow-up)

| # | Decision | Effect |
|---|---|---|
| P1 | Keep the privacy notice as a draft pending legal review; verify hosting, overseas AI processing, retention and the privacy contact; keep student-identifying information out of AI search requests; continue Phase 2A with synthetic data; real student data stays gated | §24.3 item 10, §24.7 S6c, A11–A13, N59–N62, 25.3 |
| P2 | Configurable 200 recent-activity records per user, trimmed on write; Clear history; proposals, feedback, security and audit records preserved; rehearsed and verified; no new scheduler | §24.8 S7c, A14–A16, N63–N66 |
| P3 | Each overseas office needs an approved disclaimer addition or an explicitly recorded "none" before its S5 release; fixed standard disclaimer and immutable snapshots preserved | 25.3 item 5, §7.1 |

These do not delay Phase 2A: S6c and S7c ride in the same release as the search corrections and S6a/S7a. Still open outside engineering: the privacy contact address and the legal review of 25.4.

## 26. Links and handover

- Interactive mock-up (Design canvas, six artboards, sample data; v1.1 updated for D1–D10): https://claude.ai/artifact/Bg8fvCBBJHVmWusxBEm51Y — A1 Branches tree and branch drawer (Branding & PDF with value sources, fixed standard disclaimer plus approved addition, approved logo library, live header/footer preview), A2 user Branch access, A4 Portal access readiness (D2 transition), P1 Portal branch picker with time zone label and quick-select, P2 Report a problem with screenshot redaction at 412 px, A3 Layer 4 Reported data issues triage with retention hold.
- M3 chat document (permanent, created by Programme Control): `M3 / Chats / S1-Portal-Admin-Config` (https://docs.google.com/document/d/12osSqe1MyMmEBlLo6n2jZMxEPisFHy-tTcd6RidbjJQ/edit).
- Canonical instruction: Admin #1293 comment 7272912144.

### Change log

| Date | Change |
|---|---|
| 30 Nov 2026 | v1.0 proposed by `S1-Portal-Admin-Config` (Opus 5.5) |
| 30 Nov 2026 | v1.6: §24.10 design-conformance review of S6a/S7a as merged in Pilot #1818 (conforms; two additive differences noted); S6c/S7c and S0 item 10 still open |
| 30 Nov 2026 | v1.5: §24.9 handoff to the single Portal lane (PC-20261130-WEEKEND-24X7-DELIVERY): S0 results from Admin #1455, open privacy-fact checks, object-by-object owners (S6c and S7c objects to add to S1-Build's claim), this lane parked except held design and the privacy gate |
| 30 Nov 2026 | v1.4: Platform Admin decisions P1–P3 recorded; Phase 2A gains S6c (AI search privacy guard) and S7c (recent-activity limit and Clear history) with contracts 24.7 and 24.8, S0 privacy-fact checks, acceptance A11–A16 and tests N59–N66; synthetic data only for Phase 2A |
| 30 Nov 2026 | v1.3: §25 privacy notice and disclaimer boundaries (PC-20261130-2028-PORTAL-RECONCILE): status of each item, Portal personal-information inventory, boundaries, draft notice wording, P1–P3 left to the Platform Admin |
| 30 Nov 2026 | v1.2: Phase 2A authorised (S0, S6a, S7a; search corrections owned by S1-Portal-UX-Search); held slices listed (§24.2); S0 checks, S6a and S7a contracts and Phase 2A acceptance (§24.3–24.6); D-PUX decisions recorded; D-PUX-4 Viewer reporting policy (§11.4) with tests N45–N54; tests N55–N58 |
| 30 Nov 2026 | Recorded times corrected: v1.0 lodged 19:56, decisions given about 20:15, v1.1 recorded 20:25 AEDT (earlier entries in the master plan, register and M3 were written ahead of the clock).
| 30 Nov 2026 | v1.1: reconciled with S1-Portal-UX-Search (Admin #1447: FB-8A.01/8A.02 causes, A to Z place kept); Platform Admin decisions D1–D10 recorded; D2 transition (preassign, `unassigned`, no expansion), D6 hold and manual purge, D7 approved logo library and disclaimer additions, D9 contact fields; tests N31–N44; S2 split into S2a and S2b; section 24 Phase 2 scope for consolidated approval; chat names updated to S1 |
