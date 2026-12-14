module

public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Analytic hypotheses for the two-slope transform -/

@[expose] public section
noncomputable section
open Set Filter
open scoped Topology

namespace LPP.SlopeAnalytic

variable {Jr : ℝ → ℂ → ℂ → ℂ} {r₀ ε C c : ℝ}

/-- A comparison of successive radii, real cycle identities in the limit, and
the limiting derivative in the first slope along the diagonal. -/
structure Estimates (Jr : ℝ → ℂ → ℂ → ℂ) (r₀ ε C c : ℝ) : Prop where
  left : ∀ r ≥ r₀, ∀ q : ℂ, ‖q‖ < ε →
    DifferentiableOn ℂ (Jr r · q) (Metric.ball 0 ε)
  right : ∀ r ≥ r₀, ∀ p : ℂ, ‖p‖ < ε →
    DifferentiableOn ℂ (Jr r p) (Metric.ball 0 ε)
  step : ∀ r ≥ r₀, ∀ s ∈ Icc r (2*r), ∀ p q : ℂ, ‖p‖ < ε → ‖q‖ < ε →
    ‖Jr r p q - Jr s p q‖ ≤ C * Real.exp (-c*r)
  two : ∀ p q : ℝ, |p| < ε → |q| < ε →
    Tendsto (fun r => Jr r p q * Jr r q p) atTop (𝓝 1)
  three : ∀ p q : ℝ, |p| < ε → |q| < ε →
    Tendsto (fun r => Jr r p q * Jr r q 0 * Jr r 0 p) atTop (𝓝 1)
  derivative : ∀ m : ℝ, |m| < ε →
    Tendsto (fun r => deriv (Jr r · (m : ℂ)) (m : ℂ)) atTop (𝓝 ((m : ℂ)^2 / 8))

/-- The common constant for the sum of the errors at unit increments of the radius. -/
def constant (C c : ℝ) := C / (1 - Real.exp (-c))

theorem constant_pos (hC : 0 < C) (hc : 0 < c) : 0 < constant C c :=
  div_pos hC (sub_pos.mpr (Real.exp_lt_one_iff.mpr (neg_neg_of_pos hc)))

end LPP.SlopeAnalytic
