"""Generate Mockup v3 boards for the StudySearch Portal (SS-Portal-UX-Search, 30 Nov 2026).

Writes each board twice:
  <root>/project/<Name>.dc.html   the Design canvas artboard (static markup, DC skeleton)
  <prev>/<Name>.html              a local preview for screenshots (logo swapped to a local file)
Sample data only. Provider names are fictional so no real institution is shown with an invented value.
"""
import json, os, sys, html, re

ROOT, PREV, LOGO_LOCAL = sys.argv[1], sys.argv[2], sys.argv[3]
LOGO_BLOB = "/_blob/a8cf025ca6e20a4295f5cd3323d5562f"   # the Study Square logo already uploaded to this canvas (v2)
os.makedirs(os.path.join(ROOT, "project"), exist_ok=True)
os.makedirs(PREV, exist_ok=True)
E = html.escape

CSS = r"""
body{margin:0;font-family:Inter,system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;color:#1f1b1c;background:#f7f5f5;-webkit-font-smoothing:antialiased}
*{box-sizing:border-box}
button,input,select,textarea{font-family:inherit}
a{color:#9b1827;font-weight:600}a:hover{color:#6e0f1b}
.app{display:flex;min-height:100%;background:#f7f5f5}
.side{flex:0 0 248px;background:#2b2627;padding:20px 16px;display:flex;flex-direction:column;gap:22px}
.brandbox{background:#fff;border-radius:12px;padding:10px 12px;border-top:4px solid #CC2034}
.brandbox img{display:block;width:100%;height:auto;max-height:54px;object-fit:contain}
.brandsub{color:#e8e2e3;font-size:13px;font-weight:600;margin-top:10px;padding:0 4px}
.nav{display:flex;flex-direction:column;gap:4px}
.nav a{display:flex;align-items:center;gap:12px;min-height:44px;padding:10px 14px;border-radius:10px;color:#e8e2e3;text-decoration:none;font-size:15px;font-weight:500}
.nav a[aria-current="page"]{background:#443d3e;color:#fff;font-weight:600}
.nav .badge{margin-left:auto;background:#CC2034;color:#fff;border-radius:999px;font-size:12px;font-weight:700;padding:1px 8px}
.main{flex:1;min-width:0;display:flex;flex-direction:column}
.top{display:flex;flex-wrap:wrap;align-items:center;gap:12px 16px;padding:14px 32px;background:#fff;border-bottom:1px solid #e6e2e3}
.branch{display:inline-flex;align-items:center;gap:8px;min-height:44px;padding:0 14px;border:1.5px solid #d9d3d4;border-radius:10px;background:#fff;font-size:14px;font-weight:600;color:#2b2627}
.branch small{font-weight:500;color:#5f595a}
.clock{font-size:13.5px;color:#4a4546}
.clock b{color:#2b2627}
.spacer{flex:1}
.who{display:inline-flex;align-items:center;gap:8px;font-size:14px;font-weight:600}
.role{background:#fbe9ec;color:#9b1827;border-radius:999px;padding:3px 10px;font-size:12px;font-weight:700}
.content{padding:24px 32px 40px;display:flex;flex-direction:column;gap:18px;max-width:1360px;width:100%}
.sample{align-self:flex-start;background:#fff4e0;color:#7a4b00;border:1px solid #f0d49a;border-radius:8px;padding:4px 10px;font-size:12.5px;font-weight:600}
h1{margin:0;font-size:26px;line-height:32px;color:#2b2627}
h2{margin:0;font-size:19px;line-height:26px;color:#2b2627}
h3{margin:0;font-size:16.5px;line-height:22px;color:#1f1b1c}
.muted{color:#5f595a}.small{font-size:13px}
.hero{background:#fff;border:1px solid #e6e2e3;border-radius:16px;padding:18px 20px;display:flex;flex-direction:column;gap:12px}
.searchrow{display:flex;gap:10px;flex-wrap:wrap}
.q{flex:1;min-width:240px;height:50px;border:1.5px solid #cfc8c9;border-radius:12px;padding:0 16px;font-size:16px;color:#1f1b1c;background:#fff}
.btn{display:inline-flex;align-items:center;justify-content:center;gap:8px;min-height:44px;padding:0 16px;border-radius:10px;border:1.5px solid #cfc8c9;background:#fff;color:#1f1b1c;font-size:14px;font-weight:600;cursor:pointer;text-decoration:none}
.btn.primary{background:#CC2034;border-color:#CC2034;color:#fff}
.btn.dark{background:#484445;border-color:#484445;color:#fff}
.btn.sm{min-height:36px;padding:0 12px;font-size:13px;border-radius:9px}
.btn.ghost{border-color:transparent;background:transparent;color:#9b1827}
.chips{display:flex;flex-wrap:wrap;gap:8px;align-items:center}
.chipk{font-size:12.5px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#5f595a;margin-right:4px}
.chip{display:inline-flex;align-items:center;gap:6px;min-height:36px;padding:0 6px 0 12px;border-radius:999px;background:#f1eeee;border:1.5px solid #ddd6d7;font-size:13.5px;font-weight:600;color:#2b2627}
.chip.fix{background:#eef6ff;border-color:#b9d4f3}
.chip.rank{background:#fff;border-style:dashed;color:#5f595a;font-weight:500}
.chip.ask{background:#fff4e0;border-color:#f0c36a}
.chip .x{display:inline-flex;align-items:center;justify-content:center;width:28px;height:28px;border-radius:999px;border:0;background:transparent;color:#4a4546;font-size:16px;cursor:pointer}
.chip .from{font-weight:500;color:#2f5f93}
.undo{border:0;background:none;color:#2f5f93;font-weight:700;font-size:12.5px;text-decoration:underline;cursor:pointer;padding:0 6px}
.strip{display:flex;flex-wrap:wrap;align-items:center;gap:10px 14px;background:#fff;border:1px solid #e6e2e3;border-left:4px solid #484445;border-radius:12px;padding:10px 14px;font-size:14px}
.strip b{color:#2b2627}
.strip .pc{background:#f1eeee;border-radius:999px;padding:3px 10px;font-size:13px;font-weight:600}
.statement{display:flex;flex-wrap:wrap;align-items:center;gap:12px;justify-content:space-between}
.statement p{margin:0;font-size:17px;font-weight:600;color:#1f1b1c}
.sort{display:inline-flex;align-items:center;gap:8px;font-size:13.5px;font-weight:600}
.sort select{height:40px;border:1.5px solid #cfc8c9;border-radius:9px;padding:0 10px;font-size:14px;background:#fff}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(400px,1fr));gap:14px}
.card{background:#fff;border:1px solid #e6e2e3;border-radius:16px;padding:16px;display:flex;flex-direction:column;gap:10px}
.card.alt{background:#fffdf9;border-color:#ecd9b6;border-style:dashed}
.chead{display:flex;gap:12px;align-items:flex-start}
.tile{flex:0 0 40px;width:40px;height:40px;border-radius:10px;display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;font-size:13px}
.reg{display:inline-block;margin-left:6px;background:#f1eeee;border-radius:6px;padding:1px 7px;font-size:11.5px;font-weight:700;color:#4a4546;vertical-align:middle}
.prov{margin:2px 0 0;font-size:13.5px;color:#5f595a}
.tags{display:flex;flex-wrap:wrap;gap:6px}
.tag{display:inline-flex;align-items:center;padding:4px 10px;border-radius:999px;background:#f1eeee;font-size:12.5px;font-weight:600;color:#3b3637}
.tag.blue{background:#eaf1fb;color:#1d4f86}
.fee{margin:0;font-size:15px}.fee b{font-size:16px}
.meets{display:flex;flex-wrap:wrap;gap:6px 12px;font-size:12.5px;color:#1f6b3b;font-weight:600;margin:0;padding:0;list-style:none}
.meets li::before{content:"\2713  "}
.unmet{margin:0;padding:8px 10px;border-radius:10px;background:#fdecee;color:#8f1424;font-size:13px;font-weight:600;list-style:none;display:flex;flex-direction:column;gap:4px}
.unmet li::before{content:"Does not meet: ";font-weight:700}
.acts{display:flex;flex-wrap:wrap;gap:8px;align-items:center}
.report{display:inline-flex;align-items:center;gap:6px;min-height:36px;padding:0 10px;border-radius:9px;border:1.5px solid transparent;background:transparent;color:#5f595a;font-size:13px;font-weight:600;cursor:pointer}
.altbox{background:#fff;border:1.5px solid #ecd9b6;border-radius:16px;padding:6px 16px}
.altbox>summary{list-style:none;cursor:pointer;min-height:56px;display:flex;align-items:center;gap:12px;flex-wrap:wrap;font-size:15.5px;font-weight:700;color:#6b4300}
.altbox>summary::-webkit-details-marker{display:none}
.altbox[open]>summary{border-bottom:1px solid #f2e4c9;margin-bottom:12px}
.agroup{display:flex;flex-direction:column;gap:10px;margin-bottom:16px}
.agroup h3{font-size:14.5px;color:#6b4300}
.notice{background:#fff;border:1px solid #e6e2e3;border-left:4px solid #CC2034;border-radius:12px;padding:14px 16px;display:flex;flex-direction:column;gap:10px}
.notice p{margin:0}
.ann{outline:0}
.k{font-size:12px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#5f595a}
.field{display:flex;flex-direction:column;gap:6px}
.field label,.field .lab{font-size:13.5px;font-weight:600;color:#2b2627}
.inp{height:46px;border:1.5px solid #cfc8c9;border-radius:10px;padding:0 12px;font-size:15px;background:#fff;color:#1f1b1c;width:100%}
textarea.inp{height:auto;min-height:92px;padding:10px 12px;line-height:21px}
.choice{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:10px}
.opt{display:flex;gap:10px;align-items:flex-start;min-height:56px;padding:10px 12px;border:1.5px solid #ddd6d7;border-radius:12px;background:#fff;font-size:14px;text-align:left}
.opt.on{border-color:#CC2034;background:#fff7f8}
.opt b{display:block;font-size:14.5px}
.opt span{color:#5f595a;font-size:13px}
.qs{display:flex;flex-wrap:wrap;gap:8px}
.qbtn{min-height:44px;padding:0 14px;border-radius:999px;border:1.5px solid #cfc8c9;background:#fff;font-size:14px;font-weight:600}
.qbtn.on{background:#484445;border-color:#484445;color:#fff}
.dim{position:absolute;inset:0;background:rgba(31,27,28,.42)}
.drawer{position:absolute;top:0;right:0;bottom:0;width:480px;background:#fff;box-shadow:-12px 0 32px rgba(0,0,0,.18);display:flex;flex-direction:column}
.drawer .dh{display:flex;align-items:center;gap:10px;padding:16px 20px;border-bottom:1px solid #e6e2e3}
.drawer .db{padding:16px 20px;display:flex;flex-direction:column;gap:16px;overflow:hidden}
.dl{display:grid;grid-template-columns:140px 1fr auto;gap:8px 12px;align-items:start;font-size:14px}
.dl dt{font-weight:600;color:#5f595a}
.dl dd{margin:0}
.flag{display:inline-flex;align-items:center;justify-content:center;width:36px;height:36px;border-radius:9px;border:1.5px solid #e6e2e3;background:#fff;color:#5f595a;cursor:pointer}
.modal{position:absolute;left:50%;top:60px;transform:translateX(-50%);width:760px;background:#fff;border-radius:18px;box-shadow:0 24px 60px rgba(0,0,0,.25);display:flex;flex-direction:column}
.modal .mh{display:flex;align-items:center;justify-content:space-between;padding:18px 22px;border-bottom:1px solid #e6e2e3}
.modal .mb{padding:18px 22px;display:flex;flex-direction:column;gap:16px}
.modal .mf{display:flex;justify-content:flex-end;gap:10px;padding:14px 22px;border-top:1px solid #e6e2e3}
.ctx{background:#f7f5f5;border-radius:12px;padding:10px 12px;font-size:13px;color:#3b3637;display:flex;flex-direction:column;gap:4px}
.drop{border:2px dashed #cfc8c9;border-radius:12px;padding:16px;display:flex;gap:14px;align-items:center;background:#fcfbfb}
.shot{width:150px;height:92px;border-radius:8px;border:1px solid #ddd6d7;background:linear-gradient(#f1eeee 0 18%,#fff 18% 100%);position:relative;flex:none}
.shot i{position:absolute;left:12px;right:30px;height:8px;border-radius:4px;background:#e6e2e3}
.privacy{font-size:13px;color:#4a4546;background:#fff7f8;border-radius:10px;padding:10px 12px}
.tabs{display:flex;flex-wrap:wrap;gap:6px;border-bottom:1px solid #e6e2e3}
.tabs a{min-height:44px;display:inline-flex;align-items:center;gap:6px;padding:0 14px;text-decoration:none;color:#4a4546;font-weight:600;border-bottom:3px solid transparent}
.tabs a[aria-current="page"]{color:#2b2627;border-bottom-color:#CC2034}
.tabs .n{background:#f1eeee;border-radius:999px;padding:1px 8px;font-size:12px}
.rlist{display:flex;flex-direction:column;gap:10px}
.rrow{background:#fff;border:1px solid #e6e2e3;border-radius:14px;padding:14px 16px;display:grid;grid-template-columns:14px 1fr auto;gap:12px;align-items:start}
.dot{width:10px;height:10px;border-radius:99px;background:#CC2034;margin-top:6px}
.dot.off{background:transparent}
.stages{display:flex;flex-wrap:wrap;gap:4px;margin-top:8px}
.stg{font-size:12px;font-weight:600;padding:3px 9px;border-radius:999px;background:#f1eeee;color:#6b6566}
.stg.done{background:#e4f2e8;color:#1f6b3b}
.stg.now{background:#484445;color:#fff}
.kind{font-size:12px;font-weight:700;border-radius:6px;padding:2px 8px}
.kind.data{background:#eaf1fb;color:#1d4f86}.kind.ui{background:#f3eafb;color:#5b2a86}.kind.search{background:#fff4e0;color:#7a4b00}.kind.pdf{background:#e8f4f1;color:#1d5c4e}
.cols{display:grid;grid-template-columns:minmax(0,1.55fr) minmax(0,1fr);gap:18px;align-items:start}
.panel{background:#fff;border:1px solid #e6e2e3;border-radius:16px;padding:16px;display:flex;flex-direction:column;gap:12px}
.prow{display:grid;grid-template-columns:28px 40px 1fr auto;gap:12px;align-items:start;padding:12px 0;border-bottom:1px solid #f1eeee}
.prow:last-child{border-bottom:0}
.grip{width:28px;height:40px;display:flex;align-items:center;justify-content:center;color:#9a9394}
.seg{display:inline-flex;background:#f1eeee;border-radius:12px;padding:4px;gap:4px}
.seg button{min-height:40px;padding:0 16px;border:0;border-radius:9px;background:transparent;font-size:14px;font-weight:600;color:#4a4546}
.seg button[aria-pressed="true"]{background:#fff;color:#2b2627;box-shadow:0 1px 3px rgba(0,0,0,.15)}
.pv{border:1px solid #ddd6d7;border-radius:10px;overflow:hidden;background:#fff}
.pv .bars{display:flex;height:6px}.pv .bars i{display:block}
.pv .ph{display:flex;justify-content:space-between;align-items:center;gap:10px;padding:10px 12px}
.pv .ph img{height:26px;width:auto}
.pv .po{font-size:11.5px;color:#4a4546;text-align:right;line-height:15px}
.pv .pbody{height:46px;margin:0 12px;border-top:1px solid #eee;background:repeating-linear-gradient(#fff 0 10px,#f4f1f1 10px 12px)}
.pv .pf{background:#484445;color:#fff;font-size:10.5px;padding:7px 12px;display:flex;justify-content:space-between;gap:8px;border-top:2px solid #CC2034}
.thumbs{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.thumb{border:1.5px solid #ddd6d7;border-radius:12px;padding:8px;display:flex;flex-direction:column;gap:6px;font-size:13px;font-weight:600;background:#fff}
.thumb.on{border-color:#CC2034}
.thumb .t{height:70px;border-radius:6px;background:linear-gradient(#CC2034 0 7%,#fff 7% 82%,#484445 82%);border:1px solid #eee}
.thumb .t.p{height:96px;width:70%;align-self:center}
.disc{font-size:12.5px;color:#4a4546;background:#f7f5f5;border-radius:10px;padding:10px 12px;line-height:18px}
.m-top{position:sticky;top:0;background:#fff;border-bottom:1px solid #e6e2e3;padding:10px 14px;display:flex;flex-direction:column;gap:8px}
.m-row{display:flex;flex-wrap:wrap;align-items:center;gap:8px;justify-content:space-between}
.m-logo{height:30px;width:auto}
.m-content{padding:14px;display:flex;flex-direction:column;gap:14px}
.hscroll{display:flex;gap:8px;overflow-x:auto;padding-bottom:4px}
.hscroll .chip{flex:none}
.sheet{position:absolute;left:0;right:0;bottom:0;background:#fff;border-radius:20px 20px 0 0;box-shadow:0 -12px 30px rgba(0,0,0,.2);display:flex;flex-direction:column}
.grab{width:44px;height:5px;border-radius:9px;background:#d9d3d4;align-self:center;margin:10px 0 4px}
@media (max-width:700px){.grid{grid-template-columns:1fr}.choice{grid-template-columns:1fr}}
"""

