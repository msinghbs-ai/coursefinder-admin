"""Phase 2a build-target boards (PC-20261130-PORTAL-PHASE2A-AUTHORISED), S1-Portal-UX-Search, 30 Nov 2026.

Only the approved Phase 2a scope is drawn:
  - Feedback 8A/8B search corrections (CR-S1 to CR-S6, CR-C1, CR-C2) on public.portal_course_search_v2;
  - S6a personal time zone (FB-8A.01);
  - S7a student-country quick-select (FB-8A.02).
Held features are left out on purpose: branch chip, branding, profile strip, Report an issue, My reports, proposal changes.
The live Portal's own look is approximated (indigo menu, teal Search); only the marked elements are in scope.
Usage: python3 gen_p2a.py <canvas_root> <preview_dir> <local_logo>
"""
import os, re, sys, json, tempfile, importlib.util

ROOT, PREV, LOGO_LOCAL = sys.argv[1], sys.argv[2], sys.argv[3]
here = os.path.dirname(os.path.abspath(__file__))
tmp = tempfile.mkdtemp()
sys.argv = [sys.argv[0], os.path.join(tmp, "c"), os.path.join(tmp, "p"), LOGO_LOCAL]
spec = importlib.util.spec_from_file_location("g", os.path.join(here, "gen_boards.py"))
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)          # builds the v3 boards into a temp folder; we reuse its pieces
g.BOARDS.clear()
a, chip, tile = g.a, g.chip, g.tile
os.makedirs(os.path.join(ROOT, "project"), exist_ok=True)
os.makedirs(PREV, exist_ok=True)

P2A_CSS = g.CSS + r"""
.side{background:#23205a}
.nav a[aria-current="page"]{background:#3a3680}
.btn.primary{background:#12806a;border-color:#12806a}
.brandtext{color:#fff;font-size:19px;font-weight:700;padding:6px 6px 0}
.brandtext span{display:block;color:#c9c6ee;font-size:13px;font-weight:600;margin-top:4px}
.scope{align-self:flex-start;background:#e8f4f1;color:#1d5c4e;border:1px solid #b7ddd3;border-radius:8px;padding:4px 10px;font-size:12.5px;font-weight:600}
.tzrow{display:flex;justify-content:space-between;align-items:center;gap:12px;min-height:52px;padding:8px 12px;border:1.5px solid #e6e2e3;border-radius:12px;background:#fff;font-size:14.5px}
.tzrow.on{border-color:#12806a;background:#f1faf7}
.tzrow small{color:#5f595a}
.optlist{border:1.5px solid #cfc8c9;border-radius:10px;background:#fff;max-height:none;font-size:14.5px}
.optlist div{padding:9px 14px;border-bottom:1px solid #f1eeee;display:flex;justify-content:space-between;align-items:center}
.optlist .grp{background:#f7f5f5;font-size:12px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#5f595a}
.optlist .hit{background:#eef6ff;font-weight:700}
.pin{border:0;background:none;color:#7a4b00;font-size:13px;font-weight:600;cursor:pointer}
"""

LIVE_NAV = ["Dashboard", "Courses", "Entry Requirements", "Universities &amp; Providers", "Scholarships", "Saved courses", "Proposals"]

def shell2(active, content):
    nav = "".join(f'<a href="#"{" aria-current=\"page\"" if l.startswith(active) else ""}>{l}</a>' for l in LIVE_NAV)
    return f"""<div class="app" style="min-height:100%">
<aside class="side"><div class="brandtext">StudySearch<span>StudySearch Portal</span></div><nav class="nav" aria-label="Portal">{nav}</nav></aside>
<div class="main"><header class="top"><span class="spacer"></span><span class="who">Saroj <span class="role">Counsellor</span></span><a class="btn sm" href="#">Sign out</a></header>
<div class="content">{content}</div></div></div>"""

def no_report(html):
    return re.sub(r'<button type="button" class="report"[^>]*>.*?</button>', '', html, flags=re.S)

