module

public import LPP.Density.WeightMeshBasic
public import LPP.Density.WeightCompression
import Mathlib.Tactic.Linarith

/-! # Density loss at an unmarked site, p. 62 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {τ h ε w w' a R θ : ℝ}

include hμ

/-- A change by at most one mesh length stays in the enlarged central
window and costs at most the variation threshold in log density. -/
theorem log_f₀_of_notMem_badSet (hτ : 0 < τ) (hh : 0 < h) (hhτ : 4*h ≤ τ)
    (hw : w ∈ Icc τ (1-τ)) (hgood : w ∉ badSet μ τ h ε) (hd : |w'-w| ≤ h) :
    w' ∈ Icc (τ/2) (1-τ/2) ∧ |Real.log (f₀ μ w') - Real.log (f₀ μ w)| ≤ ε := by
  have hj := meshCell_floor hh (hτ.le.trans hw.1)
  have hmeet : (meshCell h ⌊w/h⌋₊ ∩ Icc τ (1-τ)).Nonempty := ⟨w,hj,hw⟩
  have hp := mem_meshExpanded hj hd
  have hq := mem_meshExpanded (w' := w) hj (by simpa using hh.le)
  have hb := meshExpanded_subset hhτ hmeet
  have hv : BoundedVariationOn (fun x => Real.log (f₀ μ x)) (meshExpanded h ⌊w/h⌋₊) :=
    (boundedVariationOn_log_f₀ hμ (half_pos hτ) ((hb hq).1.trans (hb hq).2)
      (sub_lt_self _ (half_pos hτ))).mono hb
  rw [← Real.dist_eq]
  exact ⟨hb hp, (hv.dist_le hp hq).trans
    (meshVariation_le_of_notMem_badSet hτ hh hw hgood)⟩

theorem f₀_of_notMem_badSet (hτ : 0 < τ) (hh : 0 < h) (hhτ : 4*h ≤ τ)
    (hw : w ∈ Icc τ (1-τ)) (hgood : w ∉ badSet μ τ h ε) (hd : |w'-w| ≤ h) :
    Real.exp (-ε) * f₀ μ w ≤ f₀ μ w' := by
  obtain ⟨hv,hl⟩ := log_f₀_of_notMem_badSet hμ hτ hh hhτ hw hgood hd
  have hw₀ : w ∈ Ioo (0:ℝ) 1 := ⟨hτ.trans_le hw.1, hw.2.trans_lt (sub_lt_self _ hτ)⟩
  have he := Real.exp_le_exp.mpr
    (show -ε + Real.log (f₀ μ w) ≤ Real.log (f₀ μ w') by linarith only [abs_le.mp hl])
  rwa [Real.exp_add, Real.exp_log (f₀_pos hμ hw₀),
    Real.exp_log (f₀_pos hμ (central_mem_open hτ hv))] at he

/-- The two possible updates for an unmarked weight combine under one
uniform logarithmic loss. The first alternative is for a positive
edge length, and the second for equal cutoff values. -/
theorem f₀_unmarked (hτ : 0 < τ) (hh : 0 < h) (hhτ : 4*h ≤ τ) (hε : 0 ≤ ε)
    (ha : 0 < a) (hF : cdf μ a = Real.exp (-R)) (hR : 0 ≤ R)
    (hθ : 0 ≤ θ) (hθ' : θ < 1) (hw : a ≤ w) (hw' : w < 1)
    (hchange : (w ∈ Icc τ (1-τ) ∧ w ∉ badSet μ τ h ε ∧ |w'-w| ≤ h) ∨
      ∃ r ∈ Icc (0:ℝ) θ, w' = (1-r)*w + r*a) :
    Real.exp (-(ε + θ*R)) * f₀ μ w ≤ f₀ μ w' := by
  rcases hchange with ⟨hwc,hg,hd⟩ | ⟨r, hr, rfl⟩
  · refine le_trans ?_ (f₀_of_notMem_badSet hμ hτ hh hhτ hwc hg hd)
    exact mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr
      (neg_le_neg (le_add_of_nonneg_right (mul_nonneg hθ hR)))) (f₀_nonneg hμ _)
  · refine le_trans ?_ (f₀_compression hμ ha hw hw' hF hr.1 (hr.2.trans_lt hθ'))
    exact mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr
      (by linarith only [mul_le_mul_of_nonneg_right hr.2 hR, hε])) (f₀_nonneg hμ _)

end LPP.Density
