# Simulation of the s1945 fast-path selection loop (security.admit_ready_tick_v1 step 5), not production.
# Per run (every minute): round one takes one job per field with ready items (rotating field order), round two fills the spare slots
# (admit.ready_jobs_per_run = 4); each job is offered only while the run's cutoff (admit.ready_seconds = 20 s) has not passed, and only if
# its estimate fits the time left minus the margin (rollup.timeout_margin_seconds = 10 s; time left modelled as the 20 s cutoff window plus
# a statement allowance). A job decides all its ready items in one offer (the writer takes up to 40 rows per batch, 20 batches per job).
import itertools
def runs_to_offer(n_items, jobs, job_seconds, slots=4, cutoff=20, margin=10, stmt_left=60):
    ready = {j: 0 for j in range(jobs)}
    for i in range(n_items): ready[i % jobs] += 1
    run = 0; offered = 0; timeline = []
    while any(ready.values()):
        run += 1; t = 0; picked = []
        order = [j for j in ready if ready[j]][:slots]          # one field: round one takes the top job, round two the spare slots
        for j in order:
            if t >= cutoff: break                                  # exit when clock_timestamp() >= v_cutoff
            if (stmt_left - t) - margin < job_seconds: continue    # deferred: the next job is tried instead
            t += job_seconds; offered += ready[j]; ready[j] = 0; picked.append(j)
        timeline.append((run, len(picked), t))
        if not picked: return None, timeline                       # nothing fits: starved for ever
    return run, timeline
print("items | jobs | job s | runs (minutes) to offer all | jobs per run")
for n in (1, 10, 50):
    for jobs in sorted({1, n}):
        for js in (2, 20):
            r, tl = runs_to_offer(n, jobs, js)
            print(f"{n:5} | {jobs:4} | {js:5} | {r if r else 'never (all deferred)':>28} | {max(x[1] for x in tl)}")
r, tl = runs_to_offer(10, 10, 55)
print("10 items in 10 jobs whose estimate is 55 s (time left 60 s, margin 10 s):", "never offered" if r is None else r)