SCOPE = '<span class="scope">Phase 2a build target. Sample data; fictional providers. Only numbered elements are in scope; keep the live Portal styles.</span>'

def card(c, alt=False, ann=None):
    return no_report(g.course_card(c, alt=alt, ann=ann))

HELP = '<p class="muted small" style="margin:6px 0 0">Describe the course, not the student. Don&#8217;t type names or contact details.</p>'  # S6c screen part (Admin-Config 25.3 item 2); built in Pilot #1822

def hero(q, chips, ann_chips=None, ann_q=None):
    return g.search_hero(q, chips, ann_q=ann_q, ann_chips=ann_chips).replace('</form>', '</form>' + HELP, 1)

def statement(text, sort_default="Best match", ann_s=None, ann_sort=None, note=""):
    opts = ["Best match", "Study level, then fee (lowest first)", "Fee, lowest first", "Fee, highest first", "Next intake"]
    o = "".join(f'<option{" selected" if x == sort_default else ""}>{x}</option>' for x in opts)
    return f'''<div class="statement"><p{a(ann_s) if ann_s else ''}>{text}</p><label class="sort"{a(ann_sort) if ann_sort else ''}>Sort <select aria-label="Sort">{o}</select></label></div>{note}'''

# P2A-01 Prompt F with a typo
c = f"""{SCOPE}<h1>Courses</h1>
{hero("Bachelor of Nursing Sydne under 40k July", g.chips_f, ann_q=1, ann_chips=2)}
{statement("3 Bachelor of Nursing courses in Sydney under A$40,000 a year with a July intake.", ann_s=3, ann_sort=4, note='<p class="muted small" style="margin:0">A level was typed, so the default sort is Best match (D-PUX-2).</p>')}
<div class="grid">{card(g.f_exact[0], ann={"card": 5, "intakes": 6})}{card(g.f_exact[1])}{card(g.f_exact[2])}</div>
{no_report(g.altbox(2, [("Misses the July intake", card(g.f_alt_intake[0], alt=True, ann={"unmet": 8})), ("Over budget", card(g.f_alt_budget[0], alt=True))], open_=True, ann=7))}"""
g.board("P2A-01-SearchExact", "P2A-1. Courses: Prompt F with a typo (CR-S1, CR-S3, CR-S4, CR-S5, CR-C1, CR-C2)", 1440, 1678, shell2("Courses", c))

# P2A-02 Prompt E no exact
c = f"""{SCOPE}<h1>Courses</h1>
{hero("Master of Data Science under 60,000 Hobart", g.chips_e, ann_chips=1)}
<div class="notice"{a(2)}><p style="font-size:18px;font-weight:700">No Master of Data Science courses in Hobart under A$60,000 a year.</p>
<p class="muted">Nothing meets all four of your filters. You can change one. Nothing changes until you choose.</p>
<div class="acts"{a(3)}><button type="button" class="btn">Remove &#8220;Hobart&#8221; &#183; shows 41 courses</button><button type="button" class="btn">Widen Hobart to Tasmania &#183; shows 1 course</button><button type="button" class="btn">Remove the programme &#183; shows 3 courses in Hobart</button></div></div>
{no_report(g.altbox(3, [("Master of Data Science outside Hobart", "".join(card(x, alt=True) for x in g.e_city)), ("Related programmes in Hobart", card(g.e_rel[0], alt=True, ann={"unmet": 5}))], open_=True, ann=4))}"""
g.board("P2A-02-SearchNoExact", "P2A-2. Courses: Prompt E, no exact match (CR-S2, CR-S4)", 1440, 1221, shell2("Courses", c))

