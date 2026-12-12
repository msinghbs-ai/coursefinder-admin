"""Offline acceptance fixture for S1-Build. Python 3.11+. No network or production connection.
SQLite holds rehearsal receipts ONLY, never production tables or catalogue values.
Run next to firecrawl.csv. These are scheduling tests, not a reader, extractor or validator.
"""
import csv, hashlib, json, sqlite3, tempfile
from pathlib import Path
from collections import defaultdict
from threading import Barrier
from concurrent.futures import ThreadPoolExecutor

if not __debug__:
    raise RuntimeError('Run without Python optimisation so the checks execute.')
with Path(__file__).with_name('firecrawl.csv').open(encoding='utf-8',newline='') as f:
    rows=list(csv.DictReader(f))
assert len(rows)==len({r['course_id'] for r in rows})==243
valid=[r for r in rows if not r['vet_failure'] and r['code_kind']=='cricos']
assert len(valid)==223
def signature(r,build='fixture-v1',year=2027,context='fixture-context-v1'):
    # Fixed placeholders for this exercise. Live work MUST use the effective requested manifest.
    a=[r[k] for k in ('pid','source_url','content_hash','reader_build','text_version','rule_md5','view_check_version')]
    assert all(a)
    a+=['aer-section-v1','international-request',build,year,context]
    return hashlib.sha256(json.dumps(a,separators=(',',':')).encode()).hexdigest()
def group(items):
    g=defaultdict(list)
    for r in items:
        g[signature(r)].append(r)
    return g
assert len(group(rows))==207
groups=group(valid)
assert len(groups)==193
def order(g):
    by=defaultdict(list)
    for k,items in g.items():
        by[items[0]['pid']].append(k)
    # Frozen provider round, immutable for the run. Changes enter a separate delta pass.
    return sorted((i,p,k) for p,ks in by.items() for i,k in enumerate(sorted(ks)))
plan=order(groups)
assert len({p for i,p,k in plan[:len({r['pid'] for r in valid})]})==len({r['pid'] for r in valid})
def connect(path):
    return sqlite3.connect(path,timeout=3,isolation_level='IMMEDIATE')
def initialise(c):
    c.executescript("""
    create table tasks(slot integer primary key, k text unique, phase text, token integer default 0, until_tick integer default 0);
    create table receipt(k text primary key, token integer, status text);
    create table target(k text, cid text, ev text, primary key(k,cid,ev));
    create table seen(k text,cid text,ev text,primary key(k,cid,ev));
    create table cursor_state(last_slot integer);
    insert into cursor_state values(-1);
    """)
    with c:
        c.executemany("insert into tasks(slot,k,phase) values(?,?,'ready')",enumerate(x[2] for x in plan))
        c.executemany("insert into target values(?,?,?)",((k,r['course_id'],r['evidence_id']) for k,rs in groups.items() for r in rs))
def one(c,q,*params):
    return c.execute(q,params).fetchone()[0]
def advance(c):
    # The durable prefix stops at holes. Other slots may finish out of order.
    c.execute("""update cursor_state set last_slot=coalesce(
       (select min(slot)-1 from tasks where phase not in ('read','parked')),
       (select max(slot) from tasks))""")
def claim(c,t,n):
    with c:
        c.execute('begin immediate')
        hits=c.execute("""select slot,k,token+1 from tasks
          where slot>(select last_slot from cursor_state)
          and (phase='ready' or (phase in ('leased','backoff') and until_tick<=?))
          order by slot limit ?""",(t,n)).fetchall()
        c.executemany("update tasks set phase='leased',token=?,until_tick=? where slot=?",[(v,t+5,i) for i,k,v in hits])
        return hits
def commit(c,job,t,status='read',crash=False):
    i,k,v=job
    with c:
        n=c.execute("""update tasks set phase=?,until_tick=? where slot=? and k=? and token=?
                       and phase='leased' and until_tick>?""",(status,t+3,i,k,v,t)).rowcount
        if n!=1: return False
        if status=='backoff': return True
        c.execute("insert into receipt values(?,?,?)",(k,v,status))
        if crash: raise InterruptedError('rehearsal rollback after result, before fan-out')
        if status=='read':
            c.execute('insert into seen select * from target where k=?',(k,))
        advance(c)
        return True
