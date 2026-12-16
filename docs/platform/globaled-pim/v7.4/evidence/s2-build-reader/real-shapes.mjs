// S2-Build-Reader, 16 Dec 2026. Run: node real-shapes.mjs <Pilot checkout with part 1f>. Made-up words and amounts; no stored page is copied.
// The three real layouts S1-Build measured (FE2, FE3), rebuilt with made-up words and amounts: what the reader says, and why
const W=process.argv[2], {read,Y}=await import(W+'/tests/fixtures/s1966/qa-cases.mjs')
const A='International students', V=`Tuition fee ${Y}: A$9,000 per year`
const far=n=>Array.from({length:n},(_,i)=>`<p>Course detail number ${i+1}</p>`).join('')
const P=[['label as a plain line directly above (Macquarie)',`<h2>Tuition fee</h2><div><p>${A}</p><p>${V}</p></div>`],
['the same, as a real heading',`<h2>Tuition fee</h2><h3>${A}</h3><p>${V}</p>`],
['the same as a heading, with ordinary text below',`<h2>Tuition fee</h2><h3>${A}</h3><p>${V}</p><p>Fees are reviewed each year and may increase.</p>`],
['the same as a heading, with a link below',`<h2>Tuition fee</h2><h3>${A}</h3><p>${V}</p><p><a href="/fees">How to pay</a></p>`],
['label 27 lines above (Sydney)',`<p>${A}, ${Y} entry</p>${far(26)}<p>${V}</p>`],
['audience and year on the amount line',`<h2>Fees and costs</h2><p>${A} ${V}</p>`]]
for(const [n,b] of P){const c=read(b).find(x=>x.field==='fees'); console.log((c?.proof.direct?'direct     ':c?.disposition==='candidate'?'report only':'held       '),n,'|',c?.proof.audience,c?.proof.role,'|',[...(c?.holds??[]),...(c?.proof.words??[])].slice(0,9).join(' '))}
