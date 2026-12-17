import {test} from 'node:test'
import assert from 'node:assert/strict'
import {reviewSelection} from './review-selection.mjs'

function fixture() {
  const scope={cohort:'test',provider:'',field:'',year:2027,seq:1}
  const members=['a','b'].map(i=>({provider_id:i,code:'c'+i,match_state:'matched'}))
  const rows=members.map(m=>({...m,field:'fees',module_active_version:4}))
  const panel={scope:{...scope},snapshot:'snap',rows:rows.map(r=>({
    ...r,id:r.code,year:2027,cohort:'test',reviewable:true,guard:'clear',descendants:'clear',
    image:'i',gate:'g',dependencies:'dep',active:{version:4,digest:'v4'},
    draft:{parent:'v4',digest:'new',author:'coord',reason:'extra phrase',
      diff:[{path:'marker',before:'A',after:'B'}]},
    qualification:{state:'passed',id:'q'+r.code,review_id:r.code,reviewer:'pc',expires_ms:101,
      digest:'new',image:'i',gate:'g',dependencies:'dep'}
  }))}
  const x={scope,d:{rows,year:2027},members,panel,now:100}
  x.selected=reviewSelection(x).rows.map(r=>r.token)
  return x
}
test('explicit selection only, preserves service diff, never trusts an ID as a checkbox',()=>{
  const x=fixture(), original=structuredClone(x)
  assert.deepEqual(reviewSelection(x).reviewIds,['ca','cb'])
  assert.deepEqual(x,original)
  assert.deepEqual(reviewSelection({...x,selected:['ca']}).reviewIds,[])
  assert.deepEqual(reviewSelection(x).rows[0].diff,x.panel.rows[0].draft.diff)
  assert.deepEqual(reviewSelection({...x,selected:[]}).reviewIds,[])
})
test('redraw drops stale, expired and hidden selections',()=>{
  for(const change of [x=>x.scope.seq++,x=>x.scope.cohort='other',x=>x.now=101,
    x=>x.panel.snapshot='new',x=>x.busy=true,x=>x.error='timeout',x=>delete x.panel,
    x=>x.scope.field='intakes',x=>x.d.year++,x=>x.members=[]]) {
    const x=fixture(); change(x)
    assert.deepEqual(reviewSelection(x).reviewIds,[])
  }
})
test('failed siblings cannot join a previously selected group',()=>{
  for(const change of [p=>p.guard='held',p=>p.locked=true,p=>p.paused=true,p=>p.reviewable=false,
    p=>p.descendants='failed',p=>p.qualification.state='failed',p=>p.qualification.reviewer='coord',
    p=>p.image='other',p=>p.gate='new',p=>p.dependencies='new',p=>p.active.version++,
    p=>p.draft.parent='old',p=>p.draft.digest='other',p=>p.qualification.review_id='cb',
    p=>p.qualification=null,p=>p.draft=null,p=>p.active=null,p=>p.code='different']) {
    const x=fixture(); change(x.panel.rows[0])
    const result=reviewSelection(x)
    assert.deepEqual(result.reviewIds,['cb'])
    assert.equal(result.rows[0].token,null)
    assert.equal(result.dropped,1)
  }
})
test('duplicate, missing or unmatched scopes fail closed without affecting independent rows',()=>{
  for(const change of [x=>x.members[0].match_state='unknown',x=>x.d.rows.push(x.d.rows[0]),
    x=>x.panel.rows.push(x.panel.rows[0]),x=>x.panel.rows.shift(),x=>x.members.push(x.members[0])]) {
    const x=fixture(); change(x)
    assert.deepEqual(reviewSelection(x).reviewIds,['cb'])
  }
})
test('only current visible provider can be reselected after a filter change',()=>{
  const x=fixture()
  x.panel.scope.provider=x.scope.provider='a'
  const changed=reviewSelection(x)
  assert.deepEqual(changed.reviewIds,[])
  assert.equal(changed.rows[1].token,null)
  x.selected=[changed.rows[0].token,changed.rows[0].token]
  assert.deepEqual(reviewSelection(x).reviewIds,['ca'])
})

test('unseen changes invalidate selection even when IDs and digest strings were reused',()=>{
  const x=fixture()
  x.panel.rows[0].draft.diff[0].after='different'
  assert.deepEqual(reviewSelection(x).reviewIds,['cb'])
  x.panel.rows[0].draft.diff=[{}]
  assert.equal(reviewSelection(x).rows[0].token,null)
  assert.deepEqual(reviewSelection({...x,selected:null}).reviewIds,[])
})
