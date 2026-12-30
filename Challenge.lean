module

public import Mathlib.Analysis.Calculus.ContDiff.Basic
public import Mathlib.Data.EReal.Basic
public import Mathlib.FieldTheory.AlgebraicClosure
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.RingTheory.Kaehler.Basic
public import Mathlib.RingTheory.Smooth.Basic
public import Mathlib.RingTheory.Spectrum.Prime.FreeLocus
public import Mathlib.Basic.ENNReal.Basic
public import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
public import Mathlib.RingTheory.Algebraic.Basic
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# Palomar Challenge: Irrationality Measure Bounds `μ(Γ(1/4)) ≤ 8` (`C7b`) and `μ(Γ(1/3)) ≤ 6`
-/

@[expose] public section

namespace F382.Upstream

open scoped Real Complex
open IntermediateField KaehlerDifferential Filter Polynomial

local notation "ℚ̄" => algebraicClosure ℚ ℂ

noncomputable def iteratedIntegral {A : Type} (c : ℝ → A → ℂ) :
    List (List (A × A)) → ℝ → ℂ
  | [], _ => 1
  | ω :: l, t => ∫ s in (0 : ℝ)..t,
      (ω.map fun p => c s p.1 * deriv (fun u => c u p.2) s).sum * iteratedIntegral c l s

noncomputable def curvePeriodField : IntermediateField ℚ̄ ℂ :=
  IntermediateField.adjoin ℚ̄ {z | ∃ (A : Type) (_ : CommRing A) (_ : Algebra ℚ̄ A)
    (_ : Algebra.Smooth ℚ̄ A) (c : ℝ → A →ₐ[ℚ̄] ℂ),
    Module.rankAtStalk (R := A) Ω[A⁄ℚ̄] = 1 ∧
    (∀ f, ContinuousOn (fun s => c s f) (Set.Icc 0 1)) ∧
    (∃ (n : ℕ) (t : ℕ → ℝ), t 0 = 0 ∧ t n = 1 ∧
      ∀ i, i < n → t i < t (i + 1) ∧
        ∀ f, ContDiffOn ℝ 1 (fun s => c s f) (Set.Icc (t i) (t (i + 1)))) ∧
    (∀ f, c 0 f ∈ ℚ̄) ∧ (∀ f, c 1 f ∈ ℚ̄) ∧
    ∃ l, z = iteratedIntegral (fun s => c s) l 1}

def CurvePeriodIrrationalityExponentStatement : Prop :=
  ∀ (ξ : ℝ), (ξ : ℂ) ∈ curvePeriodField → Irrational ξ →
    (⨆ w : ℝ, ⨆ (_ : ∃ᶠ n : ℕ in atTop, ∃ m : ℤ,
      ξ ≠ m / n ∧ |ξ - m / n| < n ^ (-w)), (w : EReal)) = 2

end F382.Upstream

namespace F382.GammaQuarterMeasure

open scoped ENNReal NNReal

noncomputable def irrationalityExponent (x : ℝ) : ℝ≥0∞ :=
  sSup ((↑) '' {p : ℝ≥0 | LiouvilleWith p x})

noncomputable def C7b : ℝ≥0∞ :=
  irrationalityExponent (Real.Gamma (1 / 4))

theorem c7b_le_eight
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement) :
    C7b ≤ 8 := by
  sorry

theorem c7b_upper_bound_improved_of_curvePeriod
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement) :
    C7b < 10 ^ 143 := by
  sorry

theorem irrationalityExponent_gamma_one_div_three_le_six
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement) :
    irrationalityExponent (Real.Gamma (1 / 3)) ≤ 6 := by
  sorry

theorem irrationalityExponent_of_algebraic_of_curvePeriod
    (hCurve : F382.Upstream.CurvePeriodIrrationalityExponentStatement)
    {x : ℝ} (hx : IsAlgebraic ℚ x) :
    irrationalityExponent x ≤ 2 := by
  sorry

end F382.GammaQuarterMeasure

end
