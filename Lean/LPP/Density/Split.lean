module

public import LPP.Density.ScaleUpper
public import LPP.Density.SplitEndpoint
public import LPP.LowerTail.ScaleStationary
import Mathlib.Tactic.Linarith

/-!
# Splitting an antidiagonal increment, p. 63

Translate the three vertices of the split by `(-k,0)`. The horizontal
increment then ends at `(j,k)`, while the other increment runs from the
origin to the same point. The horizontal length is `k+j`. The second
term can be bounded directly by the stationary endpoint estimate.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density
open Stationary Directional LowerTail Profile Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ} {m k : ℤ}

theorem split_Z_point (p q : ℝ) (k : ℤ) (j : ℕ) (σ : State) :
    Z (p-q) k σ =
      centered p q (-k,k) (j,k) σ - centered p q 0 (j,k) σ := by
  rw [Z_eq_centered, ← centered_add p q σ 0 (-k,k) (j,k)]
  simp

theorem split_Z_horizontal (r : Realization μ v) (hk : 0 ≤ k) (j : ℕ) :
    (∫ σ, |centered r.p (price μ r.p) (-k,k) (j,k) σ| ∂(r.ν : Measure State)) =
    ∫ σ, |increment σ 0 ((k.toNat + j : ℕ),0) - r.p * (k.toNat + j : ℕ)|
      ∂(r.ν : Measure State) := by
  let n := k.toNat + j
  have h : ((n,0) : Site) + (-k,k) = ((j:ℤ),k) := by
    ext <;> simp [n,Int.toNat_of_nonneg hk]
  have hs := r.law.preserving (-k,k)
  have hm : Measurable (fun σ => |centered r.p (price μ r.p) 0 (n,0) σ|) :=
    continuous_abs.measurable.comp (measurable_centered r.p (price μ r.p) 0 (n,0))
  have he := integral_map_of_stronglyMeasurable hs.measurable
    (μ := (r.ν : Measure State)) hm.stronglyMeasurable
  rw [hs.map_eq] at he
  refine Eq.trans ?_ (he.symm.trans ?_)
  · apply integral_congr_ae
    filter_upwards with σ
    rw [centered_shift,zero_add,h]
  · simp only [centered, n, sub_zero, Int.cast_natCast, Int.cast_zero, mul_zero, add_zero]

variable (r : Realization μ v) (hμ : ConditionB μ)

include hμ

theorem split_Z_at_sharp (hm : 0 < m) (hk : 0 < k) (j : ℕ)
    (hw : k.toNat + j < width μ r.p hm) :
    (∫ σ, |Z (deriv (simplex μ) v) k σ| ∂(r.ν : Measure State)) ≤
      12 * costScale μ r.p hm + (2 * endpointCost μ r.p hk j + freeAbsMean μ r.p hk) := by
  let q := price μ r.p
  let X := centered r.p q (-k,k) (j,k)
  let Y := centered r.p q 0 (j,k)
  have hiX : Integrable X (r.ν : Measure State) := integrable_centered r.integrable _ _ _ _
  have hiY : Integrable Y (r.ν : Measure State) := integrable_centered r.integrable _ _ _ _
  have hX : (∫ σ, |X σ| ∂(r.ν : Measure State)) ≤ 12 * costScale μ r.p hm :=
    (split_Z_horizontal r hk.le j).trans_le
      (stationary_width_bound hμ r.label_gt r.law r.integrable r.mean hw)
  have hY : (∫ σ, |Y σ| ∂(r.ν : Measure State)) ≤
      (2 * endpointCost μ r.p hk j + freeAbsMean μ r.p hk) :=
    stationary_endpoint_absMean_sharp r hμ hk j
  have he : Z (deriv (simplex μ) v) k = fun σ => X σ - Y σ := by
    rw [← r.slope_eq]
    exact funext (split_Z_point r.p q k j)
  rw [he]
  refine (integral_mono (hiX.sub hiY).abs (hiX.abs.add hiY.abs) fun σ => abs_sub _ _).trans ?_
  rw [integral_add' hiX.abs hiY.abs]
  exact add_le_add hX hY

theorem split_Z_at (hm : 0 < m) (hk : 0 < k) (j : ℕ)
    (hw : k.toNat + j < width μ r.p hm) :
    (∫ σ, |Z (deriv (simplex μ) v) k σ| ∂(r.ν : Measure State)) ≤
      12 * costScale μ r.p hm + 2 * (endpointCost μ r.p hk j + freeAbsMean μ r.p hk) := by
  refine (split_Z_at_sharp r hμ hm hk j hw).trans ?_
  linarith only [freeAbsMean_pos hμ r.label_gt hk]

/-- Estimate for (5.2) at the first minimizing column of the short slab. -/
theorem split_Z (hm : 0 < m) (hk : 0 < k)
    (hw : k.toNat + firstMin μ r.p hk < width μ r.p hm) :
    (∫ σ, |Z (deriv (simplex μ) v) k σ| ∂(r.ν : Measure State)) ≤
      12 * costScale μ r.p hm + 2 * costScale μ r.p hk := by
  have h := split_Z_at r hμ hm hk _ hw
  rw [firstMin_spec hμ r.label_gt] at h
  exact h

end LPP.Density
