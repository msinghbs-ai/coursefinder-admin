import fs from 'node:fs/promises';
import {createRequire} from 'node:module';
import {join} from 'node:path';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
const req=createRequire(process.env.ARTIFACT_RUNTIME?join(process.env.ARTIFACT_RUNTIME,'anchor.mjs'):import.meta.url);
const {Workbook,SpreadsheetFile}=await import(pathToFileURL(req.resolve('@oai/artifact-tool')));
const {stamp,rows}=JSON.parse((await fs.readFile(process.argv[2]||'input.json','utf8')).replace(/^\uFEFF/,''));
const headers=['Institution','Type','Courses','Fee gaps','Intake gaps','English gaps','AER gaps','Description gaps','Awards active','Awards published','Fees reader','Intake reader','English reader'];
assert(rows.length>0);
assert.equal(new Set(rows.map(r=>r[0])).size,rows.length);
for(const row of rows){
  assert.equal(row.length,headers.length);
  assert(row.slice(2,10).every(n=>Number.isSafeInteger(n)&&n>=0));
  assert(row.slice(3,8).every(n=>n<=row[2]));
  assert(row[9]<=row[8]);
}
const wb=Workbook.create(),s=wb.worksheets.add('Overview'),r=addr=>s.getRange(addr);
const last=rows.length+10,cols='BCDEFGHIJKLMN';
const font=(color='#213346',bold=false,italic=false,size=10)=>({name:'Helvetica Neue',size,color,bold,italic});
const cell=(a,v)=>{r(a).values=[[v]]};
const range='B10:N'+last;
s.showGridLines=false;
r('A2:N'+last).format.verticalAlignment='center';
r('A2:N'+last).format.font=font();
r('A2:N'+last).format.rowHeight=14;
r('A2:A'+last).format.columnWidth=2.83203125;
const widths=[Math.max(48,Math.min(61,4+Math.max(...rows.map(v=>v[0].length))*0.91)),24,12,13,15,16,13,20,17,21,16,17,18];
for(let idx=0;idx<cols.length;idx++)r(cols[idx]+'2').format.columnWidth=widths[idx];
cell('B2','Australian universities and university colleges');
r('B2').format.font=font('#233B50',true,false,14);
r('B2:N2').format.borders={bottom:{style:'thin',color:'#336B87'}};
r('B2:N2').format.rowHeight=23;
cell('B3','Overview');
r('B3').format.font=font('#336B87',true);
cell('C3','StudySearch catalogue as at '+stamp);
r('C3').format.font=font('#435C70',false,true);
r('B4').format.rowHeight=6;
cell('B5','Gaps count active international courses missing each field. The 2027 checks require a positive tuition fee and a dated start. AER means academic entry requirements.');
cell('B6','Unassigned means no active mapping for that university and field. Shared rules may still apply. Award counts cover active records and the published subset.');
r('B5:N6').format.font=font('#435C70',false,true);
r('B7').format.rowHeight=6;

