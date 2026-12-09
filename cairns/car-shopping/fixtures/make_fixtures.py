#!/usr/bin/env python3
"""Build and check the v0 cost-engine fixtures for the car shopping cost comparer.

Usage:
    python3 -I make_fixtures.py build   # compute every case, write fixtures.json, then check it
    python3 -I make_fixtures.py check   # re-read fixtures.json and check it (exit 1 on any failure)
    python3 -I make_fixtures.py check OTHER.json   # check another copy (used to prove the check can fail)

The check does four things for every case:
  1. every input name the case's calculator needs exists in the case (a typo fails loudly);
  2. the reference calculator reproduces every expected output within its tolerance;
  3. every published figure recorded beside an expected output lies within the stated
     published tolerance of the derived value (so a disagreement by rounding is visible);
  4. every listed common mistake, recomputed by its own wrong formula, falls OUTSIDE the
     tolerance of the output it names (so a test built on the case would catch it).

Money is computed with Decimal and rounded half up to cents where the convention says so.
Written 2026-12-02 for part E of the follow-up task contract v1.0.
"""

import json
import math
import sys
from decimal import ROUND_HALF_UP, Decimal as D, getcontext
from pathlib import Path

getcontext().prec = 50
HERE = Path(__file__).resolve().parent
OUT = HERE / "fixtures.json"
CENT = D("0.01")


def cents(x):
    return D(x).quantize(CENT, rounding=ROUND_HALF_UP)


def f(x):
    """Decimal to float for JSON, keeping cents exact."""
    return float(x)


# ---------------------------------------------------------------------------
# Reference calculators (one per formula group)
# ---------------------------------------------------------------------------

def loan(inp):
    """Amortized loan. Convention: payment rounded to cents; each month's interest
    rounded to cents; payments 1..n-1 equal; the final payment clears the balance."""
    P, apr, n = D(str(inp["principal"])), D(str(inp["apr"])), int(inp["term_months"])
    r = apr / 12
    if r == 0:
        pmt = cents(P / n)
    else:
        pmt = cents(P * r / (1 - (1 + r) ** -n))
    bal = P
    total_int = D(0)
    balances = {0: P}
    for k in range(1, n):
        i = cents(bal * r)
        total_int += i
        bal = bal - (pmt - i)
        balances[k] = bal
    i_last = cents(bal * r)
    total_int += i_last
    final = bal + i_last
    balances[n] = D(0)
    out = {
        "payment": f(pmt),
        "final_payment": f(final),
        "total_interest": f(total_int),
        "total_of_payments": f(pmt * (n - 1) + final),
    }
    for k in inp.get("balance_after_months", []):
        out[f"balance_after_{k}"] = f(balances[k])
    return out


def loan_balance_closed_form(P, apr, n, pmt, k):
    """Second method for the balance: closed form with the rounded payment, no
    per-month rounding. Used to set the balance tolerance, not as the reference."""
    P, r = D(str(P)), D(str(apr)) / 12
    if r == 0:
        return P - D(str(pmt)) * k
    g = (1 + r) ** k
    return P * g - D(str(pmt)) * (g - 1) / r


def lease(inp):
    """Closed-end lease, Regulation M sequence (12 CFR 1013.4(f))."""
    gross = D(str(inp["gross_cap_cost"]))
    red = D(str(inp["cap_cost_reduction"]))
    res = D(str(inp["residual_value"]))
    n = int(inp["term_months"])
    mf = D(str(inp["money_factor"]))
    tax = D(str(inp["monthly_tax_rate"]))
    adj = gross - red
    dep = adj - res
    rent = (adj + res) * mf * n
    base = cents((dep + cents(rent)) / n)
    mtax = cents(base * tax)
    return {
        "adjusted_cap_cost": f(adj),
        "depreciation_and_amortized": f(dep),
        "average_monthly_rent_charge": f(cents((adj + res) * mf)),
        "rent_charge": f(cents(rent)),
        "total_of_base_payments": f(dep + cents(rent)),
        "base_monthly_payment": f(base),
        "monthly_tax": f(mtax),
        "total_monthly_payment": f(base + mtax),
    }


def lease_total_of_payments(inp):
    """Regulation M 'total of payments': amount due at signing minus refundable
    deposit, plus the remaining periodic payments, plus end-of-term fees."""
    due = D(str(inp["amount_due_at_signing"]))
    dep = D(str(inp["refundable_security_deposit"]))
    pmt = D(str(inp["total_monthly_payment"]))
    n = int(inp["term_months"])
    first_in_due = int(inp["payments_included_in_amount_due_at_signing"])
    disp = D(str(inp["disposition_fee"]))
    return {"total_of_payments": f(due - dep + pmt * (n - first_in_due) + disp)}


def mf_apr(inp):
    out = {}
    if "money_factor" in inp:
        out["apr_percent"] = float(round(D(str(inp["money_factor"])) * 2400, 6))
    if "apr_percent" in inp:
        out["money_factor"] = float(round(D(str(inp["apr_percent"])) / 2400, 8))
    return out


def ne_sales_tax(inp):
    """Nebraska Form 6 (Rev. 9-2025) lines 1-6. Line 1 includes taxable dealer
    charges (doc fee etc.); line 2 trade-in (owned vehicle only); line 3 a
    manufacturer rebate only if assigned to the dealer at the time of sale;
    line 4 floored at zero; lines 5 and 6 each rounded to cents."""
    line1 = D(str(inp["vehicle_price"])) + D(str(inp["taxable_dealer_charges"]))
    trade = D(str(inp["trade_in_allowance"]))
    if inp["trade_in_is_returned_lease"]:
        trade = D(0)
    rebate = D(str(inp["manufacturer_rebate"])) if inp["rebate_assigned_to_dealer_at_sale"] else D(0)
    base = max(D(0), line1 - trade - rebate)
    st = cents(base * D(str(inp["state_rate"])))
    lo = cents(base * D(str(inp["local_rate"])))
    return {"tax_base": f(base), "state_tax": f(st), "local_tax": f(lo), "total_sales_tax": f(st + lo)}


# Neb. Rev. Stat. 60-3,187(3)(a), transcribed from the raw statute page 2026-12-02:
# (lower bound of band, base tax). The last row is "$100,000 and over".
NE_BASE_TAX_ROWS = [(0, 25), (4000, 35), (6000, 45), (8000, 60), (10000, 100)] + [
    (12000 + 2000 * k, 140 + 40 * k) for k in range(44)
] + [(100000, 1900)]
# 60-3,187(2)
NE_AGE_FRACTION = {1: "1.00", 2: "0.90", 3: "0.80", 4: "0.70", 5: "0.60", 6: "0.51", 7: "0.42",
                   8: "0.33", 9: "0.24", 10: "0.15", 11: "0.15", 12: "0.07", 13: "0.07"}


def ne_base_tax(msrp):
    base = None
    for lo, tax in NE_BASE_TAX_ROWS:
        if msrp >= lo:
            base = tax
    return D(base)


def ne_age_fraction(year):
    return D(NE_AGE_FRACTION.get(year, "0.00"))


def ne_fee_base(msrp):
    # 60-3,190(4)(a)-(c)
    if msrp < 20000:
        return D(5)
    if msrp < 40000:
        return D(20)
    return D(30)


def ne_fee_fraction(msrp, year):
    # 60-3,190(3): the fraction does not apply to automobiles under $20,000 value when new
    if msrp < 20000:
        return D(1)
    if year <= 5:
        return D("1.00")
    if year <= 10:
        return D("0.70")
    return D("0.35")


