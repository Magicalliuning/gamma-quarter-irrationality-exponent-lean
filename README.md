# Irrationality Measure Bounds $\mu(\Gamma(1/4)) \le 8$ (Tao Optimization Constant 7b) & $\mu(\Gamma(1/3)) \le 6$ (Lean 4)

A self-contained Lean 4 (`v4.34.1`, Mathlib `d13f23b7`) formalization proving:

- **Tao Optimization Constant 7b** (`FormalConjectures/OptimizationConstants/7b.lean :: Constant7b.C7b`):
  $$\mu(\Gamma(1/4)) \le 8, \qquad \text{hence } C_{7b} < 10^{143} \text{ (`c7b_upper_bound_improved`)}$$
- **Companion bound**: $\mu(\Gamma(1/3)) \le 6$ (plus dyadic doubling bounds in `F382/Doubling.lean`)
- **Roth bound**: `irrationalityExponent x ≤ 2` for algebraic `x : ℝ`

from OpenAI's MIT-verified curve-period irrationality exponent theorem (`OAI.NumberTheory.Transcendence.CurvePeriods.irrationality_exponent` in `openai/math@0a7d702b`, independently verified at [`https://math.mit.edu/~drew/leopoldt/`](https://math.mit.edu/~drew/leopoldt/)).

## Mathematical Credit

The general theorem $\mu(\Gamma(p/q)) \le 2q$ from curve-period approximation was proved by **Sean Litsey** (*Irrationality exponents of Gamma values at rational points*, Hexagon `2612.01831v1`). This repository provides a self-contained Lean 4 formalization of the $q = 4$ ($\Gamma(1/4)$) and $q = 3$ ($\Gamma(1/3)$) cases (plus dyadic doubling) matched verbatim to `google-deepmind/formal-conjectures`'s `Constant7b.C7b` without requiring Chudnovsky's transcendence theorem as a separate input (via dichotomy on rationality of $\Gamma(1/4)^4$ and $\Gamma(1/3)^3$).

## Architecture

- **`F382/Upstream.lean` & `F382/PeriodComparison.lean`**: Pins `iteratedIntegral`, `curvePeriodField`, and `CurvePeriodIrrationalityExponentStatement` verbatim against `openai/math@0a7d702b` and checks equivalence.
- **`F382/BetaIntegral.lean`, `F382/CurvePeriodsPi.lean`, `F382/CurvePeriodsFermat.lean`**: Proves $\pi$, $\Gamma(1/4)^4 = 32\pi \left(\int_0^1 (1-x^4)^{-1/2}\,dx\right)^2$, and $\Gamma(1/3)^3$ belong to `curvePeriodField` via piecewise $C^1$ algebraic-endpoint paths on smooth affine curves.
- **`F382/IrrationalityMeasure.lean` & `F382/GammaQuarterMeasure.lean`**: Proves power-transfer bounds $\mu(\alpha) \le k \cdot \mu(\alpha^k)$ and closes `c7b_le_eight`, `c7b_upper_bound_improved`, `irrationalityExponent_gamma_one_div_three_le_six`, and `irrationalityExponent_of_algebraic_of_curvePeriod`.
- **`F382/Doubling.lean`**: Uniform dyadic doubling extension.
- **`Audit.lean`**: Verbatim signature and `#guard_msgs` `#print axioms` check (`[propext, Classical.choice, Quot.sound]`).

## Verification

```bash
chmod +x replay.sh && ./replay.sh
```
