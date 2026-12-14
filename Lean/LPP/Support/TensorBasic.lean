module
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.MeasureTheory.Integral.Prod

/-! The one-dimensional comparison used for tensorization. -/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology NNReal ENNReal

namespace LPP.Support.Interpolation

/-- Scalar Gaussian interpolation with a free additive error. -/
def ScalarComparison : Prop :=
  ∀ {ε : ℝ}, 0 < ε → ∀ {f g h : ℝ → ℝ} {b : ℝ},
    Continuous f → Continuous g → Continuous h →
    (∀ x, f x ∈ Icc ε 1) → (∀ x, g x ∈ Icc ε 1) → (∀ x, h x ∈ Icc ε 1) →
    (∀ z y, 128 * (Real.log (g z) + Real.log (h y)) ≤
      Real.log (f (2 * z - y)) + (z - y) ^ 2 + b) →
    128 * (Real.log (∫ z, g z ∂gaussianReal 0 1) + Real.log (∫ y, h y ∂gaussianReal 0 1)) ≤
      Real.log (∫ x, f x ∂gaussianReal 0 1) + b

end LPP.Support.Interpolation