def ne_yearly(inp):
    """Nebraska yearly registration cost for a passenger automobile, one year.
    Not included: wheel tax, plates, title, lien, tire fee (one-time or city-specific)."""
    msrp = int(inp["msrp_when_new"])
    year = int(inp["registration_year_index"])
    newer = bool(inp["newer_than_current_model_year"])
    powertrain = inp["powertrain"]
    # The schedules go by age category; the current model year is the first year
    # (60-3,187(5), 60-3,190(8)). A car newer than the current model year is one
    # category behind its registration period: period 1 pays the initial tax and
    # period 2 pays 95% of it (60-3,187(6)); period k >= 3 is category k - 1.
    # The fee shifts the same way, which is the initial fee for six periods
    # (60-3,190(9)). Reading of 2026-12-09 (agent D); see fixtures.md.
    if newer and year == 1:
        tax = cents(ne_base_tax(msrp))
    elif newer and year == 2:
        tax = cents(ne_base_tax(msrp) * D("0.95"))
    else:
        tax = cents(ne_base_tax(msrp) * ne_age_fraction(year - 1 if newer else year))
    fee_category = max(1, year - 1) if newer else year
    fee = cents(ne_fee_base(msrp) * ne_fee_fraction(msrp, fee_category))
    alt = {"gas": D(0), "hybrid": D(0), "phev": D(75), "ev": D(150)}[powertrain]
    reg = D(str(inp["registration_fee"]))
    funds = D(str(inp["per_registration_fund_fees"]))
    return {
        "motor_vehicle_tax": f(tax),
        "motor_vehicle_fee": f(fee),
        "alternative_fuel_fee": f(alt),
        "total_yearly": f(tax + fee + alt + reg + funds),
    }


def dep_curve(inp):
    """value_t = price * (1 - d1) * (1 - d)^(t - 1) for t >= 1; value_0 = price.
    A used car bought at age a and sold at age a + h: the curve price at age a is
    scaled to the purchase price (purchase_price / value_a)."""
    price = D(str(inp["price_new"]))
    d1, d = D(str(inp["d1"])), D(str(inp["d"]))

    def v(t):
        return price if t == 0 else price * (1 - d1) * (1 - d) ** (t - 1)

    out = {}
    for t in inp["ages"]:
        out[f"value_age_{t}"] = f(cents(v(t)))
    if "purchase_age" in inp:
        a, h = int(inp["purchase_age"]), int(inp["holding_years"])
        pp = D(str(inp["purchase_price"]))
        resale = cents(pp * v(a + h) / v(a))
        out["resale_value"] = f(resale)
        out["depreciation_cost"] = f(pp - resale)
    return out


def dep_fit(inp):
    """Least squares on log(value / price_new) = log(1 - d1) + (t - 1) * log(1 - d)."""
    price = float(inp["price_new"])
    pts = inp["points"]
    xs = [p["age"] - 1 for p in pts]
    ys = [math.log(p["price"] / price) for p in pts]
    n = len(xs)
    mx, my = sum(xs) / n, sum(ys) / n
    sxx = sum((x - mx) ** 2 for x in xs)
    sxy = sum((x - mx) * (y - my) for x, y in zip(xs, ys))
    b = sxy / sxx
    a = my - b * mx
    return {"d1": round(1 - math.exp(a), 8), "d": round(1 - math.exp(b), 8)}


def fuel(inp):
    """Yearly energy cost. gas: miles / mpg * $/gal. ev: miles * kWh/100mi / 100 * $/kWh
    (home/public blend). phev: utility factor share of miles on electricity, the rest
    on gasoline at the charge-sustaining MPG. Optional: city share with separate
    city/highway figures (MPG combined harmonically, kWh/100mi arithmetically), and a
    gas price rising g per year over several years."""
    kind = inp["powertrain"]
    miles = D(str(inp["miles_per_year"]))
    out = {}

    def elec_price():
        home = D(str(inp["home_price_per_kwh"]))
        pub = D(str(inp.get("public_price_per_kwh", 0)))
        share = D(str(inp.get("public_share", 0)))
        return home * (1 - share) + pub * share

    def gas_mpg():
        if "city_share" in inp:
            cs = D(str(inp["city_share"]))
            return 1 / (cs / D(str(inp["city_mpg"])) + (1 - cs) / D(str(inp["highway_mpg"])))
        return D(str(inp["combined_mpg"]))

    if kind == "gas":
        mpg = gas_mpg()
        gal = miles / mpg
        out["gallons"] = float(round(gal, 4))
        if "city_share" in inp:
            out["effective_mpg"] = float(round(mpg, 4))
        if "years" in inp:
            p0, g = D(str(inp["gas_price_per_gallon"])), D(str(inp["gas_price_growth"]))
            total = D(0)
            for t in range(int(inp["years"])):
                yc = cents(gal * p0 * (1 + g) ** t)
                out[f"cost_year_{t + 1}"] = f(yc)
                total += yc
            out["total_cost"] = f(total)
        else:
            out["yearly_cost"] = f(cents(gal * D(str(inp["gas_price_per_gallon"]))))
    elif kind == "ev":
        if "city_share" in inp:
            cs = D(str(inp["city_share"]))
            k100 = cs * D(str(inp["city_kwh_per_100mi"])) + (1 - cs) * D(str(inp["highway_kwh_per_100mi"]))
            out["effective_kwh_per_100mi"] = float(round(k100, 4))
        else:
            k100 = D(str(inp["kwh_per_100mi"]))
        kwh = miles * k100 / 100
        out["kwh"] = float(round(kwh, 4))
        out["yearly_cost"] = f(cents(kwh * elec_price()))
    elif kind == "phev":
        uf = D(str(inp["utility_factor"]))
        emiles = miles * uf
        gmiles = miles - emiles
        kwh = emiles * D(str(inp["kwh_per_100mi"])) / 100
        gal = gmiles / D(str(inp["charge_sustaining_mpg"]))
        ec = cents(kwh * elec_price())
        gc = cents(gal * D(str(inp["gas_price_per_gallon"])))
        out.update({"kwh": float(round(kwh, 4)), "gallons": float(round(gal, 4)),
                    "electric_cost": f(ec), "gas_cost": f(gc), "yearly_cost": f(ec + gc)})
    return out


CALC = {"loan": loan, "lease": lease, "lease_total_of_payments": lease_total_of_payments,
        "mf_apr": mf_apr, "ne_sales_tax": ne_sales_tax, "ne_yearly": ne_yearly,
        "dep_curve": dep_curve, "dep_fit": dep_fit, "fuel": fuel}

REQUIRED_INPUTS = {
    "loan": ["principal", "apr", "term_months"],
    "lease": ["gross_cap_cost", "cap_cost_reduction", "residual_value", "term_months",
              "money_factor", "monthly_tax_rate"],
    "lease_total_of_payments": ["amount_due_at_signing", "refundable_security_deposit",
                                "total_monthly_payment", "term_months",
                                "payments_included_in_amount_due_at_signing", "disposition_fee"],
    "mf_apr": [],
    "ne_sales_tax": ["vehicle_price", "taxable_dealer_charges", "trade_in_allowance",
                     "trade_in_is_returned_lease", "manufacturer_rebate",
                     "rebate_assigned_to_dealer_at_sale", "state_rate", "local_rate"],
    "ne_yearly": ["msrp_when_new", "registration_year_index", "newer_than_current_model_year",
                  "powertrain", "registration_fee", "per_registration_fund_fees"],
    "dep_curve": ["price_new", "d1", "d", "ages"],
    "dep_fit": ["price_new", "points"],
    "fuel": ["powertrain", "miles_per_year"],
}

# ---------------------------------------------------------------------------
# Mistake variants: each returns {output_name: wrong_value}
# ---------------------------------------------------------------------------


def _m_apr_not_monthly(inp):
    P, apr, n = D(str(inp["principal"])), D(str(inp["apr"])), int(inp["term_months"])
    return {"payment": f(cents(P * apr / (1 - (1 + apr) ** -n)))}


def _m_balance_off_by_one(inp):
    k = inp["balance_after_months"][0]
    shifted = dict(inp, balance_after_months=[k + 1])
    return {f"balance_after_{k}": loan(shifted)[f"balance_after_{k + 1}"]}


def _m_zero_rate_formula(inp):
    # the closed form with r = 0 divides 0 by 0; an engine that guards with r = 1e-9
    # gets close, one that returns P or NaN does not; model the NaN-to-zero failure.
    return {"payment": 0.0}


def _m_final_equals_regular(inp):
    o = loan(inp)
    return {"total_of_payments": f(D(str(o["payment"])) * int(inp["term_months"])),
            "final_payment": o["payment"]}


def _m_lease_unadjusted_cap(inp):
    return lease(dict(inp, cap_cost_reduction=0))


def _m_lease_rent_on_adj_only(inp):
    adj = D(str(inp["gross_cap_cost"])) - D(str(inp["cap_cost_reduction"]))
    res = D(str(inp["residual_value"]))
    n = int(inp["term_months"])
    rent = cents(adj * D(str(inp["money_factor"])) * n)
    return {"rent_charge": f(rent), "base_monthly_payment": f(cents((adj - res + rent) / n))}