FONT = '<link rel="preconnect" href="https://fonts.googleapis.com">\n<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet">'

PDFCSS = r"""
body{margin:0;font-family:Inter,"Helvetica Neue",Arial,sans-serif;color:#2b2728;background:#fff;-webkit-font-smoothing:antialiased}
*{box-sizing:border-box}
.pg{position:relative;background:#fff;display:flex;flex-direction:column;overflow:hidden}
.bar{display:flex;height:8px;flex:none}.bar i{display:block;height:8px}
.hd{display:flex;justify-content:space-between;align-items:flex-end;gap:24px}
.hd img{display:block;height:44px;width:auto}
.office{font-size:11px;color:#5f595a;margin-top:6px;line-height:15px}
.ttl{text-align:right}
.ttl h1{margin:0;font-size:22px;line-height:28px;font-weight:700;color:#484445}
.ttl .sub{margin-top:2px;font-size:12px;color:#5f595a}
.ttl .meta{margin-top:6px;font-size:11px;color:#6b6566;line-height:16px}
.ttl .meta b{color:#484445}
.rule{height:1px;background:#e6e2e3}
.note{display:flex;flex-wrap:wrap;align-items:center;gap:8px 12px;background:#f7f5f5;border-left:3px solid #CC2034;border-radius:0 8px 8px 0;padding:8px 14px;font-size:11.5px;color:#4a4546}
.note b{color:#484445}
.cp{background:#fff;border:1px solid #e3dedf;border-radius:999px;padding:2px 10px;font-size:11px}
.tile{flex:0 0 34px;width:34px;height:34px;border-radius:8px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:700;color:#fff}
.opt{font-size:10px;font-weight:700;letter-spacing:.12em;color:#CC2034}
.t{display:grid;font-size:11.5px;line-height:16px}
.t>div{padding:6px 10px;border-bottom:1px solid #ece8e9}
.t .rk{font-size:10px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#6b6566;padding-left:0}
.ok{color:#1f6b3b;font-weight:600}.un{color:#8f1424;font-weight:600}.mute{color:#6b6566}
.disc{font-size:9.5px;line-height:13.5px;color:#6b6566}
.ft{display:flex;flex-direction:column;flex:none;margin-top:auto}
.ft .stripe{height:3px;background:#CC2034}
.ft .row{background:#484445;color:#fff;display:flex;justify-content:space-between;align-items:center;gap:16px;padding:0 40px;min-height:34px;font-size:10px;line-height:14px}
.blk{border:1px solid #ece8e9;border-radius:10px;padding:10px 12px;display:flex;flex-direction:column;gap:6px;font-size:11.5px;line-height:16px}
.blk .hdr{display:flex;gap:10px;align-items:center}
.kv{display:grid;grid-template-columns:110px 1fr;gap:3px 10px}
.kv span:nth-child(odd){color:#6b6566;font-weight:600;font-size:10.5px;text-transform:uppercase;letter-spacing:.04em}
"""