# P2A-03 Prompt D fee year and length (no profile strip in Phase 2a)
c = f"""{SCOPE}<h1>Courses</h1>
{hero("Master of Data Science under 40,000 2027 Melbourne only 1.5 years", g.chips_d, ann_chips=1)}
{statement("1 Master of Data Science course in Melbourne, 18 months, with a 2027 fee under A$40,000 a year.", ann_s=2)}
<div class="grid">{card(g.d_exact[0], ann={"card": 3})}</div>
{no_report(g.altbox(2, [("Misses the length", card(g.d_alt[0], alt=True, ann={"unmet": 5})), ("No 2027 fee published", card(g.d_alt[1], alt=True, ann={"unmet": 6}))], open_=True, ann=4))}"""
g.board("P2A-03-SearchFeeYearLength", "P2A-3. Courses: Prompt D, fee year and length are hard filters (CR-S1, CR-S3)", 1440, 1406, shell2("Courses", c))

# P2A-04 unresolved place
c = f"""{SCOPE}<h1>Courses</h1>
{hero("Master of Data Science Kensingtn", g.chips_u, ann_chips=1)}
<div class="notice"{a(2)}><p style="font-weight:700">Choose the place you meant to see exact matches.</p><p class="muted">&#8220;Kensingtn&#8221; is close to two places. Nothing is listed as a match until you choose one or ignore the word.</p></div>"""
g.board("P2A-04-SearchUnresolved", "P2A-4. Courses: an unclear place is asked about, never guessed (CR-S5)", 1440, 700, shell2("Courses", c))