def _m_tot_includes_deposit(inp):
    return lease_total_of_payments(dict(inp, refundable_security_deposit=0))


def _m_tot_double_count_first(inp):
    return lease_total_of_payments(dict(inp, payments_included_in_amount_due_at_signing=0))


def _m_mf_times_100(inp):
    return {"apr_percent": float(D(str(inp["money_factor"])) * 100)}


def _m_mf_times_1200(inp):
    return {"apr_percent": float(D(str(inp["money_factor"])) * 1200)}


def _m_rebate_always_reduces(inp):
    return ne_sales_tax(dict(inp, rebate_assigned_to_dealer_at_sale=True))


def _m_doc_fee_untaxed(inp):
    return ne_sales_tax(dict(inp, taxable_dealer_charges=0))


def _m_tax_before_trade(inp):
    return ne_sales_tax(dict(inp, trade_in_allowance=0))


def _m_state_rate_only(inp):
    return ne_sales_tax(dict(inp, local_rate=0))


def _m_negative_base(inp):
    line1 = D(str(inp["vehicle_price"])) + D(str(inp["taxable_dealer_charges"]))
    base = line1 - D(str(inp["trade_in_allowance"]))
    rate = D(str(inp["state_rate"])) + D(str(inp["local_rate"]))
    return {"tax_base": f(base), "total_sales_tax": f(cents(base * rate))}


def _m_returned_lease_trade(inp):
    return ne_sales_tax(dict(inp, trade_in_is_returned_lease=False))


def _m_scale_5_fee(inp):
    msrp, year = int(inp["msrp_when_new"]), int(inp["registration_year_index"])
    frac = D("1.00") if year <= 5 else (D("0.70") if year <= 10 else D("0.35"))
    fee = cents(ne_fee_base(msrp) * frac)
    o = ne_yearly(inp)
    return {"motor_vehicle_fee": f(fee),
            "total_yearly": f(D(str(o["total_yearly"])) - D(str(o["motor_vehicle_fee"])) + fee)}


def _m_fee_never_scaled(inp):
    fee = ne_fee_base(int(inp["msrp_when_new"]))
    o = ne_yearly(inp)
    return {"motor_vehicle_fee": f(fee),
            "total_yearly": f(D(str(o["total_yearly"])) - D(str(o["motor_vehicle_fee"])) + fee)}


def _m_age_from_zero(inp):
    # treating a first-year car as age 0 and looking up the fraction for year index + 1
    return {"motor_vehicle_tax": ne_yearly(dict(inp, registration_year_index=int(inp["registration_year_index"]) + 1))["motor_vehicle_tax"]}


def _m_price_paid_not_msrp(inp):
    return {"motor_vehicle_tax": ne_yearly(dict(inp, msrp_when_new=int(inp["price_paid"])))["motor_vehicle_tax"]}


def _m_ev_fee_for_phev(inp):
    o = ne_yearly(inp)
    return {"alternative_fuel_fee": 150.0,
            "total_yearly": f(D(str(o["total_yearly"])) - D(str(o["alternative_fuel_fee"])) + 150)}


def _m_newer_ignored(inp):
    return ne_yearly(dict(inp, newer_than_current_model_year=False))


def _m_newer_age_by_period(inp):
    # the v0 engine's reading (to 2026-12-09): after period 2, look the age
    # fraction up by registration period, not by the shifted age category
    year = int(inp["registration_year_index"])
    o = ne_yearly(inp)
    tax = cents(ne_base_tax(int(inp["msrp_when_new"])) * ne_age_fraction(year))
    return {"motor_vehicle_tax": f(tax),
            "total_yearly": f(D(str(o["total_yearly"])) - D(str(o["motor_vehicle_tax"])) + tax)}


def _m_newer_initial_fee_forever(inp):
    # keeping the initial (first-year) fee after the six periods of 60-3,190(9)
    msrp = int(inp["msrp_when_new"])
    o = ne_yearly(inp)
    fee = cents(ne_fee_base(msrp) * ne_fee_fraction(msrp, 1))
    return {"motor_vehicle_fee": f(fee),
            "total_yearly": f(D(str(o["total_yearly"])) - D(str(o["motor_vehicle_fee"])) + fee)}


def _m_fee_band_strict_gt(inp):
    # reading "$20,000 through $39,999" as "over $20,000"
    msrp = int(inp["msrp_when_new"])
    fee = D(5) if msrp <= 20000 else (D(20) if msrp < 40000 else D(30))
    return {"motor_vehicle_fee": f(fee)}


def _m_dep_rate_from_year_one(inp):
    price, d = D(str(inp["price_new"])), D(str(inp["d"]))
    return {f"value_age_{t}": f(cents(price * (1 - d) ** t)) for t in inp["ages"]}


def _m_dep_exponent_t(inp):
    price, d1, d = D(str(inp["price_new"])), D(str(inp["d1"])), D(str(inp["d"]))
    return {f"value_age_{t}": f(cents(price * (1 - d1) * (1 - d) ** t)) for t in inp["ages"] if t >= 1}


def _m_used_curve_unscaled(inp):
    price, d1, d = D(str(inp["price_new"])), D(str(inp["d1"])), D(str(inp["d"]))
    t = int(inp["purchase_age"]) + int(inp["holding_years"])
    resale = cents(price * (1 - d1) * (1 - d) ** (t - 1))
    return {"resale_value": f(resale), "depreciation_cost": f(D(str(inp["purchase_price"])) - resale)}


def _m_used_starts_new(inp):
    pp, d1, d = D(str(inp["purchase_price"])), D(str(inp["d1"])), D(str(inp["d"]))
    h = int(inp["holding_years"])
    resale = cents(pp * (1 - d1) * (1 - d) ** (h - 1))
    return {"resale_value": f(resale), "depreciation_cost": f(pp - resale)}


def _m_fit_x_is_t(inp):
    price = float(inp["price_new"])
    pts = inp["points"]
    xs = [p["age"] for p in pts]
    ys = [math.log(p["price"] / price) for p in pts]
    n = len(xs)
    mx, my = sum(xs) / n, sum(ys) / n
    b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs)
    a = my - b * mx
    return {"d1": 1 - math.exp(a), "d": 1 - math.exp(b)}


def _m_fit_constant_rate(inp):
    # one rate through the origin: log(V/P) = t * log(1 - g); report g as both d1 and d
    price = float(inp["price_new"])
    pts = inp["points"]
    num = sum(p["age"] * math.log(p["price"] / price) for p in pts)
    den = sum(p["age"] ** 2 for p in pts)
    g = 1 - math.exp(num / den)
    return {"d1": g, "d": g}


def _m_fuel_city_mpg(inp):
    o = fuel(dict(inp, combined_mpg=inp["city_mpg_for_mistake"]))
    return {"yearly_cost": o["yearly_cost"]}


def _m_ev_no_div_100(inp):
    kwh = D(str(inp["miles_per_year"])) * D(str(inp["kwh_per_100mi"]))
    home = D(str(inp["home_price_per_kwh"]))
    pub, share = D(str(inp.get("public_price_per_kwh", 0))), D(str(inp.get("public_share", 0)))
    return {"yearly_cost": f(cents(kwh * (home * (1 - share) + pub * share)))}


def _m_ev_mpge_as_kwh(inp):
    # using MPGe (combined) in place of kWh/100mi
    return {"yearly_cost": fuel(dict(inp, kwh_per_100mi=inp["mpge_for_mistake"]))["yearly_cost"]}


def _m_ev_home_only(inp):
    return {"yearly_cost": fuel(dict(inp, public_share=0))["yearly_cost"]}


def _m_phev_combA_as_mpg(inp):
    miles = D(str(inp["miles_per_year"]))
    gal = miles / D(str(inp["combA08_for_mistake"]))
    return {"yearly_cost": f(cents(gal * D(str(inp["gas_price_per_gallon"]))))}


def _m_phev_all_gas(inp):
    return {"yearly_cost": fuel(dict(inp, utility_factor=0))["yearly_cost"]}


def _m_mpg_arithmetic_mean(inp):
    cs = D(str(inp["city_share"]))
    mpg = cs * D(str(inp["city_mpg"])) + (1 - cs) * D(str(inp["highway_mpg"]))
    return {"effective_mpg": float(round(mpg, 4)), "gallons": float(round(D(str(inp["miles_per_year"])) / mpg, 4))}


