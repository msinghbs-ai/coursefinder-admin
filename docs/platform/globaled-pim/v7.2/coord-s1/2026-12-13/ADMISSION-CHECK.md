# One admission check for the Platform Admin and Claude

PC-OD3-20261213-07 · 13 Dec 2026 · SS-Programme-Control · RM0 ENG-PC-20261213-2057-NO-SQL-RM0

**Question for each existing check — did more courses gain the priority fields, and where did eligible work stop?** Use the existing report first. No new monitoring job, SQL script, university query loop, production code, approval or activation.

## Scheduled mailbox checks

Use the [GitHub Admin mailbox](../../../v7.4/coord-s1/mailbox/README.md) for all S1 messages and replies. The table below records the original request. For actual timing and owner confirmations check the [current checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md#current-checkpoint) and the latest replies in that folder.

**PC-OD3-20261213-08 · 13 Dec 2026 · Australia/Sydney, same local time as Melbourne.** This updates the monitoring cadence in -07 and -08. All scheduled checks are read-only on the platform. **No SQL, including for exceptions.** Use approved dashboard reads, exports, event histories and logs. Never run manual queries, direct RPCs, new crawls, proof retries, test writes or an engineering job to answer a check. Existing production schedules, holds, settings and budgets stay untouched.

| Who | Minutes past each hour | Responsibility | Evidence of activation |
|---|---|---|---|
| COORD-S1 | 01, 21, 41 | Compare admissions and retained coverage. Use the 01 check for the last complete hour and existing P0 report. | Requested. Confirm in [COORD-S1's outbox](../../../v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). |
| S1-Build | 10, 30, 50 | Check service performance, reader, proof, queue and writer logs. Reconcile COORD-S1's exceptions. | Requested. Confirm in [S1-Build's outbox](../../../v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md). |
| SS-Programme-Control | 16 | Compare both outboxes, release evidence and telemetry. Route new faults and flag anything requiring the Platform Admin. | Hourly check enabled. First run scheduled for 13 Dec 22:16 AEDT. |

**Activate once per Claude lane.** Check existing reminders and adjust one matching read-only task in place. If absent, create one chat check. Retain unrelated tasks and fold the existing hourly summary into the 01 check. Confirm enabled state, actual cadence, zone, next run and any expiry in your own outbox. On the first unattended run append the actual time and source watermark. If scheduling or access is unavailable, record the exact blocker. Reading GitHub alone cannot start an inactive session.

**At each check.** Open the [mandate](../MANDATE.md), [P0 register](../INCIDENT-P0-REGISTER.md) and [three mailboxes](../../../v7.4/coord-s1/mailbox/README.md) on main. Review changes since the last seen commit, acknowledge new instructions once, and check open records PRs before posting. Use one fixed as-of time for the available data, log the source's own timestamp, time zone and scope. Read only new events since the last healthy watermark. Deduplicate retries by stable event ID and retained gains by field key. Account for late events once. Keep a missed period visible, skip overlapping runs and resume from the last reliable sample. No catch-up write loop.

- **COORD-S1** uses Coverage → Courses, AU international priority fields, all providers, 2027 or the current mandated year. Compare like-for-like successful refreshes with the previous fresh observation. At 01 also compare with the prior hourly snapshot. Keep net link, fee, dated start, complete, one-short and loss counts separate from corrections, already held values, holds and hourly receipts. Report the actual window. Do not divide an hour into invented 20-minute counts. Keep the last fully closed activity hour separate and mark it provisional if ingestion lags.
- **S1-Build** uses [Queues & yield](https://coursefinder-pilot.techm.workers.dev/#platform-health?tab=queues), [Scheduled jobs](https://coursefinder-pilot.techm.workers.dev/#scheduled-jobs?tab=jobs), [Operations](https://coursefinder-pilot.techm.workers.dev/#layer-2-discovery?tab=operations) and available redacted runtime logs. Check timeouts, failed and deferred runs, queue age and progress, held claims, build, reader heartbeats, repeats and validator latency. For an affected class trace one item from proof through offer, actual writer, exact receipt, retained value and consumer. Include matched n and p50/p95 only where timestamps match. Reuse -08 events as they become available.
- **Programme Control** checks that evidence agrees across lanes and labels it reported or independently verified. Missing data, stale access, unresolved identity and no eligible input are different states. An absent event has no inferred value. Use the last known good sample, mark the missing signal and owner and ask for the reusable diagnostic. Keep the [release check](../../../../STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence) separate from the routine checks.

**Escalation and reporting.** Report a confirmed loss, borrowed receipt, consumer regression or breached existing incident threshold on detection. For an eligible queue with no corresponding retained progress over two consecutive fresh comparable intervals, route the first failed stage to S1-Build. Report repeated timeouts and falling throughput with their actual window. Send university mapping and evidence issues to UniFinder through COORD-S1. Missing logs or access go to the diagnostic owner. No eligible input means inspect supply and holds. Flat completions alone do not establish failure. These are reporting triggers only.

Post a first acknowledgement and first unattended result, then changes, actionable exceptions and one compact hourly heartbeat per Claude lane, bundled into existing reports. Include actual run times and missed checks, latest as-of time, metrics or unknowns, one safe trace reference, reason, owner and next action. At 16 look for both latest hourly reports. When an expected report is late, check pending PRs and use the next available observation to confirm a missed check. A quiet mailbox alone cannot diagnose a platform outage. No repeated messages on unchanged holds. Use `PC-OD3-20261213-08` and the original issue ID, append only to your own file, and use one records-only Admin PR per necessary update. No production changes or sensitive payloads.

## Quick check in Pilot

1. Open [Coverage & completeness → Courses](https://coursefinder-pilot.techm.workers.dev/#coverage). Select Australia, International courses, all providers and clear provider search. Confirm the reporting year. Select **Priority fields** (official link, qualifying international tuition, dated intake). Record the time, courses and complete count. The separate “One short” headline is for all seven fields.
2. At the next normal check use **Refresh** on the same page. Record the net change in priority completions, links, tuition, dated starts and courses missing one priority field. For last-gap counts use the three-field view or `priority_one_short`. If “Previous result” is shown, the data is stale. Keep it as the baseline only. Reloading or closing the screen may lose the previous comparison.
3. Open **Hourly admissions → Processing bottlenecks → Details**. Select **All 4 fields** and the most recent fully closed hour in Melbourne time. Record checks, write receipts, admissions, proof held, validation failures and the leading reason. Report the exact hour. A partial hour is provisional. This section requires operational access (rank 6). A missing section is unknown.
4. For one representative exception open [Courses](https://coursefinder-pilot.techm.workers.dev/#courses) → the course → **Evidence and history**. Compare a successful and failed example with the same field and rule when available. Use [Queues & yield](https://coursefinder-pilot.techm.workers.dev/#platform-health?tab=queues), [Scheduled jobs](https://coursefinder-pilot.techm.workers.dev/#scheduled-jobs?tab=jobs) or [Operations](https://coursefinder-pilot.techm.workers.dev/#layer-2-discovery?tab=operations) for stalled dispatch, errors and queue state changes. Don't initiate another read just to inspect evidence.

## What to conclude

| Signal | First action |
|---|---|
| More receipts, flat priority completions | Compare individual field changes first. A new field may still leave a course incomplete. Check for corrections, rebindings, offsets or a change of cohort before claiming a failure. |
| Already filled dominates | Check whether the scheduler repeatedly offered the same unchanged key. A refreshed link can legitimately produce two events with no new field. |
| Binding, year, audience or calendar is missing | UniFinder / UniScout verifies the first failed prerequisite once. Review or approve through the existing owner. No blind reprocessing. |
| Proof held or no matching writer outcome | Inspect an exact course, source and position. A proof flag alone cannot establish eligibility. Record unresolved as unknown. S1-Build owns any eligible item skipped or delayed beyond the agreed window. |
| Retained value missing from a consumer | Check publication, source gate, projection and consumer readback with the owning team. Do not write it again. |
| No activity, stale feed, incomplete access or unmapped job | Report visibility missing. Check job history and the existing reader callbacks. No assumption about backlog or success. |

**Keep three measurements separate.** Net coverage compares snapshot stocks. Hourly admissions count a distinct course and field per hour, including corrections. A pair can recur in a later hour. Proof held is a subset of checks. The hourly report covers link, fee, intake and English through D74 and bulk for known course IDs. It excludes unassigned work and other writing services. Mean proof age includes reused evidence. D74 uses batch start and bulk uses receipt time. Neither proves end-to-end commit latency.

## Reusable handoff without SQL

For persistence across sessions, use the two top-level **Export CSV** files from the earlier and later readings. Optionally attach **Export hourly CSV** from the later reading with all four fields and no hour selected. The optional reference calculation below uses the last complete hour present, even if it is outside the stock comparison interval. Keep windows separate. Exports are optional for the quick UI check. Use an approved signed-in report or an existing export. If access is missing, say so.

- Match `scope`, country, year, provider IDs and course counts per provider. Compare the sums of `priority_complete`, `priority_one_short`, `priority_official_link_present`, `priority_tuition_present` and `priority_start_date_present`. Matching counts alone cannot prove identical course membership or gross gains and losses.
- Return one compact result through the existing outbox. Include the exact measurement times, scope, net field changes, net completions, changed providers, providers with decreases, latest closed-hour activity and holds, first failing transition, evidence reference, owner and next action. Use null when a metric is unavailable. Never post raw pages, secrets, private payloads or credentials.
- Historical reference, 13 Dec 20:37:35 → 20:52:34 AEDT, AU international 2027, 53 providers, 12,065 courses. Priority links 9,094 → 9,094, tuition 6,224 → 6,225, dated starts 6,412 → 6,412, complete 4,867 → 4,868, one short 2,767 → 2,766. UQ gained one qualifying fee. [COORD-S1 corrected the attribution at 21:05](https://github.com/msinghbs-ai/coursefinder-admin/blob/be2b73c68597977108cf0fb59f63fbfe01d8cc12/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). UQ 079383E was admitted through bulk receipt 5272 at 20:43:01 AEDT. The row's unchanged `updated_at` missed this write. Earlier [27 paired link updates](https://github.com/msinghbs-ai/coursefinder-admin/pull/2053#issuecomment-7669948594) involved already-linked courses. The two windows are different.

## When checking an engine release

Apply [F-OPS.07](../../../../STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence) and [the reference cases](../../../../nz-enrichment-brief/2026-12-13-engine-admission-observability.md). Capture the actual build, reporting window and freshness first. If a stage is invisible, record **unknown**, the missing event and owner. A specific confirmed instrumentation gap fails the diagnostic check. Never infer zero eligible work or a stalled writer from a blank panel. The comparison below remains a coverage check only.

## One shared engineering gap

Cloudflare reader code sends heartbeats, per-item results and finish callbacks with job, evidence and status information. The Worker configuration enables observability. This source review does not establish production log access or retention. A successful container callback does not prove the writer committed a value. The existing reporting RPC is `admin_course_delivery_v1` with coverage, readers and activity sections. The UI already calls it under the signed-in user's permissions.

**S1-Build design recommendation only.** Extend the existing reporting path once if authorised. Correlate the existing reader result, proof, queue, writer, receipt and consumer records by the same provider, course, field, year, evidence hash, effective reader and rules, plus position, campus, term and audience as applicable. Keep the queued and resolved identities distinct. Use the existing receipt for the actual commit and deduplicate retries. Capture the first failed transition, machine reason, event time, owner and what change permits retry. Expose unresolved identities and no-decision items explicitly. Separate new, corrected, already current, held, withdrawn and missing consumer results. Surface eligible waiting count, oldest eligible age, net gains and matched proof-to-commit p50/p95 with sample count. Keep those measurements unknown when a required event is absent.

Use one bounded exception list and drill-down on the current screen. No extra scheduler or duplicative event store. Check the existing events before adding a field. Preserve the current access controls. SQL is an exception for an unanswered question with one scope and time window. When a question repeats, propose adding the missing signal to the existing report. Test unchanged replay, conflicting identity, no eligible input, two unattended productive cycles and a retained value missing from one consumer. Production approval and release stay with the existing owners.

**Source check at [Pilot #2243](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2243).** [Screen](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/src/ui-v1/StudySearchCoverage/dashboard.jsx) · [Hourly details](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/src/ui-v1/StudySearchCoverage/activity.jsx) · [Coverage CSV](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/src/ui-v1/StudySearchCoverage/coverage.js) · [Hourly CSV](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/src/ui-v1/StudySearchCoverage/operations.js) · [Read contract](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/src/ui-v1/StudySearchCoverage/report.js) · [Aggregation](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/supabase/migrations/20261217020000_cf247_s1946_ui_coverage_completeness.sql) · [Course evidence](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/src/CourseAudit.jsx) · [Queue events](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/src/QueueWatch.jsx) · [Reader callbacks](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/cloudflare/reader-burst/src/index.ts) · [Worker configuration](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c07b5b6d51dc0d3121a266543d77ee0a5b443c7a/cloudflare/reader-burst/wrangler.jsonc).

<details>
<summary>Reference calculation for Claude and the offline comparison file</summary>

The same pure JavaScript functions used by the offline comparison. Pass the contents of two coverage CSVs and, optionally, the later hourly CSV to `report(coverage(earlierText), coverage(laterText), hourlyTextOrNull)`. The calculation reads strings only. It does not connect to a database or modify Pilot. Tested against the pinned export functions with the two historic AU coverage snapshots and synthetic hourly examples. The UI’s own report is the first option.

```js
const metrics=['courses','links','tuition','starts','complete','one_short'];
const clk=t=>new Intl.DateTimeFormat('en-AU',{timeZone:'Australia/Sydney',year:'numeric',month:'short',day:'numeric',hour:'2-digit',minute:'2-digit',second:'2-digit',hourCycle:'h23'}).format(new Date(t));
const names=['priority_official_link_present','priority_tuition_present','priority_start_date_present','priority_complete','priority_one_short'];
const paths=['Official link','Fees','Intakes','English'];
const time=x=>Date.parse(x);
const fail=m=>{throw new Error(m)};
function csvRows(t,required){
 t=t.replace(/^\uFEFF/,'');let rows=[],row=[],s='',q=false;
 for(let i=0;i<t.length;i++){let ch=t[i];if(ch==='"'){if(q&&t[i+1]==='"'){s+='"';i++}else q=!q}
 else if(!q&&ch===','){row.push(s);s=''}else if(!q&&(ch==='\r'||ch==='\n')){if(row.length||s)rows.push([...row,s]);row=[];s=''}else s+=ch}
 if(q)fail('The CSV ends in an open quoted field. Export it again.');
 if(row.length||s)rows.push([...row,s]);let h=rows.shift()||[];
 if(!rows.length||required.some(k=>!h.includes(k))||h.length!==new Set(h).size)fail('Wrong or empty file. Use the original Export CSV or Export hourly CSV from Coverage, in the matching input.');
 return rows.map(a=>{if(a.length!==h.length)fail('The CSV has an incomplete row.');return Object.fromEntries(h.map((k,i)=>[k,a[i]]))})
}
function integer(x){if(!/^\d+$/.test(x)||!Number.isSafeInteger(Number(x)))fail('A count is missing or invalid.');return Number(x)}
function common(rows,k){let v=new Set(rows.map(r=>r[k]));if(v.size!==1||!rows[0][k])fail('Use one time, country, year and population per export.');return rows[0][k]}
function coverage(t){
 const a=csvRows(t,['measured_utc','country','year','scope','provider_id','provider','courses',...names]),at=common(a,'measured_utc'),country=common(a,'country'),scope=common(a,'scope'),year=common(a,'year');
 if(!Number.isFinite(time(at))||!/^\d{4}$/.test(year)||scope!=='international'||country!=='AU')fail('Select AU and International courses. Use an unedited coverage export.');
 let seen=new Set();
 const rows=a.map(r=>{let id=r.provider_id,n=integer(r.courses),[l,f,i,c,o]=names.map(k=>integer(r[k]));
 if(!id||seen.has(id)||!r.provider||n===0||Math.max(l,f,i)>n||Math.min(l,f,i)<c||o+c>n)fail('Inconsistent or duplicate provider rows.');seen.add(id);return [id,r.provider,n,l,f,i,c,o]});
 return {at,country,scope,year,rows}
}
const sum=(a,k)=>a.reduce((n,r)=>n+r[k],0);
function totals(s){return Object.fromEntries(metrics.map((k,j)=>[k,sum(s.rows,j+2)]))}
function changes(l,r){return Object.fromEntries(metrics.map(k=>[k,r[k]-l[k]]))}
function compare(a,b){
 if(time(b.at)<=time(a.at))fail('The later export must have a later measurement time.');
 if(a.year!==b.year||a.scope!==b.scope||a.country!==b.country)fail('The year or scope changed. Choose a matching baseline.');
 const m=new Map(a.rows.map(x=>[x[0],x]));
 if(b.rows.length!==a.rows.length||b.rows.some(x=>!m.has(x[0])||m.get(x[0])[2]!==x[2]))fail('Provider selection or course counts changed. Compare two matching exports. No gain calculated.');
 let prior=totals(a),current=totals(b),delta=changes(prior,current);
 let diff=b.rows.map(x=>({provider:x[1],...changes(totals({rows:[m.get(x[0])]}),totals({rows:[x]}))})).filter(d=>metrics.some(k=>d[k]!==0));
 let down=diff.filter(r=>['complete','links','tuition','starts'].some(k=>r[k]<0)).length;
 return {scope:b.country+' / '+b.scope+' / '+b.year,from_utc:a.at,to_utc:b.at,providers:b.rows.length,prior,current,net:delta,changed_providers:diff.length,providers_with_decreases:down,provider_changes:diff,
 flag:down?'Review decreases':delta.complete>0?'Net completions increased':delta.links||delta.tuition||delta.starts?'Field coverage changed. Completions flat':'No net change in priority coverage',
 qualification:'Provider counts and course totals compared. Course membership and individual writes are not verified by these files.'}
}
const causes=['unchanged_or_filled','binding','calendar','evidence','english_rule','conflict','other'];
const fields=['checks','write_receipts','distinct_hourly_course_fields',...causes,'proved_but_held','first_invalid_or_unverifiable','first_validation_pending'];
function activity(t,b){
 let a=csvRows(t,['measured_utc','hour_start_utc','partial','scope','country','provider','field',...fields]),at=common(a,'measured_utc');
 if(common(a,'scope')!==b.scope||common(a,'country')!==b.country||!Number.isFinite(time(at))||Math.abs(time(at)-time(b.at))>30000||Math.floor(time(at)/3600000)!==Math.floor(time(b.at)/3600000))fail('Hourly and coverage exports must come from the same refresh, country and scope.');
 let all=a.filter(x=>x.partial==='false'&&time(x.hour_start_utc)<Math.floor(time(at)/3600000)*3600000);
 if(!all.length)fail('Only a partial hour is present. Clear the hour selection in the report and export again.');
 let hr=Math.max(...all.map(r=>time(r.hour_start_utc))),picked=all.filter(r=>time(r.hour_start_utc)===hr);
 let seen=new Set(),providers=new Set(b.rows.map(x=>x[1]));
 if(providers.size!==b.rows.length)fail('Duplicate provider names cannot be joined safely to the hourly export.');
 for(let r of picked){let k=JSON.stringify([r.provider,r.field]);if(!providers.has(r.provider)||seen.has(k)||!paths.includes(r.field))fail('The hourly selection does not match the coverage export.');seen.add(k);
 for(let f of fields)r[f]=integer(r[f]);if(r.write_receipts+causes.reduce((n,c)=>n+r[c],0)!==r.checks||r.distinct_hourly_course_fields>r.write_receipts||r.proved_but_held>r.checks)fail('Hourly outcomes do not reconcile.')}
 if(seen.size!==providers.size*4)fail('Choose All 4 fields and the same providers for the hourly export.');
 let out=Object.fromEntries(fields.map(k=>[k,sum(picked,k)])),top=causes.filter(k=>out[k]>0).sort((x,y)=>out[y]-out[x])[0]||null;
 let by_field=Object.fromEntries(paths.map(f=>[f,sum(picked.filter(x=>x.field===f),'proved_but_held')]));
 return {hour_start_utc:new Date(hr).toISOString(),...out,most_common_nonwrite:top,proof_held_by_field:by_field,qualification:'Separate closed hour. Receipts include corrections. Proof held overlaps other reasons. Queue eligibility and commit latency are unavailable.'}
}
function report(a,b,h){
 let result=compare(a,b);
 result.hourly=h?activity(h,b):null;
 result.next=result.providers_with_decreases?'Check coverage losses and scope first.':result.hourly?.first_invalid_or_unverifiable?'Review first validations and confirm current status.':result.hourly?.proved_but_held?'Inspect one held example. Confirm eligibility before escalation.':result.hourly?.most_common_nonwrite?'Check the leading reason in Details.':'Check the last closed hour and one evidence timeline if progress has stalled.';
 return result
}
```

</details>