# P2A-05 Prompt I default sort level then fee
i_cards = [
 dict(ini="HU", col=g.B, title="Bachelor of Social Work", code="000031S", prov="Harbourside University (sample)", tags=["Bachelor", "Sydney, NSW", "4 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$31,200 a year", feenote="2026 fee", meets=["Social Work"]),
 dict(ini="WP", col=g.G, title="Bachelor of Social Work (Honours)", code="000032T", prov="Western Plains University (sample)", tags=["Bachelor", "Melbourne, VIC", "4 years", "Intakes: Mar 2027"], fee="A$36,400 a year", feenote="2026 fee", meets=["Social Work"]),
 dict(ini="CH", col=g.P, title="Master of Social Work (Qualifying)", code="000033U", prov="City College of Health Sciences (sample)", tags=["Master", "Adelaide, SA", "2 years", "Intakes: Feb 2027 · Jul 2027"], fee="A$29,800 a year", feenote="2026 fee", meets=["Social Work"]),
 dict(ini="NS", col=g.R, title="Master of Social Work (Qualifying)", code="000034V", prov="North Shore University (sample)", tags=["Master", "Sydney, NSW", "2 years", "Intakes: Feb 2027"], fee="A$38,900 a year", feenote="2026 fee", meets=["Social Work"]),
]
c = f"""{SCOPE}<h1>Courses</h1>
{hero("Social Work", chip("Programme: Social Work"), ann_chips=1)}
{statement("46 Social Work courses.", sort_default="Study level, then fee (lowest first)", ann_sort=2, note='<p class="muted small" style="margin:0">No level was typed, so the default sort is Study level, then fee, lowest first (D-PUX-2). Bachelor courses come before Master courses; within each level the lowest annual fee comes first, and courses with no fee come last in their level.</p>')}
<div class="grid"{a(3)}>{"".join(card(x) for x in i_cards)}</div>"""
g.board("P2A-05-SearchDefaultSort", "P2A-5. Courses: Prompt I, default sort is study level then fee when no level is typed (CR-S6)", 1440, 957, shell2("Courses", c))

# P2A-06 mobile Prompt F
mtop = '<div class="m-top"><div class="m-row"><b style="font-size:17px">StudySearch</b><span class="spacer" style="flex:1"></span><button type="button" class="btn sm" aria-label="Menu">Menu</button></div></div>'
m = f"""<div style="width:412px;min-height:100%;background:#f7f5f5">{mtop}<div class="m-content">{SCOPE}
<form class="searchrow" onsubmit="return false"><input class="q" style="min-width:0;height:48px;font-size:15px" aria-label="Describe the course" value="Bachelor of Nursing Sydne under 40k July"><button class="btn primary" type="button">Search</button></form>{HELP}
<div class="hscroll"{a(1)}>{g.chips_f}</div>
<p style="margin:0;font-size:16px;font-weight:700"{a(2)}>3 Bachelor of Nursing courses in Sydney under A$40,000 a year with a July intake.</p>
<label class="sort">Sort <select aria-label="Sort" style="flex:1"><option>Best match</option></select></label>
{no_report(g.m_card(g.f_exact[0]))}{no_report(g.m_card(g.f_exact[1]))}{no_report(g.m_card(g.f_exact[2]))}
<details class="altbox"{a(3)}><summary><span>Not exact matches: 2 courses</span><span class="btn sm">Show</span></summary><div class="agroup">{no_report(g.m_card(g.f_alt_intake[0], alt=True))}{no_report(g.m_card(g.f_alt_budget[0], alt=True))}</div></details>
</div></div>"""
g.board("P2A-06-SearchMobile", "P2A-6. Courses at 412 px: Prompt F, chips scroll, alternatives collapsed", 412, 1197, m, kind="phone")

# P2A-07 Course details: S7a quick-select, intakes in order, fee year
dd = f"""<div style="position:relative;height:1100px;overflow:hidden">{g.noann(shell2("Courses", no_report(g.c1.replace('open>', '>'))))}<div class="dim"></div>
<aside class="drawer" style="width:560px" aria-label="Course details"><div class="dh">{tile("HU", g.B)}<div style="flex:1"><h2>Bachelor of Nursing</h2><p class="prov" style="margin:0">Harbourside University (sample) &#183; CRICOS 000001A</p></div><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="db">{SCOPE}
<dl class="dl" style="grid-template-columns:140px 1fr">
<dt>Tuition</dt><dd{a(1)}><b>A$36,900 a year</b> (2026 fee)<br><span class="muted small">A$38,100 a year (2027 fee) &#183; tuition only</span></dd>
<dt>Intakes</dt><dd{a(2)}>Mar 2027 &#183; Jul 2027 &#183; Nov 2027<br><span class="muted small">In date order with the year. A month with no year is placed at its next occurrence.</span></dd>
<dt>Academic entry</dt><dd><span class="lab" style="font-weight:600;font-size:13.5px">Student&#8217;s country of education</span>
<div class="qs" style="margin:6px 0"{a(3)}><button type="button" class="qbtn">India</button><button type="button" class="qbtn on">Nepal</button><button type="button" class="qbtn">Show all countries</button></div>
<span class="muted small">Shown first: your own pins, then the Platform Admin&#8217;s list (India, Nepal).</span></dd>
</dl></div></aside></div>"""
g.board("P2A-07-DetailsQuickSelect", "P2A-7. Course details: quick-select row (S7a), intakes in date order (CR-C1), fee year (CR-C2)", 1440, 1100, dd)

# P2A-08 Show all countries list: A to Z place kept, pins
lst = f"""<div style="position:relative;height:1000px;overflow:hidden">{g.noann(shell2("Courses", no_report(g.c1.replace('open>', '>'))))}<div class="dim"></div>
<aside class="drawer" style="width:560px" aria-label="Choose a country"><div class="dh"><h2 style="flex:1">Student&#8217;s country of education</h2><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="db">{SCOPE}<input class="inp" aria-label="Find a country" placeholder="Type to find a country">
<div class="optlist"{a(1)}><div class="grp">Shown first</div><div>Bangladesh <button type="button" class="pin">&#9733; Unpin</button></div><div>India <span class="muted small">Admin list</span></div><div>Nepal <span class="muted small">Admin list</span></div>
<div class="grp">All countries A to Z</div><div>Namibia <button type="button" class="pin">&#9734; Pin</button></div><div>Nauru <button type="button" class="pin">&#9734; Pin</button></div><div class="hit"{a(2)}>Nepal <span><span class="muted small">also shown first</span> <button type="button" class="pin">&#9734; Pin</button></span></div><div>Netherlands <button type="button" class="pin">&#9734; Pin</button></div><div>New Caledonia <button type="button" class="pin">&#9734; Pin</button></div></div>
<p class="muted small" style="margin:0"{a(3)}>Order: your pins, then the Admin list (portal.priority_source_countries), without repeats, up to 8 countries (portal.quick_select_max). Pins are saved to your account. Every live country is listed A to Z.</p>
</div></aside></div>"""
g.board("P2A-08-CountryListAtoZ", "P2A-8. Show all countries: your pins then the Admin list, every country also in its A to Z place (S7a, FB-8A.02)", 1440, 1000, lst)

# P2A-09 Dashboard in personal time zone
dsh = f"""{SCOPE}
<div{a(1)}><h1>Good morning, Saroj</h1><p class="muted" style="margin:4px 0 0">Counsellor &#183; Monday 30 November 2026 &#183; 9:44 am</p></div>
<p class="small" style="margin:0"{a(2)}>Times shown in Kathmandu time &#183; <a href="#">Change</a></p>
<section class="hero"><h2>Describe the course you want</h2><form class="searchrow" onsubmit="return false"><input class="q" aria-label="Describe the course you want" placeholder="For example: Master of Data Science in Sydney under $45,000 a year"><button class="btn primary" type="button">Search</button></form>{HELP}</section>"""
g.board("P2A-09-DashboardTimeZone", "P2A-9. Dashboard: greeting, date and time in the person's time zone (S6a, FB-8A.01)", 1440, 560, shell2("Dashboard", dsh))

# P2A-10 time zone picker desktop
tz = f"""<div style="position:relative;height:900px;overflow:hidden">{g.noann(shell2("Dashboard", dsh))}<div class="dim"></div>
<div class="modal" role="dialog" aria-label="Choose your time zone" style="width:640px"><div class="mh"><h2>Times shown in</h2><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<div class="mb">{SCOPE}<input class="inp" aria-label="Find a time zone" value="Kath"{a(1)}>
<div class="tzrow on"{a(2)}><span><b>Kathmandu</b> <small>Asia/Kathmandu</small></span><span>UTC+05:45 &#183; now 9:44 am</span></div>
<div class="tzrow"><span><b>Use the Portal default</b> <small>Australia/Melbourne</small></span><span>UTC+11:00 &#183; now 2:59 pm</span></div>
<p class="muted small" style="margin:0"{a(3)}>Names and offsets come from the database list (portal_timezones_v1). Dates of intakes and deadlines are never changed by this choice; only times are.</p>
</div><div class="mf"><button type="button" class="btn">Cancel</button><button type="button" class="btn primary">Save</button></div></div></div>"""
g.board("P2A-10-TimeZonePicker", "P2A-10. Time zone choice (S6a): database list, current offset and time, Portal default", 1440, 900, tz)

# P2A-11 time zone picker at 412
tzm = f"""<div style="width:412px;height:900px;position:relative;background:#f7f5f5;overflow:hidden">{mtop}<div class="dim"></div>
<div class="sheet" role="dialog" aria-label="Times shown in"><span class="grab"></span><div style="padding:6px 16px 18px;display:flex;flex-direction:column;gap:12px">
<div class="m-row"><h2>Times shown in</h2><button type="button" class="btn sm" aria-label="Close">&#10005;</button></div>
<input class="inp" aria-label="Find a time zone" value="Kath"{a(1)}>
<div class="tzrow on"{a(2)}><span><b>Kathmandu</b><br><small>UTC+05:45 &#183; now 9:44 am</small></span></div>
<div class="tzrow"><span><b>Portal default (Melbourne)</b><br><small>UTC+11:00 &#183; now 2:59 pm</small></span></div>
<button type="button" class="btn primary" style="width:100%">Save</button></div></div></div>"""
g.board("P2A-11-TimeZonePickerMobile", "P2A-11. Time zone choice at 412 px (S6a)", 412, 900, tzm, kind="phone")

# P2A-12 Entry Requirements student country (S7a on every student-country list)
er = f"""{SCOPE}<h1>Entry Requirements</h1>
<div class="hero"><div style="display:flex;flex-wrap:wrap;gap:16px;align-items:flex-end">
<div class="field" style="min-width:300px"><span class="lab">Student&#8217;s country of education</span><div class="qs"{a(1)}><button type="button" class="qbtn">India</button><button type="button" class="qbtn on">Nepal</button><button type="button" class="qbtn">Show all countries</button></div></div>
<label class="field"><span class="lab">Study level</span><select class="inp" style="width:220px"><option>Bachelor</option></select></label></div>
<p class="muted small" style="margin:0"{a(2)}>The same quick-select row is used on every student-country list: Entry Requirements, Course details, Universities &amp; Providers and Proposals.</p></div>"""
g.board("P2A-12-EntryReqQuickSelect", "P2A-12. Entry Requirements: the same quick-select row on every student-country list (S7a)", 1440, 520, shell2("Entry Requirements", er))

manifest = []
# P2A-13 S6c notice and S7c Clear history (Admin-Config 24.7, 24.8; fixture units U-S6C-NOTICE, U-S7C-CLEAR). Synthetic data only (P1).
pc = f"""{SCOPE}<h1>Courses</h1>
{hero("Bachelor of Nursing in Melbourne for Priya S priya.s@example.test 0412 345 678", '<span class="chip">Bachelor</span><span class="chip">Melbourne</span><span class="chip topic">Nursing</span>', ann_q=1)}
<p class="notice" role="status"{a(2)}>We left out something that looked like personal details.</p>
{statement("12 Bachelor of Nursing courses in Melbourne.")}
<p class="muted small" style="margin:18px 0 4px">On the Dashboard:</p><section class="card" style="margin-top:0"{a(3)}><h2 style="margin-top:0">Pick up where you left off</h2>
<ul class="mini"><li>Searched &#8220;Master of Data Science in Sydney&#8221; &#183; <span class="muted small">9:12 am</span></li><li>Opened Bachelor of Nursing (Deakin University) &#183; <span class="muted small">Yesterday</span></li></ul>
<div class="actions"><button type="button" class="btn sm">Clear history</button></div>
<div role="dialog" aria-label="Clear history" class="card" style="border:2px solid #23205a;margin-top:10px"{a(4)}><p style="margin-top:0"><b>Clear your recent searches and opened items?</b> Proposals, saved courses and reports are not affected.</p><div class="actions"><button type="button" class="btn primary sm">Clear history</button><button type="button" class="btn sm">Cancel</button></div></div>
<p class="muted small"{a(5)}>After: &#8220;Cleared 37 recent items.&#8221; (the count comes from the server)</p></section>"""
g.board("P2A-13-PrivacyNoticeClearHistory", "P2A-13. S6c notice when personal details were left out of a search; S7c Clear history with a confirm step (Dashboard resume panel)", 1440, 980, shell2("Courses", pc))

for bd in g.BOARDS:
    name = bd["name"]
    with open(os.path.join(ROOT, "project", name + ".dc.html"), "w", encoding="utf-8") as f:
        f.write(g.dc_file(bd["title"], bd["w"], bd["h"], bd["body"], P2A_CSS, None))
    with open(os.path.join(PREV, name + ".html"), "w", encoding="utf-8") as f:
        f.write(g.preview_file(bd["title"], bd["w"], bd["h"], bd["body"], P2A_CSS, None))
    manifest.append({k: bd[k] for k in ("name", "title", "w", "h", "kind")})
json.dump(manifest, open(os.path.join(PREV, "manifest.json"), "w"), indent=1)
print(len(manifest), "boards")
