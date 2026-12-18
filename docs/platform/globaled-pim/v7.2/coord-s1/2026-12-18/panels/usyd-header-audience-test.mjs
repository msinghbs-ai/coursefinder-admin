import fs from 'fs';
const rows=JSON.parse(fs.readFileSync(process.argv[2]));
const flat=x=>String(x||"").replace(/\s+/g," ").trim();
function hp(lines,h){const want=flat(h); if(want.length<4)return null; for(let i=0;i<lines.length;i++)for(let w=1;w<=3&&i+w<=lines.length;w++)if(flat(lines.slice(i,i+w).join(" ")).includes(want))return h; return null;}
const CODE=/^\d{6}[0-9A-Z]$/;
function aud(r,ps){const f=r.findIndex(x=>x.split(" | ").some(c=>CODE.test(c.trim())));return r.slice(0,f<0?r.length:f).find(x=>ps.some(p=>p.test(x)))||null;}
const p1=rows["1"];
for(const q of ["2027 indicative Year 1 tuition fee ($AUD)/1.0 EFTSL","2027 indicative Year 1 tuition | fee ($AUD)/1.0 EFTSL","fee ($AUD)/1.0 EFTSL"]) console.log(JSON.stringify(q),'->',hp(p1.slice(0,13),q)!==null);
for(const p of ["2027 admission guide\\W+for international students","^for international students\\b"]) console.log(p,'->',aud(p1,[new RegExp(p,'i')]));
