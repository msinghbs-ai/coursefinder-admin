"""Validate a generated AU workbook against its source rows and restore frozen panes.
Run after AU-workbook.mjs in a fresh export folder. Requires Python 3 and lxml.
"""
from pathlib import Path
from lxml import etree as et
from zipfile import ZipFile, ZIP_DEFLATED
import json

book = Path('AU-Overview.xlsx')
src = json.loads(Path('input.json').read_text(encoding='utf-8-sig'))['rows']
detail = json.loads(Path('details.json').read_text(encoding='utf-8-sig'))['sheets']
ns = '{http://schemas.openxmlformats.org/spreadsheetml/2006/main}'
with ZipFile(book) as archive:
    assert archive.testzip() is None
    xml = {k:archive.read(k) for k in archive.namelist()}
strings = [''.join(n.itertext()) for n in et.fromstring(xml['xl/sharedStrings.xml'])]
def value(cell):
    tag = cell.get('t','n')
    assert tag != 'e', cell.get('r')
    raw = cell.findtext(ns+'v')
    if tag == 'inlineStr':
        return ''.join(cell.find(ns+'is').itertext())
    if raw is None:
        return ''
    if tag == 's':
        return strings[int(raw)]
    if tag == 'n' and raw:
        return float(raw)
    return raw
w = et.fromstring(xml['xl/workbook.xml'])
assert [i.get('name') for i in w.find(ns+'sheets')]==['Overview']+[t['name'] for t in detail]
for i, rows in enumerate([src]+[tab['rows'] for tab in detail],1):
    path='xl/worksheets/sheet%d.xml'%i
    root=et.fromstring(xml[path])
    data={c.get('r'):value(c) for c in root.iter(ns+'c')}
    x,y=(2,10) if i==1 else (3,6)
    sv=root.find(ns+'sheetViews/'+ns+'sheetView')
    if i==1:
        assert data['C8']==len(rows)
        for j,k in enumerate('DEFGHIJK',2):
            assert data[k+'8']==sum(r[j] for r in rows)
        assert root.find(ns+'conditionalFormatting') is not None
    else:
        for j,k in enumerate(detail[i-2]['headers']):
            assert data[chr(66+j)+str(y)]==k
    for n,row in enumerate(rows,y+1):
        for j,v in enumerate(row):
            ref=chr(66+j)+str(n)
            assert data.get(ref,'')==v,(i,ref,v,data.get(ref))
    tbl=et.fromstring(next(v for k,v in xml.items() if k.endswith('tables/table%d.xml'%i)))
    assert tbl.find(ns+'autoFilter').get('ref')=='B%d:%s%d'%(y,chr(65+len(rows[0])),y+len(rows))
    for name in ('pane','selection'):
        for child in sv.findall(ns+name):
            sv.remove(child)
    first=chr(65+x)+str(y+1)
    sv.insert(0,et.Element(ns+'pane',xSplit=str(x),ySplit=str(y),topLeftCell=first,activePane='bottomRight',state='frozen'))
    for pane,ref in [('topRight',chr(65+x)+'1'),('bottomLeft','A'+str(y+1)),('bottomRight',first)]:
        sv.append(et.Element(ns+'selection',pane=pane,activeCell=ref,sqref=ref))
    xml[path]=et.tostring(root,encoding='UTF-8',xml_declaration=True,standalone=True)
    print('Checked sheet',i,len(rows),'rows',first)
temp=book.with_suffix('.tmp')
with ZipFile(temp,'w',ZIP_DEFLATED) as z:
    for name,body in xml.items():
        z.writestr(name,body)
with ZipFile(temp) as z:
    assert z.testzip() is None
    for i in range(1,5):
        assert et.fromstring(z.read('xl/worksheets/sheet%d.xml'%i)).find(ns+'sheetViews/'+ns+'sheetView/'+ns+'pane').get('state')=='frozen'
temp.replace(book)
