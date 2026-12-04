"""Extract 25+ adults with professional (SCHL=23) or doctorate (SCHL=24) degrees
from the 2024 ACS 1-year national person files inside csv_pus.zip.
Usage: python3 -I extract.py <zip path> <out csv>
"""
import csv
import io
import sys
import zipfile

zpath, out = sys.argv[1], sys.argv[2]
keep = ["SERIALNO", "SPORDER", "PWGTP", "SEX", "AGEP", "SCHL", "OCCP", "FOD1P", "ESR"]
n_all = 0
w_all = {"1": 0, "2": 0}
with zipfile.ZipFile(zpath) as z, open(out, "w", newline="") as fo:
    wr = csv.writer(fo)
    wr.writerow(keep)
    for name in ("psam_pusa.csv", "psam_pusb.csv"):
        with z.open(name) as f:
            rd = csv.DictReader(io.TextIOWrapper(f, encoding="utf-8"))
            for r in rd:
                if int(r["AGEP"]) < 25:
                    continue
                n_all += 1
                w_all[r["SEX"]] += int(r["PWGTP"])
                if r["SCHL"] in ("23", "24"):
                    wr.writerow([r[k] for k in keep])
print("records 25+:", n_all)
print("weighted 25+ men:", w_all["1"], "women:", w_all["2"])
