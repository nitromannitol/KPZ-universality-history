module

public import LPP.Frequency.Power
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Turning a stretched-exponential barrier tail into arbitrary powers -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LocalKernel

variable {C c χ β κ ℓ δ : ℝ}

theorem barrier_power (hC : 0 < C) (hc : 0 < c) (hχ : 0 < χ) (hβ : 0 < β) :
    ∃ F : ℝ, 0 < F ∧ ∀ {z a : ℝ}, 0 < z → a ≤ 1 →
      (1 ≤ z → a ≤ C*Real.exp (-c*z^χ)) → a ≤ F*(z⁻¹)^β := by
  have ht := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (β/χ) c hc).comp
    (tendsto_rpow_atTop hχ)
  obtain ⟨L,hL⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds zero_lt_one))
  refine ⟨max C ((max 1 L)^β),hC.trans_le (le_max_left ..),?_⟩
  intro z a hz ha h
  rw [Real.inv_rpow hz.le,← div_eq_mul_inv,le_div_iff₀ (by positivity)]
  rcases le_total (max 1 L) z with hh | hh
  · have he := (hL z ((le_max_right ..).trans hh)).le
    simp only [Function.comp_apply,← Real.rpow_mul hz.le,mul_div_cancel₀ _ hχ.ne'] at he
    have h₁ := mul_le_mul_of_nonneg_right (h ((le_max_left ..).trans hh))
      (Real.rpow_nonneg hz.le β)
    exact (h₁.trans (by linarith only [mul_le_mul_of_nonneg_left he hC.le] :
      C*Real.exp (-c*z^χ)*z^β ≤ C)).trans (le_max_left ..)
  · exact ((mul_le_of_le_one_left (by positivity) ha).trans
      (Real.rpow_le_rpow hz.le hh hβ.le)).trans (le_max_right ..)

/-- Reserve half of the available distance for the lattice rounding. -/
theorem barrier_ratio {w W r F a : ℝ}
    (hδ : 0 < δ) (hW : 4/δ < W) (hw : 0 < w)
    (hκ : 0 < κ) (hℓ : 0 < ℓ) (hr : 0 < r)
    (hC : 0 < C) (hF : 0 < F) (hwidth : w/W ≤ C*r^κ)
    (h : ∀ z : ℝ, 0 < z → z*w+1 ≤ δ*W/2 → a ≤ F*(z⁻¹)^(ℓ/κ)) :
    a ≤ F*(4/δ*C)^(ℓ/κ)*r^ℓ := by
  have hW' : 0 < W := (by positivity : 0 < 4/δ).trans hW
  let z := δ*W/(4*w)
  have hz : 0 < z := by unfold z; positivity
  have he : z*w+1 ≤ δ*W/2 := by
    rw [show z*w = δ*W/4 by unfold z; field_simp]
    linarith only [(div_lt_iff₀' hδ).mp hW]
  have hi : z⁻¹ = 4/δ*(w/W) := by unfold z; field_simp
  refine (h z hz he).trans ?_
  rw [hi]
  have hh := Real.rpow_le_rpow (by positivity)
    (mul_le_mul_of_nonneg_left hwidth (by positivity : 0 ≤ 4/δ)) (div_pos hℓ hκ).le
  rw [← mul_assoc (4/δ) C,Real.mul_rpow (by positivity : 0 ≤ 4/δ*C)
    (by positivity),← Real.rpow_mul hr.le,mul_div_cancel₀ _ hκ.ne'] at hh
  exact (mul_le_mul_of_nonneg_left hh hF.le).trans_eq (mul_assoc ..).symm

end LPP.LocalKernel
