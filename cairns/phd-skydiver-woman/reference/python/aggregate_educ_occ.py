"""Weighted counts from the 2024 ACS 1-year PUMS person files (csv_pus.zip), adults 18+:
  1. education level by sex and age band
  2. occupation major group (from the OCCP label prefix) by sex, employed people only
Usage: python -I aggregate_educ_occ.py <zip path> <occp labels json> <out dir>
Writes acs2024_educ_by_sex_age.csv and acs2024_occ_by_sex.csv (weighted sum of PWGTP and unweighted n).
"""
import collections
import csv
import io
import json
import sys
import zipfile

zpath, labels_path, outdir = sys.argv[1], sys.argv[2], sys.argv[3]
labels = json.load(open(labels_path, encoding="utf-8"))["values"]["item"]
prefix = {code: lab.split("-", 1)[0] for code, lab in labels.items()}

SEX = {"1": "men", "2": "women"}


def educ(schl):
    if not schl.strip():
        return "missing"
    s = int(schl)
    if s <= 15:
        return "1 below high school"
    if s <= 17:
        return "2 high school or GED"
    if s <= 19:
        return "3 some college, no degree"
    return {20: "4 associate", 21: "5 bachelor", 22: "6 master",
            23: "7 professional", 24: "8 doctorate"}[s]


def ageband(a):
    for lo, hi in ((18, 24), (25, 34), (35, 44), (45, 54), (55, 64)):
        if a <= hi:
            return f"{lo}-{hi}"
    return "65+"


ed = collections.defaultdict(lambda: [0, 0])
oc = collections.defaultdict(lambda: [0, 0])
unknown_occ = set()
with zipfile.ZipFile(zpath) as z:
    names = sorted(n for n in z.namelist() if n.startswith("psam_pus") and n.endswith(".csv"))
    print("files:", names)
    for name in names:
        with z.open(name) as f:
            for r in csv.DictReader(io.TextIOWrapper(f, encoding="utf-8")):
                a = int(r["AGEP"])
                if a < 18:
                    continue
                w = int(r["PWGTP"])
                sx = SEX[r["SEX"]]
                k = (sx, ageband(a), educ(r["SCHL"]))
                ed[k][0] += w
                ed[k][1] += 1
                if r["ESR"] in ("1", "2", "4", "5"):
                    code = r["OCCP"].strip()
                    p = prefix.get(code) or prefix.get(code.zfill(4))
                    if p is None:
                        unknown_occ.add(code)
                        p = "UNKNOWN"
                    oc[(sx, p)][0] += w
                    oc[(sx, p)][1] += 1

with open(outdir + "/acs2024_educ_by_sex_age.csv", "w", newline="") as fo:
    wr = csv.writer(fo)
    wr.writerow(["sex", "age_band", "education", "weighted", "n"])
    for k in sorted(ed):
        wr.writerow([*k, *ed[k]])
with open(outdir + "/acs2024_occ_by_sex.csv", "w", newline="") as fo:
    wr = csv.writer(fo)
    wr.writerow(["sex", "occ_group_prefix", "weighted", "n"])
    for k in sorted(oc):
        wr.writerow([*k, *oc[k]])
print("education cells:", len(ed), "occupation cells:", len(oc))
print("unmatched OCCP codes among employed:", sorted(unknown_occ)[:20], len(unknown_occ))