def _m_kwh_harmonic(inp):
    cs = D(str(inp["city_share"]))
    k = 1 / (cs / D(str(inp["city_kwh_per_100mi"])) + (1 - cs) / D(str(inp["highway_kwh_per_100mi"])))
    return {"effective_kwh_per_100mi": float(round(k, 4))}


def _m_growth_from_year_one(inp):
    # applying the growth already in year 1
    gal = D(str(inp["miles_per_year"])) / D(str(inp["combined_mpg"]))
    p0, g = D(str(inp["gas_price_per_gallon"])), D(str(inp["gas_price_growth"]))
    total = sum(cents(gal * p0 * (1 + g) ** (t + 1)) for t in range(int(inp["years"])))
    return {"total_cost": f(total), "cost_year_1": f(cents(gal * p0 * (1 + g)))}


MISTAKES = {k: v for k, v in globals().items() if k.startswith("_m_")}

# ---------------------------------------------------------------------------
# Case definitions
# ---------------------------------------------------------------------------

USD = "USD"
SRC_FED_FORM = ("Federal Reserve Board, Keys to Vehicle Leasing (form FRB1-899, PDF created 1999-10-20), "
                "sample lease disclosure, https://www.govinfo.gov/content/pkg/GOVPUB-FT-PURL-LPS2150/pdf/"
                "GOVPUB-FT-PURL-LPS2150.pdf, raw text read with pdftotext 2026-12-02")
SRC_FED_RENT = ("Federal Reserve Board, More Information about the Rent Charge (undated), "
                "https://www.federalreserve.gov/pubs/Leasing/resource/consider/ongoing_info6.htm, raw HTML read 2026-12-02")
SRC_FORM6 = ("Nebraska Department of Revenue, Form 6 and instructions, Rev. 9-2025, "
             "https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf, "
             "raw text read with pdftotext 2026-12-02 (lines 1-6)")
SRC_RATES = ("Nebraska Department of Revenue, Local Sales and Use Tax Rates effective July 1, 2026, "
             "https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_07-01-2026.pdf, "
             "raw text read 2026-12-02 (Omaha 1.5%, 7.0% total; Lincoln 1.75%, 7.25% total)")
SRC_187 = ("Neb. Rev. Stat. 60-3,187, https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187, "
           "raw page read 2026-12-02 (subsections 2, 3(a), 5, 6)")
SRC_190 = ("Neb. Rev. Stat. 60-3,190, https://nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190, "
           "raw page read 2026-12-02 (subsections 3, 4, 8, 9)")
SRC_191 = ("Neb. Rev. Stat. 60-3,191 (Effective Date: July 18, 2026), "
           "https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C191, raw page read 2026-12-02")
SRC_DMV = ("Nebraska DMV, Registration Fees and Taxes (undated), https://dmv.nebraska.gov/node/514, raw HTML read "
           "2026-12-02 ($15.00 registration; $.50 + $2.00 + $1.50 + $1.50 per-registration fund fees)")
SRC_EPA = ("EPA/DOE fueleconomy.gov web service, records fetched 2026-12-02: "
           "https://www.fueleconomy.gov/ws/rest/vehicle/48910 (2025 Toyota RAV4), /vehicle/48764 "
           "(2025 Tesla Model 3 Long Range AWD), /vehicle/49160 (2025 Toyota RAV4 PHEV AWD), /fuelprices")

NE_COMMON = {"registration_fee": 15.00, "per_registration_fund_fees": 5.50}


