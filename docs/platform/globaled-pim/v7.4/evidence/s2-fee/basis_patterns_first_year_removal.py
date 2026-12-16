#!/usr/bin/env python3
"""S2-Fee, 16 Dec 2026 (S2BR-67 §3; S1-Build #3204 step 7): remove first-year wording from a fees.basis_patterns value.

fees.basis_patterns is a list of regular-expression fragments; the proof joins them as \\m(a|b|...)\\M (security.reader_rule_regex_v1, 'words').
Today the platform row (row 103) proves an ANNUAL basis from "first year" / "year 1", which turns first-year fees into annual ones (D-CQU-2).

Input: the read-before value (a JSON list) of ONE row (global or a provider). Output (stdout, JSON): the proposed new list, and a report.
An entry that matches a first-year alias and nothing annual is dropped. An entry that matches both (e.g. "annual|year 1") is NOT edited by this
script: it is reported MIXED for a person to split. Nothing is saved; the save is a named operator's, through security.reader_rule_set_v1.
Checks after the change: no first-year alias matches; every annual phrase the old value matched still matches. Exit 1 on MIXED or a failed check.
Usage: python3 -I basis_patterns_first_year_removal.py '<json list>'
"""
import json, re, sys

FIRST_YEAR = ["first year", "first-year", "First Year", "1st year", "1st-year", "year 1", "Year 1", "year one", "first year of study"]
ANNUAL = ["per year", "a year", "annual", "annually", "per annum", "yearly", "each year", "per calendar year", "annual fee", "per academic year"]


def py(fragment: str) -> str:
    # PostgreSQL ARE word markers and classes -> Python
    s = fragment.replace(r"\m", r"\b").replace(r"\M", r"\b").replace(r"\y", r"\b").replace("[[:space:]]", r"\s").replace("[[:digit:]]", r"\d")
    return s


def joined(values):
    vals = [v for v in values if v.strip()]
    return re.compile(r"\b(" + "|".join(py(v) for v in vals) + r")\b", re.I) if vals else None


def main():
    old = json.loads(sys.argv[1])
    keep, dropped, mixed = [], [], []
    for v in old:
        rx = re.compile(r"\b(" + py(v) + r")\b", re.I)
        fy = [a for a in FIRST_YEAR if rx.search(a)]
        an = [a for a in ANNUAL if rx.search(a)]
        if fy and an:
            mixed.append({"entry": v, "first_year_hits": fy, "annual_hits": an}); keep.append(v)
        elif fy:
            dropped.append({"entry": v, "first_year_hits": fy})
        else:
            keep.append(v)
    o, n = joined(old), joined(keep)
    lost = [a for a in ANNUAL if o and o.search(a) and not (n and n.search(a))]
    still = [a for a in FIRST_YEAR if n and n.search(a)]
    ok = not mixed and not lost and not still
    print(json.dumps({"new_value": keep, "dropped": dropped, "mixed": mixed, "annual_phrases_lost": lost, "first_year_still_matched": still,
                      "result": "PASS" if ok else "NEEDS_PERSON"}, indent=1))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
