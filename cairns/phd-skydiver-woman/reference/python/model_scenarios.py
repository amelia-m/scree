"""Scenario model for women holding a doctorate and a skydiving license.

Reproduces the numbers in the claude.ai session's estimates doc (2026-12-01).
Writes expected_outputs.csv so an R rebuild can be checked against it.

Usage: python3 -I model_scenarios.py <out csv>

Logic
  true_grad_share = q / (q + k * (1 - q))     q = 0.26 (USPA 2023 survey), k = response ratio
  boost           = true_grad_share / 0.14     0.14 = US adults 25+ with an advanced degree
  rate            = base_rate_women * boost    base PhD 1.1%, any doctorate 3.5% (US women 25+)
  world rate      = US rate * 0.9 (PhD) or * 0.8 (any doctorate)
  count           = licensed women * rate
"""
import csv
import sys

Q_SURVEY_GRAD = 0.26
GEN_GRAD = 0.14
BASE = {"phd": 0.011, "any_doctorate": 0.035}
WORLD_SCALE = {"phd": 0.9, "any_doctorate": 0.8}
ADULTS = {"us": 262e6, "world": 5.7e9}

# licensed women by population: (licensed people, women's share)
POP = {
    ("us", "active"): (28_000, 0.14),
    ("world", "active"): (105_000, 0.15),
    ("us", "ever"): (85_000, 0.12),
    ("world", "ever"): (300_000, 0.14),
}

SCENARIOS = [
    ("educated_under_respond", 0.67, False),
    ("no_bias", 1.0, False),
    ("mild_over_response", 1.2, True),
    ("mild_over_response_125", 1.25, True),
    ("central", 1.35, True),
    ("moderate_over_response", 1.5, True),
    ("strong_over_response", 2.0, False),
]
# Dropped on purpose (see HANDOFF.md): k = 3.0, true grad share 10.5%, boost 0.75x.

rows = []
for name, k, plausible in SCENARIOS:
    true_grad = Q_SURVEY_GRAD / (Q_SURVEY_GRAD + k * (1 - Q_SURVEY_GRAD))
    boost = true_grad / GEN_GRAD
    for (geo, licence), (n, w) in POP.items():
        women = n * w
        for deg, base in BASE.items():
            rate = base * boost * (WORLD_SCALE[deg] if geo == "world" else 1.0)
            count = women * rate
            one_in = ADULTS[geo] / count if licence == "active" else ""
            rows.append({
                "scenario": name,
                "response_ratio": k,
                "plausible_band": plausible,
                "true_grad_share": round(true_grad, 4),
                "boost": round(boost, 3),
                "geography": geo,
                "license": licence,
                "licensed_women": round(women),
                "degree": deg,
                "rate_among_licensed_women": round(rate, 5),
                "count": round(count, 1),
                "one_in_n_adults": round(one_in) if one_in != "" else "",
            })

with open(sys.argv[1], "w", newline="") as f:
    wr = csv.DictWriter(f, fieldnames=list(rows[0]))
    wr.writeheader()
    wr.writerows(rows)
print(f"wrote {len(rows)} rows")
