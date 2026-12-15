#!/usr/bin/env python3
"""S2-Fee scorer for S1-Build part 2b-2 E3 (stored amount lines), PC-V74-PARALLEL-01 v7.4.1.

Reads only S1-Build's derived export and S2-Fee's own dispositions. It writes no data and runs no SQL.

Expected input CSV (one row per course and stored document; derived values only, no page text beyond the amount line):
  cricos, evidence_id, sha256, source_url, own_host (true/false), audience (international/domestic/unstated),
  printed_year (the year printed with the amount, or empty), amount (digits, optional .dd), currency (AUD or other),
  period_label (year/annual/first_year/semester/trimester/session/term/unit/credit_point/total/course/empty),
  amount_line (the quoted line, at most 300 characters), cricos_on_document (true/false)

Verdict per key, applied in this order (the first failed check decides):
  NOT_IN_WORKLIST      the key is not in S2-FEE-DISPOSITIONS.csv
  NO_EVIDENCE          no evidence id or a malformed sha256
  NOT_OWN_HOST         not the university's own document (GOLD2; the 12:41 ruling still requires a direct link from the official site)
  NO_CRICOS            the document does not print this CRICOS code (GOLD2 match order)
  NOT_INTERNATIONAL    the audience is not proven international
  NOT_AUD              the currency is not AUD
  AMOUNT_NOT_QUOTED    the amount does not appear in the quoted line
  YEAR_UNPRINTED       no year printed with the amount (no inference)
  PERIOD_UNPRINTED     no period printed (no annual fee is inferred from a unit price)
  TOTAL_NOT_ANNUAL     a whole-course amount; it is kept as 'total', never as annual
  PER_PERIOD_AS_PRINTED  a per-period amount; kept as printed with its period (PR-A A5), never converted
  CANDIDATE_2027       printed 2027 annual: candidate for the governed route (D57 read-back decides any gain)
  CANDIDATE_2026_FILL  printed 2026 annual: candidate only where 2027 is missing, labelled 2026 (13 Dec 22:19 rule)
  OTHER_YEAR           any other printed year
Usage: python3 score_e3_amount_lines.py <s1build_e3.csv> [S2-FEE-DISPOSITIONS.csv] > E3-SCORED.csv
"""
import csv, re, sys

ANNUAL = {"year", "annual", "per_year", "first_year", "indicative_annual"}
TOTAL = {"total", "course", "total_indicative"}
PER_PERIOD = {"semester", "trimester", "session", "term", "unit", "credit_point", "study_period"}


def money_in(line: str, amount: str) -> bool:
    flat = line.replace(",", "")
    whole, _, cents = amount.partition(".")
    pat = r"\$\s?" + re.escape(whole) + (r"\." + re.escape(cents) if cents and cents != "00" else r"(\.00)?") + r"(?![0-9])"
    return re.search(pat, flat) is not None


def verdict(row: dict, known: set) -> str:
    code = (row.get("cricos") or "").strip().upper()
    if code not in known:
        return "NOT_IN_WORKLIST"
    if not (row.get("evidence_id") or "").strip() or not re.fullmatch(r"[0-9a-f]{64}", (row.get("sha256") or "").strip()):
        return "NO_EVIDENCE"
    if (row.get("own_host") or "").strip().lower() != "true":
        return "NOT_OWN_HOST"
    if (row.get("cricos_on_document") or "").strip().lower() != "true":
        return "NO_CRICOS"
    if (row.get("audience") or "").strip().lower() != "international":
        return "NOT_INTERNATIONAL"
    if (row.get("currency") or "").strip().upper() != "AUD":
        return "NOT_AUD"
    amount, line = (row.get("amount") or "").strip(), row.get("amount_line") or ""
    if not re.fullmatch(r"[0-9]{1,9}(\.[0-9]{1,2})?", amount) or not money_in(line, amount):
        return "AMOUNT_NOT_QUOTED"
    year = (row.get("printed_year") or "").strip()
    if not re.fullmatch(r"20[0-9]{2}", year):
        return "YEAR_UNPRINTED"
    period = (row.get("period_label") or "").strip().lower()
    if not period:
        return "PERIOD_UNPRINTED"
    if period in TOTAL:
        return "TOTAL_NOT_ANNUAL"
    if period in PER_PERIOD or period not in ANNUAL:
        return "PER_PERIOD_AS_PRINTED"
    return {"2027": "CANDIDATE_2027", "2026": "CANDIDATE_2026_FILL"}.get(year, "OTHER_YEAR")


def main() -> None:
    disp = sys.argv[2] if len(sys.argv) > 2 else "S2-FEE-DISPOSITIONS.csv"
    stage = {r["cricos"].strip().upper(): r for r in csv.DictReader(open(disp, newline=""))}
    w = csv.writer(sys.stdout)
    w.writerow(["cricos", "provider", "stage_before", "evidence_id", "printed_year", "amount", "period_label", "verdict"])
    for r in csv.DictReader(open(sys.argv[1], newline="")):
        code = (r.get("cricos") or "").strip().upper()
        d = stage.get(code, {})
        w.writerow([code, d.get("provider", ""), d.get("first_failed_stage", ""), r.get("evidence_id", ""), r.get("printed_year", ""),
                    r.get("amount", ""), r.get("period_label", ""), verdict(r, set(stage))])


if __name__ == "__main__":
    main()