r('A8').format.font=font('#C6D1DA');
cell('B8','All institutions');
r('C8').formulas=[['=COUNTA(B11:B'+last+')']];
r('D8:K8').formulas=[['D','E','F','G','H','I','J','K'].map(l=>'=SUM('+l+'11:'+l+last+')')];
r('B8:K8').format.fill='#DFEAF0';
r('B8:K8').format.font=font('#233B50',true);
r('C8:K8').setNumberFormat('#,##0');
r('C8:K8').format.horizontalAlignment='right';
cell('L8','  Active provider mapping versions');
r('L8:N8').format.fill='#EAF3F6';
r('L8:N8').format.font=font('#233B50',true);
r('B9').format.rowHeight=6;
r(range).values=[headers,...rows];
const table=s.tables.add(range,true,'AUReaderOverview');
table.style='TableStyleLight1';
table.showFilterButton=true;
r('B10:N10').format.fill='#233B50';
r('B10:N10').format.font=font('#FFFFFF',true);
r('B10:N10').format.borders={insideVertical:{style:'thin',color:'#FFFFFF'}};
r('B10:N10').format.horizontalAlignment='center';
r('B11:N'+last).format.font=font();
r('D11:K'+last).setNumberFormat('#,##0');
r('D11:N'+last).format.horizontalAlignment='right';
for(let i=11;i<=last;i++){
  r('B'+i+':N'+i).format.fill=(i%2===0)?'#F2F6F8':'#FFFFFF';
  if(rows[i-11][0].length>widths[0]*1.04) {
    r('B'+i).format.wrapText=true;
    r('B'+i).format.rowHeight=Math.max(28,14*Math.ceil(rows[i-11][0].length/(widths[0]*0.88)));
  }
}
r('E11:I'+last).conditionalFormats.addCustom('AND($D11>0,E11=$D11)',{fill:'#FCE9D8',font:{bold:true,color:'#8C430C'}});
cell('H3','Amber means every course at that institution has the gap.');
r('H3').format.font=font('#8C430C',false,true);
s.freezePanes.freezeRows(10);
s.freezePanes.freezeColumns(2);
const detail = JSON.parse((await fs.readFile('details.json','utf8')).replace(/^\uFEFF/,''))
const layout={
  Fields:[63,38,17,13,13,13,29,21,32,20,28,24],
  Readers:[63,22,32,15,17,13,21,21,23,18,20,44,22,53,26,32,50,61,26,76,45],
  Definitions:[27,38,30,22,14,15,15,17,14,16,15,17,106]
}
const detailTitles={Fields:'Reader and source coverage by institution', Readers:'Active mappings and recorded qualification', Definitions:'Field definitions and totals for Australia'}
const notes={Fields:'Match the Reader key to Readers. No base means zero applicable records. Unmeasured means evidence is insufficient. Blank page counts were not tested.',Readers:'A different build needs a compatibility check. A blank tested revision does not establish failure. Unassigned modules may use shared rules.',Definitions:'Use the unit on each row. Presence measures recorded data. It does not validate the value or mean that every missing field applies.'}
for(const tab of detail.sheets){
 const sh=wb.worksheets.add(tab.name),xs=tab.rows,ws=layout[tab.name],fl=String.fromCharCode(65+tab.headers.length),end=xs.length+6
 assert.equal(tab.headers.length,ws.length)
 const rg=a=>sh.getRange(a)
 sh.showGridLines=false
 rg('A2:A'+end).format.columnWidth=2.83
 for(let i=0;i<ws.length;i++)rg(String.fromCharCode(66+i)+'2').format.columnWidth=ws[i]
 rg('B2:'+fl+end).format.font=font()
 rg('B2:'+fl+end).format.verticalAlignment='center'
 rg('B2').values=[[detailTitles[tab.name]]];rg('B2').format.font=font('#233B50',true,false,14)
 rg('B2:'+fl+'2').format.borders={bottom:{style:'thin',color:'#336B87'}}
 rg('B2').format.rowHeight=23
 rg('B3').values=[[tab.name]];rg('B3').format.font=font('#336B87',true)
 rg('B5').values=[[notes[tab.name]]];rg('B5').format.font=font('#435C70',false,true)
 rg('B4').format.rowHeight=6
 const range='B6:'+fl+end
 rg(range).values=[tab.headers,...xs]
 const t=sh.tables.add(range,true,'AU'+tab.name)
 t.style='TableStyleLight1';t.showFilterButton=true
 rg('B6:'+fl+'6').format.fill='#233B50';rg('B6:'+fl+'6').format.font=font('#FFFFFF',true)
 rg('B6').format.rowHeight=21
 rg('B7:'+fl+end).format.rowHeight=14
 if(tab.name==='Fields')rg('I7:I'+end).format.horizontalAlignment='center'
 if(tab.name==='Fields'){
   rg('E7:G'+end).setNumberFormat('#,##0')
   rg('D7:D'+end).conditionalFormats.addCustom('$D7="Missing"',{fill:'#FCE9D8',font:{bold:true,color:'#8C430C'}})
   rg('D7:D'+end).conditionalFormats.addCustom('$D7="Present"',{fill:'#E1F1EA',font:{color:'#12503F'}})
 }
 if(tab.name==='Definitions')rg('F7:M'+end).setNumberFormat('#,##0')
 for(let i=0;i<xs.length;i++){
    let lines=1
    xs[i].forEach((v,j)=>{if(typeof v==='string' && v.length>ws[j]*0.99) {
      rg(String.fromCharCode(66+j)+(i+7)).format.wrapText=true
      lines=Math.max(lines,Math.ceil(v.length/(ws[j]*0.82)))
    }})
    if(lines>1)rg('B'+(i+7)).format.rowHeight=15*lines
 }
 sh.freezePanes.freezeRows(6);sh.freezePanes.freezeColumns(3)
}
wb.recalculate();
const sums=rows[0].slice(2,10).map((n,i)=>rows.reduce((acc,r)=>acc+r[i+2],0));
assert.deepEqual(r('D8:K8').values[0],sums);
assert.equal(r('C8').values[0][0],rows.length);
console.log('totals',sums);
console.log((await wb.inspect({kind:'table',range:'Overview!B8:N13',include:'values,formulas',tableMaxRows:6,tableMaxCols:13,maxChars:1500})).ndjson);
console.log((await wb.inspect({kind:'match',searchTerm:'#REF!|#DIV/0!|#VALUE!|#NAME\\?|#N/A|#NUM!|#NULL!|#SPILL!',options:{useRegex:true,maxResults:20},maxChars:500})).ndjson);
for(const tab of detail.sheets){
 const pre=await wb.render({sheetName:tab.name,range:'A1:J13',scale:1,format:'png'})
 await fs.writeFile(tab.name+'.png',new Uint8Array(await pre.arrayBuffer()))
}
const preview=await wb.render({sheetName:'Overview',range:'A1:N18',scale:1,format:'png'});
await fs.writeFile('overview.png',new Uint8Array(await preview.arrayBuffer()));
const tall=rows.findIndex(r=>r[0].length>100)+11;
if(tall>=11){
 const p=await wb.render({sheetName:'Overview',range:'A'+(tall-2)+':F'+Math.min(tall+2,last),scale:1,format:'png'});
 await fs.writeFile('long-row.png',new Uint8Array(await p.arrayBuffer()));
}
const output=await SpreadsheetFile.exportXlsx(wb);
await output.save('AU-Overview.xlsx');

