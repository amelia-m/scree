# Money helpers shared by the cost engine.

# Round to cents, half away from zero ("half up" for the positive amounts the
# engine handles). This is the usual rule for loan schedules; Nebraska's Form 6
# states no rounding rule, so its use there is an assumption.
# R's round() rounds half to even and is exposed to binary representation
# (2.675 is stored as 2.67499...), so this adds a small nudge before flooring.
round_cents <- function(x) {
  sign(x) * floor(abs(x) * 100 + 0.5 + 1e-7) / 100
}
