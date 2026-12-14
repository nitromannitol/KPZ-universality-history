module
public import LPP.Directional.Scale
public import LPP.LowerTail.ScalesWidth
import Mathlib.Tactic.FieldSimp

/-! At each fixed label the expected free score is sublinear in the height. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {m : ℤ}

/-- The mean free score, extended by zero at nonpositive heights. -/
def freeMean (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (m : ℤ) : ℝ :=
  if hm : 0 < m then ∫ ω, freeScore p (price μ p) hm ω ∂iid μ else 0

theorem freeMean_eq (hm : 0 < m) :
    freeMean μ p m = ∫ ω, freeScore p (price μ p) hm ω ∂iid μ :=
  dite_eq_left hm

/-- The width grows at most linearly and the absolute first moment is
bounded by a constant times the square root of the width. -/
theorem freeAbsMean_le_sqrt (hμ : ConditionB μ) {p₀ p₁ : ℝ}
    (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      freeAbsMean μ p hm ≤ C * Real.sqrt m := by
  obtain ⟨C,hC,hcost⟩ := Directional.cost_upper hμ hp₀ hI
  obtain ⟨K,hK,hwidth⟩ := scales_linear hμ hp₀
  refine ⟨C * Real.sqrt K, by positivity, ?_⟩
  intro p hp m hm
  refine (freeAbsMean_le_scale hμ (hp₀.trans_le hp.1) hm).trans ((hcost p hp hm).trans ?_)
  rw [mul_assoc, ← Real.sqrt_mul hK.le]
  exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (hwidth p hp.1 hm).2) hC.le

theorem freeMean_div_tendsto_zero (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) :
    Tendsto (fun m : ℤ => freeMean μ p m / m) atTop (𝓝 0) := by
  obtain ⟨C,_,hC⟩ := freeAbsMean_le_sqrt hμ hp le_rfl
  have ht : Tendsto (fun m : ℤ => C / Real.sqrt m) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (Real.tendsto_sqrt_atTop.comp tendsto_intCast_atTop_atTop)
  rw [tendsto_zero_iff_abs_tendsto_zero]
  refine squeeze_zero' (.of_forall fun _ => abs_nonneg _) ?_ ht
  filter_upwards [eventually_gt_atTop 0] with m hm
  have hm' : (0 : ℝ) < m := Int.cast_pos.mpr hm
  have ha : |freeMean μ p m| ≤ C * Real.sqrt m := by
    rw [freeMean_eq hm]
    exact abs_integral_le_integral_abs.trans (hC p ⟨le_rfl, le_rfl⟩ hm)
  rw [Function.comp_apply, abs_div, abs_of_pos hm']
  refine (div_le_div_of_nonneg_right ha hm'.le).trans_eq ?_
  rw [div_eq_div_iff hm'.ne' (Real.sqrt_pos_of_pos hm').ne', mul_assoc,
    Real.mul_self_sqrt hm'.le]

/-- Specialization to multiples of a fixed positive slab height. -/
theorem freeMean_multiple_tendsto_zero (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (θ : ℝ) :
    Tendsto (fun r : ℕ => θ * freeMean μ p (r * m) / r) atTop (𝓝 0) := by
  have ht : Tendsto (fun r : ℕ => (r : ℤ) * m) atTop atTop := by
    refine tendsto_atTop_mono' _ ?_ (tendsto_natCast_atTop_atTop (R := ℤ))
    exact .of_forall fun r => le_mul_of_one_le_right (Int.natCast_nonneg _) hm
  have hc := ((freeMean_div_tendsto_zero hμ hp).comp ht).const_mul (θ * (m : ℝ))
  rw [mul_zero] at hc
  apply hc.congr'
  filter_upwards [eventually_gt_atTop 0] with r hr
  simp only [Function.comp_apply, Int.cast_mul, Int.cast_natCast]
  have hm' : (0 : ℝ) < m := Int.cast_pos.mpr hm
  have hr' : (0 : ℝ) < r := Nat.cast_pos.mpr hr
  field_simp

end LPP.Growth

