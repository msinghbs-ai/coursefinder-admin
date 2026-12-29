# Blind onboarding test: preparation (exit item 1)

S1-Acceptance, 29 December 2026. Asked for by COORD-S1 at 18:29. No fixture is named here, and none will be before the test.

**What it must show** (V743-UNTETHER-PROGRAMME §8 item 1): a person who is not a developer brings in universities the system has not seen, with the normal Admin buttons only. No developer action, code, migration, deploy or manual job. One source change, one profile change, one roll-back. A layout the system cannot read is held, by name.

## The sign-in the Platform Admin creates (one line)

> In Admin, open **Administration › Users & roles**, create a user with a second email address of your own, give it the role **PIM Operator** and no other role, then write "blind test user ready" in the S1-Acceptance chat.

He types the password himself, into the sign-in page or card. It is never written in a chat or a file. After the test he removes the user.

## Who can press what (read from the live functions, 29 December)

| Step | Screen or control | Lowest role |
|---|---|---|
| Add the university | Add provider | PIM Operator |
| Add its courses | Add course | PIM Operator |
| Add sample pages | Reader workbench | PIM Operator |
| Save a field profile (new version) | Configuration › Universities & mappings | PIM Operator |
| Admit now | Admit now | Pipeline Operator |
| Add a central page (fees, calendar) | Reader workbench | **Platform Admin** |
| Switch a version on, or roll it back | Universities & mappings: Activate, Roll back | **Platform Admin** |
| Set a reader rule | Configuration › Rules | **Platform Admin** |

So the tester does the work and **the Platform Admin presses Activate and Roll back himself**, as the independent second person. That is the intended split, and it takes him a few minutes during the test.

## Steps

1. Record the start: Pilot main, live head, reader build, active jobs, open pull requests.
2. Tester adds the fixture universities and courses, with their official pages.
3. Tester saves a profile for each; Platform Admin switches it on.
4. Tester presses Admit now for fees, starts and English. Every value is compared with the page by eye; receipts are read on the course and on both feeds.
5. **Source change:** one page is replaced by a newer edition. The new value replaces the old one, or the course is held by name.
6. **Profile change and roll-back:** one setting is changed and switched on, then rolled back. The first values return.
7. **Unsupported layout:** one page the readers cannot read. It must be held with its own reason, with nothing written.
8. Record the end, the same list as step 1. Any difference that a developer made is a FAIL.
9. The fixtures are archived.

**FAIL at once:** a wrong value shown, SQL or a developer needed, a hidden setting, or a hold with no reason.

## Two gaps to settle first (COORD-S1)

1. **A new university is live the moment it is added.** Add provider writes it as active. The design says "no new live university" and "isolated fixtures". Where do the fixtures live so that the website and Zoho never show them?
2. **Reader rule drafts have no screen.** Draft, independent review and roll-back exist in the database (`admin_reader_rule_drafts_v1`), but neither Admin app calls them. On the Rules screen a rule goes live when it is saved. If a fixture needs a reader rule, the review step cannot be shown without a developer. The profile route above does not have this gap.

Signed: S1-Acceptance
