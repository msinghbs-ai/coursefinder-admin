import subprocess, json
P=["psql","-h","/tmp/pgf","-p","55432","-U","pgf","-d","postgres","-Atq","-F","|"]
def q(sql): return subprocess.run(P+["-c",sql],capture_output=True,text=True,check=True).stdout.strip().splitlines()
cohort_until="2026-12-14 09:13:00+11"   # the moment the operator first opened the list
cohort=set(r.split('|')[0] for r in q(f"select trace from fast where at <= '{cohort_until}' and at >= timestamptz '{cohort_until}' - interval '7 days' union all select 'bk:'||id from bulk where at <= '{cohort_until}' and at >= timestamptz '{cohort_until}' - interval '7 days'".replace("select trace from fast","select 'ar:'||id from fast")))
print("fixed cohort size:", len(cohort))
def walk(label, clocks, arrivals=None):
    seen=[]; totals=[]
    for i,now in enumerate(clocks):
        if arrivals and i in arrivals:
            q(arrivals[i])
        rows=[r.split('|') for r in q(f"select * from list_page('{now}', {i*50}, 50, 'sort')")]
        seen+= [r[0] for r in rows]; totals.append(int(rows[0][2]) if rows else 0)
    s=set(seen)
    print(f"{label}: pages={len(clocks)} rows_returned={len(seen)} distinct={len(s)} duplicates={len(seen)-len(s)} "
          f"missing_from_cohort={len(cohort-s)} outside_cohort={len(s-cohort)} totals_per_page={totals}")
    return s
# A. same clock, nothing arriving: only tie order can differ
walk("A frozen clock, no arrivals", [cohort_until]*5)
# B. live behaviour: each page recomputes now(); a new statement writes 25 items between page 1 and page 2, another 25 before page 3
arr={1:"insert into fast select g, timestamptz '2026-12-14 09:14:00+11', 'intakes' from generate_series(1001,1025) g",
     2:"insert into fast select g, timestamptz '2026-12-14 09:15:00+11', 'intakes' from generate_series(1026,1050) g"}
walk("B moving now(), arrivals between pages", ["2026-12-14 09:13:00+11","2026-12-14 09:14:30+11","2026-12-14 09:15:30+11","2026-12-14 09:16:00+11","2026-12-14 09:16:30+11"], arr)
# C. tie order: the same page boundary under two plans (sort vs index scan) returns different members of a 60-row tie
q("create index if not exists fast_at on fast(at desc)")
a=set(q("set enable_indexscan=off; set enable_bitmapscan=off; select 'ar:'||id from fast where at=timestamptz '2026-12-14 08:12:00+11' order by at desc limit 25"))
b=set(q("set enable_seqscan=off; set enable_sort=off; select 'ar:'||id from (select * from fast order by at desc) x where at=timestamptz '2026-12-14 08:12:00+11' limit 25"))
print("C same 25-row page of one 60-row tie, two plans: overlap", len(a & b), "of 25")
# D. the proposed fix: frozen until + (at desc, trace desc) keyset cursor + whole-cohort count
seen=[]; cur=None
q("delete from fast where id > 1000")
while True:
    cond = "" if cur is None else f"and (at, trace) < (timestamptz '{cur[1]}', '{cur[0]}')"
    rows=[r.split('|') for r in q(f"""select trace, at from (select 'ar:'||id trace, at from fast union all select 'bk:'||id, at from bulk) a
        where at <= '{cohort_until}' and at >= timestamptz '{cohort_until}' - interval '7 days' {cond} order by at desc, trace desc limit 50""")]
    if not rows: break
    seen += [r[0] for r in rows]; cur=rows[-1]
    q(f"insert into fast select g, timestamptz '2026-12-14 09:20:00+11', 'intakes' from generate_series({1100+len(seen)},{1110+len(seen)}) g on conflict do nothing")
print(f"D frozen until + (at, trace) cursor, arrivals between pages: rows={len(seen)} distinct={len(set(seen))} missing={len(cohort-set(seen))} outside={len(set(seen)-cohort)}")
