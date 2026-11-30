"""Capture annotated screenshots of the v3 preview boards with headless Chrome, recording measured viewports."""
import json, sys, os
from playwright.sync_api import sync_playwright

PREV, OUT = sys.argv[1], sys.argv[2]
os.makedirs(OUT, exist_ok=True)
manifest = json.load(open(os.path.join(PREV, "manifest.json")))

ANNOTATE = r"""
() => {
  const els = [...document.querySelectorAll('[data-ann]')];
  const layer = document.createElement('div');
  layer.style.cssText = 'position:absolute;left:0;top:0;width:0;height:0;z-index:99999;pointer-events:none';
  document.body.appendChild(layer);
  const out = [];
  for (const el of els) {
    const r = el.getBoundingClientRect();
    if (!r.width || !r.height) continue;
    const x = r.left + window.scrollX, y = r.top + window.scrollY;
    const box = document.createElement('div');
    box.style.cssText = `position:absolute;left:${x-3}px;top:${y-3}px;width:${r.width+6}px;height:${r.height+6}px;border:3px solid #1565c0;border-radius:8px;box-shadow:0 0 0 2px rgba(255,255,255,.9)`;
    const tag = document.createElement('div');
    tag.textContent = el.getAttribute('data-ann');
    tag.style.cssText = `position:absolute;left:${Math.min(document.documentElement.scrollWidth-30, x+r.width-14)}px;top:${Math.max(0,y-14)}px;min-width:26px;height:26px;padding:0 6px;border-radius:13px;background:#1565c0;color:#fff;font:700 14px/26px Arial,sans-serif;text-align:center;box-shadow:0 0 0 2px #fff`;
    layer.appendChild(box); layer.appendChild(tag);
    out.push({n: el.getAttribute('data-ann'), x: Math.round(x), y: Math.round(y), w: Math.round(r.width), h: Math.round(r.height)});
  }
  return out;
}
"""
MEASURE = "() => ({innerWidth: window.innerWidth, innerHeight: window.innerHeight, clientWidth: document.documentElement.clientWidth, scrollWidth: document.documentElement.scrollWidth, devicePixelRatio: window.devicePixelRatio})"

results = {}
with sync_playwright() as p:
    br = p.chromium.launch(executable_path="/usr/bin/google-chrome", args=["--no-sandbox"])
    for b in manifest:
        if b["kind"] == "phone":
            vp, dpr = {"width": 412, "height": 915}, 2
        elif b["kind"] == "pdf":
            vp, dpr = {"width": b["w"], "height": b["h"]}, 1
        else:
            vp, dpr = {"width": 1440, "height": 900}, 1
        ctx = br.new_context(viewport=vp, device_scale_factor=dpr)
        pg = ctx.new_page()
        pg.goto("file://" + os.path.join(PREV, b["name"] + ".html"))
        pg.wait_for_timeout(300)
        m = pg.evaluate(MEASURE)
        anns = pg.evaluate(ANNOTATE)
        path = os.path.join(OUT, b["name"] + ".png")
        pg.screenshot(path=path, full_page=True)
        results[b["name"]] = {"title": b["title"], "requested_viewport": vp, "requested_dpr": dpr, "measured": m,
                              "horizontal_overflow": m["scrollWidth"] > m["clientWidth"], "annotations": anns}
        ctx.close()
    br.close()
json.dump(results, open(os.path.join(OUT, "MEASUREMENTS.json"), "w"), indent=1)
for k, v in results.items():
    print(k, v["measured"]["innerWidth"], v["measured"]["clientWidth"], v["measured"]["devicePixelRatio"], "overflow" if v["horizontal_overflow"] else "", len(v["annotations"]))
