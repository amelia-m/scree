# Independent hand derivations for the totals tests (not the R code). Run: python3 -I tests/derivations/expected_totals.py
from decimal import Decimal as D, ROUND_HALF_UP
c = lambda x: D(x).quantize(D("0.01"), rounding=ROUND_HALF_UP)
def sched(P, apr, n):
    P, r = D(P), D(apr) / 12
    pmt = c(P / n) if r == 0 else c(P * r / (1 - (1 + r) ** -n))
    bal = [P]
    for k in range(1, n):
        i = c(bal[-1] * r); bal.append(c(bal[-1] - (pmt - i)))
    fin = c(bal[-1] + c(bal[-1] * r))
    return pmt, fin, bal
# Cash purchase
up = D(32000); opp = c(up * (D("1.04") ** 3 - 1)); print("cash opp", opp, "total", c(up + 6000 + opp - 18000))
# Loan purchase: 30000 price, 5000 down, 6% 60mo, fees 2000, hold 3y, resale 18000, running 2000/yr, savings 4%
pmt, fin, bal = sched(25000, "0.06", 60)
pay = c(pmt * 36); payoff = bal[36]; up = D(7000); opp = c(up * (D("1.04") ** 3 - 1))
print("loan pmt", pmt, "payments", pay, "payoff", payoff, "opp", opp, "total", c(up + pay + payoff + 6000 + opp - 18000))
# 0% vs rebate, kept to term (5 years), no running costs, savings 0, fees = tax at 7%, resale 15000 both
pA, fA, _ = sched(30000, "0", 60); totA = c(pA * 59 + fA); taxA = c(D(30000) * D("0.07"))
pB, fB, _ = sched(27000, "0.06", 60); totB = c(pB * 59 + fB); taxB = c(D(27000) * D("0.07"))
print("A pay", pA, fA, totA, "tax", taxA, "total", c(taxA + totA - 15000))
print("B pay", pB, fB, totB, "tax", taxB, "total", c(taxB + totB - 15000))
# Underwater: 30000 at 9% 72 mo, 0 down... down must be >0 financed; use down 0? financed=30000
p, f, b = sched(30000, "0.09", 72); print("underwater balance after 24", b[24])
# Argonne
import math
e = D(str(math.exp(0.6)))
for a, coef in [(5, D(5) / 300), (6, D(6) / 300), (10, D(10) / 300)]:
    print("argonne", a, (D(coef) * e).quantize(D("0.000001")))
print("maint y1", c(D("11.73") / 100 * 12000), "y6", c(D("11.73") / 100 * 12000 + D("0.02") * e * 12000))
# Opportunity cost, monthly compounding (2026-12-06 change).
g = 1 + D("0.04") / 12
fv = lambda amt, at, M: amt * (g ** (M - at) - 1)
opp = c(fv(D(32000), 0, 36)); print("cash opp monthly", opp, "total", c(32000 + 6000 + opp - 18000))
pmt, fin, bal = sched(25000, "0.06", 60)
opp = c(fv(D(7000), 0, 36) + sum(fv(pmt, k, 36) for k in range(1, 37)))
print("loan opp monthly", opp, "total", c(7000 + c(pmt * 36) + bal[36] + 6000 + opp - 18000))
# 2026-12-09: lease forgone interest, payments at the start of each month.
# $300 a month, 36 months, $2,000 cash down, 4% savings, compounded monthly.
M = 36; g = 1 + D("0.04") / 12
opp = c(D(2000) * (g ** M - 1) + sum(D(300) * (g ** (M - k) - 1) for k in range(0, M)))
print("lease opp", opp, "total", c(2000 + 300 * 36 + opp))
# End-of-month timing would instead give:
opp_end = c(D(2000) * (g ** M - 1) + sum(D(300) * (g ** (M - k) - 1) for k in range(1, M + 1)))
print("lease opp if end of month", opp_end)
# Signing tax: $2,000 cash down + $300 doc fee at 7% = $161.00.
print("signing tax", c((D(2000) + 300) * D("0.07")))
# Loan paid off before sale: 25,000 at 6% for 60 months, kept 6 years.
pmt, fin, bal = sched(25000, "0.06", 60)
print("loan total of payments", c(pmt * 59 + fin))
# 2026-12-09 sweep: the same short loan at 4% savings, horizon 72 months.
# Down $5,000 at month 0; payments at the end of months 1 to 59, the final
# payment at month 60; then the money sits to the sale at month 72.
M = 72; g = 1 + D("0.04") / 12
opp = c(D(5000) * (g ** M - 1) + sum(pmt * (g ** (M - k) - 1) for k in range(1, 60)) + fin * (g ** (M - 60) - 1))
print("short loan opp", opp, "total", c(5000 + c(pmt * 59 + fin) + opp - 10000))
# 2026-12-09 sweep: one-year holding period, horizon 12 months, savings 4%.
# Cash: $30,000 + $2,000 fees up front, running $2,000, resale $24,000.
M = 12; g = 1 + D("0.04") / 12
opp = c(D(32000) * (g ** M - 1))
print("one-year cash opp", opp, "total", c(32000 + 2000 + opp - 24000))
# Loan: $5,000 down + $2,000 fees, $25,000 at 6% for 60 months, 12 payments,
# payoff at month 12, running $2,000, resale $24,000.
pmt, fin, bal = sched(25000, "0.06", 60)
pay = c(pmt * 12); payoff = bal[12]
opp = c(D(7000) * (g ** M - 1) + sum(pmt * (g ** (M - k) - 1) for k in range(1, 13)))
print("one-year loan payments", pay, "payoff", payoff, "opp", opp, "total", c(7000 + pay + payoff + 2000 + opp - 24000))
