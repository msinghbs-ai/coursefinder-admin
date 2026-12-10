# Engine control screen (CF-247 s1888)

**Approval (RULE 0.1):** approved by name, in writing, by the Platform Admin on 10 Dec 2026 at 22:47 AEDT ("Engine control screen"). At 23:08 AEDT the Platform Admin asked S1 to spin an agent to build it.

**Owner:** S1-Build. **Pilot migration:** `20261214234000_cf247_s1888_engine_control.sql`. **Spec:** `tests/uat/cf-247-s1888-engine-control-contract.spec.mjs`.

## What it is for

The Platform Admin can now run the engine by hand from one screen. They can:

- see what each scheduled step is doing;
- run a step now, hold it, or change its turn;
- switch the whole engine into a catch-up or yearly-refresh mode;
- push one university through the gap re-check and D74 now, or hold a university out of D74.

Every change needs a reason. Each one is logged with the value before and after, and how to reverse it.

## Where it sits

**Settings › Engine control** (`#environment?tab=engine`), beside Settings › Settings. Platform Admin only (tab minimum 6, and the server checks `security.current_role_rank() >= 6`).

## What the screen shows (all read live)

Read: `public.admin_engine_control_v1()`.

| Part | Shows |
|---|---|
| Engine control (mode) | The current engine mode and when it last changed, whether the scheduler is on, the three modes and the targets each starts first |
| Scheduler targets | One row per row of `pipeline.rollup_targets`: target code and note, group, priority (protected or not), schedule, state (On, Paused, Off by its owner, Run now queued), last run with status, time and duration (from `pipeline.rollup_runs`), runs, deferrals and failures in the last 24 hours, and rows written in the last 24 hours where the platform records them (`pipeline.d74_write_runs`, for the D74 writers; "not recorded" elsewhere) |
| Universities | Every university the D74 pickers take (active university or university college in the countries of `d74.countries`), plus any other university with a control row: state, kick queued, last D74 batch for the reporting year, last kick and its result |
| Recent engine changes | The last 50 `pipeline.admin_control_events` rows in area `engine` |

Nothing is written into the screen: targets, universities and modes all come from the database (standing rule s930).

## Controls

Writes go through `public.admin_engine_control_write_v1(action, args)`, which calls `security.engine_control_v1` (SECURITY DEFINER). Each control needs a reason of at least 10 characters.

Each control writes one `pipeline.admin_control_events` row: area `engine`, with `detail` holding by, before, after, reason and reverse.