def build_cases():
    cases = []

    def add(**kw):
        cases.append(kw)

    # ---- Loans --------------------------------------------------------------
    add(id="loan_normal_60mo", group="loan",
        description="Normal amortized loan: $30,000 financed at 6.00% APR for 60 months.",
        inputs={"principal": 30000, "apr": 0.06, "term_months": 60, "balance_after_months": [12, 36]},
        units={"payment": USD, "final_payment": USD, "total_interest": USD, "total_of_payments": USD,
               "balance_after_12": USD, "balance_after_36": USD},
        tolerance={"default": 0.005, "balance_after_12": 0.05, "balance_after_36": 0.05,
                   "total_interest": 0.05, "total_of_payments": 0.05},
        tolerance_note=("Payment exact to the cent. Balances and totals: $0.05, because an engine that "
                        "computes the balance in closed form with the rounded payment (no per-month "
                        "rounding of interest) differs from the cent-rounded schedule by a few cents; "
                        "the script checks that difference is inside $0.05."),
        source="Hand derivation from the README formula payment = P * r / (1 - (1 + r)^-n), r = APR / 12; "
               "schedule convention in fixtures.md.",
        mistakes=[("_m_apr_not_monthly", "Using the annual rate as the monthly rate (r = APR, not APR / 12)."),
                  ("_m_balance_off_by_one", "Balance after month k taken one month late (off by one in the schedule).")])
    add(id="loan_zero_apr", group="loan",
        description="0% promotional loan: $27,000 for 60 months.",
        inputs={"principal": 27000, "apr": 0.0, "term_months": 60, "balance_after_months": [12]},
        units={"payment": USD, "final_payment": USD, "total_interest": USD, "total_of_payments": USD,
               "balance_after_12": USD},
        tolerance={"default": 0.005},
        source="Hand derivation: payment = P / n when r = 0 (the closed form is 0/0).",
        mistakes=[("_m_zero_rate_formula", "Applying the closed-form formula at r = 0 (division by zero; NaN or 0 payment).")])
    add(id="loan_final_payment_rounding", group="loan",
        description="Final-payment rounding: $10,000 at 8.49% APR for 72 months; the regular payment rounds down, so the last payment is larger.",
        inputs={"principal": 10000, "apr": 0.0849, "term_months": 72, "balance_after_months": [71]},
        units={"payment": USD, "final_payment": USD, "total_interest": USD, "total_of_payments": USD,
               "balance_after_71": USD},
        tolerance={"default": 0.005, "total_interest": 0.05, "total_of_payments": 0.05, "balance_after_71": 0.05},
        tolerance_note="Final payment exact to the cent under the stated convention; totals $0.05 as in loan_normal_60mo.",
        source="Hand derivation (cent-rounded schedule); inputs chosen by search so the final payment differs from the regular one by $0.45.",
        mistakes=[("_m_final_equals_regular", "Assuming every payment, including the last, equals the rounded regular payment (total of payments = n * payment).")])

    # ---- Leases -------------------------------------------------------------
    mf_exact = D(5295) / (D(48) * D(31150))
    add(id="lease_fed_sample", group="lease",
        description=("Federal Reserve sample lease: gross cap cost $22,300, cap cost reduction $3,500, residual "
                     "$12,350, 48 months; money factor backed out from the published rent charge."),
        inputs={"gross_cap_cost": 22300, "cap_cost_reduction": 3500, "residual_value": 12350, "term_months": 48,
                "money_factor": float(round(mf_exact, 12)), "monthly_tax_rate": 0.05},
        units={"adjusted_cap_cost": USD, "depreciation_and_amortized": USD, "average_monthly_rent_charge": USD,
               "rent_charge": USD, "total_of_base_payments": USD, "base_monthly_payment": USD,
               "monthly_tax": USD, "total_monthly_payment": USD},
        tolerance={"default": 0.005, "monthly_tax": 0.03, "total_monthly_payment": 0.03},
        published={"adjusted_cap_cost": 18800.00, "depreciation_and_amortized": 6450.00, "rent_charge": 5295.00,
                   "total_of_base_payments": 11745.00, "base_monthly_payment": 244.69, "monthly_tax": 12.25,
                   "total_monthly_payment": 256.94},
        published_tolerance={"default": 0.005, "monthly_tax": 0.03, "total_monthly_payment": 0.03},
        tolerance_note=("Exact except tax: the form shows $12.25 tax on $244.69 but states no rate; 5% gives "
                        "$12.23 (12.25 / 244.69 = 5.006%). Tests on tax and total payment use $0.03."),
        source=SRC_FED_FORM + "; money factor = 5295 / (48 * 31150), hand derivation.",
        mistakes=[("_m_lease_unadjusted_cap", "Using the gross (unadjusted) cap cost in the depreciation and rent charges."),
                  ("_m_lease_rent_on_adj_only", "Rent charge on the adjusted cap cost alone instead of (adjusted cap cost + residual).")])
    add(id="lease_fed_rounded_money_factor", group="lease",
        description="The same lease with the money factor .00354 printed on the Fed's rent charge page.",
        inputs={"gross_cap_cost": 22300, "cap_cost_reduction": 3500, "residual_value": 12350, "term_months": 48,
                "money_factor": 0.00354, "monthly_tax_rate": 0.05},
        units={"adjusted_cap_cost": USD, "depreciation_and_amortized": USD, "average_monthly_rent_charge": USD,
               "rent_charge": USD, "total_of_base_payments": USD, "base_monthly_payment": USD,
               "monthly_tax": USD, "total_monthly_payment": USD},
        tolerance={"default": 0.005},
        published={"average_monthly_rent_charge": 110.27, "rent_charge": 5295.00, "base_monthly_payment": 244.69,
                   "total_of_base_payments": 11745.00},
        published_tolerance={"default": 0.005, "rent_charge": 2.10, "base_monthly_payment": 0.06,
                             "total_of_base_payments": 2.10},
        tolerance_note=("Derived values are exact for mf = .00354. The form's figures came from an unrounded "
                        "money factor, so they differ: rent $5,293.01 vs $5,295 ($1.99), base $244.65 vs "
                        "$244.69 ($0.04). A test against the published form with a rounded money factor "
                        "needs $2.10 on totals and $0.06 on the payment; the average monthly rent "
                        "charge matches the Fed page exactly."),
        source=SRC_FED_RENT + "; " + SRC_FED_FORM,
        mistakes=[("_m_lease_unadjusted_cap", "Using the gross (unadjusted) cap cost.")])
    add(id="lease_fed_total_of_payments", group="lease_total_of_payments",
        description="Regulation M total of payments for the Fed sample lease.",
        inputs={"amount_due_at_signing": 4241.94, "refundable_security_deposit": 350.00,
                "total_monthly_payment": 256.94, "term_months": 48,
                "payments_included_in_amount_due_at_signing": 1, "disposition_fee": 400.00},
        units={"total_of_payments": USD},
        tolerance={"default": 0.005},
        published={"total_of_payments": 16368.12}, published_tolerance={"default": 0.005},
        source=SRC_FED_FORM + " (amount due at signing $4,241.94 includes the first payment $256.94 and a $350 refundable deposit; 47 further payments; $400 disposition fee; total of payments $16,368.12).",
        mistakes=[("_m_tot_includes_deposit", "Counting the refundable security deposit in the total of payments."),
                  ("_m_tot_double_count_first", "Counting 48 monthly payments on top of the amount due at signing, which already holds the first one.")])

    # ---- Money factor <-> APR ---------------------------------------------------
    add(id="mf_to_apr_fed", group="mf_apr",
        description="Money factor .00354 (Fed example) to its APR equivalent by the 2400 rule.",
        inputs={"money_factor": 0.00354}, units={"apr_percent": "percent"},
        tolerance={"default": 1e-6},
        source="Hand derivation, APR = money factor * 2400 (Capital One, What Is the Lease Money Factor?, 2022-08-10, as cited in research/2026-12-01-leasing.md; not reopened by this agent).",
        mistakes=[("_m_mf_times_100", "Moving the decimal point (money factor * 100), which the Fed page warns against."),
                  ("_m_mf_times_1200", "Multiplying by 1200 (treating the money factor as a monthly rate).")])
    add(id="mf_to_apr_capital_one", group="mf_apr",
        description="Money factor 0.0010 to APR, the lender's worked example.",
        inputs={"money_factor": 0.0010}, units={"apr_percent": "percent"},
        tolerance={"default": 1e-6}, published={"apr_percent": 2.4}, published_tolerance={"default": 1e-6},
        source="Capital One example 0.0010 = 2.4% APR, as quoted in research/2026-12-01-leasing.md (page not reopened by this agent).",
        mistakes=[("_m_mf_times_1200", "Multiplying by 1200.")])
    add(id="apr_to_mf", group="mf_apr",
        description="APR 6% back to a money factor (Capital One's 'good rate' marker 0.0025).",
        inputs={"apr_percent": 6.0}, units={"money_factor": "decimal"},
        tolerance={"default": 1e-9}, published={"money_factor": 0.0025}, published_tolerance={"default": 1e-9},
        source="Hand derivation mf = APR / 2400; Capital One's 0.0025 = 6% pairing as quoted in the leasing note.",
        mistakes=[])

    # ---- Nebraska sales tax ---------------------------------------------------------
    st_common = {"vehicle_price": 32000, "taxable_dealer_charges": 300, "trade_in_allowance": 8000,
                 "trade_in_is_returned_lease": False, "manufacturer_rebate": 1500,
                 "state_rate": 0.055, "local_rate": 0.015}
    st_units = {"tax_base": USD, "state_tax": USD, "local_tax": USD, "total_sales_tax": USD}
    add(id="ne_sales_tax_omaha_trade_rebate_at_sale", group="ne_sales_tax",
        description=("Omaha purchase: price $32,000, $300 doc fee, $8,000 owned trade-in, $1,500 manufacturer "
                     "rebate assigned to the dealer at sale; 5.5% state + 1.5% Omaha."),
        inputs=dict(st_common, rebate_assigned_to_dealer_at_sale=True), units=st_units,
        tolerance={"default": 0.005}, source=SRC_FORM6 + "; " + SRC_RATES,
        mistakes=[("_m_doc_fee_untaxed", "Leaving the document fee out of the taxable price (Form 6 line 1 includes it)."),
                  ("_m_tax_before_trade", "Taxing the price before subtracting the trade-in."),
                  ("_m_state_rate_only", "Applying the 5.5% state rate only, without Omaha's 1.5%.")])
    add(id="ne_sales_tax_omaha_rebate_after_sale", group="ne_sales_tax",
        description="Same deal, but the $1,500 rebate is paid to the buyer after the sale, so it does not reduce the base.",
        inputs=dict(st_common, rebate_assigned_to_dealer_at_sale=False), units=st_units,
        tolerance={"default": 0.005},
        source=SRC_FORM6 + " (line 3 counts only a rebate assigned to the dealer at the time of sale); 316 NAC 1-020.08 as quoted in the Nebraska note.",
        mistakes=[("_m_rebate_always_reduces", "Subtracting every rebate from the tax base, whenever paid.")])
    add(id="ne_sales_tax_trade_exceeds_price_lincoln", group="ne_sales_tax",
        description="Lincoln: $6,000 used car, $50 doc fee, $9,000 trade-in; the base floors at zero, no negative tax.",
        inputs={"vehicle_price": 6000, "taxable_dealer_charges": 50, "trade_in_allowance": 9000,
                "trade_in_is_returned_lease": False, "manufacturer_rebate": 0,
                "rebate_assigned_to_dealer_at_sale": False, "state_rate": 0.055, "local_rate": 0.0175},
        units=st_units, tolerance={"default": 0.005},
        source=SRC_FORM6 + " (line 4: 'If zero or less, enter zero'; no refund for a negative base); " + SRC_RATES,
        mistakes=[("_m_negative_base", "Letting the base go negative (a tax credit).")])
    add(id="ne_sales_tax_returned_lease_no_trade", group="ne_sales_tax",
        description=("Omaha: $28,000 car, $300 doc fee; the buyer hands back a leased car the dealer values at "
                     "$5,000. A returned lease earns no trade-in allowance."),
        inputs={"vehicle_price": 28000, "taxable_dealer_charges": 300, "trade_in_allowance": 5000,
                "trade_in_is_returned_lease": True, "manufacturer_rebate": 0,
                "rebate_assigned_to_dealer_at_sale": False, "state_rate": 0.055, "local_rate": 0.015},
        units=st_units, tolerance={"default": 0.005},
        source=SRC_FORM6 + " (line 2: no trade-in allowance on a leased vehicle returned to the lessor, even if the dealer buys it)",
        mistakes=[("_m_returned_lease_trade", "Crediting the returned lease as a trade-in.")])

    # ---- Nebraska yearly motor vehicle tax and fee ----------------------------------------
    y_units = {"motor_vehicle_tax": USD, "motor_vehicle_fee": USD, "alternative_fuel_fee": USD, "total_yearly": USD}
    y_src = "; ".join([SRC_187, SRC_190, SRC_191, SRC_DMV])
    add(id="ne_yearly_new_gas_34500", group="ne_yearly",
        description="New gas car, MSRP $34,500, first registration year (current model year).",
        inputs=dict(NE_COMMON, msrp_when_new=34500, registration_year_index=1, newer_than_current_model_year=False,
                    powertrain="gas", price_paid=32000),
        units=y_units, tolerance={"default": 0.005}, source=y_src,
        mistakes=[("_m_price_paid_not_msrp", "Using the negotiated price ($32,000) instead of MSRP when new; the band drops from $580 to $540."),
                  ("_m_age_from_zero", "Counting a current-model-year car as already in its second year.")])
    add(id="ne_yearly_used_gas_18500_year8", group="ne_yearly",
        description="Used gas car, MSRP when new $18,500, eighth registration year: $5 fee band, not scaled by age.",
        inputs=dict(NE_COMMON, msrp_when_new=18500, registration_year_index=8, newer_than_current_model_year=False,
                    powertrain="gas"),
        units=y_units, tolerance={"default": 0.005}, source=y_src,
        mistakes=[("_m_scale_5_fee", "Scaling the $5 fee by the age fraction (0.70 in years 6 to 10), giving $3.50.")])
    add(id="ne_yearly_ev_52000_year11", group="ne_yearly",
        description="EV, MSRP when new $52,000, eleventh registration year: tax fraction 0.15, fee fraction 0.35, $150 alternative fuel fee.",
        inputs=dict(NE_COMMON, msrp_when_new=52000, registration_year_index=11, newer_than_current_model_year=False,
                    powertrain="ev"),
        units=y_units, tolerance={"default": 0.005}, source=y_src,
        mistakes=[("_m_fee_never_scaled", "Never scaling the motor vehicle fee by age (the $30 band IS scaled, 0.35 from year 11).")])
    add(id="ne_yearly_phev_40000_year14", group="ne_yearly",
        description="Plug-in hybrid, MSRP when new exactly $40,000, fourteenth year: tax zero, $30 band fee at 0.35, $75 fee.",
        inputs=dict(NE_COMMON, msrp_when_new=40000, registration_year_index=14, newer_than_current_model_year=False,
                    powertrain="phev"),
        units=y_units, tolerance={"default": 0.005}, source=y_src,
        mistakes=[("_m_ev_fee_for_phev", "Charging a plug-in hybrid the $150 EV fee instead of $75.")])
    add(id="ne_yearly_boundary_20000_year6", group="ne_yearly",
        description="Gas car, MSRP when new exactly $20,000, sixth year: in the $20 band ('$20,000 through $39,999') and the $300 tax band.",
        inputs=dict(NE_COMMON, msrp_when_new=20000, registration_year_index=6, newer_than_current_model_year=False,
                    powertrain="gas"),
        units=y_units, tolerance={"default": 0.005}, source=y_src,
        mistakes=[("_m_fee_band_strict_gt", "Reading the band as 'over $20,000', which puts $20,000 in the unscaled $5 band.")])
    add(id="ne_yearly_newer_than_current_model_year", group="ne_yearly",
        description=("Gas car newer than the current model year (for example a next-model-year car registered "
                     "early), MSRP $34,500, second registration period: 95% of the initial tax, and the "
                     "initial fee still applies."),
        inputs=dict(NE_COMMON, msrp_when_new=34500, registration_year_index=2, newer_than_current_model_year=True,
                    powertrain="gas"),
        units=y_units, tolerance={"default": 0.005}, source=SRC_187 + " (subsection 6); " + SRC_190 + " (subsection 9); " + SRC_DMV,
        tolerance_note="Statute reading, not checked against a county bill or the DMV estimator; see Still unverified.",
        mistakes=[("_m_newer_ignored", "Ignoring 60-3,187(6) and applying the 0.90 second-year fraction.")])
    add(id="ne_yearly_newer_than_current_model_year_period3", group="ne_yearly",
        description=("Gas car newer than the current model year, MSRP $34,500, third registration period: "
                     "age category 2 (one behind the period), so 0.90 of the $580 base tax and the "
                     "initial $20 fee."),
        inputs=dict(NE_COMMON, msrp_when_new=34500, registration_year_index=3, newer_than_current_model_year=True,
                    powertrain="gas"),
        units=y_units, tolerance={"default": 0.005},
        source=SRC_187 + " (subsections 2, 5 and 6, read 2026-12-09); " + SRC_190 + " (subsections 3, 8 and 9); " + SRC_DMV,
        tolerance_note=("Statute reading (age category by model year, current model year = first year), "
                        "not checked against a county bill or the DMV estimator; see Still unverified."),
        mistakes=[("_m_newer_age_by_period", "Looking the age fraction up by registration period (0.80) after period 2, the v0 engine's reading.")])
    add(id="ne_yearly_newer_than_current_model_year_period7", group="ne_yearly",
        description=("Gas car newer than the current model year, MSRP $34,500, seventh registration period: "
                     "age category 6, so 0.51 of the base tax; the six periods of initial fee are over, "
                     "so the $20 fee takes the sixth-year 0.70."),
        inputs=dict(NE_COMMON, msrp_when_new=34500, registration_year_index=7, newer_than_current_model_year=True,
                    powertrain="gas"),
        units=y_units, tolerance={"default": 0.005},
        source=SRC_187 + " (subsections 2, 5 and 6, read 2026-12-09); " + SRC_190 + " (subsections 3, 8 and 9); " + SRC_DMV,
        tolerance_note=("Statute reading (age category by model year, current model year = first year), "
                        "not checked against a county bill or the DMV estimator; see Still unverified."),
        mistakes=[("_m_newer_age_by_period", "Looking the age fraction up by registration period (0.42) after period 2, the v0 engine's reading."),
                  ("_m_newer_initial_fee_forever", "Keeping the initial $20 fee after the six periods of 60-3,190(9).")])

    # ---- Depreciation -----------------------------------------------------------------
    add(id="dep_curve_new", group="dep_curve",
        description="New car, price $40,000, d1 = 0.20, d = 0.10; values at ages 0 to 5.",
        inputs={"price_new": 40000, "d1": 0.20, "d": 0.10, "ages": [0, 1, 2, 3, 4, 5]},
        units={f"value_age_{t}": USD for t in range(6)}, tolerance={"default": 0.005},
        source="Hand derivation from the README curve value_t = price * (1 - d1) * (1 - d)^(t - 1).",
        mistakes=[("_m_dep_rate_from_year_one", "Applying the steady rate d from year 1 (no first-year drop)."),
                  ("_m_dep_exponent_t", "Using exponent t instead of t - 1 (one extra year of d).")])
    add(id="dep_curve_used_start", group="dep_curve",
        description=("Used car bought at age 3 for $26,500 and kept 2 years, same curve (price new $40,000, "
                     "d1 0.20, d 0.10): the curve's ratio value_5 / value_3 is applied to the purchase price."),
        inputs={"price_new": 40000, "d1": 0.20, "d": 0.10, "ages": [3, 5], "purchase_age": 3,
                "holding_years": 2, "purchase_price": 26500},
        units={"value_age_3": USD, "value_age_5": USD, "resale_value": USD, "depreciation_cost": USD},
        tolerance={"default": 0.005},
        tolerance_note="The scaling convention (ratio applied to the price actually paid) is this fixture's assumption; see Deferred.",
        source="Hand derivation; README 'A used car starts partway down the curve, at its current age'.",
        mistakes=[("_m_used_starts_new", "Starting a used car at the top of the curve (applying the first-year drop again)."),
                  ("_m_used_curve_unscaled", "Taking resale from the new-car curve without scaling to the price paid.")])
    true_d1, true_d, pnew = D("0.18"), D("0.11"), D(35000)
    exact_pts = [{"age": t, "price": float(cents(pnew * (1 - true_d1) * (1 - true_d) ** (t - 1)))} for t in range(1, 9)]
    add(id="dep_fit_exact_points", group="dep_fit",
        description="Curve fit on made-up, noise-free price points (ages 1 to 8) generated from d1 = 0.18, d = 0.11, price new $35,000.",
        inputs={"price_new": 35000, "points": exact_pts, "true_d1": 0.18, "true_d": 0.11},
        units={"d1": "fraction", "d": "fraction"},
        tolerance={"default": 1e-5},
        tolerance_note="Points are rounded to cents, so recovery is exact only to about 1e-6; 1e-5 is used.",
        source="Made-up points from known parameters (hand derivation); log-linear least squares.",
        mistakes=[("_m_fit_x_is_t", "Regressing on age t instead of t - 1, so the intercept is no longer log(1 - d1)."),
                  ("_m_fit_constant_rate", "Fitting one constant rate (no first-year drop).")])
    noise = [1.03, 0.97, 1.02, 0.98, 1.01, 0.99, 1.025, 0.975]
    noisy_pts = [{"age": p["age"], "price": float(cents(D(str(p["price"])) * D(str(m))))} for p, m in zip(exact_pts, noise)]
    add(id="dep_fit_noisy_points", group="dep_fit",
        description=("Same true curve with made-up multiplicative noise (x1.03, 0.97, 1.02, 0.98, 1.01, 0.99, "
                     "1.025, 0.975 at ages 1 to 8), like hand-entered asking prices."),
        inputs={"price_new": 35000, "points": noisy_pts, "true_d1": 0.18, "true_d": 0.11},
        units={"d1": "fraction", "d": "fraction"},
        tolerance={"default": 1e-6},
        tolerance_note=("Expected values are the log-linear least-squares estimates (tolerance 1e-6 on those). "
                        "They should also lie within 0.02 of the true parameters; the script checks that too."),
        source="Made-up points (hand derivation); log-linear least squares.",
        mistakes=[("_m_fit_constant_rate", "Fitting one constant rate.")])

    # ---- Fuel -----------------------------------------------------------------------
    add(id="fuel_gas_rav4", group="fuel",
        description="Gas: 2025 Toyota RAV4 (EPA combined 30 MPG), 12,000 miles a year, $3.19 a gallon (made-up round price).",
        inputs={"powertrain": "gas", "miles_per_year": 12000, "combined_mpg": 30, "gas_price_per_gallon": 3.19,
                "city_mpg_for_mistake": 27},
        units={"gallons": "gallon", "yearly_cost": USD}, tolerance={"default": 0.005},
        source="Hand derivation; MPG from " + SRC_EPA + " (comb08 30, city08 27).",
        mistakes=[("_m_fuel_city_mpg", "Using city MPG (27) where combined is meant.")])
    add(id="fuel_ev_model3_home_public", group="fuel",
        description=("EV: 2025 Tesla Model 3 Long Range AWD (EPA 26.3757 kWh/100 mi), 12,000 miles, 80% home "
                     "charging at $0.14/kWh and 20% public at $0.45/kWh (made-up prices)."),
        inputs={"powertrain": "ev", "miles_per_year": 12000, "kwh_per_100mi": 26.3757, "home_price_per_kwh": 0.14,
                "public_price_per_kwh": 0.45, "public_share": 0.20, "mpge_for_mistake": 128},
        units={"kwh": "kWh", "yearly_cost": USD}, tolerance={"default": 0.005},
        source="Hand derivation; efficiency from " + SRC_EPA + " (combE 26.3757, comb08 128 MPGe).",
        mistakes=[("_m_ev_no_div_100", "Forgetting to divide kWh per 100 miles by 100."),
                  ("_m_ev_mpge_as_kwh", "Putting MPGe (128) in the kWh/100 mi slot."),
                  ("_m_ev_home_only", "Ignoring the public-charging share.")])
    add(id="fuel_phev_rav4", group="fuel",
        description=("Plug-in hybrid: 2025 Toyota RAV4 PHEV AWD, EPA utility factor 0.693, 36.0 kWh/100 mi on "
                     "electricity, 38 MPG charge-sustaining; 12,000 miles, $3.19 a gallon, $0.14/kWh home only."),
        inputs={"powertrain": "phev", "miles_per_year": 12000, "utility_factor": 0.693, "kwh_per_100mi": 36.0,
                "charge_sustaining_mpg": 38, "gas_price_per_gallon": 3.19, "home_price_per_kwh": 0.14,
                "combA08_for_mistake": 94},
        units={"kwh": "kWh", "gallons": "gallon", "electric_cost": USD, "gas_cost": USD, "yearly_cost": USD},
        tolerance={"default": 0.005},
        source="Hand derivation; figures from " + SRC_EPA + " (combinedUF 0.693, combE 36.0, comb08 38, combA08 94).",
        mistakes=[("_m_phev_combA_as_mpg", "Using the electric-mode MPGe (combA08 94) as the gas MPG for all miles."),
                  ("_m_phev_all_gas", "Ignoring the utility factor (all miles on gas).")])
    add(id="fuel_city_highway_mix_gas", group="fuel",
        description="City/highway mix: RAV4 city 27 and highway 35 MPG at 55% city, 12,000 miles: combine harmonically.",
        inputs={"powertrain": "gas", "miles_per_year": 12000, "city_share": 0.55, "city_mpg": 27, "highway_mpg": 35,
                "gas_price_per_gallon": 3.19},
        units={"effective_mpg": "mpg", "gallons": "gallon", "yearly_cost": USD},
        tolerance={"default": 0.0001, "yearly_cost": 0.005},
        published={"effective_mpg": 30}, published_tolerance={"default": 0, "effective_mpg": 0.5},
        tolerance_note="EPA's comb08 (30) is rounded to a whole MPG; the harmonic 55/45 value is 30.06.",
        source="Hand derivation; EPA 55% city weighting from the fueleconomy.gov field notes as quoted in research/2026-12-01-running-costs-data.md; " + SRC_EPA,
        mistakes=[("_m_mpg_arithmetic_mean", "Averaging MPG arithmetically (30.6) instead of averaging fuel per mile.")])
    add(id="fuel_city_highway_mix_ev", group="fuel",
        description="City/highway mix for an EV: kWh per 100 miles averages arithmetically (Model 3: city 25.2756, highway 27.7202, 55% city).",
        inputs={"powertrain": "ev", "miles_per_year": 12000, "city_share": 0.55, "city_kwh_per_100mi": 25.2756,
                "highway_kwh_per_100mi": 27.7202, "home_price_per_kwh": 0.14},
        units={"effective_kwh_per_100mi": "kWh/100mi", "kwh": "kWh", "yearly_cost": USD},
        tolerance={"default": 0.0001, "yearly_cost": 0.005},
        published={"effective_kwh_per_100mi": 26.3757}, published_tolerance={"default": 0, "effective_kwh_per_100mi": 0.0001},
        source="Hand derivation; EPA record 48764 gives cityE 25.2756, highwayE 27.7202, combE 26.3757 (" + SRC_EPA + ").",
        mistakes=[("_m_kwh_harmonic", "Combining kWh/100 mi harmonically, as for MPG.")])
    add(id="fuel_gas_rising_price", group="fuel",
        description="Gas price rising 3% a year from $3.00, 30 MPG, 12,000 miles, 5 years; year 1 at the starting price.",
        inputs={"powertrain": "gas", "miles_per_year": 12000, "combined_mpg": 30, "gas_price_per_gallon": 3.00,
                "gas_price_growth": 0.03, "years": 5},
        units={"gallons": "gallon", **{f"cost_year_{t}": USD for t in range(1, 6)}, "total_cost": USD},
        tolerance={"default": 0.005}, source="Hand derivation (made-up inputs).",
        mistakes=[("_m_growth_from_year_one", "Applying the first year's growth already in year 1.")])
    add(id="fuel_epa_annual_cost_crosscheck", group="fuel",
        description=("Cross-check against EPA's published annual fuel cost (fuelCost08) for the 2025 RAV4: "
                     "15,000 miles at the EPA /fuelprices regular price $3.64."),
        inputs={"powertrain": "gas", "miles_per_year": 15000, "combined_mpg": 30, "gas_price_per_gallon": 3.64},
        units={"gallons": "gallon", "yearly_cost": USD},
        tolerance={"default": 0.005},
        published={"yearly_cost": 1800}, published_tolerance={"default": 0.005, "yearly_cost": 25},
        tolerance_note=("EPA appears to round fuelCost08 to the nearest $50 (inferred from three records), and "
                        "which price EPA used is not stated in the record; $25 tolerance."),
        source=SRC_EPA + " (fuelCost08 1800; /fuelprices regular 3.64 on 2026-12-02).",
        mistakes=[])
    add(id="fuel_epa_annual_cost_crosscheck_ev", group="fuel",
        description="Same cross-check for the Model 3: 15,000 miles at the EPA electricity price $0.15/kWh.",
        inputs={"powertrain": "ev", "miles_per_year": 15000, "kwh_per_100mi": 26.3757, "home_price_per_kwh": 0.15},
        units={"kwh": "kWh", "yearly_cost": USD},
        tolerance={"default": 0.005},
        published={"yearly_cost": 600}, published_tolerance={"default": 0.005, "yearly_cost": 25},
        tolerance_note="As above.",
        source=SRC_EPA + " (fuelCost08 600; /fuelprices electric 0.15 on 2026-12-02).",
        mistakes=[])

    add(id="fuel_epa_annual_cost_crosscheck_phev_gas_only", group="fuel",
        description=("EPA's fuelCost08 for the 2025 RAV4 PHEV AWD ($1,450) matches gas-only driving at 38 MPG, "
                     "not the blended utility-factor cost: 15,000 miles at $3.64."),
        inputs={"powertrain": "gas", "miles_per_year": 15000, "combined_mpg": 38, "gas_price_per_gallon": 3.64},
        units={"gallons": "gallon", "yearly_cost": USD},
        tolerance={"default": 0.005},
        published={"yearly_cost": 1450}, published_tolerance={"default": 0.005, "yearly_cost": 25},
        tolerance_note=("Inference from arithmetic, not stated by EPA: fuelCost08 is the cost on fuel type 1 "
                        "(gasoline). The blended cost at UF 0.693 and $0.15/kWh would be about $1,002, so "
                        "an engine must not take fuelCost08 as a plug-in hybrid's yearly cost."),
        source=SRC_EPA + " (record 49160: fuelCost08 1450, comb08 38, combinedUF 0.693, combE 36.0).",
        mistakes=[])

    return cases


