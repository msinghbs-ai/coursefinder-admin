# Restore test, Sunday 3 January 2027: what changed since the plan of November

S2-Build-2, 1 January 2027, 20:45 AEDT. Release 691 §4, `PRODUCTION-RELEASE-V743.md` B7. **Plan only; nothing is made yet.** The steps R1 to R13 and the comparisons C1 to C11 of [`2026-11-02-restore-rehearsal-plan.md`](../../../../nz-enrichment-brief/2026-11-02-restore-rehearsal-plan.md) stay. Where the two differ, this page holds.

## For the Platform Admin: three things to say yes to
1. **The cost: at most US$10 in all,** for a project that lives one day, two at the most. My estimate is US$2 to 5. Supabase shows its own price before you confirm. **If it shows more than US$150 a month, stop and tell me.**
2. **You make it and you remove it.** Dashboard › `coursefinder_Pilot` › Database › Backups › **Restore to a New Project**, name `coursefinder-restore-test`. **Never the button "Restore" beside a backup:** that one goes over the live project.
3. **That I may work on that one new project,** once you post its reference: switch its jobs off, compare, read. Today I may use the live project only, and that to read.

## What is different from November
| | 2 November | Today |
|---|---|---|
| Database | 4.3 GB | **22 GB** |
| Compute | Medium | Medium by its settings (120 connections, 1 GB shared buffers); the screen tells |
| Scheduled jobs on | 142 of 150 | **23 of 237** |
| Secrets in the vault | 15 | 21 |
| Migration head | 20261102010000 | 20261217231099, 3,274 rows |
| Time for the copy | 30 to 90 minutes | **1 to 4 hours, a guess.** Supabase gives no figure; it grows with the data |

**How the estimate is made:** Medium at US$0.0822 an hour (our record of October) is US$2 a day. Disk above 8 GB at US$0.125 per GB and month is about US$0.25 a day for 60 GB. I did not read the compute price again today; Supabase's screen decides.

## The one real risk: the copy's jobs start by themselves
Supabase's guide says that the jobs of `pg_cron` and the calls of `pg_net` run as soon as the restore ends, and that they cannot be held back. So the first minutes count.

- **What they can reach, followed function by function on 1 January, 23:45** (23 jobs and the 38 parts of the group runner, each through everything it calls):
  | Way out | Which jobs | On the copy |
  |---|---|---|
  | One single function to our own Edge functions | reader-dispatch, reader-silent-sweep, openrouter-balance, edge-response-harvest; in the group runner: admit-now, update-cycle-daily, monitor-refresh, portal-search-embed, admin-read-snapshots, website-exception-digest, workflow-dispatch | the address is still **production's.** Each call carries a one-time code that only the copy's database knows, so production refuses it. Refused calls will show in production's function log |
  | Firecrawl, directly | firecrawl-credit | asks for the balance; spends nothing |
  | The alert address, directly | platform-alerts | **closed:** both switches read off in the data (`alerts.delivery_enabled`, `alerts.webhook_enabled`) |
  - **13 functions can send a call** (the first version of this page said 14, a miscount). Three are reached as above; the other 10 are reached by no job that is on. There is no database link and no outgoing database hook.
  - **Limit:** I followed calls written out in the function texts. A call put together from pieces at run time would not show.
- **Therefore: be at the screen when the restore ends,** and run this at once, in the SQL editor **of the new project** (its name stands at the top of the page). It refuses on the live database: that server has been up since 2 December, a fresh copy has only just started.

```sql
do $$
begin
  if pg_postmaster_start_time() < now() - interval '12 hours' then
    raise exception 'This looks like the live database: nothing was changed';
  end if;
  update cron.job set active = false;
end $$;
select count(*) filter (where active) as still_on from cron.job;   -- must be 0
```

Then R3b (the address) and R4 (proof that no call leaves) as in the plan of November.

**If it ever ran on the live project by mistake,** the 23 jobs to switch on again are: consumer-api-guard, consumer-reference-bundle-refresh, edge-response-harvest, fee-plausibility-guard, firecrawl-credit, health-hourly, layer1-departures-worker, mdg-evaluate, ondemand-crawl-stale-close, openrouter-balance, platform-alerts, platform-health, reader-dispatch, reader-silent-sweep, rollup-scheduler, rollup-scheduler-b, search-course-refresh, search-refresh-requested, validator-batch, validator-recheck, website-reference-cache, website-sync-check, zoho-sync-check.

## Hours, Sunday
| When | What | Who |
|---|---|---|
| 09:00 | The newest daily backup and its time; the price on Supabase's screen; the yes | Platform Admin |
| 09:15 | The copy is started | Platform Admin |
| when "healthy" | The statement above, within five minutes | Platform Admin, or S2-Build-2 if the reference is posted |
| then | R4 to R7: isolation, secrets by count, comparison, the check of the frozen API | S2-Build-2, the live side read only |
| 16:00 | **Stop,** whatever is open: the second daily start at 18:00 must be alone | S2-Build-2 |
| 17:00 | Result: times of each step, age of the data, what differed and why | S2-Build-2 |
| after S2-Acceptance has read it, **Monday 12:00 at the latest** | **The project is deleted,** not only paused: it holds people's sign-in data and keys | Platform Admin |

**Left out on Sunday, to keep it short:** R8 to R10 (functions, contract tests, the Admin against the copy). **So Sunday proves that the data comes back whole and how long it takes. It does not prove that the whole platform runs from the copy.** The stored files are not in any backup; R11 shows that in one step.

## Compared on both sides
Migration head and the text of the last 20 · the 75 functions of the frozen API · function texts of `security` and `public` · number of tables, functions and policies in each schema · rows of providers, courses, fees, starts, English, entry text, links, awards, keys, each up to the time of the backup · 20 courses as the website and Zoho get them (v2 and v3) · number of secrets that open, never their values. **Passed when each difference has a cause after the time of the backup.**

Sources: Supabase, "Restore to a new project" and "Pricing", read 1 January 2027; the live project, read only, 20:36 to 20:41.

Signed: S2-Build-2
