module

public import LPP.Slab.RecordMean
public import LPP.Slab.LowStart
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Low scores at a single shorter height, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

/-- The loss fraction γ, the width fraction d and the threshold height are
independent of the requested number of starting points. -/
theorem one_low_height (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ (γ d : ℝ) (H₀ : ℤ), 0 < γ ∧ 0 < d ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∃ h : ℤ, ∃ hh : 0 < h, h ≤ H ∧
        ∀ R : ℝ, 0 < R → ∀ N : ℕ, (N:ℝ)+1 ≤ R*width μ p hH → ∀ x : Site,
          (1/68:ℝ)^⌈R/d⌉₊ ≤ (iid μ).real
            (lowStarts p (price μ p) hh N (-γ * costScale μ p hH) x) := by
  obtain ⟨c,H₁,hc,hH₁,hl⟩ := record_mean hμ hp₀ hI hα hB
  obtain ⟨δ₀,_,hδ₀,_,hu⟩ := record_dyadic_of_scale hμ hp₀ hI hα hB hc
  let δ := min δ₀ (c/8 * (1/68) / 12)
  obtain ⟨d,H₂,hd,hH₂,hu'⟩ := hu δ (by unfold δ; positivity) (min_le_left ..)
  refine ⟨c/8,d,max H₁ H₂,by positivity,hd,hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hlarge hr
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hH
  obtain ⟨l,hpos,hle,hmean⟩ := hl p hp hH ((le_max_left ..).trans hlarge) hr
  obtain ⟨u,hu,_,_,hu₂,_,hcost,hwidth,_⟩ := hu' p hp hH hpos
    ((le_max_right ..).trans hlarge) hr hle (hmean.trans (freeAbsMean_le_scale hμ hp' hpos))
  have hsmall : 3*costScale μ p hu ≤ (c/8)*(1/68)*costScale μ p hH := by
    have hh := mul_le_mul_of_nonneg_right
      (show δ ≤ c/8 * (1/68) / 12 from min_le_right ..) hA.le
    linarith only [hh,hcost]
  have hul : u < l := by omega
  refine ⟨l-u,sub_pos.mpr hul,by omega,?_⟩
  intro R hR N hN x
  rw [lowStarts_law hμ hp']
  exact low_start hμ hp' hpos hA hc hmean hu hul hsmall hR hd hwidth hN

end LPP.Slab