# ---------------------------------------------------------------------------
# Build and check
# ---------------------------------------------------------------------------

def tol_for(tol, key):
    return tol.get(key, tol["default"])


def build():
    cases = build_cases()
    out_cases = []
    for c in cases:
        expected = CALC[c["group"]](c["inputs"])
        units = c["units"]
        exp = {k: {"value": expected[k], "unit": units[k]} for k in units}
        mistakes = []
        for fn, text in c.get("mistakes", []):
            wrong = MISTAKES[fn](c["inputs"])
            mistakes.append({"mistake": text, "function": fn, "wrong_outputs": wrong})
        obj = {
            "id": c["id"], "formula_group": c["group"], "description": c["description"],
            "inputs": c["inputs"], "expected": exp, "tolerance": c["tolerance"],
        }
        if "tolerance_note" in c:
            obj["tolerance_note"] = c["tolerance_note"]
        if "published" in c:
            obj["published"] = c["published"]
            obj["published_tolerance"] = c["published_tolerance"]
        obj["source"] = c["source"]
        obj["catches_mistakes"] = mistakes
        out_cases.append(obj)
    doc = {
        "title": "Car shopping cost comparer, v0 cost engine fixtures",
        "version": "1",
        "generated": "2026-12-02",
        "generator": "make_fixtures.py (part E, follow-up task contract v1.0)",
        "conventions": {
            "money": "US dollars, rounded half up to cents where a case says so (see fixtures.md, Conventions).",
            "tolerance": "Absolute. 'default' applies to every expected output without its own entry.",
            "loan_schedule": "Payment rounded to cents; each month's interest rounded to cents; payments 1..n-1 equal; the final payment clears the balance.",
            "rates": "APR and tax rates as decimals (0.06 = 6%), except apr_percent in mf_apr cases.",
            "ne_year_index": "registration_year_index 1 = first registration year (current model year), per 60-3,187(5) and 60-3,190(8).",
        },
        "cases": out_cases,
    }
    OUT.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")
    print(f"wrote {OUT} ({len(out_cases)} cases)")


