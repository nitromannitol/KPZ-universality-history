module

public import LPP.Growth.SubaddMomentBasic
import Mathlib.Tactic.Linarith

/-!
# A mean absolute deviation estimate for the coupled free loss, p. 67

The sum of independent losses dominates the long loss. Their mean
difference is exactly the defect of subadditivity, so that only one
Markov inequality is needed for the convergence in probability.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Growth
open LowerTail Shape

variable {m : ℤ} {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {L : ℕ}

theorem freeLoss_deviation (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hL : 0 < L) :
    (∫ ω, |(freeScore p (price μ p) (mul_pos (Int.natCast_pos.mpr hL) hm) ω)⁻ -
      L * freeLoss μ p hm| ∂iid μ) ≤
      Real.sqrt L * (lossMomentConstant * freeAbsMean μ p hm) +
        (L * freeLoss μ p hm - freeLoss μ p (mul_pos (Int.natCast_pos.mpr hL) hm)) := by
  let Q := Measure.pi (fun _ : Fin L => iid μ)
  let h := mul_pos (Int.natCast_pos.mpr hL) hm
  let X := fun ω => (freeScore p (price μ p) hm ω)⁻
  let Y := fun ω => (freeScore p (price μ p) h ω)⁻
  let S := fun z : Fin L → Site → ℝ => ∑ i, X (z i)
  let c := L * freeLoss μ p hm
  have hx : Measurable X := (measurable_freeScore ..).neg.sup_const 0
  have hy : Measurable Y := (measurable_freeScore ..).neg.sup_const 0
  obtain ⟨hi,hb⟩ := freeLoss_moment hμ hp hm
  obtain ⟨hs,he,hd⟩ := independent_sum_moment hx hi
    (mul_nonneg lossMomentConstant_nonneg (freeAbsMean_pos hμ hp hm).le) hb L
  obtain ⟨F,hF,hc⟩ := exists_freeLoss_coupling hμ hp hm hL
  have hyi : Integrable (fun z => Y (F z)) Q :=
    (hF.integrable_comp hy.aestronglyMeasurable).mpr (integrable_loss hμ hp h)
  have hyE : freeLoss μ p h = ∫ z, Y (F z) ∂Q := by
    have ht := integral_map_of_stronglyMeasurable (μ := Q) hF.measurable hy.stronglyMeasurable
    rw [hF.map_eq] at ht
    exact ht
  have ht := integral_map_of_stronglyMeasurable (μ := Q) hF.measurable
    (continuous_abs.measurable.comp (hy.sub_const c)).stronglyMeasurable
  rw [hF.map_eq] at ht
  simp only [Function.comp_apply] at ht
  change (∫ ω, |Y ω - c| ∂iid μ) ≤ _
  rw [ht]
  refine le_trans (b := ∫ z, |S z - c| + (S z - Y (F z)) ∂Q) ?_ ?_
  · refine integral_mono_ae (hyi.sub (integrable_const c)).abs
      (((hs.sub (integrable_const c)).abs).add (hs.sub hyi)) ?_
    filter_upwards [hc] with z hz
    change Y (F z) ≤ S z at hz
    change |Y (F z) - c| ≤ _
    rw [add_comm, ← abs_of_nonneg (sub_nonneg.mpr hz), abs_sub_comm (S z) (Y (F z))]
    exact abs_sub_le _ _ _
  · have hs' : Integrable S Q := hs
    have hi₁ : Integrable (fun z => |S z - c|) Q := (hs'.sub (integrable_const c)).abs
    have hi₂ : Integrable (fun z => S z - Y (F z)) Q := hs'.sub hyi
    rw [integral_add hi₁ hi₂, integral_sub hs' hyi, ← hyE]
    exact add_le_add hd (sub_le_sub he.le le_rfl)

end LPP.Growth
