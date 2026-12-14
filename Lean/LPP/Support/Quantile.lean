module

public import LPP.Support.QuantileAffine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Midpoint form of the log-quantile interpolation estimate -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Support

variable {n : ℕ} {ι : Type*} [Fintype ι] [Nonempty ι]
  {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {g : ℝ → ℝ} {C R ε : ℝ} {a : ι → Fin n → ℝ}
  (hg : ∀ x, g x < 0) (hd : Differentiable ℝ g) (hd' : Differentiable ℝ (deriv g))
  (hC : 0 ≤ C) (h₂ : ∀ x, x ≤ R → C * g x ≤ deriv (deriv g) x)
  (ha : ∀ j i, a j i ∈ Icc (0:ℝ) ε) (b : ι → ℝ)

include hg hd hd' hC h₂ ha

/-- Interpolation at z between 2z-y and y, expressed using the
squared distance from z to y. -/
theorem quantileMax_midpoint {z y : Fin n → ℝ}
    (hx : ∀ i, 2*z i-y i ≤ R) (hy : ∀ i, y i ≤ R) :
    quantileMax hμ g a b z ≤
      (quantileMax hμ g a b (fun i => 2*z i-y i) + quantileMax hμ g a b y)/2 +
        (C/2)*ε*∑ i, (z i-y i)^2 := by
  have h := quantileMax_segment (x := fun i => 2*z i-y i) hμ hg hd hd' hC h₂ ha b
    (show 1/2 ∈ Icc (0:ℝ) 1 by constructor <;> norm_num) hx hy
  have he : (fun i => (1-1/2)*(2*z i-y i)+(1/2)*y i) = z := by
    funext i
    ring
  have hq : (∑ i, (2*z i-y i-y i)^2) = 4 * ∑ i, (z i-y i)^2 := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring
  rw [he,hq] at h
  linarith only [h]

end LPP.Support
