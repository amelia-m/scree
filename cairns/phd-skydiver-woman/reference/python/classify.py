"""Estimate the PhD share of the ACS 'Doctorate degree' category (SCHL=24) using occupation.
Usage: python3 -I classify.py <grad csv>
Groups (2018 OCC codes):
  PROF  = professional-doctorate occupations misreported as doctorate (MD, JD, DDS, DVM, PharmD, OD, DC, DPM)
  PRACT = health practice doctorates (DPT, OTD, AuD, DNP, CRNA, other therapists)
  AMBIG = could be PhD or EdD/PsyD/DMin (education administrators, K-12 teachers, psychologists, clergy)
  REST  = all other occupations, assumed PhD except a small EdD/DBA allowance
  NONE  = no occupation code (last worked more than 5 years ago or never), allocated like those with one
"""
import csv
import sys
from collections import defaultdict

PROF = {"3090", "3100", "2100", "3010", "3250", "3000", "3040", "3050", "3120"}
PRACT = {"3160", "3150", "3140", "3258", "3256", "3255", "3245"}
AMBIG = {"0230", "2310", "2320", "1821", "1822", "1825", "2040"}

# scenarios: (share of AMBIG that is non-PhD, share of REST that is non-PhD)
SCEN = {"PhD-high": (0.30, 0.03), "central": (0.50, 0.07), "PhD-low": (0.70, 0.12)}

def group(occ):
    if not occ:
        return "NONE"
    if occ in PROF:
        return "PROF"
    if occ in PRACT:
        return "PRACT"
    if occ in AMBIG:
        return "AMBIG"
    return "REST"

def run(rows, label):
    w = {s: defaultdict(int) for s in ("1", "2")}
    for r in rows:
        w[r["SEX"]][group(r["OCCP"])] += int(r["PWGTP"])
    print(f"\n== {label}")
    for s, name in (("1", "men"), ("2", "women")):
        g = w[s]
        tot = sum(g.values())
        emp = tot - g["NONE"]
        shares = {k: g[k] / emp for k in ("PROF", "PRACT", "AMBIG", "REST")}
        line = ", ".join(f"{k} {v*100:.1f}%" for k, v in shares.items())
        print(f"{name}: doctorate holders {tot:,}; with occupation {emp/tot*100:.0f}%; {line}")
        for sc, (a, rr) in SCEN.items():
            nonphd = shares["PROF"] + shares["PRACT"] + a * shares["AMBIG"] + rr * shares["REST"]
            print(f"   {sc:9s}: PhD share of category {1-nonphd:.1%} -> ~{(1-nonphd)*tot:,.0f} PhD holders")

rows = list(csv.DictReader(open(sys.argv[1])))
doc = [r for r in rows if r["SCHL"] == "24"]
run(doc, "Doctorate (SCHL=24), age 25+")
run([r for r in doc if 25 <= int(r["AGEP"]) <= 54], "Doctorate (SCHL=24), age 25-54")
