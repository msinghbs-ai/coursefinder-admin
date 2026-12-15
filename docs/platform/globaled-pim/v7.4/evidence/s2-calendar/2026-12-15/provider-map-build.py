import csv,glob,collections,re,sys
D='docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15'
A='docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Calendar.csv'
disp=list(csv.DictReader(open(A,encoding='utf-8-sig')))
uni={r['CRICOS course code']:(r['Provider code'],r['University']) for r in disp}
fam_rules=[('in_flow',r'VIEW_OK|ADMITTED'),('identity',r'SHARED_PAGE|IDENTITY'),
 ('binding',r'VARIANT|EDITION|HANDBOOK|BINDING|UNIT_PAGE|DOCUMENT|DOUBLE_DEGREE|OLD_DOMAIN'),
 ('view',r'VIEW|CAPTURE|READ_NOT_INTERNATIONAL|INTL_MARKER'),
 ('not_read',r'NO_READ|NOT_READ'),('year',r'YEAR|READ_INTL_NO_MATCH'),
 ('calendar',r'RULE_B|CALENDAR|RESEARCH|NO_INTAKE_MODULE'),('reader',r'READER|NO_MATCH|QUOTE|PATTERN'),('absent',r'ABSENT|NOT_OFFERED')]
def fam(t):
  for f,rx in fam_rules:
    if re.search(rx,t or ''): return f
  return 'other'
seen={}
for p in sorted(glob.glob(D+'/S2-CALENDAR-BATCH*.csv')):
  for r in csv.DictReader(open(p)):
    c=r['cricos']
    if c not in seen: seen[c]=fam(r.get('first_failed_transition') or '')
for r in disp:
  c=r['CRICOS course code']
  if r['University'].startswith('James Cook') and c not in seen: seen[c]='calendar'
tab=collections.defaultdict(collections.Counter)
for c,f in seen.items(): tab[uni.get(c,('(routed)','ECU routed keys'))][f]+=1
fams=['binding','identity','view','not_read','year','calendar','reader','absent','in_flow','other']
rows=sorted(tab.items(),key=lambda x:-sum(x[1].values()))
with open(D+'/S2-CALENDAR-PROVIDER-MAP-counts.csv','w',newline='') as fh:
  w=csv.writer(fh); w.writerow(['provider_code','university','keys']+fams)
  for (pc,u),c in rows: w.writerow([pc,u,sum(c.values())]+[c[f] for f in fams])
tot=collections.Counter()
for _,c in rows: tot.update(c)
print(len(seen),sum(1 for c in seen if c in uni),dict(tot))
