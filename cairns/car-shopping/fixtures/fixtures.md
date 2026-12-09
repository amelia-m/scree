# Part E: v0 cost engine fixtures

Part E of the follow-up task contract v1.0 (2026-12-02), car shopping cost comparer.
Written 2026-12-02 by a Claude Code agent (Claude Opus 5.5).
Files in this folder:

- `fixtures.json`: 34 cases (32 until 2026-12-09, when the period 3 and 7 cases were added), one object each (id, formula group, description, inputs, expected outputs with units, tolerance, published figures where any, source, and the common mistakes each case catches with the wrong values they produce).
- `make_fixtures.py`: computes every case (`build`), writes `fixtures.json`, and checks it (`check`).
- `check_output.txt`: the output of `check`.

This file first also listed `build_output.txt` and a `downloads/` folder of the raw source files read (PDFs, statute pages, EPA JSON); neither was ever committed (no such path in `git log --all --name-only`, checked 2026-12-09), and where they went is not recorded, so the sources below are cited by URL only.
Since 2026-12-06 the R tests in `../tests/testthat/test-fixtures.R` run every case here.

## Summary

The fixtures cover every formula the contract lists: loan amortization (a normal loan, a 0% loan, a final-payment rounding case), the Federal Reserve sample lease (three cases), money factor to APR (three), Nebraska sales tax with trade-in and rebate (four), the Nebraska yearly motor vehicle tax and fee (six cars), the depreciation curve (two) and curve fitting (two), and fuel cost for gas, EV and plug-in hybrid (nine, including city/highway mixing, a rising gas price and three cross-checks against EPA's published annual fuel cost).
`python3 -I make_fixtures.py check` reproduces every expected value: 34 cases checked, 0 failures (output in `check_output.txt`).
The Federal Reserve lease matches the published form exactly on every line except the tax, where the form shows $12.25 and 5% of $244.69 is $12.23; the form states no rate, so tests on tax use a $0.03 tolerance.
Every formula group has at least one case that fails if a common mistake is made, and the script proves each one by computing the mistake and checking it lands outside tolerance (for example the scaled $5 fee gives $3.50 against $5.00; the unadjusted cap cost gives a $330.00 base payment against $244.69).
The check was shown to fail on purpose: a copy with the $5 fee changed to $3.50 failed naming the case and output, and a copy with a misspelled input name failed naming the missing input; both exited 1.
Two small corrections to the leasing note, one inference about EPA's plug-in hybrid fuel cost, and one Nebraska statute rule the existing note left unread (cars newer than the current model year) came out of the work; see the sections below.

## Results

### How to run, and what the check does

From this folder: `python3 -I make_fixtures.py build` rewrites `fixtures.json` and checks it; `python3 -I make_fixtures.py check` only checks; `python3 -I make_fixtures.py check OTHER.json` checks another copy.
For each case the check (1) asserts every input the calculator needs is present, so a typo in the fixture fails loudly; (2) recomputes every expected output and compares within tolerance; (3) compares each published figure with the derived one within the stated published tolerance; (4) recomputes each listed mistake and asserts it falls outside tolerance on at least one output.
It also checks the transcribed Nebraska base tax table against 13 rows printed in the statute, and for loans checks that a closed-form balance lies within the balance tolerance of the cent-rounded schedule.
It exits 1 on any failure.

Some inputs exist only to compute a mistake or a sanity check and are not engine inputs: `price_paid`, `city_mpg_for_mistake`, `mpge_for_mistake`, `combA08_for_mistake`, `true_d1`, `true_d`.

### Conventions (assumed for these fixtures; the open ones were settled 2026-12-05, see Deferred)

- Money in US dollars, rounded half up to cents where a calculator rounds.
- Loans: payment `P * r / (1 - (1 + r)^-n)` with `r = APR / 12`, rounded to cents; each month's interest rounded to cents; payments 1 to n-1 equal the rounded payment; the final payment is the remaining balance plus its interest.
- Leases: Regulation M sequence; rent charge rounded to cents before the base payment is divided out; tax on the base payment.
- Nebraska sales tax: Form 6 lines 1 to 6, state and local tax each rounded to cents.
- Nebraska yearly: `registration_year_index` 1 is the first registration year; the current model year is year 1 (60-3,187(5), 60-3,190(8)).
- Depreciation: `value_t = price * (1 - d1) * (1 - d)^(t - 1)` for `t >= 1`; a used car bought at age `a` takes the curve's ratio `value_(a+h) / value_a` applied to the price paid.
- Fitting: least squares on `log(value / price_new) = log(1 - d1) + (t - 1) * log(1 - d)`.
- Fuel: MPG combined harmonically for a city share; kWh per 100 miles combined arithmetically; a rising gas price starts at the base price in year 1.

### Loans

**`loan_normal_60mo`**: $30,000 at 6.00% for 60 months.
`r = 0.005`; `1.005^-60 = 0.741372`; payment `30000 * 0.005 / 0.258628 = 579.984`, rounded $579.98.
Month 1: interest $150.00, principal $429.98, balance $29,570.02; month 2: interest $147.85, balance $29,137.89.
Because each payment is $0.004 short of the unrounded one, the final payment is $580.27.
Balance after 12 months $24,695.96 (closed form with the rounded payment: $24,695.95); after 36 months $13,086.26.
Total interest $4,799.09; total of payments $34,799.09.
Tolerance: payment and final payment $0.005; balances and totals $0.05, so an engine that computes balances in closed form passes.
Catches: the annual rate used as the monthly rate (payment $1,856.27); the balance read one month late ($24,239.46).

**`loan_zero_apr`**: $27,000 at 0% for 60 months.
Payment `27000 / 60 = $450.00`, final $450.00, interest $0, balance after 12 months $21,600.00.
Catches: the closed-form formula at `r = 0`, which is 0/0 (modelled as a NaN that becomes 0).

**`loan_final_payment_rounding`**: $10,000 at 8.49% for 72 months, chosen by searching inputs for a large rounding gap.
`r = 0.007075`; unrounded payment $177.7346, rounded down to $177.73.
Month 1: interest $70.75, balance $9,893.02.
Balance after 71 payments $176.93; final payment `176.93 + 1.25 = $178.18`.
Total of payments `71 * 177.73 + 178.18 = $12,797.01`; interest $2,797.01.
Catches: assuming the last payment equals the regular one (total $12,796.56, final $177.73).

### Leases

Source: the sample disclosure in the Federal Reserve's "Keys to Vehicle Leasing" (form FRB1-899, PDF created 1999-10-20), read from the raw PDF text on 2026-12-02.
Its figures: agreed value $21,500; gross capitalized cost $22,300; capitalized cost reduction $3,500 (net trade-in $2,500 plus cash); adjusted capitalized cost $18,800; residual $12,350; depreciation and amortized amounts $6,450; rent charge $5,295; total of base payments $11,745; 48 payments; base monthly payment $244.69; monthly sales/use tax $12.25; total monthly payment $256.94; amount due at signing $4,241.94 (including a $350 refundable deposit and the first payment); disposition fee $400; total of payments $16,368.12; purchase option $12,350 plus a $150 fee; 15,000 miles a year at $.15.

**`lease_fed_sample`**: money factor backed out of the published rent charge, `5295 / (48 * 31150) = 0.0035413`.
Adjusted cap cost `22300 - 3500 = 18,800`; depreciation `18800 - 12350 = 6,450`; rent `31150 * 0.0035413 * 48 = 5,295.00`; total `11,745.00`; base `11745 / 48 = 244.6875`, rounded $244.69.
All match the form exactly.
Tax at 5%: `244.69 * 0.05 = 12.2345`, $12.23, against $12.25 printed; total $256.92 against $256.94.
The form states no rate (searched its text for "percent", "%" and "tax rate"; the Fed's monthly sales/use tax page gives none either), and `12.25 / 244.69 = 5.006%`, so the form's tax was not exactly 5% of the rounded base.
Tolerance: $0.005 on every line except tax and total monthly payment, $0.03.
Catches: the gross (unadjusted) cap cost (depreciation $9,950, base $330.00); a rent charge on the adjusted cap cost alone instead of adjusted cap cost plus residual (rent $3,195.70, base $200.95).

**`lease_fed_rounded_money_factor`**: the same lease with the money factor .00354 printed on the Fed's rent charge page.
Average monthly rent charge `0.00354 * 31150 = $110.27`, matching that page exactly.
Rent `110.271 * 48 = $5,293.01`; base `(6450 + 5293.01) / 48 = $244.65`.
Against the form: rent $1.99 and base $0.04 lower, because the form used an unrounded money factor.
Tolerance: derived values exact; a test against the published form with this money factor needs $2.10 on rent and totals and $0.06 on the payment.
Catches: the unadjusted cap cost.

**`lease_fed_total_of_payments`**: Regulation M total of payments.
`4241.94 - 350 (refundable deposit) + 47 * 256.94 + 400 (disposition fee) = $16,368.12`, matching the form.
Catches: counting the deposit ($16,718.12); counting 48 payments on top of the amount due at signing ($16,625.06).

Informational, not a fixture: solving for the rate that makes 48 payments of $244.6875 in advance plus the $12,350 residual at the end worth $18,800 gives 0.7081% a month, an APR of 8.497%, against 8.499% by the 2400 rule; on this lease the rule is close.

### Money factor and APR

**`mf_to_apr_fed`**: `0.00354 * 2400 = 8.496` percent.
Catches: moving the decimal point (0.354, which the Fed page warns against); multiplying by 1200 (4.248).
**`mf_to_apr_capital_one`**: `0.0010 * 2400 = 2.4` percent, the lender's own example as quoted in the leasing note.
**`apr_to_mf`**: `6 / 2400 = 0.0025`.

### Nebraska sales tax

Sources: Form 6 and instructions (Rev. 9-2025) and the local rate table effective July 1, 2026 (Omaha 1.5%, 7.0% total; Lincoln 1.75%, 7.25% total), both read from raw downloads on 2026-12-02.
Form 6: line 1 is the total sales price and must include "Document processing charges" and dealer preparation, destination and similar charges; line 2 the trade-in allowance; line 3 a "manufacturer's rebate assigned to dealer at time of sale"; line 4 "line 1 minus lines 2 and 3. If zero or less, enter zero"; lines 5 and 6 multiply line 4 by the state and local rates separately.
A leased vehicle returned to the lessor earns no trade-in allowance, even if the dealer buys it.

**`ne_sales_tax_omaha_trade_rebate_at_sale`**: price $32,000, doc fee $300, owned trade-in $8,000, $1,500 rebate assigned to the dealer at sale.
Line 1 `32,300`; base `32300 - 8000 - 1500 = 22,800`; state `22800 * 0.055 = 1,254.00`; local `22800 * 0.015 = 342.00`; total $1,596.00.
Catches: the doc fee left untaxed ($1,575.00); tax before the trade-in ($2,156.00); the state rate only ($1,254.00).

**`ne_sales_tax_omaha_rebate_after_sale`**: the same deal with the rebate paid to the buyer after the sale.
Base `32300 - 8000 = 24,300`; state $1,336.50; local $364.50; total $1,701.00.
Catches: subtracting every rebate whenever paid ($1,596.00).

**`ne_sales_tax_trade_exceeds_price_lincoln`**: $6,000 car, $50 doc fee, $9,000 trade-in, Lincoln.
`6050 - 9000 < 0`, so the base is $0 and the tax $0.
Catches: a negative base (a "tax" of -$213.88).

**`ne_sales_tax_returned_lease_no_trade`**: $28,000 car, $300 doc fee, a returned lease valued at $5,000, Omaha.
Base `28,300` (no allowance); state $1,556.50; local $424.50; total $1,981.00.
Catches: crediting the returned lease ($1,631.00).

Inputs were chosen so no tax line falls on a half cent, so the cases do not depend on the rounding rule a county uses (see Still unverified).

### Nebraska yearly motor vehicle tax and fee

Sources, all raw pages read 2026-12-02: Neb. Rev. Stat. 60-3,187 (age fractions 1.00, 0.90, 0.80, 0.70, 0.60, 0.51, 0.42, 0.33, 0.24, 0.15 for the tenth and eleventh years, 0.07 for the twelfth and thirteenth, 0.00 from the fourteenth; base tax $25 up to $3,999 rising to $1,900 at $100,000 and over); 60-3,190 (fee $5 under $20,000, $20 for $20,000 through $39,999, $30 for $40,000 or more; fractions 1.00 for years 1 to 5, .70 for 6 to 10, .35 from 11; "Except for automobiles with a value when new of less than $20,000 ... the fee shall be calculated by multiplying the base fee times the fraction"); 60-3,191 ($75 plug-in hybrid, $150 other alternative fuel; Effective Date July 18, 2026); DMV Registration Fees and Taxes ($15.00 registration; $.50, $2.00, $1.50 and $1.50 fund fees per registration, $5.50 in all).
`total_yearly` = tax + fee + alternative fuel fee + $15.00 + $5.50; wheel tax, plates, title and lien fees are left out.

| Case | MSRP when new | Year | Tax | Fee | Alt. fuel | Total |
|---|---|---|---|---|---|---|
| `ne_yearly_new_gas_34500` | $34,500 | 1 | 580 x 1.00 = 580.00 | 20 x 1.00 = 20.00 | 0 | 620.50 |
| `ne_yearly_used_gas_18500_year8` | $18,500 | 8 | 260 x 0.33 = 85.80 | 5 (not scaled) | 0 | 111.30 |
| `ne_yearly_ev_52000_year11` | $52,000 | 11 | 940 x 0.15 = 141.00 | 30 x 0.35 = 10.50 | 150 | 322.00 |
| `ne_yearly_phev_40000_year14` | $40,000 | 14 | 700 x 0.00 = 0.00 | 30 x 0.35 = 10.50 | 75 | 106.00 |
| `ne_yearly_boundary_20000_year6` | $20,000 | 6 | 300 x 0.51 = 153.00 | 20 x 0.70 = 14.00 | 0 | 187.50 |
| `ne_yearly_newer_than_current_model_year` | $34,500 | 2 | 580 x 0.95 = 551.00 | 20 x 1.00 = 20.00 | 0 | 591.50 |
| `ne_yearly_newer_than_current_model_year_period3` | $34,500 | 3 | 580 x 0.90 = 522.00 | 20 x 1.00 = 20.00 | 0 | 562.50 |
| `ne_yearly_newer_than_current_model_year_period7` | $34,500 | 7 | 580 x 0.51 = 295.80 | 20 x 0.70 = 14.00 | 0 | 330.30 |

Mistakes caught: the negotiated price ($32,000) used for MSRP (tax $540.00); a current-model-year car counted as second-year (tax $522.00); the $5 fee scaled by 0.70 ($3.50, total $109.80); the $30 fee never scaled ($30.00, total $341.50); a plug-in hybrid charged the $150 EV fee (total $181.00); "$20,000 through $39,999" read as "over $20,000" (fee $5.00); 60-3,187(6) ignored (tax $522.00).
The last case rests on 60-3,187(6), "the motor vehicle is subject to the initial motor vehicle tax in the first registration period and ninety-five percent of the initial motor vehicle tax in the second registration period", and 60-3,190(9), "subject to the initial motor vehicle fee for six registration periods"; this is a reading of the statute, not checked against a county bill.

### Depreciation curve

**`dep_curve_new`**: price $40,000, `d1 = 0.20`, `d = 0.10`.
Ages 0 to 5: $40,000.00, `40000 * 0.8 = 32,000.00`, `28,800.00`, `25,920.00`, `23,328.00`, `20,995.20`.
Catches: the steady rate from year 1 with no first-year drop (age 1 $36,000.00); exponent `t` instead of `t - 1` (age 1 $28,800.00).

**`dep_curve_used_start`**: bought at age 3 for $26,500 and kept 2 years on the same curve.
Ratio `20995.20 / 25920.00 = 0.81`; resale `26500 * 0.81 = $21,465.00`; depreciation cost $5,035.00.
Catches: starting the used car at the top of the curve (resale $19,080.00); taking resale from the new-car curve unscaled (resale $20,995.20, cost $5,504.80).

### Curve fit

**`dep_fit_exact_points`**: made-up points from `d1 = 0.18`, `d = 0.11`, price new $35,000, ages 1 to 8, rounded to cents: $28,700.00, $25,543.00, $22,733.27, $20,232.61, $18,007.02, $16,026.25, $14,263.36, $12,694.39.
The fit returns `d1 = 0.17999997`, `d = 0.11000003` (cent rounding of the points); tolerance 1e-5.
Catches: regressing on `t` instead of `t - 1` (`d1` comes out 0.0787); a single constant rate (0.1228 for both).

**`dep_fit_noisy_points`**: the same points times made-up noise factors 1.03, 0.97, 1.02, 0.98, 1.01, 0.99, 1.025, 0.975: $29,561.00, $24,776.71, $23,187.94, $19,827.96, $18,187.09, $15,865.99, $14,619.94, $12,377.03.
Expected: the log-linear least-squares estimates `d1 = 0.17445628`, `d = 0.11177598` (tolerance 1e-6), which the script also checks are within 0.02 of the true values (they are within 0.0056 and 0.0018).
A different fitting method (non-linear least squares on prices) would give slightly different estimates on noisy data, so this case pins the method; see Deferred.
Catches: a single constant rate.

### Fuel and energy

EPA figures are from fueleconomy.gov web service records fetched 2026-12-02: 2025 Toyota RAV4 (id 48910: `comb08` 30, `city08` 27, `highway08` 35, `fuelCost08` 1800); 2025 Tesla Model 3 Long Range AWD (id 48764: `combE` 26.3757, `cityE` 25.2756, `highwayE` 27.7202, `comb08` 128 MPGe, `fuelCost08` 600); 2025 Toyota RAV4 PHEV AWD (id 49160: `comb08` 38, `combA08` 94, `combE` 36.0, `combinedUF` 0.693, `fuelCost08` 1450); `/fuelprices` regular 3.64, electric 0.15.
Prices in the main cases are made up and round.

**`fuel_gas_rav4`**: `12000 / 30 = 400` gallons x $3.19 = $1,276.00.
Catches: city MPG used for combined ($1,417.78).

**`fuel_ev_model3_home_public`**: `12000 * 26.3757 / 100 = 3,165.084` kWh; blended price `0.8 * 0.14 + 0.2 * 0.45 = 0.202`; cost $639.35.
Catches: not dividing by 100 ($63,934.70); MPGe in the kWh slot ($3,102.72); ignoring public charging ($443.11).

**`fuel_phev_rav4`**: electric miles `12000 * 0.693 = 8,316`; `8316 * 36.0 / 100 = 2,993.76` kWh x $0.14 = $419.13; gas miles 3,684 / 38 = 96.9474 gallons x $3.19 = $309.26; total $728.39.
Catches: the electric-mode MPGe (94) used as gas MPG ($407.23); the utility factor ignored ($1,007.37).

**`fuel_city_highway_mix_gas`**: `1 / (0.55 / 27 + 0.45 / 35) = 30.0955` MPG; 398.7302 gallons; $1,271.95.
EPA rounds the combined figure to 30.
Catches: an arithmetic MPG average (30.6).

**`fuel_city_highway_mix_ev`**: `0.55 * 25.2756 + 0.45 * 27.7202 = 26.3757` kWh per 100 miles, exactly EPA's `combE` for this car; 3,165.0804 kWh; $443.11 at $0.14.
Catches: a harmonic average (26.3201).

**`fuel_gas_rising_price`**: 400 gallons a year; $3.00 rising 3% a year: $1,200.00, $1,236.00, $1,273.08, $1,311.27, $1,350.61; total $6,370.96.
Catches: growth applied in year 1 already (total $6,562.09).

**EPA cross-checks** at 15,000 miles and the `/fuelprices` values:
`fuel_epa_annual_cost_crosscheck` (RAV4) $1,820.00 against EPA's $1,800; `fuel_epa_annual_cost_crosscheck_ev` (Model 3) $593.45 against $600; `fuel_epa_annual_cost_crosscheck_phev_gas_only` (RAV4 PHEV on gas only at 38 MPG) $1,436.84 against $1,450.
All three are within $25, consistent with EPA rounding to the nearest $50 (an inference from these three records, not stated in them).
The plug-in hybrid's `fuelCost08` matches gas-only driving; the blended cost at its 0.693 utility factor and $0.15/kWh would be about $1,002, so an engine must not take `fuelCost08` as a plug-in hybrid's yearly cost (inference from arithmetic).

### Calls to keyless APIs

Seven calls to the EPA fueleconomy.gov web service, which needs no account, on 2026-12-02, all HTTP 200, no 429: `/ws/rest/vehicle/48764`, `/ws/rest/fuelprices`, `/ws/rest/vehicle/menu/model?year=2025&make=Toyota`, `/ws/rest/vehicle/menu/options?year=2025&make=Toyota&model=RAV4`, `/ws/rest/vehicle/menu/options?year=2025&make=Toyota&model=RAV4%20PHEV%20AWD`, `/ws/rest/vehicle/48910`, `/ws/rest/vehicle/49160`.

## Corrections to existing notes

- `research/2026-12-01-leasing.md`, line 113 (Implications item 2).
  Old: "should reproduce depreciation $6,450, rent about $5,293 (form shows $5,295, so assert within a few dollars, since the form's money factor is rounded), base about $244.69, and $12.25 tax at 5%".
  New: "should reproduce depreciation $6,450, rent $5,293.01 with the money factor .00354 (form shows $5,295; assert within $2.10), base $244.65 (form $244.69; assert within $0.06), and tax $12.23 at 5% (form shows $12.25 and states no rate; assert within $0.03). With the money factor backed out of the form (5295 / (48 x 31150) = 0.0035413) every line except tax matches exactly."
  Source: the raw text of the Keys to Vehicle Leasing PDF (govinfo, read 2026-12-02) and `make_fixtures.py` output.
- `research/2026-12-01-leasing.md`, line 50.
  Old: "$12.25 / $244.69 = 5.0% tax."
  New: "$12.25 / $244.69 = 5.006%; 5% of $244.69 is $12.23, and the form states no tax rate."
  Source: the same PDF text, searched for "percent", "%" and "tax rate", and the Fed's monthly sales/use tax page (raw HTML, 2026-12-02), which gives no rate.

## Still unverified

- That counties round the state and local sales tax lines to cents half up, and separately: Form 6 computes lines 5 and 6 separately but does not state a rounding rule. Check: the Department of Revenue's Instructions for County Treasurers guide named on Form 6. The cases avoid half cents, so they do not depend on it.
- That counties charge the motor vehicle tax and fee to the cent rather than rounding to whole dollars. Check: the DMV's eDMV Motor Vehicle Tax Estimator for the six cars above, or a county treasurer's registration notice.
- Which model year is "current" in a given month, which sets `registration_year_index` for a car bought late in the year (for example a 2027 model in December 2026). Check: the DMV County Treasurer's Registration Manual (not opened; named in the Nebraska note).
- Cars newer than the current model year: read in full 2026-12-09 (60-3,187(2), (5), (6); 60-3,190(8), (9)). The schedules go by age category with the current model year as the first year, so such a car is one category behind its registration period: 1.00, then 0.95, then category k - 1 in period k; the fee shift matches 60-3,190(9)'s six periods. The statute does not say this outright for period 3 on; it is the agent's reading, for Amelia to confirm (Amelia, 2026-12-09: "Agent reads statutes (Recommended)"). Still unverified: that the current model year advances once per registration period (calendar-year model years). Check: the DMV estimator or the Registration Manual.
- That the $5.50 fund fees apply once per yearly registration for a resident passenger car. The DMV page says they are collected "for every motor vehicle registration issued (including replacement registrations and decls)" (sic). Check: a county renewal notice.
- That EPA rounds `fuelCost08` to the nearest $50 and used the `/fuelprices` values for it: inferred from three records. Check: the fueleconomy.gov fuel cost methodology page.
- That EPA's kWh per 100 miles already includes charging losses, so the engine should add no loss factor: from the running-costs note, which says it came from a WebFetch summary. Check: the raw text of the fueleconomy.gov download page.
- The 55% city weighting behind EPA's combined figures: from the running-costs note (fueleconomy.gov footnote 7), not reopened by this agent; the EV case reproduces EPA's `combE` exactly with 55/45 weights, which supports it.
- Capital One's 0.0010 = 2.4% and 0.0025 = 6% examples (`mf_to_apr_capital_one`, `apr_to_mf`): taken from the leasing note, not reopened. Check: the Capital One money factor page cited there.
- 316 NAC 1-020.08 (a rebate received after the sale does not reduce the base): cited from the Nebraska note, not reopened; Form 6 line 3, which this agent read, gives the same rule by naming only rebates assigned to the dealer at sale.

## Blocked or unread

- No fetch was refused (no 403, 429, login wall or empty body).
- `https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190`: the connection was reset three times (the session proxy reported the tunnel closing mid-exchange, a network failure, not a refusal by the site); the same page was read from `https://nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190`, the host the Nebraska note already cites for 60-154.
- Regulation Z Appendix H samples H-10 and H-11 (`https://www.consumerfinance.gov/rules-policy/regulations/1026/h/`, opened 2026-12-02) were considered as a published loan check: their figures are images, and they use add-on interest (H-10) or an odd first period (H-11), so they cannot check a standard monthly amortization. The loan cases rest on hand derivation checked two ways (cent-rounded schedule and closed form).
- The page for 60-3,186 was downloaded but not needed.

## Deferred and open questions

Each was Amelia's decision unless it says otherwise.
Most are now settled; each item keeps its original question, followed by its outcome.

- **Loan interest convention.** These fixtures assume monthly interest at APR / 12, rounded to cents each month, with the final payment absorbing rounding. Lenders using simple interest accrued daily on actual payment dates will differ by cents to dollars. Should the v0 engine model the monthly convention only?
  Settled 2026-12-05: the monthly convention (Amelia: "keep all four").
- **Depreciation for a used car.** The fixtures scale the curve's ratio to the price actually paid (`dep_curve_used_start`). The alternative is to take resale straight from the new-car curve, which ignores a good or bad purchase price. Which does the engine use?
  Settled 2026-12-05: scaled to the price paid (Amelia: "keep all four").
- **Fitting method.** The fixtures pin log-linear least squares with the price new known. Non-linear least squares on prices, or fitting the price new as a third parameter when it is unknown, give different results on noisy data. Which method does the engine use, and is price new always an input?
  Settled 2026-12-05: log-linear least squares with price new known (Amelia: "keep all four").
- **Mileage adjustment to depreciation.** No fixture: the README names a mileage adjustment but its form is not decided (the depreciation note suggests a linear cents-per-mile adjustment from AAA). A case can be added once the form is chosen.
  Settled 2026-12-06: linear in cents per mile around 15,000 miles a year (Amelia: "Y 1-9"); tested in `../tests/testthat/test-totals.R`, not as a fixture.
  Whether 15,000 miles is the right baseline for the BLS curve is being researched (Amelia, 2026-12-09: "likely we'll make it switchable but provide user info on options based on the research").
- **Nebraska lease tax.** No fixture: Nebraska taxes each lease payment and amounts due at signing, but whether a trade-in or a manufacturer cap cost reduction is taxed on a lease is still open in the Nebraska note, and this agent did not reopen the lease guide. A case can be added once those are settled (part B or the Department of Revenue).
  Still open: the question to the Department of Revenue waits (Amelia, 2026-12-05: "the lease tax thing can wait").
  Since 2026-12-09 the engine taxes amounts due at signing and, behind two switches that are on by default, trade-in equity and manufacturer lease cash (the plan's recommendation, not confirmed by Amelia); `test-totals.R` tests that, and the fixture waits for the Department's answer.
- **Not in this contract's list, so no fixtures:** 0% APR versus cash rebate at an opportunity-cost rate, cash purchase with opportunity cost, a one-year holding period, totals per mile and per month, break-even miles, the underwater check, insurance and maintenance lines, wheel tax and one-time title, lien, plate and tire fees. The README's v0 list names a cash purchase and a one-year holding period; adding them is a follow-up for whoever builds v0.
  Partly done 2026-12-06 to 2026-12-09, as R tests in `../tests/testthat/test-totals.R` rather than fixtures: 0% versus a rebate, a cash purchase with opportunity cost, totals per mile and per month, the underwater check, and insurance and maintenance lines.
  Still to do: a one-year holding period, break-even miles (not built yet), and wheel tax and one-time fees.
- **Gas price growth timing.** The fixtures start the growth after year 1; an engine could instead grow from the purchase date. Which?
  Settled 2026-12-05: growth starts after year 1 (Amelia: "keep all four").
- **Whether fixtures should carry the EPA-based cross-checks** at all, since EPA data and its fuel prices change weekly: the inputs are frozen in the fixture, so the cases stay valid, but the `published` figures are dated 2026-12-02.
  Settled 2026-12-09: kept, with their date (Amelia: "Keep, dated (Recommended)").

## For other parts

- Part A (leasing): the Fed form's $12.25 tax is 5.006% of $244.69, not 5%; with the money factor .00354 the base payment is $244.65, not $244.69; the form's total of payments ($16,368.12) reproduces exactly; the sample lease's implied actuarial APR is 8.497% against 8.499% by the 2400 rule.
- Part B (Nebraska): 60-3,187(6) and 60-3,190(9) (cars newer than the current model year: 95% of the initial tax in the second period, initial fee for six periods) are not in the Nebraska note, which said (6) was not read in full; www.nebraskalegislature.gov reset connections repeatedly on 2026-12-02 while the bare host worked.
- Part C (running costs): for a plug-in hybrid, EPA's `fuelCost08` matches gas-only driving (RAV4 PHEV: $1,450 against $1,436.84 gas-only and about $1,002 blended); EPA's `combE` equals the 55/45 arithmetic mean of `cityE` and `highwayE` (Model 3, exact); `fuelCost08` looks rounded to $50; `/fuelprices` still showed regular 3.64 and electric 0.15 on 2026-12-02.
- Part F (platform): `fixtures.json` is plain JSON with units and tolerances, so a JavaScript test runner or R's testthat can load it directly; the `catches_mistakes` lists give each language ready-made negative tests.

## Sources

All accessed 2026-12-02; the raw downloads were not committed (see the top of this file).

- https://www.govinfo.gov/content/pkg/GOVPUB-FT-PURL-LPS2150/pdf/GOVPUB-FT-PURL-LPS2150.pdf : Federal Reserve Board, Keys to Vehicle Leasing (form FRB1-899, PDF created 1999-10-20); read with pdftotext.
- https://www.federalreserve.gov/pubs/Leasing/resource/consider/ongoing_info6.htm : Federal Reserve, More Information about the Rent Charge (undated); raw HTML.
- https://www.federalreserve.gov/pubs/Leasing/resource/consider/ongoing_info9.htm : Federal Reserve, More Information about Monthly Sales/Use Tax (undated); raw HTML.
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf : Nebraska Department of Revenue, Form 6, Rev. 9-2025; read with pdftotext.
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_07-01-2026.pdf : Local Sales and Use Tax Rates effective July 1, 2026; read with pdftotext.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187 : Neb. Rev. Stat. 60-3,187 (history through Laws 2019, LB270); raw HTML.
- https://nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190 : Neb. Rev. Stat. 60-3,190 (history through Laws 2019, LB156); raw HTML.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C191 : Neb. Rev. Stat. 60-3,191 (Effective Date July 18, 2026); raw HTML.
- https://dmv.nebraska.gov/node/514 : Nebraska DMV, Registration Fees and Taxes (undated); raw HTML.
- https://www.fueleconomy.gov/ws/rest/vehicle/48910 , /vehicle/48764 , /vehicle/49160 , /fuelprices , and the two menu calls listed above : EPA/DOE fueleconomy.gov web service (data updated 2026-11-20 per the running-costs note); JSON.
- https://www.consumerfinance.gov/rules-policy/regulations/1026/h/ : CFPB, Regulation Z Appendix H (opened; not used, see Blocked or unread).