ICON_FLAG = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 22V4"/><path d="M4 4h12l-2 4 2 4H4"/></svg>'
ICON_CLIP = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 12l-8.5 8.5a5 5 0 0 1-7-7L14 5a3.5 3.5 0 0 1 5 5l-8.5 8.5a2 2 0 0 1-3-3L15 8"/></svg>'
ICON_GRIP = '<svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><circle cx="9" cy="6" r="1.6"/><circle cx="15" cy="6" r="1.6"/><circle cx="9" cy="12" r="1.6"/><circle cx="15" cy="12" r="1.6"/><circle cx="9" cy="18" r="1.6"/><circle cx="15" cy="18" r="1.6"/></svg>'
ICON_CLOCK = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>'
ICON_PIN = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11a7 7 0 0 1 14 0c0 4.8-7 11-7 11z"/><circle cx="12" cy="10" r="2.5"/></svg>'

BOARDS = []  # (name, title, w, h, kind, body)

def a(n):
    return f' data-ann="{n}"'

def dc_file(title, w, h, body, css, page):
    props = json.dumps({"$preview": {"width": w, "height": h}})
    return f"""<!doctype html>
<html lang="en-AU">
<head>
<meta charset="utf-8">
<title>{E(title)}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
{FONT}
<style>
{css}
</style>
</helmet>
{body}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{props}'>
class Component extends DCLogic {{
  renderVals() {{ return {{}}; }}
}}
</script>
</body>
</html>
"""

def preview_file(title, w, h, body, css, page):
    b = body.replace(LOGO_BLOB, LOGO_LOCAL)
    return f"""<!doctype html>
<html lang="en-AU"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>{E(title)}</title>
{FONT}<style>{css}</style></head><body>{b}</body></html>
"""

def board(name, title, w, h, body, kind="page", pdf=False):
    BOARDS.append(dict(name=name, title=title, w=w, h=h, kind=kind, body=body, pdf=pdf))

# ---------- shared pieces ----------
NAV = [("Dashboard", ""), ("Courses", ""), ("Entry Requirements", ""), ("Course Comparison", "2"), ("Proposals", ""),
       ("Universities &amp; Providers", ""), ("Scholarships", ""), ("My reports", "1"), ("Guide", "")]

def shell(active, content, branch=("Study Square Kathmandu", "Nepal"), clock=("Mon 30 Nov 2026, 2:39 pm", "Kathmandu time, UTC+05:45"), ann_branch=None, ann_clock=None, extra_top=""):
    nav = "".join(f'<a href="#"{" aria-current=\"page\"" if l.startswith(active) else ""}>{l}{f"<span class=\"badge\">{b}</span>" if b else ""}</a>' for l, b in NAV)
    return f"""<div class="app" style="min-height:100%">
<aside class="side"><div><div class="brandbox"><img src="{LOGO_BLOB}" alt="Study Square International Education Advisors"></div><div class="brandsub">StudySearch Portal</div></div>
<nav class="nav" aria-label="Portal">{nav}</nav></aside>
<div class="main">
<header class="top">
<span class="branch"{a(ann_branch) if ann_branch else ''}>{ICON_PIN}<span>Branch: {branch[0]}</span><small>{branch[1]}</small><span aria-hidden="true">&#9662;</span></span>
<span class="clock"{a(ann_clock) if ann_clock else ''}>{ICON_CLOCK} <b>{clock[0]}</b> {clock[1]}</span>
{extra_top}<span class="spacer"></span>
<span class="who">Anita S. <span class="role">Counsellor</span></span><a class="btn sm" href="#">Sign out</a>
</header>
<div class="content">{content}</div>
</div></div>"""

def noann(x):
    return re.sub(r' data-ann="[^"]*"', '', x)

def tile(ini, col):
    return f'<span class="tile" style="background:{col}" aria-hidden="true">{ini}</span>'

def report_btn(n=None, label="Report"):
    return f'<button type="button" class="report"{a(n) if n else ""}>{ICON_FLAG}{label}</button>'

def course_card(c, alt=False, ann=None):
    meets = "".join(f"<li>{m}</li>" for m in c.get("meets", []))
    unmet = "".join(f"<li>{u}</li>" for u in c.get("unmet", []))
    tags = "".join(f'<span class="tag{" blue" if t.startswith("Intakes") else ""}">{t}</span>' for t in c["tags"])
    ann_card, ann_unmet, ann_report, ann_intakes = (ann or {}).get("card"), (ann or {}).get("unmet"), (ann or {}).get("report"), (ann or {}).get("intakes")
    tags_html = tags
    if ann_intakes:
        tags_html = tags.replace('<span class="tag blue">', f'<span class="tag blue"{a(ann_intakes)}>', 1)
    return f"""<article class="card{' alt' if alt else ''}"{a(ann_card) if ann_card else ''}>
<div class="chead">{tile(c['ini'], c['col'])}<div style="flex:1;min-width:0"><h3>{c['title']}<span class="reg">CRICOS {c['code']}</span></h3><p class="prov">{c['prov']}</p></div></div>
<div class="tags">{tags_html}</div>
<p class="fee"><b>{c['fee']}</b> <span class="muted small">{c['feenote']}</span></p>
{f'<ul class="meets">{meets}</ul>' if meets and not alt else ''}
{f'<ul class="unmet"{a(ann_unmet) if ann_unmet else ""}>{unmet}</ul>' if unmet else ''}
<div class="acts"><a class="btn sm" href="#">Course details</a><a class="btn sm" href="#">Course page &#8599;</a><button type="button" class="btn sm">&#9825; Save</button><button type="button" class="btn sm">+ Add to proposal</button>{report_btn(ann_report)}</div>
</article>"""

R = "#8a1c2b"; B = "#1d4f86"; G = "#1f6b3b"; P = "#5b2a86"; T = "#1d5c4e"; O = "#7a4b00"

