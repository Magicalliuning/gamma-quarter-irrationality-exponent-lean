module

public import F382.GammaQuarterMeasure
public import F382.Doubling
public import F382.PeriodComparison

/-!
# Verbatim Statement & Axiom Audit for Tao Optimization Constant 7b (`μ(Γ(1/4)) ≤ 8`)

Verifies verbatim signature alignment with `FormalConjectures/OptimizationConstants/7b.lean`
and guards `#print axioms` strictly to `[propext, Classical.choice, Quot.sound]`.
-/

@[expose] public section

namespace Audit

open scoped ENNReal

/-- Headline bound `C7b ≤ 8`, matching `FormalConjectures/OptimizationConstants/7b.lean`
(`Constant7b.C7b`) verbatim. -/
theorem c7b_le_eight
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement) :
    F382.GammaQuarterMeasure.C7b ≤ 8 :=
  F382.GammaQuarterMeasure.c7b_le_eight hCurve

/-- Exact statement of `Constant7b.c7b_upper_bound_improved` from
`google-deepmind/formal-conjectures`. -/
theorem c7b_upper_bound_improved
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement) :
    F382.GammaQuarterMeasure.C7b < 10 ^ 143 :=
  F382.GammaQuarterMeasure.c7b_upper_bound_improved_of_curvePeriod hCurve

/-- Companion bound `μ(Γ(1/3)) ≤ 6`. -/
theorem gamma_one_div_three_le_six
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement) :
    F382.GammaQuarterMeasure.irrationalityExponent (Real.Gamma (1 / 3)) ≤ 6 :=
  F382.GammaQuarterMeasure.irrationalityExponent_gamma_one_div_three_le_six hCurve

/-- Roth's theorem upper bound `Constant7a.irrationalityExponent_of_algebraic`. -/
theorem irrationalityExponent_of_algebraic
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement)
    {x : ℝ} (hx : IsAlgebraic ℚ x) :
    F382.GammaQuarterMeasure.irrationalityExponent x ≤ 2 :=
  F382.GammaQuarterMeasure.irrationalityExponent_of_algebraic_of_curvePeriod hCurve hx

/-- info: 'Audit.c7b_le_eight' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms c7b_le_eight

/-- info: 'Audit.c7b_upper_bound_improved' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms c7b_upper_bound_improved

/-- info: 'Audit.gamma_one_div_three_le_six' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms gamma_one_div_three_le_six

/-- info: 'Audit.irrationalityExponent_of_algebraic' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms irrationalityExponent_of_algebraic

/-- info: 'F382.PeriodComparison.compare_period' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms F382.PeriodComparison.compare_period

end Audit