def check():
    doc = json.loads(OUT.read_text(encoding="utf-8"))
    fails = 0
    seen = set()
    for c in doc["cases"]:
        cid, grp, inp = c["id"], c["formula_group"], c["inputs"]
        if cid in seen:
            print(f"FAIL {cid}: duplicate id"); fails += 1
        seen.add(cid)
        missing = [k for k in REQUIRED_INPUTS[grp] if k not in inp]
        if missing:
            print(f"FAIL {cid}: missing inputs {missing}"); fails += 1
            continue
        got = CALC[grp](inp)
        tol = c["tolerance"]
        for k, e in c["expected"].items():
            if k not in got:
                print(f"FAIL {cid}: calculator gives no output named {k}"); fails += 1; continue
            diff = abs(got[k] - e["value"])
            ok = diff <= tol_for(tol, k) + 1e-12
            print(f"{'ok  ' if ok else 'FAIL'} {cid}.{k}: expected {e['value']} {e['unit']}, got {got[k]}, |diff| {diff:.6g}, tol {tol_for(tol, k)}")
            fails += not ok
        for k, pv in c.get("published", {}).items():
            pt = tol_for(c["published_tolerance"], k)
            diff = abs(c["expected"][k]["value"] - pv)
            ok = diff <= pt + 1e-12
            print(f"{'ok  ' if ok else 'FAIL'} {cid}.{k}: derived {c['expected'][k]['value']} vs published {pv}, |diff| {diff:.6g}, published tol {pt}")
            fails += not ok
        for m in c["catches_mistakes"]:
            wrong = MISTAKES[m["function"]](inp)
            caught = [k for k, v in wrong.items() if k in c["expected"]
                      and (not isinstance(v, (int, float)) or math.isnan(v)
                           or abs(v - c["expected"][k]["value"]) > tol_for(tol, k))]
            ok = bool(caught)
            print(f"{'ok  ' if ok else 'FAIL'} {cid}: mistake '{m['function']}' caught by {caught}")
            fails += not ok
        # extra checks
        if grp == "loan":
            P, apr, n = inp["principal"], inp["apr"], inp["term_months"]
            pmt = c["expected"]["payment"]["value"]
            for k in inp.get("balance_after_months", []):
                cf = float(loan_balance_closed_form(P, apr, n, pmt, k))
                d = abs(cf - c["expected"][f"balance_after_{k}"]["value"])
                ok = d <= tol_for(tol, f"balance_after_{k}") + 1e-12
                print(f"{'ok  ' if ok else 'FAIL'} {cid}: closed-form balance after {k} = {cf:.4f}, |diff| from schedule {d:.4f}")
                fails += not ok
        if grp == "dep_fit":
            for k in ("d1", "d"):
                d = abs(c["expected"][k]["value"] - inp[f"true_{k}"])
                ok = d <= 0.02
                print(f"{'ok  ' if ok else 'FAIL'} {cid}: fitted {k} within 0.02 of true ({d:.6f})")
                fails += not ok
    # the transcribed base-tax table: spot rows printed in the statute
    for msrp, want in [(3999, 25), (4000, 35), (11999, 100), (12000, 140), (20000, 300), (21999, 300),
                       (34500, 580), (40000, 700), (52000, 940), (98000, 1860), (99999, 1860), (100000, 1900), (250000, 1900)]:
        ok = ne_base_tax(msrp) == want
        print(f"{'ok  ' if ok else 'FAIL'} base tax table: MSRP {msrp} -> {ne_base_tax(msrp)} (statute {want})")
        fails += not ok
    print(f"\n{len(doc['cases'])} cases checked, {fails} failure(s)")
    return fails


def info():
    """Informational figures quoted in fixtures.md, not fixtures."""
    # implied rate of the Fed sample lease: payments in advance, residual at the end
    adj, res, n, base = 18800.0, 12350.0, 48, 244.6875
    lo, hi = 0.0, 0.05
    for _ in range(200):
        i = (lo + hi) / 2
        pv = sum(base / (1 + i) ** k for k in range(n)) + res / (1 + i) ** n
        if pv > adj:
            lo = i
        else:
            hi = i
    print(f"info: Fed sample lease implied monthly rate {i:.6f}, APR {i * 1200:.4f}% vs 2400 rule {float(D(5295) / (48 * 31150)) * 2400:.4f}%")
    print(f"info: 12.25 / 244.69 = {12.25 / 244.69:.5f}; 244.69 * 0.05 = {244.69 * 0.05:.4f}")


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "check"
    if mode == "check" and len(sys.argv) > 2:
        OUT = Path(sys.argv[2])  # check another copy, e.g. a tampered one on /dev/stdin
    if mode == "build":
        build()
    info()
    sys.exit(1 if check() else 0)