# ---------- V3-1 Courses, exact matches (Prompt F with typo) ----------
f_exact = [
 dict(ini="HU", col=B, title="Bachelor of Nursing", code="000001A", prov="Harbourside University (sample)", tags=["Bachelor", "Sydney, NSW", "3 years", "Intakes: Mar 2027 · Jul 2027 · Nov 2027"], fee="A$36,900 a year", feenote="2026 fee · tuition only",
      meets=["Bachelor of Nursing", "Sydney", "Under A$40,000 (2026 fee)", "July intake (Jul 2027)"]),
 dict(ini="WP", col=G, title="Bachelor of Nursing", code="000002B", prov="Western Plains University (sample)", tags=["Bachelor", "Parramatta, NSW (Sydney)", "3 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$38,400 a year", feenote="2026 fee · tuition only",
      meets=["Bachelor of Nursing", "Sydney (Parramatta campus)", "Under A$40,000 (2026 fee)", "July intake (Jul 2027)"]),
 dict(ini="CH", col=P, title="Bachelor of Nursing (Pre-Registration)", code="000003C", prov="City College of Health Sciences (sample)", tags=["Bachelor", "Sydney, NSW", "3 years", "Intakes: Mar 2027 · Jul 2027 · Oct 2027"], fee="A$32,000 a year", feenote="2026 fee · tuition only",
      meets=["Bachelor of Nursing", "Sydney", "Under A$40,000 (2026 fee)", "July intake (Jul 2027)"]),
]
f_alt_intake = [
 dict(ini="MV", col=T, title="Bachelor of Nursing", code="000004D", prov="Metro Valley University (sample)", tags=["Bachelor", "Sydney, NSW", "3 years", "Intakes: Mar 2027 · Nov 2027"], fee="A$37,200 a year", feenote="2026 fee",
      unmet=["No July intake (Mar 2027, Nov 2027)"]),
]
f_alt_budget = [
 dict(ini="NS", col=R, title="Bachelor of Nursing", code="000005E", prov="North Shore University (sample)", tags=["Bachelor", "Sydney, NSW", "3 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$44,800 a year", feenote="2026 fee",
      unmet=["A$44,800 a year (2026 fee), A$4,800 over the A$40,000 budget"]),
]

def search_hero(q, chips, ann_q=None, ann_chips=None, extra=""):
    return f"""<section class="hero" aria-labelledby="find-h">
<h2 id="find-h">Find a course</h2>
<form class="searchrow" onsubmit="return false"><input class="q" aria-label="Describe the course you want" value="{E(q)}"{a(ann_q) if ann_q else ''}><button class="btn primary" type="button">Search</button></form>
<div class="chips"{a(ann_chips) if ann_chips else ''}><span class="chipk">Must match</span>{chips}</div>{extra}
</section>"""

def chip(label, cls="", x=True, extra=""):
    return f'<span class="chip {cls}">{label}{extra}{"<button type=\"button\" class=\"x\" aria-label=\"Remove " + E(label.split("<")[0]) + "\">&#215;</button>" if x else ""}</span>'

chips_f = (chip("Bachelor") + chip("Programme: Nursing") +
           chip('Sydney <span class="from">(you typed &#8220;Sydne&#8221;)</span>', "fix", extra='<button type="button" class="undo">Undo</button>') +
           chip("Under A$40,000 a year") + chip("July intake"))

profile_strip_none = f'''<div class="strip"{a(3)}><b>No student profile</b><span class="muted">General search: published requirements only, no individual assessment.</span><span class="spacer"></span><a class="btn sm" href="#">+ Add student profile</a></div>'''

def altbox(count, groups, open_=False, ann=None):
    body = "".join(f'<div class="agroup"><h3>{g}</h3><div class="grid">{cards}</div></div>' for g, cards in groups)
    return f'''<details class="altbox"{" open" if open_ else ""}{a(ann) if ann else ""}><summary><span>Not exact matches: {count} courses each miss one of your filters</span><span class="muted small" style="font-weight:500">Shown only when you open this. They are not matches.</span><span class="spacer" style="flex:1"></span><span class="btn sm">{"Hide" if open_ else "Show"}</span></summary>{body}</details>'''

c1 = f"""<span class="sample">Sample data. Mockup v3, not live values</span>
<h1>Courses</h1>
{search_hero("Bachelor of Nursing Sydne under 40k July", chips_f, ann_q=1, ann_chips=2)}
{profile_strip_none}
<div class="statement"{a(4)}><p>3 Bachelor of Nursing courses in Sydney under A$40,000 a year with a July intake.</p>
<div style="display:flex;gap:10px;align-items:center;flex-wrap:wrap"><label class="sort"{a(5)}>Sort <select aria-label="Sort"><option>Best match</option><option>Study level, then fee (lowest first)</option><option>Fee, lowest first</option><option>Fee, highest first</option><option>Next intake</option></select></label>{report_btn(6, "Results don&#8217;t look right? Report")}</div></div>
<div class="grid">{course_card(f_exact[0], ann={"card": 7, "intakes": 8})}{course_card(f_exact[1])}{course_card(f_exact[2], ann={"report": 9})}</div>
{altbox(2, [("Misses the July intake", course_card(f_alt_intake[0], alt=True, ann={"unmet": 11})), ("Over budget", course_card(f_alt_budget[0], alt=True))], open_=True, ann=10)}
"""
board("V3-01-CoursesExact", "V3-1. Courses, desktop: Prompt F with a typo. Exact matches, then labelled alternatives", 1440, 1936,
      shell("Courses", c1, ann_branch=12, ann_clock=13))

# ---------- V3-2 Courses, zero exact (Prompt E) ----------
e_city = [dict(ini="HU", col=B, title="Master of Data Science", code="000011K", prov="Harbourside University (sample)", tags=["Master", "Sydney, NSW", "2 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$45,600 a year", feenote="2026 fee", unmet=["Not in Hobart (Sydney, NSW)"]),
          dict(ini="SL", col=G, title="Master of Data Science", code="000012M", prov="Southern Lakes University (sample)", tags=["Master", "Launceston, TAS", "2 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$34,950 a year", feenote="2026 fee", unmet=["Not in Hobart (Launceston, TAS: same state)"])]
e_rel = [dict(ini="SL", col=G, title="Master of Information Technology (Data Analytics)", code="000013N", prov="Southern Lakes University (sample)", tags=["Master", "Hobart, TAS", "2 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$34,950 a year", feenote="2026 fee", unmet=["Related programme (not Master of Data Science)"])]
chips_e = chip("Master") + chip("Programme: Data Science") + chip("Hobart") + chip("Under A$60,000 a year")
c2 = f"""<span class="sample">Sample data. Mockup v3, not live values</span>
<h1>Courses</h1>
{search_hero("Master of Data Science under 60,000 Hobart", chips_e, ann_chips=1)}
{profile_strip_none.replace(a(3), '')}
<div class="notice"{a(2)}><p style="font-size:18px;font-weight:700">No Master of Data Science courses in Hobart under A$60,000 a year.</p>
<p class="muted">Nothing meets all four of your filters. You can change one. Nothing changes until you choose.</p>
<div class="acts"{a(3)}><button type="button" class="btn">Remove &#8220;Hobart&#8221; &#183; shows 41 courses</button><button type="button" class="btn">Widen Hobart to Tasmania &#183; shows 1 course</button><button type="button" class="btn">Remove the programme &#183; shows 3 courses in Hobart</button></div></div>
{altbox(3, [("Master of Data Science outside Hobart", "".join(course_card(c, alt=True, ann={"unmet": 5} if i == 1 else None) for i, c in enumerate(e_city))), ("Related programmes in Hobart", course_card(e_rel[0], alt=True, ann={"unmet": 6}))], open_=True, ann=4)}
"""
board("V3-02-CoursesNoExact", "V3-2. Courses, desktop: Prompt E. No exact match, said plainly; alternatives grouped by what they miss", 1440, 1393, shell("Courses", c2))

# ---------- V3-3 Courses personalised (Prompt D) ----------
d_exact = [dict(ini="RB", col=R, title="Master of Data Science", code="000021P", prov="Riverbank Institute of Technology (sample)", tags=["Master", "Melbourne, VIC", "18 months", "Intakes: Mar 2027 · Jul 2027 · Nov 2027"], fee="A$37,500 a year", feenote="2027 fee · tuition only",
             meets=["Master of Data Science", "Melbourne", "18 months", "2027 fee under A$40,000"])]
d_alt = [dict(ini="BU", col=B, title="Master of Data Science", code="000022Q", prov="Bayside University (sample)", tags=["Master", "Melbourne, VIC", "2 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$39,200 a year", feenote="2027 fee", unmet=["Length 2 years (you asked for 1.5 years)"]),
         dict(ini="EU", col=T, title="Master of Data Science", code="000023R", prov="Eastern University (sample)", tags=["Master", "Melbourne, VIC", "18 months", "Intakes: Mar 2027 · Jul 2027"], fee="A$36,000 a year", feenote="2026 fee (no 2027 fee published)", unmet=["No 2027 fee published (2026 fee A$36,000)"])]
chips_d = chip("Master") + chip("Programme: Data Science") + chip("Melbourne") + chip("Under A$40,000 a year") + chip("2027 fee") + chip('Length: 1.5 years <span class="muted" style="font-weight:500">(18 months)</span>')
strip_p = f'''<div class="strip"{a(2)}><b>Student profile:</b><span class="pc">Aarav S. &#183; STU-0412</span><span class="pc">Nepal</span><span class="pc">NEB Grade 12, GPA 3.2</span><span class="pc">IELTS 6.5 (no band under 6.0)</span><span class="pc">Budget A$40,000 a year</span><span class="spacer" style="flex:1"></span><a class="btn sm" href="#">Edit profile</a><button type="button" class="btn sm ghost">Remove profile</button></div>'''
c3 = f"""<span class="sample">Sample data. Mockup v3, not live values</span>
<h1>Courses</h1>
{search_hero("Master of Data Science under 40,000 2027 Melbourne only 1.5 years", chips_d, ann_chips=1)}
{strip_p}
<div class="statement"><p>1 Master of Data Science course in Melbourne, 18 months, with a 2027 fee under A$40,000 a year.</p><label class="sort">Sort <select aria-label="Sort"><option>Best match</option></select></label></div>
<div class="grid">{course_card(dict(d_exact[0], meets=d_exact[0]['meets'] + ["Appears to meet the published academic minimum"]), ann={"card": 3})}</div>
{altbox(2, [("Misses the length", course_card(d_alt[0], alt=True, ann={"unmet": 5})), ("No 2027 fee published", course_card(d_alt[1], alt=True, ann={"unmet": 6}))], open_=True, ann=4)}
"""
board("V3-03-CoursesPersonalised", "V3-3. Courses, desktop, personalised: Prompt D. Fee year and length are filters; profile is a compact strip", 1440, 1689, shell("Courses", c3))

# ---------- V3-3b Unresolved place ----------
chips_u = chip("Master") + chip("Programme: Data Science") + chip('&#8220;Kensingtn&#8221;: which place?', "ask", x=False, extra=' <button type="button" class="btn sm">Kensington, NSW</button><button type="button" class="btn sm">Kensington, VIC</button><button type="button" class="undo">Ignore the word</button>')
c3b = f"""<span class="sample">Sample data. Mockup v3, not live values</span>
<h1>Courses</h1>
{search_hero("Master of Data Science Kensingtn", chips_u, ann_chips=1)}
<div class="notice"{a(2)}><p style="font-weight:700">Choose the place you meant to see exact matches.</p><p class="muted">&#8220;Kensingtn&#8221; is close to two places. Nothing is listed as a match until you choose one or ignore the word. The search never guesses.</p></div>
"""
board("V3-03b-CoursesUnresolved", "V3-3b. Courses, desktop: an unclear place is asked about, never guessed", 1440, 900, shell("Courses", c3b))

# ---------- V3-3c Profile drawer (desktop) ----------
drawer_profile = f"""<div style="position:relative;height:1000px;overflow:hidden">{noann(shell("Courses", c3))}
<div class="dim"></div>
<aside class="drawer" aria-label="Student profile"{a(1)}><div class="dh"><h2 style="flex:1">Student profile (optional)</h2><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="db">
<p class="muted small" style="margin:0">Every field is optional. Results update as you type. Removing the profile keeps your search, comparison and proposal.</p>
<div class="field"><span class="lab">Country of education</span><div class="qs"{a(2)}><button type="button" class="qbtn on">Nepal</button><button type="button" class="qbtn">India</button><button type="button" class="qbtn">Bangladesh</button><button type="button" class="qbtn">Sri Lanka</button><button type="button" class="qbtn">Show all</button></div>
<span class="muted small">Order: your branch country, then the countries set by the Platform Admin.</span></div>
<div class="field"><label for="dq">Qualification</label><select id="dq" class="inp"><option>NEB Grade 12</option></select></div>
<div class="field"><label for="dr">Result</label><input id="dr" class="inp" value="GPA 3.2"></div>
<div class="field"><label for="de">English test and score</label><input id="de" class="inp" value="IELTS 6.5, no band under 6.0"></div>
<div class="field"><label for="dn">Given name and family initial</label><input id="dn" class="inp" value="Aarav S."></div>
<div class="acts"><button type="button" class="btn primary">Use this profile</button><button type="button" class="btn ghost">Remove profile</button></div>
</div></aside></div>"""
board("V3-03c-ProfileDrawer", "V3-3c. Student profile drawer, desktop: replaces the permanent side bar; branch-ordered country quick-select", 1440, 1000, drawer_profile)

# ---------- V3-4 Courses mobile ----------
def m_card(c, alt=False):
    unmet = "".join(f"<li>{u}</li>" for u in c.get("unmet", []))
    tags = "".join(f'<span class="tag{" blue" if t.startswith("Intakes") else ""}">{t}</span>' for t in c["tags"])
    return f"""<article class="card{' alt' if alt else ''}"><div class="chead">{tile(c['ini'], c['col'])}<div style="flex:1;min-width:0"><h3>{c['title']}</h3><p class="prov">{c['prov']} <span class="reg">CRICOS {c['code']}</span></p></div></div>
<div class="tags">{tags}</div><p class="fee"><b>{c['fee']}</b> <span class="muted small">{c['feenote']}</span></p>{f'<ul class="unmet">{unmet}</ul>' if unmet else ''}
<div class="acts"><a class="btn sm" href="#">Details</a><button type="button" class="btn sm">+ Proposal</button>{report_btn()}</div></article>"""

m_top = lambda ann=True: (lambda x: x if ann else noann(x))(f"""<div class="m-top"><div class="m-row"><img class="m-logo" src="{LOGO_BLOB}" alt="Study Square"><span class="spacer" style="flex:1"></span><button type="button" class="btn sm" aria-label="Menu">Menu</button></div>
<div class="m-row" style="font-size:12.5px"><span class="branch" style="min-height:36px;padding:0 10px;font-size:12.5px"{a(1)}>{ICON_PIN}Kathmandu &#9662;</span><span class="clock" style="font-size:12.5px"{a(2)}>2:39 pm (UTC+05:45)</span></div></div>""")
mc = f"""<div style="width:412px;min-height:100%;background:#f7f5f5">{m_top()}
<div class="m-content"><span class="sample">Sample data. Mockup v3</span>
<form class="searchrow" onsubmit="return false"><input class="q" style="min-width:0;height:48px;font-size:15px" aria-label="Describe the course" value="Bachelor of Nursing Sydne under 40k July"><button class="btn primary" type="button">Search</button></form>
<div class="hscroll"{a(3)}>{chips_f}</div>
<div class="strip" style="padding:8px 12px"{a(4)}><b>No student profile</b><span class="spacer" style="flex:1"></span><a class="btn sm" href="#">+ Add</a></div>
<p style="margin:0;font-size:16px;font-weight:700"{a(5)}>3 Bachelor of Nursing courses in Sydney under A$40,000 a year with a July intake.</p>
<div style="display:flex;gap:8px;flex-wrap:wrap"><label class="sort" style="flex:1">Sort <select aria-label="Sort" style="flex:1"><option>Best match</option></select></label></div>
{m_card(f_exact[0])}{m_card(f_exact[1])}{m_card(f_exact[2])}
<details class="altbox"{a(6)}><summary><span>Not exact matches: 2 courses</span><span class="btn sm">Show</span></summary><div class="agroup">{m_card(f_alt_intake[0], alt=True)}{m_card(f_alt_budget[0], alt=True)}</div></details>
{report_btn(7, "Results don&#8217;t look right? Report")}
</div></div>"""
board("V3-04-CoursesMobile", "V3-4. Courses at 412 px: Prompt F. Chips scroll, profile is one row, alternatives collapsed", 412, 1329, mc, kind="phone")

# ---------- V3-5 Profile sheet mobile ----------
ms = f"""<div style="width:412px;height:1100px;position:relative;background:#f7f5f5;overflow:hidden">{m_top(False)}<div class="dim"></div>
<div class="sheet" role="dialog" aria-label="Student profile"{a(1)}><span class="grab"></span>
<div style="padding:6px 16px 18px;display:flex;flex-direction:column;gap:14px">
<div class="m-row"><h2>Student profile (optional)</h2><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="field"><span class="lab">Country of education</span><div class="qs"{a(2)}><button type="button" class="qbtn on">Nepal</button><button type="button" class="qbtn">India</button><button type="button" class="qbtn">Bangladesh</button><button type="button" class="qbtn">Show all</button></div></div>
<div class="field"><label for="mq">Qualification</label><select id="mq" class="inp"><option>NEB Grade 12</option></select></div>
<div class="field"><label for="mr">Result</label><input id="mr" class="inp" value="GPA 3.2"></div>
<div class="field"><label for="me">English test and score</label><input id="me" class="inp" value="IELTS 6.5"></div>
<div class="field"><label for="mn">Given name and family initial</label><input id="mn" class="inp" value="Aarav S."></div>
<button type="button" class="btn primary" style="width:100%">Use this profile</button><button type="button" class="btn ghost" style="width:100%"{a(3)}>Remove profile (keeps your search and proposal)</button>
</div></div></div>"""
board("V3-05-ProfileSheetMobile", "V3-5. Student profile sheet at 412 px: branch-ordered quick-select, every field optional", 412, 1100, ms, kind="phone")

# ---------- V3-6 Course details drawer ----------
dd = f"""<div style="position:relative;height:1250px;overflow:hidden">{noann(shell("Courses", c1.replace('open>', '>')))}<div class="dim"></div>
<aside class="drawer" style="width:560px" aria-label="Course details"><div class="dh">{tile("HU", B)}<div style="flex:1"><h2>Bachelor of Nursing</h2><p class="prov" style="margin:0">Harbourside University (sample) &#183; CRICOS 000001A</p></div><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="db"><span class="sample">Sample data</span>
<dl class="dl">
<dt>Tuition</dt><dd><b>A$36,900 a year</b> (2026 fee)<br><span class="muted small">A$38,100 a year (2027 fee) &#183; tuition only</span></dd><dd><button type="button" class="flag" aria-label="Report a problem with the tuition fee"{a(1)}>{ICON_FLAG}</button></dd>
<dt>Intakes</dt><dd{a(2)}>Mar 2027 &#183; Jul 2027 &#183; Nov 2027<br><span class="muted small">In date order. Application deadlines: 15 Jan 2027, 15 May 2027, 15 Sep 2027 (as published)</span></dd><dd><button type="button" class="flag" aria-label="Report a problem with the intakes">{ICON_FLAG}</button></dd>
<dt>Length</dt><dd>3 years (full time)</dd><dd><button type="button" class="flag" aria-label="Report a problem with the length">{ICON_FLAG}</button></dd>
<dt>Campus</dt><dd>Sydney, NSW</dd><dd><button type="button" class="flag" aria-label="Report a problem with the campus">{ICON_FLAG}</button></dd>
<dt>Academic entry</dt><dd><div class="qs" style="margin-bottom:8px"{a(4)}><button type="button" class="qbtn on">Nepal</button><button type="button" class="qbtn">India</button><button type="button" class="qbtn">Show all</button></div>
<span class="muted small">In the full list, Nepal and India also keep their A to Z place.</span>
<div style="margin-top:8px"{a(5)}><b>For students educated in Nepal:</b> <span class="muted">No requirement recorded for Nepal.</span><br>
<details style="margin-top:6px"><summary style="cursor:pointer;font-weight:600;color:#9b1827">Other qualifications (not for Nepal): 2</summary><span class="small">Australian Year 12 (ATAR 65, 2026 intake) &#183; IB Diploma 26</span></details></div></dd><dd><button type="button" class="flag" aria-label="Report a problem with academic entry">{ICON_FLAG}</button></dd>
<dt>English</dt><dd{a(6)}>IELTS Academic 6.5 overall<br><span class="muted small">Component bands not recorded</span></dd><dd><button type="button" class="flag" aria-label="Report a problem with English">{ICON_FLAG}</button></dd>
</dl>
<p class="muted small" style="margin:0"{a(3)}>Times on this page: Kathmandu time, UTC+05:45. Dates without a time are shown as published.</p>
</div></aside></div>"""
board("V3-06-CourseDetails", "V3-6. Course details drawer: intakes in date order, fee year, Nepal quick-select, other-country rows set apart, Report beside each value", 1440, 1250, dd)

# ---------- V3-7 Report an issue (desktop) ----------
rep = f"""<div style="position:relative;height:1300px;overflow:hidden">{noann(shell("Courses", c1.replace('open>', '>')))}<div class="dim"></div>
<div class="modal" role="dialog" aria-label="Report an issue"><div class="mh"><h2>Report an issue</h2><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="mb">
<div class="field"><span class="lab">What kind of problem is it?</span><div class="choice"{a(1)}>
<span class="opt"><input type="radio" name="k" aria-label="Data is wrong or missing"><span><b>Data is wrong or missing</b><span>A fee, intake, entry requirement, campus or link</span></span></span>
<span class="opt on"><input type="radio" name="k" checked aria-label="Search result is wrong"><span><b>Search result is wrong</b><span>A course should or should not be listed</span></span></span>
<span class="opt"><input type="radio" name="k" aria-label="Screen or layout problem"><span><b>Screen or layout problem</b><span>Something looks wrong or does not work</span></span></span>
<span class="opt"><input type="radio" name="k" aria-label="Proposal or PDF problem"><span><b>Proposal or PDF problem</b><span>The proposal or its PDF is wrong</span></span></span></div></div>
<div class="ctx"{a(2)}><b>Sent with your report (automatically)</b><span>Search: &#8220;Bachelor of Nursing Sydne under 40k July&#8221;</span><span>Filters: Bachelor &#183; Nursing &#183; Sydney (you typed Sydne) &#183; Under A$40,000 &#183; July intake</span><span>Course: Bachelor of Nursing, Metro Valley University (sample), CRICOS 000004D &#183; listed as Not exact match, position 1</span><span>Screen: Courses &#183; 1440 &#215; 900 &#183; Portal v3 (mockup)</span></div>
<div class="field"><label for="rx">What did you expect?</label><textarea id="rx" class="inp">This course has a July intake on the university website, so it should be an exact match.</textarea></div>
<div class="field"><label for="ru">Official page (optional)</label><input id="ru" class="inp" value="https://example.edu/nursing"></div>
<div class="field"><span class="lab">Screenshot (optional here; asked for screen problems)</span><div class="drop"{a(3)}>{ICON_CLIP}<span class="muted small">Paste a screenshot or choose a PNG or JPEG file. Up to the size set by the Platform Admin.</span><span class="spacer" style="flex:1"></span><button type="button" class="btn sm">Choose file</button></div></div>
<p class="privacy"{a(4)}>Do not include student names, passport or contact details. Screenshots are kept only to investigate this report.</p>
</div><div class="mf"><button type="button" class="btn">Cancel</button><button type="button" class="btn primary">Send report</button></div></div></div>"""
board("V3-07-ReportIssue", "V3-7. Report an issue, desktop: structured kind, context captured, screenshot, privacy", 1440, 1300, rep)

# ---------- V3-8 Report an issue mobile (screen problem with screenshot) ----------
rm = f"""<div style="width:412px;height:1180px;position:relative;background:#f7f5f5;overflow:hidden">{m_top(False)}<div class="dim"></div>
<div class="sheet" role="dialog" aria-label="Report an issue"><span class="grab"></span><div style="padding:6px 16px 18px;display:flex;flex-direction:column;gap:14px">
<div class="m-row"><h2>Report an issue</h2><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="choice"{a(1)}><span class="opt"><input type="radio" name="m" aria-label="Data"><span><b>Data is wrong or missing</b></span></span><span class="opt"><input type="radio" name="m" aria-label="Search"><span><b>Search result is wrong</b></span></span><span class="opt on"><input type="radio" name="m" checked aria-label="Screen"><span><b>Screen or layout problem</b></span></span><span class="opt"><input type="radio" name="m" aria-label="Proposal"><span><b>Proposal or PDF problem</b></span></span></div>
<div class="field"><label for="mw">What went wrong?</label><textarea id="mw" class="inp">The filter chips run off the screen and I cannot remove the July chip.</textarea></div>
<div class="field"><span class="lab">Screenshot</span><div class="drop"{a(2)}><span class="shot" aria-hidden="true"><i style="top:28px"></i><i style="top:44px;right:60px"></i><i style="top:60px"></i></span><span style="font-size:13px"><b>screen-2026-11-30.png</b><br><span class="muted">412 &#215; 915 &#183; 184 KB</span></span><button type="button" class="btn sm" style="margin-left:auto" aria-label="Remove screenshot">Remove</button></div></div>
<div class="ctx"{a(3)}><b>Sent automatically</b><span>Screen: Courses &#183; 412 &#215; 915 at 2x &#183; Chrome on Android</span><span>Search and filters as shown</span></div>
<p class="privacy">Do not include student names, passport or contact details.</p>
<button type="button" class="btn primary" style="width:100%">Send report</button></div></div></div>"""
board("V3-08-ReportIssueMobile", "V3-8. Report a screen problem at 412 px: screenshot attached, device captured", 412, 1180, rm, kind="phone")

# ---------- V3-9 My reports ----------
def rrow(unread, kind, kcls, title, sub, stages, now, action=""):
    st = ""
    for i, s in enumerate(stages):
        cls = "done" if i < now else ("now" if i == now else "")
        st += f'<span class="stg {cls}">{s}</span>'
    return f'''<div class="rrow"><span class="dot{" off" if not unread else ""}" aria-label="{"Unread update" if unread else "Read"}"></span><div><div style="display:flex;gap:8px;align-items:center;flex-wrap:wrap"><span class="kind {kcls}">{kind}</span><b>{title}</b></div><p class="muted small" style="margin:4px 0 0">{sub}</p><div class="stages">{st}</div></div><div class="acts">{action}<a class="btn sm" href="#">Open</a></div></div>'''
S5 = ["Received", "Investigating", "Awaiting check", "Fixed"]
myr = f"""<span class="sample">Sample data. Mockup v3</span><h1>My reports</h1><p class="muted" style="margin:0">Reports you sent from the Portal and the Admin app. Times in Kathmandu time, UTC+05:45.</p>
<nav class="tabs"{a(1)}><a href="#" aria-current="page">Active <span class="n">3</span></a><a href="#">Needs your input <span class="n">1</span></a><a href="#">Resolved <span class="n">2</span></a><a href="#">History</a></nav>
<div class="rlist">
{rrow(True, "Search result", "search", "July intake course listed as not exact", "Bachelor of Nursing, Metro Valley University (sample) &#183; sent 30 Nov 2026, 2:41 pm &#183; RPT-000318", S5, 1)}
{rrow(True, "Data", "data", "2027 fee missing", "Master of Data Science, Eastern University (sample) &#183; tuition fee &#183; sent 30 Nov 2026, 1:05 pm &#183; RPT-000311", S5, 2)}
{rrow(False, "Screen", "ui", "Chips run off the screen on phone", "Courses &#183; 412 &#215; 915 &#183; screenshot attached &#183; sent 29 Nov 2026, 6:12 pm &#183; RPT-000297", S5, 1)}
<h2 style="margin-top:8px">Needs your input</h2>
{rrow(True, "Proposal or PDF", "pdf", "Footer phone number", "Proposal SS-P-000142, Template B &#183; question: which branch phone should print? &#183; RPT-000290", ["Received", "Investigating", "Needs your input", "Fixed"], 2, '<a class="btn sm primary" href="#">Reply</a>')}
<h2 style="margin-top:8px">Resolved</h2>
{rrow(False, "Data", "data", "Intake order", "Fixed: intakes now listed Mar 2027, Jul 2027, Nov 2027 (value served checked 30 Nov 2026, 11:02 am) &#183; RPT-000254", S5, 4, '<button type="button" class="btn sm">Acknowledge</button>')}
</div>"""
board("V3-09-MyReports", "V3-9. My reports: stages, unread updates, needs your input, acknowledge", 1440, 954, shell("My reports", myr, ann_clock=2))

# ---------- V3-10/11 Edit proposal ----------
def proposal(personal):
    mode = f'''<div class="seg" role="group" aria-label="Proposal type"{a(1)}><button type="button" aria-pressed="{"false" if personal else "true"}">General: no student needed</button><button type="button" aria-pressed="{"true" if personal else "false"}">Personalised: student profile attached</button></div>'''
    strip = strip_p.replace(a(2), a(2)) if personal else '<div class="strip"' + a(2) + '><b>No student profile</b><span class="muted">General proposal: published requirements only.</span><span class="spacer" style="flex:1"></span><a class="btn sm" href="#">+ Attach student profile</a></div>'
    rows = [("HU", B, "Bachelor of Nursing", "Harbourside University (sample) &#183; Sydney &#183; A$36,900 a year (2026 fee) &#183; Mar 2027, Jul 2027, Nov 2027", ""),
            ("CH", P, "Bachelor of Nursing (Pre-Registration)", "City College of Health Sciences (sample) &#183; Sydney &#183; A$32,000 a year (2026 fee) &#183; Mar 2027, Jul 2027, Oct 2027", ""),
            ("NS", R, "Bachelor of Nursing", "North Shore University (sample) &#183; Sydney &#183; A$44,800 a year (2026 fee) &#183; Feb 2027, Jul 2027", "Above the " + ("student&#8217;s budget" if personal else "A$40,000 budget used for this search") + " (A$4,800 over)")]
    rws = ""
    for i, (ini, col, t, s, un) in enumerate(rows):
        rws += f'''<div class="prow"><span class="grip">{ICON_GRIP}</span>{tile(ini, col)}<div><b>{t}</b><p class="muted small" style="margin:2px 0 0">{s}</p>{f'<ul class="unmet" style="margin-top:6px"{a(4) if True else ""}><li>{un}</li></ul>' if un else ''}{'<p class="ok small" style="margin:4px 0 0;color:#1f6b3b;font-weight:600">Appears to meet the published academic minimum</p>' if personal and i == 0 else ''}</div><div class="acts">{report_btn(5 if i == 0 else None)}</div></div>'''
    left = f'''<div class="panel"><div style="display:flex;justify-content:space-between;align-items:center;gap:10px;flex-wrap:wrap"><h2>Courses in this proposal</h2><span class="muted small">Drag to reorder</span></div>{rws}</div>
<div class="panel"><h2>Notes for the student</h2><textarea class="inp" aria-label="Notes">Start with the July 2027 intakes. Check English test dates before 15 May 2027.</textarea></div>'''
    office = "Study Square Kathmandu &#183; Putalisadak, Kathmandu, Nepal"
    contact = "Anita S., Counsellor &#183; anita.s@[branch email] &#183; Work [branch phone]"
    right = f'''<div class="panel"{a(6)}><div style="display:flex;justify-content:space-between;align-items:center;gap:8px;flex-wrap:wrap"><h2>Header and footer</h2><span class="tag">Branding: Kathmandu v2026.11-1</span></div>
<label class="field"><span class="lab">Branch for this proposal</span><select class="inp"><option>Study Square Kathmandu (Nepal)</option><option>Study Square Pokhara (Nepal)</option></select></label>
<div class="pv" aria-label="Preview of header and footer"><div class="bars"><i style="flex:7;background:#CC2034"></i><i style="flex:3;background:#484445"></i></div><div class="ph"><img src="{LOGO_BLOB}" alt="Study Square"><div class="po">{office}<br>Prepared 30 Nov 2026, 2:39 pm Kathmandu time</div></div><div class="pbody"></div><div class="pf"><span>{contact}</span><span>Page 1 of 2</span></div></div>
<p class="muted small" style="margin:0">Defaults come from the branch (set in the Admin app). The version used is saved with each proposal version, so an older PDF prints as it was.</p>
<p class="muted small" style="margin:0">Contact block: name, title, email, work phone and office (S1-Portal-Admin-Config decision D9, option A). No mobile number.</p></div>
<div class="panel"{a(7)}><h2>PDF template</h2><div class="thumbs"><div class="thumb on"><span class="t"></span>Landscape: side by side</div><div class="thumb"><span class="t p"></span>Portrait: detailed list</div></div></div>
<div class="panel"><h2>Disclaimer on every page</h2><p class="disc" style="margin:0">This proposal is indicative and based on information available at the date of preparation. Course fees, intakes, entry requirements and scholarships are subject to change and provider assessment. Admission and scholarship awards are not guaranteed. Please confirm current details with your counsellor before applying. {"Assessments shown compare the profile with published requirements only; the provider makes the final decision." if personal else "No individual eligibility assessment has been performed for this general proposal."}</p></div>
<div class="acts"><button type="button" class="btn">Preview PDF</button><button type="button" class="btn primary">Download PDF</button>{report_btn(None, "Report a proposal or PDF problem")}</div>'''
    body = f'''<span class="sample">Sample data. Mockup v3</span><div style="display:flex;justify-content:space-between;align-items:flex-end;gap:12px;flex-wrap:wrap"><div><h1>Edit proposal</h1><p class="muted" style="margin:4px 0 0">SS-P-000142 &#183; Draft &#183; saved 2 minutes ago (2:37 pm Kathmandu time)</p></div><div class="acts"><button type="button" class="btn">Save</button><button type="button" class="btn dark">Mark ready</button></div></div>
{mode}{strip}<div class="cols"><div style="display:flex;flex-direction:column;gap:18px">{left}</div><div style="display:flex;flex-direction:column;gap:18px">{right}</div></div>'''
    return body
board("V3-10-EditProposalGeneral", "V3-10. Edit proposal, General: branch header/footer preview, branding version, unmet line kept", 1440, 1390, shell("Proposals", proposal(False), ann_branch=3))
board("V3-11-EditProposalPersonalised", "V3-11. Edit proposal, Personalised: compact profile strip; same branch branding", 1440, 1454, shell("Proposals", proposal(True), ann_branch=3))

# ---------- V3-12 Edit proposal mobile ----------
pm = f"""<div style="width:412px;min-height:100%;background:#f7f5f5">{m_top(False)}<div class="m-content"><span class="sample">Sample data. Mockup v3</span>
<h1 style="font-size:22px">Edit proposal</h1><p class="muted small" style="margin:0">SS-P-000142 &#183; Draft &#183; saved 2:37 pm Kathmandu time</p>
<div class="seg" style="display:flex"{a(1)}><button type="button" aria-pressed="true" style="flex:1">General</button><button type="button" aria-pressed="false" style="flex:1">Personalised</button></div>
<div class="panel"><h2>Courses (3)</h2>
<div><b>Bachelor of Nursing</b><p class="muted small" style="margin:2px 0 0">Harbourside University (sample) &#183; A$36,900 (2026 fee) &#183; Mar, Jul, Nov 2027</p></div>
<div><b>Bachelor of Nursing (Pre-Registration)</b><p class="muted small" style="margin:2px 0 0">City College of Health Sciences (sample) &#183; A$32,000 (2026 fee)</p></div>
<div><b>Bachelor of Nursing</b><p class="muted small" style="margin:2px 0 0">North Shore University (sample) &#183; A$44,800 (2026 fee)</p><ul class="unmet" style="margin-top:6px"{a(2)}><li>Above the A$40,000 budget used for this search</li></ul></div></div>
<div class="panel"{a(3)}><h2>Header and footer</h2><span class="tag">Branding: Kathmandu v2026.11-1</span>
<div class="pv"><div class="bars"><i style="flex:7;background:#CC2034"></i><i style="flex:3;background:#484445"></i></div><div class="ph"><img src="{LOGO_BLOB}" alt="Study Square"><div class="po">Study Square Kathmandu<br>30 Nov 2026, 2:39 pm</div></div><div class="pbody"></div><div class="pf"><span>Anita S. &#183; Branch phone</span><span>1 of 2</span></div></div></div>
<div class="panel"><h2>PDF template</h2><div class="thumbs"><div class="thumb on"><span class="t"></span>Landscape</div><div class="thumb"><span class="t p"></span>Portrait</div></div></div>
<button type="button" class="btn" style="width:100%">Preview PDF</button><button type="button" class="btn primary" style="width:100%">Download PDF</button>
</div></div>"""
board("V3-12-EditProposalMobile", "V3-12. Edit proposal at 412 px: mode switch, branding preview, unmet line", 412, 1194, pm, kind="phone")

# ---------- PDFs ----------
OFFICE = "Study Square Kathmandu &#183; Putalisadak, Kathmandu, Nepal &#183; [branch phone] &#183; [branch email]"
DISC = "This proposal is indicative and based on information available at the date of preparation. Course fees, intakes, entry requirements and scholarships are subject to change and provider assessment. Admission and scholarship awards are not guaranteed. Please confirm current details with your counsellor before applying."
def pdf_head(personal, sub):
    who = 'Prepared for <b>Aarav S.</b> &#183; Student ref <b>STU-0412</b><br>' if personal else 'General proposal: no student profile attached<br>'
    return f'''<div class="bar"><i style="flex:7;background:#CC2034"></i><i style="flex:3;background:#484445"></i></div>
<div style="padding:20px 40px 12px;display:flex;flex-direction:column;gap:12px;flex:none"><div class="hd"><div{a(1)}><img src="{LOGO_BLOB}" alt="Study Square International Education Advisors"><div class="office">{OFFICE}</div></div>
<div class="ttl"><h1>Course options</h1><div class="sub">{sub}</div><div class="meta"{a(2)}>{who}Prepared <b>30 Nov 2026, 2:39 pm Kathmandu time</b> &#183; Ref <b>SS-P-000142</b> v3</div></div></div><div class="rule"></div></div>'''
def pdf_foot(page, of, ann=8):
    return f'''<div class="ft"{a(ann)}><div class="stripe"></div><div class="row"><span><b>Anita S.</b>, Counsellor &#183; anita.s@[branch email] &#183; Work [branch phone]</span><span>Study Square Kathmandu &#183; Branding v2026.11-1</span><span>Page {page} of {of}</span></div></div>'''

def pdfA(personal):
    note = ('<div class="note"><b>Assessed against this profile</b><span class="cp">Nepal &#183; NEB Grade 12, GPA 3.2</span><span class="cp">IELTS 6.5, no band under 6.0</span><span class="cp">Budget up to A$40,000 a year</span></div>' if personal else
            '<div class="note"><b>General proposal</b><span>Published academic and English requirements are shown. No individual assessment has been performed.</span></div>')
    cols = [("HU", B, "Harbourside University", "Bachelor of Nursing", "000001A", "A$36,900 a year (2026 fee)", "Mar 2027 &#183; Jul 2027 &#183; Nov 2027", "3 years &#183; Sydney, NSW", "IELTS 7.0 (no band under 7.0)", '<span class="ok">Appears to meet the published minimum</span>' if personal else "Published minimum: varies by country", ""),
            ("CH", P, "City College of Health Sciences", "Bachelor of Nursing (Pre-Registration)", "000003C", "A$32,000 a year (2026 fee)", "Mar 2027 &#183; Jul 2027 &#183; Oct 2027", "3 years &#183; Sydney, NSW", "IELTS 7.0 (no band under 7.0)", '<span class="mute">Not assessed: manual check</span>' if personal else "Published minimum: varies by country", ""),
            ("NS", R, "North Shore University", "Bachelor of Nursing", "000005E", "A$44,800 a year (2026 fee)", "Feb 2027 &#183; Jul 2027", "3 years &#183; Sydney, NSW", "IELTS 7.0 (no band under 7.0)", '<span class="ok">Appears to meet the published minimum</span>' if personal else "Published minimum: varies by country", ("Above the student&#8217;s budget" if personal else "Above the A$40,000 budget used for this search") + " (A$4,800 over)")]
    gtc = "grid-template-columns:120px repeat(3,minmax(0,1fr))"
    headrow = '<div></div>' + "".join(f'<div style="display:flex;gap:10px;align-items:center">{tile(c[0], c[1])}<div><div class="opt">OPTION {i+1}</div><b style="font-size:12px">{c[3]}</b><div class="mute" style="font-size:10.5px">{c[2]} (sample) &#183; CRICOS {c[4]}</div></div></div>' for i, c in enumerate(cols))
    def row(label, idx, ann=None):
        return f'<div class="rk"{a(ann) if ann else ""}>{label}</div>' + "".join(f'<div>{c[idx]}</div>' for c in cols)
    unmetrow = '<div class="rk">Check</div>' + "".join(f'<div>{f"<span class=\"un\"{a(4)}>" + c[10] + "</span>" if c[10] else "<span class=\"ok\">Meets the search filters</span>"}</div>' for c in cols)
    sub = "Bachelor of Nursing &#183; Sydney &#183; July 2027 intake &#183; Fees in AUD, tuition only"
    return f'''<div class="pg" style="width:1123px;height:794px">{pdf_head(personal, sub)}<div style="padding:0 40px;display:flex;flex-direction:column;gap:10px;flex:1;min-height:0"{a(3)}>{note}
<div class="t" style="{gtc};border-bottom:1.5px solid #484445">{headrow}</div>
<div class="t" style="{gtc}">{row("Annual tuition", 5, 5)}{row("Intakes", 6, 6)}{row("Length and campus", 7)}{row("English", 8)}{row("Academic entry", 9)}{unmetrow}</div>
</div><div class="disc" style="padding:8px 40px 10px"{a(7)}>{DISC} {"Assessments shown compare the profile with published requirements only; the provider makes the final decision." if personal else "No individual eligibility assessment has been performed for this general proposal."}</div>{pdf_foot(1, 2)}</div>'''

def pdfB(personal):
    note = ('<div class="note"><b>Assessed against this profile</b><span class="cp">Nepal &#183; NEB Grade 12, GPA 3.2</span><span class="cp">IELTS 6.5</span><span class="cp">Budget A$40,000 a year</span></div>' if personal else
            '<div class="note"><b>General proposal</b><span>Published requirements only. No individual assessment.</span></div>')
    def blk(i, ini, col, prov, title, code, fee, intakes, entry, why, un=""):
        return f'''<div class="blk"><div class="hdr">{tile(ini, col)}<div><div class="opt">OPTION {i}</div><b style="font-size:13px">{title}</b><div class="mute" style="font-size:10.5px">{prov} (sample) &#183; CRICOS {code}</div></div></div>
<div class="kv"><span>Tuition</span><span>{fee}</span><span>Intakes</span><span{a(5) if i == 1 else ""}>{intakes}</span><span>Entry</span><span>{entry}</span><span>Why this course</span><span>{why}</span></div>{f'<div class="un"{a(4)}>{un}</div>' if un else ''}</div>'''
    b = (blk(1, "HU", B, "Harbourside University", "Bachelor of Nursing", "000001A", "A$36,900 a year (2026 fee) &#183; A$38,100 (2027 fee)", "Mar 2027 &#183; Jul 2027 &#183; Nov 2027", "IELTS 7.0 (no band under 7.0); " + ('<span class="ok">appears to meet the published academic minimum</span>' if personal else "academic minimum varies by country"), "Clinical placements in Sydney hospitals; July start.")
         + blk(2, "CH", P, "City College of Health Sciences", "Bachelor of Nursing (Pre-Registration)", "000003C", "A$32,000 a year (2026 fee)", "Mar 2027 &#183; Jul 2027 &#183; Oct 2027", "IELTS 7.0; " + ('<span class="mute">not assessed: manual check</span>' if personal else "academic minimum varies by country"), "Lowest fee of the options.")
         + blk(3, "NS", R, "North Shore University", "Bachelor of Nursing", "000005E", "A$44,800 a year (2026 fee)", "Feb 2027 &#183; Jul 2027", "IELTS 7.0", "Larger campus; strong graduate outcomes.", "Does not meet: " + ("above the student&#8217;s budget" if personal else "above the A$40,000 budget used for this search") + " (A$4,800 over)"))
    sub = "Bachelor of Nursing &#183; Sydney &#183; Fees in AUD, tuition only"
    return f'''<div class="pg" style="width:794px;height:1123px">{pdf_head(personal, sub)}<div style="padding:0 40px;display:flex;flex-direction:column;gap:10px;flex:1;min-height:0"{a(3)}>{note}{b}</div>
<div class="disc" style="padding:8px 40px 10px"{a(6)}>{DISC} {"Assessments shown compare the profile with published requirements only; the provider makes the final decision." if personal else "No individual eligibility assessment has been performed for this general proposal."}</div>{pdf_foot(1, 2, 7)}</div>'''

board("V3-13-PdfA-General", "V3-13. Template A (A4 landscape), page 1, General: branch header and footer, fee year, intakes in order", 1123, 794, pdfA(False), kind="pdf", pdf=True)
board("V3-14-PdfA-Personalised", "V3-14. Template A (A4 landscape), page 1, Personalised", 1123, 794, pdfA(True), kind="pdf", pdf=True)
board("V3-15-PdfB-General", "V3-15. Template B (A4 portrait), page 1, General", 794, 1123, pdfB(False), kind="pdf", pdf=True)
board("V3-16-PdfB-Personalised", "V3-16. Template B (A4 portrait), page 1, Personalised", 794, 1123, pdfB(True), kind="pdf", pdf=True)


# ---------- V3-17 Dashboard greeting in branch time (FB-8A.01) ----------
dsh = f"""<span class="sample">Sample data. Mockup v3</span>
<div{a(1)}><h1>Good morning, Saroj</h1><p class="muted" style="margin:4px 0 0">Counsellor &#183; Monday 30 November 2026 &#183; 9:44 am</p></div>
<p class="small" style="margin:0"{a(2)}>Times shown in Kathmandu time, UTC+05:45 &#183; <a href="#">Change</a></p>
<section class="hero"><h2>Describe the course you want</h2><form class="searchrow" onsubmit="return false"><input class="q" aria-label="Describe the course you want" placeholder="For example: Master of Data Science in Sydney under $45,000 a year"><button class="btn primary" type="button">Search</button></form></section>
<div class="notice"{a(3)}><p><b>Was:</b> &#8220;Good afternoon&#8221; and the Melbourne date for a counsellor in Kathmandu at 9:44 am (Feedback 8A.01). <b>Now:</b> the greeting, the date and every time follow the display time zone (personal choice, else the branch, then the office, then the organisation; S1-Portal-Admin-Config section 9.2).</p></div>"""
board("V3-17-DashboardLocalTime", "V3-17. Dashboard: greeting, date and time in the branch time zone (Feedback 8A.01 screen confirmed)", 1440, 640, shell("Dashboard", dsh, clock=("Mon 30 Nov 2026, 9:44 am", "Kathmandu time, UTC+05:45")))

# ---------- write ----------
manifest = []
for bd in BOARDS:
    css = PDFCSS if bd["pdf"] else CSS
    name = bd["name"]
    with open(os.path.join(ROOT, "project", name + ".dc.html"), "w", encoding="utf-8") as f:
        f.write(dc_file(bd["title"], bd["w"], bd["h"], bd["body"], css, None))
    with open(os.path.join(PREV, name + ".html"), "w", encoding="utf-8") as f:
        f.write(preview_file(bd["title"], bd["w"], bd["h"], bd["body"], css, None))
    manifest.append({k: bd[k] for k in ("name", "title", "w", "h", "kind")})
with open(os.path.join(PREV, "manifest.json"), "w") as f:
    json.dump(manifest, f, indent=1)
print(len(BOARDS), "boards")
