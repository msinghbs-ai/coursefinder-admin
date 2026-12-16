#!/usr/bin/env python3
"""S2-Fee scorer v2 for S1-Build FE6 (E3 columns plus amount_quoted, page_names_international, row_kind), 16 Dec 2026.

Changes from score_e3_amount_lines.py (v1), all toward holding:
  - keys come from PC-FEE-178-DISPOSITION.csv (the assigned 178), not only S2-FEE-DISPOSITIONS.csv;
  - first_year is its own verdict FIRST_YEAR_HELD (PC #3153 D-CQU-2: never annual), no longer in the annual family;
  - FE6 carries no page text: amount_line may be empty, and then amount_quoted=true stands for "the amount is on the stored line";
  - a bare '$' is recorded as currency DOLLAR (the platform's configured aud_rx decides AUD at proof time); any other code is NOT_AUD;
  - an amount line that names no audience is AUDIENCE_UNSTATED_ON_LINE (needs the page view or a heading proof), kept apart from DOMESTIC_ON_LINE.
Reads only the two CSVs; writes no data and runs no SQL.
Usage: python3 score_fe6_amount_lines.py <FE6.csv> <PC-FEE-178-DISPOSITION.csv> > scored.csv   (per-line verdicts; a per-key summary goes to stderr)
"""
import csv, re, sys, collections

TOTAL = {"total", "course", "total_indicative"}
PER_PERIOD = {"semester", "trimester", "session", "term", "unit", "credit_point", "study_period"}
ANNUAL = {"year", "annual", "per_year"}
ORDER = ["CANDIDATE_2027", "CANDIDATE_2026_FILL", "FIRST_YEAR_HELD", "PER_PERIOD_AS_PRINTED", "TOTAL_NOT_ANNUAL", "PERIOD_UNPRINTED", "YEAR_UNPRINTED",
         "OTHER_YEAR", "AUDIENCE_UNSTATED_ON_LINE", "DOMESTIC_ON_LINE", "NOT_AUD", "AMOUNT_NOT_QUOTED", "NO_CRICOS", "NOT_OWN_HOST", "NO_EVIDENCE",
         "NO_AMOUNT_LINE", "NO_PAGE_TEXT", "NOT_ASSIGNED"]


def verdict(r: dict, known: set) -> str:
    if (r.get("cricos") or "").strip().upper() not in known:
        return "NOT_ASSIGNED"
    kind = (r.get("row_kind") or "AMOUNT_LINE").strip().upper()
    if kind != "AMOUNT_LINE":
        return "NO_PAGE_TEXT" if "TEXT" in kind else "NO_AMOUNT_LINE"
    if not (r.get("evidence_id") or "").strip() or not re.fullmatch(r"[0-9a-f]{64}", (r.get("sha256") or "").strip()):
        return "NO_EVIDENCE"
    if (r.get("own_host") or "").strip().lower() != "true":
        return "NOT_OWN_HOST"
    if (r.get("cricos_on_document") or "").strip().lower() != "true":
        return "NO_CRICOS"
    line, amount = r.get("amount_line") or "", (r.get("amount") or "").strip()
    quoted = (r.get("amount_quoted") or "").strip().lower() == "true" if not line else amount.replace(",", "") in line.replace(",", "")
    if not re.fullmatch(r"[0-9]{1,9}(\.[0-9]{1,2})?", amount) or not quoted:
        return "AMOUNT_NOT_QUOTED"
    cur = (r.get("currency") or "").strip().upper()
    if cur not in ("AUD", "$", "A$"):
        return "NOT_AUD"
    aud = (r.get("audience") or "").strip().lower()
    if aud == "domestic":
        return "DOMESTIC_ON_LINE"
    if aud != "international":
        return "AUDIENCE_UNSTATED_ON_LINE"
    year = (r.get("printed_year") or "").strip()
    if not re.fullmatch(r"20[0-9]{2}", year):
        return "YEAR_UNPRINTED"
    period = (r.get("period_label") or "").strip().lower()
    if not period:
        return "PERIOD_UNPRINTED"
    if period == "first_year":
        return "FIRST_YEAR_HELD"
    if period in TOTAL:
        return "TOTAL_NOT_ANNUAL"
    if period in PER_PERIOD or period not in ANNUAL:
        return "PER_PERIOD_AS_PRINTED"
    return {"2027": "CANDIDATE_2027", "2026": "CANDIDATE_2026_FILL"}.get(year, "OTHER_YEAR")


def main() -> None:
    keys = {r["cricos"].strip().upper(): r for r in csv.DictReader(open(sys.argv[2], newline=""))}
    best, w = {}, csv.writer(sys.stdout)
    w.writerow(["cricos", "provider", "evidence_id", "line_no", "audience", "printed_year", "amount", "currency", "period_label", "verdict"])
    for r in csv.DictReader(open(sys.argv[1], newline="")):
        code, v = (r.get("cricos") or "").strip().upper(), verdict(r, set(keys))
        w.writerow([code, keys.get(code, {}).get("provider", ""), r.get("evidence_id", ""), r.get("line_no", ""), r.get("audience", ""),
                    r.get("printed_year", ""), r.get("amount", ""), r.get("currency", ""), r.get("period_label", ""), v])
        if code not in best or ORDER.index(v) < ORDER.index(best[code]):
            best[code] = v
    c = collections.Counter(best.values())
    print("per-key best verdict:", dict(sorted(c.items(), key=lambda kv: ORDER.index(kv[0]))), "keys", len(best), file=sys.stderr)


if __name__ == "__main__":
    main()