def drain(c,t):
    while batch:=claim(c,t,15):
        for job in batch: assert commit(c,job,t)
def finished(c):
    assert one(c,'select last_slot from cursor_state')==len(groups)-1
    assert one(c,'select count(*) from receipt')==len(groups)
    assert not claim(c,1000,15)
with tempfile.TemporaryDirectory() as td:
    path=Path(td)/'receipts.db'
    a=connect(path)
    initialise(a)
    gate=Barrier(2)
    def compete(worker):
        conn=connect(path)
        try:
            gate.wait(timeout=5)
            return claim(conn,0,15)
        finally:
            conn.close()
    with ThreadPoolExecutor(max_workers=2) as pool:
        first,second=sorted(pool.map(compete,[1,2]),key=lambda batch:batch[0][0])
    b=connect(path)
    assert len(set(first+second))==30 and len({x[1] for x in first+second})==30
    for job in first[1:]+second: assert commit(b,job,1)
    try: commit(a,first[0],1,crash=True)
    except InterruptedError: pass
    else: raise AssertionError('did not interrupt')
    assert one(a,'select count(*) from receipt')==29 and one(a,'select last_slot from cursor_state')==-1
    a.close()
    b.close()
    a=connect(path)
    drain(a,2)
    assert one(a,'select count(*) from receipt')==192
    assert one(a,'select last_slot from cursor_state')==-1
    assert not commit(a,first[0],5)
    winner,=claim(a,6,15)
    assert winner[0]==0 and winner[2]>first[0][2] and not commit(a,first[0],6)
    assert commit(a,winner,6) and not commit(a,winner,6)
    finished(a)
    assert one(a,'select count(*) from seen')==223
    assert not a.execute('select * from target except select * from seen').fetchall()
    assert not a.execute('select * from seen except select * from target').fetchall()
    settled={k for k, in a.execute("select k from receipt where status='read'")}
    assert not set(group(valid))-settled
    sample=valid[0]
    new_link=dict(sample,evidence_id='another-id',course_id='new-target')
    assert signature(new_link) in settled
    assert not one(a,'select count(*) from seen where cid=?',new_link['course_id'])
    assert len(group(valid+[new_link]))==len(settled)
    # A prior source receipt must not be interpreted as admission of a newly linked course.
    for mutation in (dict(content_hash='new-sha'),dict(source_url=sample['source_url']+'#other-view'),dict(rule_md5='new-rule')):
        assert len(set(group([dict(sample,**mutation)]+valid[1:]))-settled)==1
    assert signature(sample,build='new') not in settled and signature(sample,year=2028) not in settled
    assert signature(sample,context='changed') not in settled
    a.close()
    print('PASS 243 links / 207 source keys. 20 failed vet. 223 candidates / 193 read keys / 223 targets.')
    print('PASS 2 competing connections, disjoint claim batches. 29 receipts survived rollback. 192 completed before recovery.')
    print('PASS 1 reclaimed, stale and duplicate finishes refused. Unchanged replay 0. Single hash mutation 1.')
    # Separate failure drill. The parked key has a reason receipt and no successful targets.
    a=connect(':memory:')
    initialise(a)
    broken,=claim(a,0,1)
    assert commit(a,broken,0,'backoff')
    drain(a,1)
    assert one(a,'select count(*) from receipt')==192 and not claim(a,2,1)
    retry,=claim(a,3,1)
    assert retry[0]==broken[0] and commit(a,retry,3,'parked')
    finished(a)
    assert one(a,"select count(*) from receipt where status='read'")==192
    assert not one(a,'select count(*) from seen where k=?',broken[1])
    print('PASS bounded failure drill: 192 other keys read, 1 parked, zero claims on unchanged replay.')
    # A lower-sorting insertion must be discovered by a delta traversal, even after the frozen pass ends.
    changed=dict(sample,source_url='https://example.invalid/earlier',content_hash='changed')
    assert len(set(group([changed]+valid))-settled)==1
    print('PASS changed contract detection and separate new target with reusable source receipt.')
    a.close()
