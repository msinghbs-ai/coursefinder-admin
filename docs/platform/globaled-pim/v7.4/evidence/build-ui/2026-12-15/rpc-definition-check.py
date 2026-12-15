# Which database functions do the three screens call that have no definition checked in? Static, read only. Usage: python3 -I rpc-definition-check.py <Pilot clone>
import re,sys,glob,os
R=sys.argv[1]; sql=''
for f in glob.glob(R+'/supabase/migrations/*.sql')+glob.glob(R+'/supabase/live-capture/**/*.sql',recursive=True): sql+=open(f,encoding='utf8').read()
defs=set(re.findall(r'function\s+"?public"?\."?([a-z0-9_]+)"?\s*\(',sql,re.I))
for app in ('portal/src','admin/src','src'):
    calls={}
    for f in glob.glob(f'{R}/{app}/**/*.js*',recursive=True):
        s=open(f,encoding='utf8').read()
        names=set(re.findall(r"(?:rpc|useRpc|rpcTimed|rpcAbortable|usePagedList)\(\s*'([a-z][a-z0-9_]+)'",s))|set(re.findall(r"'((?:admin|portal|layer4)_[a-z0-9_]+_v\d+)'",s))
        if app=='src': names={n for n in names if re.search(r"supabase\.rpc\(\s*'"+n+"'",s)}|{n for n in names if re.search(r'_v\d+$',n)}  # other names are action words, not functions
        for n in names: calls.setdefault(n,set()).add(os.path.relpath(f,R))
    miss=sorted(n for n in calls if n not in defs)
    print(f'{app}: {len(calls)} functions named, {len(miss)} with no checked-in definition')
    for n in miss: print('   ',n,'<-',', '.join(sorted(calls[n]))[:170])
