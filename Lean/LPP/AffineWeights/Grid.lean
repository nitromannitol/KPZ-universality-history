module

public import LPP.AffineWeights.Weights
import Mathlib.Tactic.Ring

/-! # Invariance of the normalized grid, interpolation and field law -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.AffineWeights
open Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a c v D lam : ℝ}
    {x y : Site}

theorem kernel_change (a : ℝ) (hc : 0 < c) (ω : Site → ℝ) (d b : ℝ)
    {l i k j : ℤ} (h : Communicate l k i j) :
    kernel (change a c ω) (c*d) (a+c*b) h = c * kernel ω d b h := by
  rw [kernel,kernel,arrival_max_change a hc,layer_site,layer_site]
  ring

theorem grid_change (a : ℝ) (hc : 0 < c) (N : ℕ) (α d b : ℝ)
    (ω : Site → ℝ) (l i k j : ℤ) :
    grid N (c*α) (c*d) (a+c*b) (change a c ω) l i k j = grid N α d b ω l i k j := by
  unfold grid
  split
  · rw [kernel_change a hc,mul_assoc c α,mul_div_mul_left _ _ hc.ne']
  rfl

theorem interpolant_change (a : ℝ) (hc : 0 < c) (N : ℕ) (v α β d b : ℝ)
    (ω : Site → ℝ) :
    interpolant N v (c*α) β (c*d) (a+c*b) (change a c ω) =
      interpolant N v α β d b ω := by
  ext p
  simp only [interpolant,ContinuousMap.coe_mk,interpolate,grid_change a hc]

theorem fieldLaw_change (μ : Measure ℝ) [IsProbabilityMeasure μ] (a : ℝ) (hc : 0 < c)
    (v α β d b : ℝ) (N : ℕ) :
    fieldLaw (law μ a c) v (c*α) β (c*d) (a+c*b) N = fieldLaw μ v α β d b N := by
  apply ProbabilityMeasure.toMeasure_injective
  rw [fieldLaw_eq,fieldLaw_eq,← (change_preserving μ a c).map_eq,
    Measure.map_map (continuous_interpolant ..).measurable (measurable_change ..)]
  exact congrArg (Measure.map · (iid μ)) (funext (interpolant_change a hc N v α β d b))

theorem diagonal_change (a : ℝ) (hc : 0 < c) (n : ℕ) (α b : ℝ) (ω : Site → ℝ) :
    diagonalScore n (c*α) (a+c*b) (change a c ω) = diagonalScore n α b ω := by
  unfold diagonalScore
  rw [arrival_max_change a hc,layer_site,layer_site]
  push_cast
  rw [show ∀ x : ℝ, c*x + a*(2*(n:ℝ)-0) - 2*n*(a+c*b) =
    c*(x-2*n*b) by intro x; ring,mul_assoc c α,mul_div_mul_left _ _ hc.ne']

end LPP.AffineWeights
