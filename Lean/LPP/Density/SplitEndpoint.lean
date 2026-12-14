module

public import LPP.Density.ScaleUpper
public import LPP.Profile.Realization
import Mathlib.Tactic.Linarith

/-!
# Endpoint scores and centered stationary increments, p. 63

The centered increment X dominates the corresponding endpoint score R.
Since X has mean zero, its absolute first moment is at most that of R
plus the endpoint cost. At a minimizing column this gives 2 eₘ + dₘ.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density
open Stationary Directional LowerTail Profile Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ} {m : ℤ}
    (r : Realization μ v) (hμ : ConditionB μ)
include hμ

theorem stationary_endpoint_absMean_sharp (hm : 0 < m) (j : ℕ) :
    (∫ σ, |centered r.p (price μ r.p) 0 (j,m) σ| ∂(r.ν : Measure State)) ≤
      2 * endpointCost μ r.p hm j + freeAbsMean μ r.p hm := by
  let X := centered r.p (price μ r.p) 0 (j,m)
  let R := fun ω => endpointValue ω r.p (price μ r.p) hm (Int.natCast_nonneg j)
  have hX : Integrable X (r.ν : Measure State) := integrable_centered r.integrable _ _ _ _
  have he : (∫ σ, X σ ∂(r.ν : Measure State)) = 0 := integral_centered r.integrable r.mean _ _
  have hw : MeasurePreserving weights (r.ν : Measure State) (iid μ) :=
    r.law.weights_preserving rfl
  have hr : Integrable R (iid μ) := integrable_endpoint hμ _ _ _ _
  have hmR : Measurable R :=
    measurable_rowValue_of_rows (W := id) _ _ _ fun z _ _ => measurable_pi_apply z
  have hR : Integrable (fun σ => R (weights σ)) (r.ν : Measure State) :=
    (hw.integrable_comp hmR.aestronglyMeasurable).mpr hr
  have ha : Integrable (fun σ => |R (weights σ)| - R (weights σ)) (r.ν : Measure State) :=
    hR.abs.sub hR
  have h : (∫ σ, |X σ| ∂(r.ν : Measure State)) ≤
      ∫ σ, (|R (weights σ)| - R (weights σ)) + X σ ∂(r.ν : Measure State) := by
    refine integral_mono_ae hX.abs (ha.add hX) ?_
    filter_upwards [r.law.localRule] with σ hσ
    have hle : R (weights σ) ≤ X σ :=
      endpoint_le_centered hσ _ _ hm (Int.natCast_nonneg j)
    change |X σ| ≤ (|R (weights σ)| - R (weights σ)) + X σ
    rw [abs_le]
    constructor <;> linarith only [hle, le_abs_self (R (weights σ)), neg_le_abs (R (weights σ))]
  have hm' : Measurable (fun ω => |R ω| - R ω) :=
    (continuous_abs.measurable.comp hmR).sub hmR
  have hmap := integral_map_of_stronglyMeasurable hw.measurable
    (μ := (r.ν : Measure State)) hm'.stronglyMeasurable
  rw [hw.map_eq, integral_sub hr.abs hr] at hmap
  rw [integral_add ha hX, he, add_zero, ← hmap] at h
  have hcost : -(∫ ω, R ω ∂iid μ) = endpointCost μ r.p hm j := rfl
  have hbound : (∫ ω, |R ω| ∂iid μ) ≤ endpointCost μ r.p hm j + freeAbsMean μ r.p hm :=
    (endpoint_absMean_bounds hμ r.label_gt hm j).1
  change (∫ σ, |X σ| ∂(r.ν : Measure State)) ≤ _
  linarith only [h,hcost,hbound]

theorem stationary_firstMin_absMean (hm : 0 < m) :
    (∫ σ, |centered r.p (price μ r.p) 0 (firstMin μ r.p hm,m) σ| ∂(r.ν : Measure State)) ≤
      minCost μ r.p hm + costScale μ r.p hm := by
  have h := stationary_endpoint_absMean_sharp r hμ hm (firstMin μ r.p hm)
  rw [firstMin_spec hμ r.label_gt] at h
  rw [costScale]
  linarith only [h]

end LPP.Density