| Control | What it does |
|---|---|
| Run now | Sets `run_requested_at` in `pipeline.rollup_target_controls`. At the next scheduler minute the tick runs the target once, through `security.rollup_run_target_v1` (the same `call_sql`, md5 check and run record as a scheduled run), then clears the request. The target's schedule is kept. Refused for a target its owner switched off (`enabled = false`) or a shadow target. |
| Pause / Resume | Sets `paused` in `pipeline.rollup_target_controls` (`enabled` on the target stays the owner's on/off switch). A paused target is not started on its schedule. After Resume, a due minute missed in the last `rollup.catch_up_minutes` runs once. |
| Priority up / down | Moves the priority one step. A protected target (priority at or below `rollup.protected_priority_max`) stays between 0 and that value. Any other target stays between the next priority and `engine.priority_lowest`. |
| Restart | Clears the scheduler's lease only, which is the row lock `rollup_run_target_v1` holds while a run lasts. If that run has held its target for longer than `engine.restart_stuck_after_seconds` (150, above the 120-second statement limit), its statement is cancelled (`pg_cancel_backend`) and its unfinished work is rolled back. Otherwise nothing is done and the answer says why (`not_running` or `running_within_limit`). No data is touched. |
| Kick (university) | Queues the university in `pipeline.engine_provider_controls`. Within a minute, rollup target `engine-kick` (priority 2) runs `security.gap_reevaluate_v2(limit, university)`. It then runs `security.d74_intakes_tick_v1`, `d74_fields_tick_v1` and `d74_extra_fields_tick_v1` with the D74 pickers focused on that university (transaction setting `cf.engine_focus_provider`). The D74 writes, receipts, read-back and validation are unchanged. Refused for a paused university. |
| Pause university / Resume | Holds the university out of the three D74 pickers (`security.engine_pick_ok_v1`, added beside the stop rule in `d74_intake_candidates_v1`, `d74_field_candidates_v1` and `d74_extra_candidates_v1`). What it already has stays. |

Why Run now and Kick are queued for the next minute and do not run inside the request: a screen call is stopped after 8 seconds (the `authenticated` statement time-out). The scheduler tick runs under the 120-second limit and keeps one run of a target at a time.

## Engine mode

The mode is the setting `engine.mode` (G2), read with `security.pipeline_num_v1`. It is shown on Settings › Settings (section Engine control) and on this screen. It is changed with a reason through the existing settings write (`admin_toolsets_write('setting')`), which logs it.

| Value | Mode | Effect |
|---|---|---|
| 0 | Normal | The scheduler's usual order: protected priorities, then starved targets, then priority. |
| 1 | Catch-up | The targets in `engine.catch_up_targets` start first in every tick. By default these are the gap controller and the D74 targets. |
| 2 | Yearly refresh | The targets in `engine.yearly_refresh_targets` start first (default: link refresh, gap controller, course field reader). `security.read_needed_v1` also re-reads a course page whose fields are filled for the reporting year, when its last good read is older than the moment Yearly refresh was switched on. |

In every mode, a target with Run now queued starts first in its tick. The tick still keeps to its time budget and finish-by limit.

**Limit of the yearly refresh:** it makes filled pages eligible to be read again whenever something submits them. It does not add a new sweep that submits every filled page. If the Platform Admin wants that, it is a separate change.

## Settings added (toolset `pipeline`, section Engine control)

| Key | Default | Range | Unit |
|---|---|---|---|
| `engine.mode` | 0 | 0 to 2 | mode (0 normal, 1 catch-up, 2 yearly refresh) |
| `engine.catch_up_targets` | gap-controller, d74-verified-intakes, d74-verified-fees-english, d74-verified-deadline-duration, d74-fee-schedules, d74-proof-chunks | list | targets |
| `engine.yearly_refresh_targets` | link-refresh-daily, gap-controller, course-field-reader | list | targets |
| `engine.kicks_per_tick` | 1 | 0 to 10 | universities |
| `engine.kick_gap_limit` | 50 | 1 to 1000 | gaps |
| `engine.restart_stuck_after_seconds` | 150 | 60 to 3600 | seconds |
| `engine.priority_lowest` | 100 | 10 to 1000 | priority |

## Database changes

- **Table:** `pipeline.rollup_target_controls` (target code, paused, run requested), with a comment and RLS. It is a side table, not new columns on `pipeline.rollup_targets`: the scheduler holds that table during every run, so a column change could not get its lock (rehearsals 48547144799 and 48547750892 timed out or gave up).
- **Table:** `pipeline.engine_provider_controls`, with a comment and RLS. It has no consumer access.
- **Functions:**
  - `security.engine_control_v1`
  - `security.engine_kick_tick_v1`
  - `security.engine_pick_ok_v1`
  - `security.engine_list_setting_v1`
  - `security.engine_yearly_refresh_since_v1`
  - `security.gap_reevaluate_v2`
  - `public.admin_engine_control_v1`
  - `public.admin_engine_control_write_v1`
- **Exact, md5-guarded edits** (each edit point found exactly once):
  - `security.rollup_tick_v1`
  - `security.d74_intake_candidates_v1`, `security.d74_field_candidates_v1` and `security.d74_extra_candidates_v1`
  - `security.read_needed_v1`
  - `security.gap_reevaluate_v1`, which now calls `gap_reevaluate_v2` with no university (one body)
- **Rollup target `engine-kick`:** catalogued in `pipeline.automation_catalogue` and registered in `pipeline.component_register`. It has no cron row; the existing `rollup-scheduler` job starts it. Active cron jobs stay at 21.

## Guardrails kept

- **G3:** no consumer API object is touched.
- **Manual locks:** not touched.
- **No data loss:** nothing is dropped or deleted.
- **No catalogue values in code:** no university, course, URL, word list or amount.
- **No spend:** the kick reuses stored copies through the existing D74 ticks.
- **Post-check in the migration:** runs as a signed-in Platform Admin and is always rolled back. It exercises:
  - the read;
  - the reason check;
  - Pause, Resume and Run now;
  - priority, including the protected band;
  - Restart;
  - university Pause, Resume and Kick, and the picker focus.

## Not in this change

- The Scheduled jobs and Run Now screens still read `enabled` only. A paused target shows there as scheduled.
- The yearly refresh sweep described above.
