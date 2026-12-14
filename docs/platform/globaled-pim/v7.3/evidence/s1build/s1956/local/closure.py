import re, subprocess, json, sys
def q(sql):
    return subprocess.run(['psql','-h','/tmp','-p','55432','-U','pgf','-d','canon','-Atq','-F','\t','-c',sql],capture_output=True,text=True).stdout
funcs={}
for line in q("select n.nspname||'.'||p.proname, replace(replace(p.prosrc,E'\\t',' '),E'\\n',' ') from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname in ('security','pipeline','catalogue','public','api','ranking','scholarship','search','publishing','workflow','pim','destination','integration','ref')").splitlines():
    k,_,src=line.partition('\t'); funcs.setdefault(k,'')
    funcs[k]+=' '+src
tables=set(q("select n.nspname||'.'||c.relname from pg_class c join pg_namespace n on n.oid=c.relnamespace where c.relkind in ('r','p','v','m') and n.nspname not in ('pg_catalog','information_schema')").split())
# triggers: table -> trigger function
trig={}
for line in q("select tn.nspname||'.'||t.relname, fn.nspname||'.'||f.proname from pg_trigger g join pg_class t on t.oid=g.tgrelid join pg_namespace tn on tn.oid=t.relnamespace join pg_proc f on f.oid=g.tgfoid join pg_namespace fn on fn.oid=f.pronamespace where not g.tgisinternal").splitlines():
    a,b=line.split('\t'); trig.setdefault(a,set()).add(b)
ref=re.compile(r'\b([a-z_]+)\.([a-z0-9_]+)\b')
seen=set(); todo=list(sys.argv[1:]); used=set()
while todo:
    f=todo.pop()
    if f in seen or f not in funcs: continue
    seen.add(f)
    for s,n in ref.findall(funcs[f]):
        k=f'{s}.{n}'
        if k in funcs and k not in seen: todo.append(k)
        if k in tables:
            if k not in used:
                used.add(k)
                for tf in trig.get(k,()): todo.append(tf)
json.dump({'functions':sorted(seen),'tables':sorted(used)},open('closure.json','w'),indent=0)
print(len(seen),'functions',len(used),'tables')
